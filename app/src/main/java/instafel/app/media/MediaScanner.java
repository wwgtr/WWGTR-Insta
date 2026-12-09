package instafel.app.media;

import android.content.Context;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

/**
 * Finds media files Instagram has stored on this device (video cache, image cache, voice messages,
 * music tracks...) by looking at the first bytes of each file rather than at its name, because
 * Instagram stores most of them without a useful extension.
 */
public final class MediaScanner {

    public enum Kind { VIDEO, IMAGE, AUDIO }

    public static final class Item {
        public final File file;
        public final long size;
        public final long modified;
        public final Kind kind;
        public final String mime;
        public final String ext;

        Item(File file, Kind kind, String mime, String ext) {
            this.file = file;
            this.size = file.length();
            this.modified = file.lastModified();
            this.kind = kind;
            this.mime = mime;
            this.ext = ext;
        }
    }

    private static final int MIN_SIZE_BYTES = 4 * 1024;
    private static final int MAX_DEPTH = 9;
    private static final int MAX_FILES_VISITED = 80000;
    private static final String[] SKIP_DIRS = {"lib", "code_cache", "shared_prefs", "databases", "ifl_voice"};

    private MediaScanner() {}

    /** Newest first. Runs on the calling thread, so call it from a background thread. */
    public static List<Item> scan(Context context, long maxAgeMs, int limit) {
        long cutoff = maxAgeMs > 0 ? System.currentTimeMillis() - maxAgeMs : 0;
        List<File> roots = new ArrayList<>();
        addRoot(roots, new File(context.getApplicationInfo().dataDir));
        addRoot(roots, context.getExternalCacheDir());
        addRoot(roots, context.getExternalFilesDir(null));

        List<Item> found = new ArrayList<>();
        int visited = 0;
        ArrayDeque<Object[]> stack = new ArrayDeque<>();
        for (File r : roots) stack.push(new Object[]{r, 0});

        while (!stack.isEmpty() && visited < MAX_FILES_VISITED) {
            Object[] entry = stack.pop();
            File dir = (File) entry[0];
            int depth = (Integer) entry[1];
            File[] children = dir.listFiles();
            if (children == null) continue;
            for (File f : children) {
                if (++visited >= MAX_FILES_VISITED) break;
                if (f.isDirectory()) {
                    if (depth < MAX_DEPTH && !isSkipped(f.getName())) stack.push(new Object[]{f, depth + 1});
                } else if (f.length() >= MIN_SIZE_BYTES && f.lastModified() >= cutoff) {
                    Item item = sniff(f);
                    if (item != null) found.add(item);
                }
            }
        }

        Collections.sort(found, new Comparator<Item>() {
            @Override
            public int compare(Item a, Item b) {
                return Long.compare(b.modified, a.modified);
            }
        });
        return found.size() > limit ? new ArrayList<>(found.subList(0, limit)) : found;
    }

    private static void addRoot(List<File> roots, File f) {
        if (f == null || !f.isDirectory()) return;
        for (File r : roots) {
            if (f.getAbsolutePath().startsWith(r.getAbsolutePath())) return; // already covered
        }
        roots.add(f);
    }

    private static boolean isSkipped(String name) {
        String n = name.toLowerCase(Locale.ROOT);
        for (String s : SKIP_DIRS) if (n.equals(s)) return true;
        return false;
    }

    /** @return null when the file is not a media container we can save. */
    static Item sniff(File f) {
        byte[] b = new byte[16];
        int n;
        try (FileInputStream in = new FileInputStream(f)) {
            n = in.read(b);
        } catch (IOException e) {
            return null;
        }
        if (n < 12) return null;

        if (b[4] == 'f' && b[5] == 't' && b[6] == 'y' && b[7] == 'p') {
            return new Item(f, Kind.VIDEO, "video/mp4", "mp4"); // may turn out to be audio-only, see MediaSaver
        }
        if ((b[0] & 0xFF) == 0xFF && (b[1] & 0xD8) == 0xD8 && (b[2] & 0xFF) == 0xFF) {
            return new Item(f, Kind.IMAGE, "image/jpeg", "jpg");
        }
        if ((b[0] & 0xFF) == 0x89 && b[1] == 'P' && b[2] == 'N' && b[3] == 'G') {
            return new Item(f, Kind.IMAGE, "image/png", "png");
        }
        if (b[0] == 'R' && b[1] == 'I' && b[2] == 'F' && b[3] == 'F') {
            if (b[8] == 'W' && b[9] == 'E' && b[10] == 'B' && b[11] == 'P') {
                return new Item(f, Kind.IMAGE, "image/webp", "webp");
            }
            if (b[8] == 'W' && b[9] == 'A' && b[10] == 'V' && b[11] == 'E') {
                return new Item(f, Kind.AUDIO, "audio/wav", "wav");
            }
            return null;
        }
        if (b[0] == 'G' && b[1] == 'I' && b[2] == 'F' && b[3] == '8') {
            return new Item(f, Kind.IMAGE, "image/gif", "gif");
        }
        if (b[0] == 'O' && b[1] == 'g' && b[2] == 'g' && b[3] == 'S') {
            return new Item(f, Kind.AUDIO, "audio/ogg", "ogg");
        }
        if ((b[0] & 0xFF) == 0x1A && (b[1] & 0xFF) == 0x45 && (b[2] & 0xFF) == 0xDF && (b[3] & 0xFF) == 0xA3) {
            return new Item(f, Kind.VIDEO, "video/webm", "webm");
        }
        if ((b[0] & 0xFF) == 0xFF && (b[1] & 0xF6) == 0xF0) {
            return new Item(f, Kind.AUDIO, "audio/aac", "aac");
        }
        if (b[0] == 'I' && b[1] == 'D' && b[2] == '3') {
            return new Item(f, Kind.AUDIO, "audio/mpeg", "mp3");
        }
        if ((b[0] & 0xFF) == 0xFF && (b[1] & 0xE0) == 0xE0) {
            return new Item(f, Kind.AUDIO, "audio/mpeg", "mp3");
        }
        return null;
    }
}
