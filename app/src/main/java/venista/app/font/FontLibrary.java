package venista.app.font;

import android.content.Context;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

/**
 * A persistent, on-device library of every font/emoji file the user has downloaded through the
 * fonts &amp; emoji store ({@link venista.app.activity.ifl_a_fonts_repo}), kept independently of
 * which ONE font is currently active — {@link FontManager} only remembers a single active text
 * font and a single active emoji font, and the repo browser's own download lands in its cache
 * directory, which the OS may clear at any time. Files copied in here survive that, so switching
 * back to an earlier download needs no network and no re-download.
 */
public final class FontLibrary {
    private static final String DIR = "ifl_font_library";
    private static final String INDEX = "index.json";

    public static final class Entry {
        /** Stable per-source id (hash of the manifest url, or of the name for a local add). */
        public String id = "";
        public String name = "";
        public boolean emoji;
        /** File name inside the library directory — never the display name. */
        public String fileName = "";
        public long size;
        public long addedAt;
        /** Credit / licence line, kept for display in the library list. */
        public String by = "";

        public File file(Context c) { return new File(dir(c), fileName); }
    }

    private FontLibrary() {}

    private static File dir(Context c) {
        File d = new File(c.getApplicationContext().getFilesDir(), DIR);
        if (!d.isDirectory()) d.mkdirs();
        return d;
    }

    private static File indexFile(Context c) { return new File(dir(c), INDEX); }

    /** Every entry whose file still exists on disk (storage could have been cleared manually). */
    public static synchronized List<Entry> list(Context c) {
        List<Entry> out = new ArrayList<>();
        File idx = indexFile(c);
        if (!idx.isFile()) return out;
        try {
            JSONArray arr = new JSONArray(readAll(idx));
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) continue;
                Entry e = new Entry();
                e.id = o.optString("id", "");
                e.name = o.optString("name", "?");
                e.emoji = o.optBoolean("emoji", false);
                e.fileName = o.optString("fileName", "");
                e.size = o.optLong("size", 0);
                e.addedAt = o.optLong("addedAt", 0);
                e.by = o.optString("by", "");
                if (!e.fileName.isEmpty() && new File(dir(c), e.fileName).isFile()) out.add(e);
            }
        } catch (Throwable ignored) { }
        return out;
    }

    /** Stable id for a remote manifest item, so re-downloading it replaces rather than duplicates. */
    public static String idFor(String url, String name) {
        String key = (url == null || url.isEmpty()) ? name : url;
        return Integer.toHexString(key == null ? 0 : key.hashCode());
    }

    /** Copies src into the library (replacing any earlier entry with the same id). Never deletes src. */
    public static synchronized Entry add(Context c, String id, String name, boolean emoji, String by, File src) {
        if (src == null || !src.isFile()) return null;
        List<Entry> all = list(c);
        for (int i = all.size() - 1; i >= 0; i--) {
            if (all.get(i).id.equals(id)) {
                new File(dir(c), all.get(i).fileName).delete();
                all.remove(i);
            }
        }
        String fileName = id + (emoji ? ".emoji.lib" : ".font.lib");
        File dest = new File(dir(c), fileName);
        try (InputStream in = new FileInputStream(src); FileOutputStream out = new FileOutputStream(dest)) {
            byte[] buf = new byte[64 * 1024];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        } catch (Throwable t) {
            dest.delete();
            return null;
        }
        Entry e = new Entry();
        e.id = id;
        e.name = name == null ? "?" : name;
        e.emoji = emoji;
        e.fileName = fileName;
        e.size = dest.length();
        e.addedAt = System.currentTimeMillis();
        e.by = by == null ? "" : by;
        all.add(e);
        save(c, all);
        return e;
    }

    /** Removes an entry and its file from the library. */
    public static synchronized void remove(Context c, Entry e) {
        List<Entry> all = list(c);
        for (int i = all.size() - 1; i >= 0; i--) {
            if (all.get(i).id.equals(e.id)) {
                new File(dir(c), all.get(i).fileName).delete();
                all.remove(i);
            }
        }
        save(c, all);
    }

    private static void save(Context c, List<Entry> all) {
        try {
            JSONArray arr = new JSONArray();
            for (Entry e : all) {
                JSONObject o = new JSONObject();
                o.put("id", e.id);
                o.put("name", e.name);
                o.put("emoji", e.emoji);
                o.put("fileName", e.fileName);
                o.put("size", e.size);
                o.put("addedAt", e.addedAt);
                o.put("by", e.by);
                arr.put(o);
            }
            try (FileOutputStream out = new FileOutputStream(indexFile(c))) {
                out.write(arr.toString().getBytes("UTF-8"));
            }
        } catch (Throwable ignored) { }
    }

    private static String readAll(File f) throws Exception {
        try (InputStream in = new FileInputStream(f)) {
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) bo.write(buf, 0, n);
            return bo.toString("UTF-8");
        }
    }
}
