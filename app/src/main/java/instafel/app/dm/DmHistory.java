package instafel.app.dm;

import android.app.Application;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.os.Handler;
import android.os.HandlerThread;

import instafel.app.diag.Diag;
import instafel.app.features.Features;

import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Keeps a private copy of the chat messages that Instagram has stored on this phone, so messages
 * that the other person later deletes or edits can still be read here.
 *
 * It only reads Instagram's own local chat database (direct.db) from inside the app, compares it
 * with its own copy every few seconds, and never sends anything anywhere. A message counts as
 * deleted when it disappears from a conversation while newer-or-equal messages of that same
 * conversation are still stored (so messages that are simply trimmed from the cache are not
 * reported). Edits are recorded as the text before and after.
 */
public final class DmHistory {
    public static final int OK = 0, EDITED = 1, DELETED = 2;
    private static final long INTERVAL_MS = 10_000;
    private static final int MAX_ROWS = 60_000;

    private static volatile Application app;
    private static HandlerThread thread;
    private static Handler handler;
    private static Store store;

    private DmHistory() {}

    public static synchronized void start(Application application) {
        if (thread != null) return;
        app = application;
        thread = new HandlerThread("IflDmHistory");
        thread.start();
        handler = new Handler(thread.getLooper());
        handler.postDelayed(new Runnable() {
            @Override public void run() {
                try { if (Features.get(app, Features.DM_SAVE)) scan(app); }
                catch (Throwable t) { Diag.note("dm.history", "scan failed: " + t); }
                handler.postDelayed(this, INTERVAL_MS);
            }
        }, 6_000);
    }

    // ---- scanning ---------------------------------------------------------------------------------

    private static synchronized void scan(Context context) {
        File src = context.getDatabasePath("direct.db");
        if (!src.isFile()) { Diag.note("dm.history", "direct.db not found"); return; }
        if (store == null) store = new Store(context);
        SQLiteDatabase igdb = null;
        try {
            igdb = SQLiteDatabase.openDatabase(src.getAbsolutePath(), null,
                    SQLiteDatabase.OPEN_READONLY | SQLiteDatabase.NO_LOCALIZED_COLLATORS);

            // what Instagram holds right now
            Map<String, Row> now = new HashMap<>();
            Map<String, Long> oldestPerThread = new HashMap<>();
            Cursor c = igdb.rawQuery("SELECT server_item_id, client_item_id, thread_id, timestamp, message_type, text, message FROM messages", null);
            try {
                while (c.moveToNext()) {
                    String id = c.getString(0);
                    if (id == null || id.isEmpty()) id = c.getString(1);
                    if (id == null || id.isEmpty()) continue;
                    Row r = new Row();
                    r.id = id;
                    r.thread = c.getString(2);
                    r.ts = c.getLong(3);
                    r.type = c.getString(4);
                    r.text = c.getString(5);
                    if (c.getType(6) == Cursor.FIELD_TYPE_STRING) r.sender = senderOf(c.getString(6));
                    now.put(id, r);
                    Long old = oldestPerThread.get(r.thread);
                    if (old == null || r.ts < old) oldestPerThread.put(r.thread, r.ts);
                }
            } finally {
                c.close();
            }

            SQLiteDatabase db = store.getWritableDatabase();
            Map<String, Row> mine = new HashMap<>();
            Cursor h = db.rawQuery("SELECT id, thread, ts, type, text, status FROM msg WHERE status != 2", null);
            try {
                while (h.moveToNext()) {
                    Row r = new Row();
                    r.id = h.getString(0); r.thread = h.getString(1); r.ts = h.getLong(2);
                    r.type = h.getString(3); r.text = h.getString(4); r.status = h.getInt(5);
                    mine.put(r.id, r);
                }
            } finally {
                h.close();
            }

            int added = 0, edited = 0, deleted = 0;
            long t = System.currentTimeMillis();
            db.beginTransaction();
            try {
                for (Row r : now.values()) {
                    Row old = mine.get(r.id);
                    if (old == null) {
                        ContentValues v = new ContentValues();
                        v.put("id", r.id); v.put("thread", r.thread); v.put("ts", r.ts); v.put("type", r.type);
                        v.put("text", r.text); v.put("sender", r.sender); v.put("first_seen", t); v.put("status", OK);
                        db.insertWithOnConflict("msg", null, v, SQLiteDatabase.CONFLICT_IGNORE);
                        added++;
                    } else if (r.text != null && old.text != null && !r.text.equals(old.text)) {
                        ContentValues e = new ContentValues();
                        e.put("id", r.id); e.put("old_text", old.text); e.put("new_text", r.text); e.put("at", t);
                        db.insert("edit", null, e);
                        ContentValues v = new ContentValues();
                        v.put("text", r.text); v.put("status", EDITED);
                        db.update("msg", v, "id=?", new String[]{r.id});
                        edited++;
                    }
                }
                for (Row old : mine.values()) {
                    if (now.containsKey(old.id)) continue;
                    Long oldest = oldestPerThread.get(old.thread);
                    // Only a message that sits inside the part of the conversation that is still
                    // stored can have been deleted; older ones were just trimmed away.
                    if (oldest != null && old.ts >= oldest) {
                        ContentValues v = new ContentValues();
                        v.put("status", DELETED); v.put("deleted_at", t);
                        db.update("msg", v, "id=?", new String[]{old.id});
                        deleted++;
                    }
                }
                db.setTransactionSuccessful();
            } finally {
                db.endTransaction();
            }
            prune(db);
            Diag.note("dm.history", "scan ok: stored=" + now.size() + " new=" + added + " edited=" + edited + " deleted=" + deleted);
            if (deleted > 0) Diag.hit("dm.deleted_found");
        } catch (Throwable t) {
            Diag.note("dm.history", "scan failed: " + t.getClass().getSimpleName() + " " + t.getMessage());
        } finally {
            if (igdb != null) try { igdb.close(); } catch (Throwable ignored) { }
        }
    }

