package venista.app.asr;

import android.content.Context;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;

/**
 * tinyasr (dkaraush/tinyasr, Apache-2.0) through a small JNI glue library. The library ships as an
 * asset and is copied out and loaded at run time, so it does not depend on how the host APK
 * stores or aligns its native libraries.
 */
final class Native {
    private static boolean tried, ok;

    private Native() {}

    static synchronized boolean init(Context c) {
        if (tried) return ok;
        tried = true;
        try {
            File dir = new File(c.getFilesDir(), "venista_asr");
            dir.mkdirs();
            File so = new File(dir, "libvenistaasr.so");
            // copied afresh once per process: cheap next to the model, and an updated app never
            // keeps a stale copy
            File tmp = new File(dir, "libvenistaasr.tmp");
            try (InputStream in = c.getAssets().open("venista/asr.so"); OutputStream out = new FileOutputStream(tmp)) {
                byte[] b = new byte[64 * 1024];
                int n;
                while ((n = in.read(b)) > 0) out.write(b, 0, n);
            }
            so.delete();
            if (!tmp.renameTo(so)) return false;
            so.setReadOnly();
            System.load(so.getAbsolutePath());
            ok = true;
        } catch (Throwable t) {
            venista.app.diag.Diag.note("asr.native", android.util.Log.getStackTraceString(t));
            ok = false;
        }
        return ok;
    }

    static native String error();
    static native long load(String asrPath, String vadPath);
    static native void tune(long models);
    static native String lang(long models, int i);
    static native void free(long models);
    static native long sessionNew(long models, String lang, int beam);
    static native byte[] push(long session, float[] pcm, int n);
    static native byte[] finish(long session);
    static native void sessionFree(long session);
}
