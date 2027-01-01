package venista.app.asr;

import android.content.Context;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.zip.GZIPInputStream;

/** The recognizer and VAD model files: downloaded once from the tinyasr repository, unpacked, kept. */
final class AsrModels {
    /** tinyasr commit the model files are taken from. */
    private static final String BASE = "https://raw.githubusercontent.com/dkaraush/tinyasr/c2e03f26442ab2e4b9e14c3919a85eede2f86d84/models/";

    interface Progress { void percent(int p); }

    private AsrModels() {}

    /** Model file for a dictation language. */
    static String modelFor(String lang) {
        return "en".equals(lang) ? "en-es-it-pt" : "ar";
    }

    static File dir(Context c) {
        File d = new File(c.getFilesDir(), "venista_asr");
        d.mkdirs();
        return d;
    }

    static File asr(Context c, String model) { return new File(dir(c), model + ".tzf"); }
    static File vad(Context c) { return new File(dir(c), "silero_vad.onnx"); }

    static boolean ready(Context c, String model) {
        return asr(c, model).length() > 1_000_000L && vad(c).length() > 100_000L;
    }

    /** Downloads whatever is missing. Throws on failure; a half-finished file is never kept. */
    static void ensure(Context c, String model, Progress p) throws Exception {
        if (!vad(c).isFile() || vad(c).length() < 100_000L) fetch(BASE + "silero_vad.onnx.gz", vad(c), null);
        if (!asr(c, model).isFile() || asr(c, model).length() < 1_000_000L) fetch(BASE + model + ".tzf.gz", asr(c, model), p);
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
