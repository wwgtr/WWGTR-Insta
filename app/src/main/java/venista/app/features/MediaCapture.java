package venista.app.features;

import android.app.Application;

import org.json.JSONArray;
import org.json.JSONObject;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;

import venista.app.archive.Archive;
import venista.app.trace.Trace;

/**
 * Captures stories and live broadcasts as raw JSON while Instagram's GraphQL trees stream past the
 * badge hook, and keeps them in {@link Archive}. The point (learned from a 0BSD-licensed mod that
 * does the same): resolve mentions, live state, expiry and download URLs from JSON we stored, not
 * from Instagram's live model classes, whose shapes change every release and keep breaking the
 * class-shape finders. JSON field names stay stable even when the classes are renamed.
 */
public final class MediaCapture {
    private MediaCapture() {}

    // keys we probe on a passing tree, hashed the way Instagram's trees look them up
    private static final int ID = "id".hashCode();
    private static final int BROADCAST_ID = "broadcast_id".hashCode();
    private static final int DASH_ABR = "dash_abr_playback_url".hashCode();
    private static final int DASH_PLAYBACK = "dash_playback_url".hashCode();

    private static final Map<Class<?>, Method> STRING_GETTER = new HashMap<>();
    private static final Map<Class<?>, Method> JSON_WRITER = new HashMap<>();
    // every tree instance is probed once; sized/weak so it never holds memory or trees alive
    private static final Map<Object, Boolean> SEEN = Collections.synchronizedMap(new WeakHashMap<>());

    private static int stories, lives;
    // Instagram looks up many keys on the same tree back-to-back; a per-thread "last tree seen"
    // collapses that run to a reference compare, so only genuinely new trees reach the shared map.
    private static final ThreadLocal<Object> LAST = new ThreadLocal<>();

    /**
     * Cheap per-tree gate, then capture. Called for every GraphQL boolean lookup via the badge hook,
     * so it must stay cheap: a reference compare, then for new trees one map check and — only for
     * the few media trees — a couple of string probes.
     */
    public static void consider(Object tree) {
        if (tree == null || tree == LAST.get()) return;
        LAST.set(tree);
        if (SEEN.put(tree, Boolean.TRUE) != null) return; // already handled this instance
        try {
            Method g = stringGetter(tree.getClass());
            if (g == null) return;
            String bcast = str(g, tree, BROADCAST_ID);
            String dash = bcast != null ? null : str(g, tree, DASH_ABR);
            if (dash == null && bcast == null) dash = str(g, tree, DASH_PLAYBACK);
            if (bcast != null || dash != null) { captureLive(tree); return; }

            String id = str(g, tree, ID);
            // a media id is strictly "<mediaPk>_<userPk>" (both numeric) — this rejects junk like
            // "control_center" or sticker ids that merely contain an underscore
            if (id != null && id.matches("\\d+_\\d+")) captureStory(tree, id);
        } catch (Throwable ignored) { }
    }

    private static void captureStory(Object tree, String id) {
        String json = toJson(tree);
        if (json == null || json.length() < 4) return; // Pando trees don't serialize to useful JSON ("{}")
        try {
            JSONObject o = new JSONObject(json);
            String user = findUsername(o);
            long expire = o.optLong("expiring_at", o.optLong("expiring_at_seconds", 0));
            Application app = app();
            if (app != null) Archive.get(app).putStory(id, user, expire, json);
            if (++stories <= 3 || stories % 25 == 0)
                Trace.step("cache.story", "stored #" + stories + " media=" + id + " @" + user + " mentions=" + mentionsIn(json).size());
            if (stories <= 2) dumpStructure("story", o, json);
        } catch (Throwable ignored) { }
    }

    private static void captureLive(Object tree) {
        String json = toJson(tree);
        if (json == null) return;
        try {
            JSONObject o = new JSONObject(json);
            String bid = o.optString("broadcast_id", o.optString("id", null));
            String user = findUsername(o);
            String status = o.optString("broadcast_status", o.optString("status", null));
            long viewers = o.optLong("viewer_count", o.optLong("view_count", 0));
            Application app = app();
            if (app != null && bid != null) Archive.get(app).putLive(bid, user, status, viewers, json);
            if (++lives <= 3 || lives % 10 == 0)
                Trace.step("cache.live", "stored #" + lives + " bid=" + bid + " @" + user + " status=" + status + " viewers=" + viewers);
        } catch (Throwable ignored) { }
    }

