package venista.app.asr;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.zip.GZIPInputStream;

/**
 * The recognizer and VAD model files: downloaded from the tinyasr repository (on demand, from the
 * settings screen or the first time dictation is used), unpacked, kept. One download at a time,
 * with a percentage anybody can watch and a way to cancel.
 */
public final class AsrModels {
    /** tinyasr commit the model files are taken from. */
    private static final String BASE = "https://raw.githubusercontent.com/dkaraush/tinyasr/c2e03f26442ab2e4b9e14c3919a85eede2f86d84/models/";
    private static final long MODEL_MIN = 1_000_000L, VAD_MIN = 100_000L;

    public interface Progress { void percent(int p); }

    /** Told (on the main thread) whenever the download moves, finishes or fails. */
    public interface Listener { void changed(); }

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile boolean running, cancel;
    private static volatile int percent;
    private static volatile String model = "", error = "";
    private static volatile Listener listener;

    private AsrModels() {}

    /** Model file for a dictation language code. */
    public static String modelFor(String lang) {
        return AsrLangs.find("ar".equals(base(lang)) ? "ar" : lang).model;
    }

    private static String base(String code) {
        int i = code == null ? -1 : code.indexOf('-');
        return i < 0 ? String.valueOf(code) : code.substring(0, i);
    }

    static File dir(Context c) {
        File d = new File(c.getFilesDir(), "venista_asr");
        d.mkdirs();
        return d;
    }

    static File asr(Context c, String model) { return new File(dir(c), model + ".tzf"); }
    static File vad(Context c) { return new File(dir(c), "silero_vad.onnx"); }

    public static boolean ready(Context c, String model) {
        return asr(c, model).length() > MODEL_MIN && vad(c).length() > VAD_MIN;
    }

    /** Size on the phone of one model (0 when it is not there). */
    public static long sizeOnDisk(Context c, String model) { return asr(c, model).length(); }

    /** Removes one model (the shared VAD stays while any other model remains). */
    public static void delete(Context c, String model) {
        asr(c, model).delete();
        boolean any = false;
        File[] all = dir(c).listFiles();
        if (all != null) for (File f : all) if (f.getName().endsWith(".tzf")) any = true;
        if (!any) vad(c).delete();
    }

    // ---- the running download ---------------------------------------------------------------

    public static boolean downloading() { return running; }
    public static int percent() { return percent; }
    public static String downloadingModel() { return model; }
    public static String lastError() { return error; }
    public static void setListener(Listener l) { listener = l; }
    public static void cancel() { cancel = true; }

    private static void fire() {
        final Listener l = listener;
        if (l != null) MAIN.post(l::changed);
    }

    /** Starts downloading in the background; a second call for the same model does nothing. */
    public static synchronized void start(Context c, String m) {
        if (running) return;
        running = true;
        cancel = false;
        percent = 0;
        model = m;
        error = "";
        final Context app = c.getApplicationContext();
        fire();
        Thread t = new Thread(() -> {
            try {
                ensure(app, m, p -> { percent = p; fire(); });
                percent = 100;
            } catch (Throwable e) {
                error = cancel ? "" : String.valueOf(e.getMessage());
                venista.app.diag.Diag.note("asr.download", String.valueOf(e));
            } finally {
                running = false;
                fire();
            }
        }, "venista-asr-download");
        t.start();
    }

    /** Downloads whatever is missing, blocking. Throws on failure; a half-finished file is never kept. */
    static void ensure(Context c, String m, Progress p) throws Exception {
        boolean needVad = !vad(c).isFile() || vad(c).length() < VAD_MIN;
        if (needVad) fetch(BASE + "silero_vad.onnx.gz", vad(c), v -> { if (p != null) p.percent(v / 20); });
        if (!asr(c, m).isFile() || asr(c, m).length() < MODEL_MIN)
            fetch(BASE + m + ".tzf.gz", asr(c, m), v -> { if (p != null) p.percent(5 + v * 95 / 100); });
    }

    private static void fetch(String url, File target, Progress p) throws Exception {
        File tmp = new File(target.getPath() + ".part");
        HttpURLConnection con = (HttpURLConnection) new URL(url).openConnection();
        con.setConnectTimeout(20000);
        con.setReadTimeout(30000);
        try {
            if (con.getResponseCode() != 200) throw new java.io.IOException("HTTP " + con.getResponseCode());
            final long total = con.getContentLengthLong();
            final long[] read = {0};
            final int[] last = {-1};
            InputStream raw = new java.io.FilterInputStream(con.getInputStream()) {
                @Override public int read(byte[] b, int off, int len) throws java.io.IOException {
                    if (cancel) throw new java.io.IOException("cancelled");
                    int n = super.read(b, off, len);
                    if (n > 0) {
                        read[0] += n;
                        if (p != null && total > 0) {
                            int pc = (int) (read[0] * 100 / total);
                            if (pc != last[0]) { last[0] = pc; p.percent(pc); }
                        }
                    }
                    return n;
                }
            };
            try (InputStream in = new GZIPInputStream(raw, 64 * 1024); OutputStream out = new FileOutputStream(tmp)) {
                byte[] b = new byte[64 * 1024];
                int n;
                while ((n = in.read(b)) > 0) out.write(b, 0, n);
            }
            target.delete();
            if (!tmp.renameTo(target)) throw new java.io.IOException("rename failed");
        } finally {
            con.disconnect();
            tmp.delete();
        }
    }
}