    private static void prune(SQLiteDatabase db) {
        Cursor c = db.rawQuery("SELECT COUNT(*) FROM msg", null);
        long n = 0;
        try { if (c.moveToFirst()) n = c.getLong(0); } finally { c.close(); }
        if (n > MAX_ROWS) {
            db.execSQL("DELETE FROM msg WHERE status=0 AND id IN (SELECT id FROM msg WHERE status=0 ORDER BY ts ASC LIMIT " + (n - MAX_ROWS) + ")");
        }
    }

    private static String senderOf(String json) {
        try {
            if (json == null || json.length() < 2 || json.charAt(0) != '{') return null;
            JSONObject o = new JSONObject(json);
            if (o.has("user_id")) return String.valueOf(o.get("user_id"));
        } catch (Throwable ignored) { }
        return null;
    }

    // ---- reading for the screen -------------------------------------------------------------------

    public static final class Entry {
        public String id, thread, type, text, sender, oldText;
        public long ts, at;
        public int status;
    }

    /** @param filter 0 = deleted and edited, 1 = deleted only, 2 = edited only */
    public static synchronized List<Entry> load(Context context, int filter) {
        List<Entry> out = new ArrayList<>();
        try {
            if (store == null) store = new Store(context.getApplicationContext());
            SQLiteDatabase db = store.getReadableDatabase();
            String where = filter == 1 ? "status=2" : filter == 2 ? "status=1" : "status IN (1,2)";
            Cursor c = db.rawQuery("SELECT id, thread, ts, type, text, sender, status, COALESCE(deleted_at, first_seen) FROM msg WHERE " + where
                    + " ORDER BY COALESCE(deleted_at, first_seen) DESC LIMIT 500", null);
            try {
                while (c.moveToNext()) {
                    Entry e = new Entry();
                    e.id = c.getString(0); e.thread = c.getString(1); e.ts = c.getLong(2); e.type = c.getString(3);
                    e.text = c.getString(4); e.sender = c.getString(5); e.status = c.getInt(6); e.at = c.getLong(7);
                    if (e.status == EDITED) {
                        Cursor ed = db.rawQuery("SELECT old_text, at FROM edit WHERE id=? ORDER BY at ASC LIMIT 1", new String[]{e.id});
                        try { if (ed.moveToFirst()) { e.oldText = ed.getString(0); e.at = ed.getLong(1); } } finally { ed.close(); }
                    }
                    out.add(e);
                }
            } finally {
                c.close();
            }
        } catch (Throwable t) {
            Diag.note("dm.history", "load failed: " + t);
        }
        return out;
    }