    /**
     * Persist the mentions a story showed on screen, so they survive the viewer and build a
     * who-mentioned-whom history resolvable later from JSON — the same store the capture path uses.
     */
    public static void rememberStoryMentions(String owner, List<String> names, long ageSeconds) {
        if (owner == null || names == null || names.isEmpty()) return;
        Application app = app();
        if (app == null) return;
        try {
            JSONObject o = new JSONObject();
            o.put("username", owner);
            JSONArray arr = new JSONArray();
            for (String n : names) {
                JSONObject u = new JSONObject().put("username", n);
                arr.put(new JSONObject().put("mention", new JSONObject().put("user", u)));
            }
            o.put("tappable_objects", arr);
            long taken = ageSeconds >= 0 ? System.currentTimeMillis() / 1000 - ageSeconds : 0;
            // one row per owner per hour-bucket, so re-reads of the same open story overwrite
            String key = owner.toLowerCase(Locale.ROOT) + "|" + (taken / 3600);
            Archive.get(app).putStory(key, owner, taken + 86400, o.toString());
        } catch (Throwable ignored) { }
    }

    private static int reels;

    /**
     * Called by the reel_cache_capture patch with Instagram's own list of reel items (one per user's
     * story tray entry) as it caches them. Each item is a Pando tree carrying the owner, the story
     * media with its tappable mentions, expiry, and a broadcast object when the user is live.
     */
    public static void considerReels(java.util.List<?> items) {
        if (items == null) return;
        for (Object item : items) {
            try { considerReel(item); } catch (Throwable ignored) { }
        }
    }

    private static int reelDiag;

    /**
     * One-time shape probe (first few reel items). The getter-by-name approach returns @null on
     * 459, so dump the real class and which keys/children actually resolve — then owner/live
     * extraction can be fixed precisely instead of guessing field names.
     */
    private static void probeReel(Object item) {
        if (reelDiag >= 3) return;
        reelDiag++;
        try {
            Class<?> c = item.getClass();
            boolean pStr = hasMethod(c, "getOptionalStringValueByHashCode");
            boolean pTree = hasMethod(c, "getOptionalTreeValueByHashCode");
            Trace.step("reel.shape", "#" + reelDiag + " class=" + c.getName() + " pandoStr=" + pStr + " pandoTree=" + pTree);
            for (String k : new String[]{"username", "id", "pk", "reel_type", "strong_id__", "media_ids"}) {
                String v = treeStr(item, k);
                if (v != null) Trace.step("reel.shape", "#" + reelDiag + " str[" + k + "]=" + v);
            }
            for (String k : new String[]{"user", "owner", "reel", "media", "items"}) {
                Object ch = treeChild(item, k);
                if (ch != null) Trace.step("reel.shape", "#" + reelDiag + " child[" + k + "]=" + ch.getClass().getSimpleName()
                        + " username=" + treeStr(ch, "username"));
            }
            // also list declared fields, in case it is a plain model object (not a Pando tree)
            if (!pStr && !pTree) {
                StringBuilder fs = new StringBuilder();
                java.lang.reflect.Field[] df = c.getDeclaredFields();
                for (int i = 0; i < df.length && i < 20; i++) { if (fs.length() > 0) fs.append(','); fs.append(df[i].getName()); }
                Trace.step("reel.shape", "#" + reelDiag + " fields: " + fs);
            }
        } catch (Throwable t) {
            Trace.step("reel.shape", "#" + reelDiag + " probe failed: " + t);
        }
    }

    private static boolean hasMethod(Class<?> c, String name) {
        for (Method m : c.getMethods()) if (m.getName().equals(name)) return true;
        return false;
    }

