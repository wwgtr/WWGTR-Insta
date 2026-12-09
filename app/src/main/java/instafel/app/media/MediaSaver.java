package instafel.app.media;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.media.MediaMetadataRetriever;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/** Copies a scanned file into the public gallery / music / downloads collections. */
public final class MediaSaver {

    private static final String FOLDER = "Instafel";

    private MediaSaver() {}

    /** @return a human readable location of the saved copy. */
    public static String save(Context context, MediaScanner.Item item) throws IOException {
        MediaScanner.Kind kind = item.kind;
        String mime = item.mime;
        String ext = item.ext;

        // Voice messages, music tracks and "audio of a video" are mp4 containers with no video track.
        if (kind == MediaScanner.Kind.VIDEO && "mp4".equals(ext) && !hasVideoTrack(item.file)) {
            kind = MediaScanner.Kind.AUDIO;
            mime = "audio/mp4";
            ext = "m4a";
        }

        String name = "instafel_" + new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()) + "." + ext;

        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            return saveLegacy(context, item.file, kind, name);
        }

        Uri collection;
        String relativePath;
        switch (kind) {
            case IMAGE:
                collection = MediaStore.Images.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY);
                relativePath = Environment.DIRECTORY_PICTURES + "/" + FOLDER;
                break;
            case AUDIO:
                collection = MediaStore.Audio.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY);
                relativePath = Environment.DIRECTORY_MUSIC + "/" + FOLDER;
                break;
            default:
                collection = MediaStore.Video.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY);
                relativePath = Environment.DIRECTORY_MOVIES + "/" + FOLDER;
        }

        ContentResolver resolver = context.getContentResolver();
        ContentValues values = new ContentValues();
        values.put(MediaStore.MediaColumns.DISPLAY_NAME, name);
        values.put(MediaStore.MediaColumns.MIME_TYPE, mime);
        values.put(MediaStore.MediaColumns.RELATIVE_PATH, relativePath);
        values.put(MediaStore.MediaColumns.IS_PENDING, 1);

        Uri uri = resolver.insert(collection, values);
        if (uri == null) throw new IOException("MediaStore refused the new file");
        try (InputStream in = new FileInputStream(item.file);
             OutputStream out = resolver.openOutputStream(uri)) {
            if (out == null) throw new IOException("Cannot open the destination");
            copy(in, out);
        } catch (IOException | RuntimeException e) {
            resolver.delete(uri, null, null);
            throw e;
        }
        values.clear();
        values.put(MediaStore.MediaColumns.IS_PENDING, 0);
        resolver.update(uri, values, null, null);
        return relativePath + "/" + name;
    }

    /** Android 9 cannot write to MediaStore without the storage permission; keep the copy app-private. */
    private static String saveLegacy(Context context, File src, MediaScanner.Kind kind, String name) throws IOException {
        File dir = context.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
        if (dir == null) throw new IOException("No external storage");
        File dest = new File(dir, name);
        try (InputStream in = new FileInputStream(src); java.io.FileOutputStream out = new java.io.FileOutputStream(dest)) {
            copy(in, out);
        }
        return dest.getAbsolutePath();
    }

    private static boolean hasVideoTrack(File f) {
        MediaMetadataRetriever r = new MediaMetadataRetriever();
        try {
            r.setDataSource(f.getAbsolutePath());
            return "yes".equals(r.extractMetadata(MediaMetadataRetriever.METADATA_KEY_HAS_VIDEO));
        } catch (Throwable t) {
            return true; // unknown: keep it as video rather than guess
        } finally {
            try { r.release(); } catch (Throwable ignored) { }
        }
    }

    private static void copy(InputStream in, OutputStream out) throws IOException {
        byte[] buf = new byte[64 * 1024];
        int n;
        while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        out.flush();
    }
}