    /** Every stored message of one conversation, oldest first. */
    public static synchronized List<Entry> loadThread(Context context, String thread) {
        List<Entry> out = new ArrayList<>();
        try {
            if (store == null) store = new Store(context.getApplicationContext());
            SQLiteDatabase db = store.getReadableDatabase();
            Cursor c = db.rawQuery("SELECT id, thread, ts, type, text, sender, status, COALESCE(deleted_at, first_seen) FROM msg WHERE thread=? ORDER BY ts ASC LIMIT 3000",
                    new String[]{thread});
            try {
                while (c.moveToNext()) {
                    Entry e = new Entry();
                    e.id = c.getString(0); e.thread = c.getString(1); e.ts = c.getLong(2); e.type = c.getString(3);
                    e.text = c.getString(4); e.sender = c.getString(5); e.status = c.getInt(6); e.at = c.getLong(7);
                    out.add(e);
                }
            } finally {
                c.close();
            }
        } catch (Throwable t) {
            Diag.note("dm.history", "thread load failed: " + t);
        }
        return out;
    }

    /** All earlier versions of one message, oldest first, each as {text before, time}. */
    public static synchronized List<String[]> edits(Context context, String messageId) {
        List<String[]> out = new ArrayList<>();
        try {
            if (store == null) store = new Store(context.getApplicationContext());
            SQLiteDatabase db = store.getReadableDatabase();
            Cursor c = db.rawQuery("SELECT old_text, new_text, at FROM edit WHERE id=? ORDER BY at ASC", new String[]{messageId});
            try {
                while (c.moveToNext()) out.add(new String[]{c.getString(0), c.getString(1), String.valueOf(c.getLong(2))});
            } finally {
                c.close();
            }
        } catch (Throwable t) {
            Diag.note("dm.history", "edits load failed: " + t);
        }
        return out;
    }

    public static synchronized void clear(Context context) {
        try {
            if (store == null) store = new Store(context.getApplicationContext());
            SQLiteDatabase db = store.getWritableDatabase();
            db.execSQL("DELETE FROM msg");
            db.execSQL("DELETE FROM edit");
        } catch (Throwable ignored) { }
    }

    // ---- storage ----------------------------------------------------------------------------------

    private static final class Row {
        String id, thread, type, text, sender;
        long ts;
        int status;
    }

    private static final class Store extends SQLiteOpenHelper {
        Store(Context c) { super(c.getApplicationContext(), "ifl_dm_history.db", null, 1); }

        @Override public void onCreate(SQLiteDatabase db) {
            db.execSQL("CREATE TABLE msg (id TEXT PRIMARY KEY, thread TEXT, ts INTEGER, type TEXT, text TEXT, sender TEXT,"
                    + " first_seen INTEGER, status INTEGER DEFAULT 0, deleted_at INTEGER)");
            db.execSQL("CREATE TABLE edit (id TEXT, old_text TEXT, new_text TEXT, at INTEGER)");
            db.execSQL("CREATE INDEX msg_status ON msg(status)");
        }

        @Override public void onUpgrade(SQLiteDatabase db, int o, int n) { }
    }
}