    private static void considerReel(Object item) {
        if (item == null) return;
        if (SEEN.put(item, Boolean.TRUE) != null) return; // same reel reached via another hook/frame
        probeReel(item);
        // Pando trees don't serialize to useful JSON, so read fields via the same getters the
        // working mention code uses: a reel carries a "user" sub-tree and, when live, a "broadcast".
        Object userTree = treeChild(item, "user");
        if (userTree == null) userTree = treeChild(item, "owner");
        String owner = userTree != null ? lower(treeStr(userTree, "username")) : lower(treeStr(item, "username"));

        Application app = app();
        if (app == null) return;

        Object b = treeChild(item, "broadcast");
        boolean live = b != null;
        if (live) {
            String bid = treeStr(b, "id");
            if (bid == null) bid = treeStr(b, "broadcast_id");
            String status = treeStr(b, "broadcast_status");
            Object bUserTree = treeChild(b, "user");
            String bUser = bUserTree != null ? lower(treeStr(bUserTree, "username")) : owner;
            Archive.get(app).putLive(bid != null ? bid : "reel|" + bUser, bUser, status != null ? status : "active", 0, "{}");
            if (++lives <= 5 || lives % 10 == 0)
                Trace.step("cache.live", "live @" + bUser + " bid=" + bid + " status=" + status);
        }
        if (++reels <= 5 || reels % 25 == 0)
            Trace.step("cache.reel", "reel #" + reels + " @" + owner + (live ? " LIVE" : ""));
    }

    private static String lower(String s) { return s == null ? null : s.toLowerCase(Locale.ROOT); }

    /** A sub-tree of a Pando tree by key, via the same getter the mention code relies on. */
    private static Object treeChild(Object tree, String key) {
        try {
            java.lang.reflect.Method m = tree.getClass().getMethod("getOptionalTreeValueByHashCode", int.class, Class.class, int.class);
            return m.invoke(tree, key.hashCode(), tree.getClass(), 0);
        } catch (Throwable t) { return null; }
    }

    /** A string field of a Pando tree by key. */
    private static String treeStr(Object tree, String key) {
        try {
            java.lang.reflect.Method s = tree.getClass().getMethod("getOptionalStringValueByHashCode", int.class);
            Object u = s.invoke(tree, key.hashCode());
            return u instanceof String && !((String) u).isEmpty() ? (String) u : null;
        } catch (Throwable t) { return null; }
    }

    // One-time diagnostic: reveal the real JSON shape so owner/mention extraction can be fixed.
    private static void dumpStructure(String tag, JSONObject o, String json) {
        try {
            StringBuilder keys = new StringBuilder();
            for (java.util.Iterator<String> it = o.keys(); it.hasNext(); ) {
                if (keys.length() > 0) keys.append(',');
                keys.append(it.next());
            }
            Trace.step("cache.keys", tag + " top-level keys: " + keys);
            String sample = json.length() > 1200 ? json.substring(0, 1200) + "…" : json;
            Trace.step("cache.sample", tag + " " + sample);
        } catch (Throwable ignored) { }
    }


    /** Usernames (lowercase) that Instagram showed us are live, for badging search results. */
    public static Set<String> liveUsernames() {
        Application app = app();
        return app == null ? Collections.emptySet() : Archive.get(app).liveUsernames();
    }

    // In-memory snapshot of who's live, so the badge painter (hot path, every frame)
    // never touches the DB. Refreshed on a background thread at most every few seconds.
    private static volatile Set<String> liveCache = Collections.emptySet();
    private static volatile long liveCacheAt;
    private static volatile boolean liveRefreshing;

    /** O(1), UI-thread-safe check against the cached live set. Triggers a lazy background refresh. */
    public static boolean isLiveCached(String name) {
        if (name == null || name.isEmpty()) return false;
        long now = System.currentTimeMillis();
        if (now - liveCacheAt > 6000 && !liveRefreshing) refreshLiveCache(now);
        Set<String> c = liveCache;
        return !c.isEmpty() && c.contains(name.toLowerCase(Locale.US));
    }

    private static void refreshLiveCache(long now) {
        liveRefreshing = true;
        liveCacheAt = now; // stamp first so we don't spawn a stampede
        try {
            new Thread(new Runnable() {
                @Override public void run() {
                    try {
                        Set<String> src = liveUsernames(); // DB read, off the UI thread
                        java.util.HashSet<String> snap = new java.util.HashSet<>();
                        for (String u : src) if (u != null) snap.add(u.toLowerCase(Locale.US));
                        liveCache = snap;
                    } catch (Throwable ignored) {
                    } finally {
                        liveRefreshing = false;
                    }
                }
            }, "venista-live-cache").start();
        } catch (Throwable t) {
            liveRefreshing = false;
        }
    }

    /** Usernames mentioned across a user's stored stories, resolved from the JSON we kept. */
    public static List<String> mentionsOf(String username) {
        Application app = app();
        if (app == null) return Collections.emptyList();
        java.util.LinkedHashSet<String> all = new java.util.LinkedHashSet<>();
        for (String json : Archive.get(app).storiesOf(username)) all.addAll(mentionsIn(json));
        return new ArrayList<>(all);
    }

    /** Pulls mentioned usernames out of one story's JSON (tappable mention stickers / reshares). */
    public static List<String> mentionsIn(String json) {
        List<String> out = new ArrayList<>();
        if (json == null) return out;
        try { collectMentions(new JSONObject(json), out, false); } catch (Throwable ignored) { }
        return out;
    }

    // Walk the JSON; collect "username" values that sit inside a mention/tappable context.
    private static void collectMentions(Object node, List<String> out, boolean inMention) {
        if (node instanceof JSONObject) {
            JSONObject o = (JSONObject) node;
            if (inMention) {
                String u = findUsername(o);
                if (u != null && !out.contains(u)) out.add(u);
            }
            for (java.util.Iterator<String> it = o.keys(); it.hasNext(); ) {
                String k = it.next();
                String lk = k.toLowerCase(Locale.ROOT);
                boolean m = inMention || lk.contains("mention") || lk.equals("tappable_objects")
                        || lk.contains("story_app_attribution");
                collectMentions(o.opt(k), out, m);
            }
        } else if (node instanceof JSONArray) {
            JSONArray a = (JSONArray) node;
            for (int i = 0; i < a.length(); i++) collectMentions(a.opt(i), out, inMention);
        }
    }

    // ---- helpers ----

    private static String findUsername(JSONObject o) {
        if (o == null) return null;
        String direct = o.optString("username", null);
        if (direct != null && !direct.isEmpty()) return direct.toLowerCase(Locale.ROOT);
        for (String key : new String[]{"user", "owner", "reel_owner"}) {
            JSONObject u = o.optJSONObject(key);
            if (u != null) {
                String un = u.optString("username", null);
                if (un != null && !un.isEmpty()) return un.toLowerCase(Locale.ROOT);
            }
        }
        return null;
    }

    private static String str(Method g, Object tree, int keyHash) {
        try {
            Object v = g.invoke(tree, keyHash);
            return v instanceof String && !((String) v).isEmpty() ? (String) v : null;
        } catch (Throwable t) { return null; }
    }

    private static Method stringGetter(Class<?> c) {
        synchronized (STRING_GETTER) {
            if (!STRING_GETTER.containsKey(c)) {
                Method found = null;
                for (String name : new String[]{"getOptionalStringValueByHashCode", "getStringValueByHashCode"}) {
                    try { found = c.getMethod(name, int.class); break; } catch (NoSuchMethodException ignored) { }
                }
                STRING_GETTER.put(c, found);
            }
            return STRING_GETTER.get(c);
        }
    }

    /** Serialize an Instagram Pando/Tree object to JSON via its own json-returning method. */
    private static String toJson(Object tree) {
        try {
            Method m;
            synchronized (JSON_WRITER) {
                if (!JSON_WRITER.containsKey(tree.getClass())) {
                    Method found = null;
                    for (Class<?> c = tree.getClass(); c != null && found == null; c = c.getSuperclass()) {
                        for (Method x : c.getDeclaredMethods()) {
                            if (x.getReturnType() != String.class) continue;
                            if (!x.getName().toLowerCase(Locale.ROOT).contains("json")) continue;
                            boolean ok = true;
                            for (Class<?> p : x.getParameterTypes()) if (p != boolean.class) ok = false;
                            if (ok) { found = x; break; }
                        }
                    }
                    if (found != null) found.setAccessible(true);
                    JSON_WRITER.put(tree.getClass(), found);
                }
                m = JSON_WRITER.get(tree.getClass());
            }
            if (m == null) return null;
            Object[] args = new Object[m.getParameterCount()];
            for (int i = 0; i < args.length; i++) args[i] = Boolean.FALSE;
            Object out = m.invoke(tree, args);
            return out instanceof String ? (String) out : null;
        } catch (Throwable t) { return null; }
    }

    private static Application app() {
        try {
            return (Application) Class.forName("android.app.ActivityThread")
                    .getMethod("currentApplication").invoke(null);
        } catch (Throwable t) { return null; }
    }
}
