package venista.app.asr;

import android.Manifest;
import android.app.Activity;
import android.content.Context;
import android.content.pm.PackageManager;
import android.media.AudioFormat;
import android.media.AudioRecord;
import android.media.MediaRecorder;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.widget.EditText;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import venista.app.diag.Diag;

/**
 * Speech to text into whatever text field the user is in: the microphone is read at 16 kHz, tinyasr
 * turns it into words, and they are typed into the field as they come (the open sentence is
 * rewritten until it is final). Everything runs on one worker thread; the UI is only touched
 * through the main handler.
 */
public final class AsrEngine {
    public static final int IDLE = 0, LOADING = 1, LISTENING = 2;

    public interface Ui { void state(int state); }

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService WORKER = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "venista-asr");
        t.setPriority(Thread.MAX_PRIORITY - 1);
        return t;
    });
    private static final int REQ_MIC = 7741;
    private static final long MAX_MS = 180_000L;
    private static final long UNLOAD_MS = 45_000L;

    private static volatile boolean running, stopReq;
    private static long models;
    private static String modelKey = "";
    private static final Runnable UNLOAD = () -> WORKER.execute(AsrEngine::unload);

    private AsrEngine() {}

    public static boolean active() { return running; }

    /** Tap on the microphone button: starts dictating into {@code field}, or stops. */
    public static void toggle(Activity a, EditText field, Ui ui) {
        if (running) {
            stopReq = true;
            return;
        }
        if (a.checkSelfPermission(Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
            toast(a, "اسمح للمايك وبعدها اضغط زر المايك مرة ثانية");
            a.requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, REQ_MIC);
            return;
        }
        running = true;
        stopReq = false;
        MAIN.removeCallbacks(UNLOAD);
        post(ui, LOADING);
        final Context app = a.getApplicationContext();
        WORKER.execute(() -> run(a, app, field, ui));
    }

    private static void run(Activity a, Context app, EditText field, Ui ui) {
        long session = 0;
        AudioRecord rec = null;
        try {
            if (!Native.init(app)) {
                toast(app, "محرك التعرف على الصوت غير موجود بهالنسخة");
                return;
            }
            String lang = Asr.lang(app);
            String key = AsrModels.modelFor(lang);
            if (!AsrModels.ready(app, key)) {
                toast(app, "أول مرة: أنزّل نموذج الصوت (~30 ميغا)، انتظر شوية…");
                final int[] shown = {0};
                AsrModels.ensure(app, key, p -> {
                    if (p >= shown[0] + 25 && p < 100) {
                        shown[0] = p;
                        toast(app, "تنزيل نموذج الصوت " + p + "%");
                    }
                });
            }
            if (models == 0 || !key.equals(modelKey)) {
                unload();
                models = Native.load(AsrModels.asr(app, key).getAbsolutePath(), AsrModels.vad(app).getAbsolutePath());
                if (models == 0) {
                    String why = Native.error();
                    Diag.note("asr.load", why);
                    // a damaged download must not stay: the next tap fetches it again
                    AsrModels.asr(app, key).delete();
                    toast(app, "تعذّر تحميل نموذج الصوت، حاول مرة ثانية");
                    return;
                }
                modelKey = key;
                Native.tune(models);
            }
            session = Native.sessionNew(models, lang);
            if (session == 0) {
                String first = Native.lang(models, 0);
                if (first != null) session = Native.sessionNew(models, first);
            }
            if (session == 0) {
                Diag.note("asr.session", Native.error());
                toast(app, "تعذّر بدء التعرف على الصوت");
                return;
            }
            int min = AudioRecord.getMinBufferSize(16000, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_FLOAT);
            rec = new AudioRecord(MediaRecorder.AudioSource.VOICE_RECOGNITION, 16000, AudioFormat.CHANNEL_IN_MONO,
                    AudioFormat.ENCODING_PCM_FLOAT, Math.max(min, 16000 * 4 * 2));
            if (rec.getState() != AudioRecord.STATE_INITIALIZED) {
                toast(app, "المايك مشغول أو ما اشتغل");
                return;
            }
            final Region region = new Region(field);
            MAIN.post(region::begin);
            rec.startRecording();
            post(ui, LISTENING);
            float[] buf = new float[1600];
            long t0 = System.currentTimeMillis();
            while (!stopReq && field.isAttachedToWindow() && System.currentTimeMillis() - t0 < MAX_MS) {
                int n = rec.read(buf, 0, buf.length, AudioRecord.READ_BLOCKING);
                if (n <= 0) break;
                handle(region, Native.push(session, buf, n));
            }
            rec.stop();
            handle(region, Native.finish(session));
        } catch (Throwable t) {
            Diag.note("asr.run", android.util.Log.getStackTraceString(t));
            toast(app, "صار خطأ بالتعرف على الصوت");
        } finally {
            try { if (rec != null) rec.release(); } catch (Throwable ignored) { }
            if (session != 0) Native.sessionFree(session);
            running = false;
            stopReq = false;
            post(ui, IDLE);
            MAIN.postDelayed(UNLOAD, UNLOAD_MS);
        }
    }

    private static void unload() {
        if (running) return;
        if (models != 0) {
            Native.free(models);
            models = 0;
            modelKey = "";
        }
    }

    private static void handle(Region r, byte[] json) {
        if (json == null || json.length == 0) return;
        try {
            JSONArray events = new JSONArray(new String(json, StandardCharsets.UTF_8));
            for (int i = 0; i < events.length(); i++) {
                JSONObject e = events.getJSONObject(i);
                String type = e.optString("type");
                if ("commit".equals(type)) {
                    r.committed.addAll(words(e.optJSONArray("words")));
                    r.partial = "";
                } else if ("replace".equals(type)) {
                    r.committed.clear();
                    r.committed.addAll(words(e.optJSONArray("words")));
                    r.partial = "";
                } else if ("partial".equals(type)) {
                    List<String> w = words(e.optJSONArray("open"));
                    w.addAll(words(e.optJSONArray("tail")));
                    r.partial = join(w);
                } else {
                    continue;
                }
                final String text = join(r.committed), part = r.partial;
                MAIN.post(() -> r.set(text, part));
            }
        } catch (Throwable t) {
            Diag.note("asr.events", String.valueOf(t));
        }
    }

    private static List<String> words(JSONArray a) {
        List<String> out = new ArrayList<>();
        if (a == null) return out;
        for (int i = 0; i < a.length(); i++) {
            JSONObject w = a.optJSONObject(i);
            if (w != null) {
                String t = w.optString("text");
                if (!t.isEmpty()) out.add(t);
            }
        }
        return out;
    }

    private static String join(List<String> w) {
        StringBuilder sb = new StringBuilder();
        for (String s : w) {
            if (sb.length() > 0) sb.append(' ');
            sb.append(s);
        }
        return sb.toString();
    }

    private static void post(Ui ui, int state) {
        MAIN.post(() -> { try { ui.state(state); } catch (Throwable ignored) { } });
    }

    private static void toast(Context c, String text) {
        MAIN.post(() -> Toast.makeText(c, text, Toast.LENGTH_SHORT).show());
    }

    /** The stretch of the text field the dictation owns: rewritten as the recognizer revises it. */
    private static final class Region {
        final EditText field;
        final List<String> committed = new ArrayList<>();
        volatile String partial = "";
        int start, len;
        String lead = "";

        Region(EditText f) { field = f; }

        void begin() {
            Editable e = field.getText();
            if (e == null) return;
            int sel = Math.max(0, field.getSelectionEnd());
            start = Math.min(sel, e.length());
            len = 0;
            lead = start > 0 && !Character.isWhitespace(e.charAt(start - 1)) ? " " : "";
        }

        void set(String done, String open) {
            Editable e = field.getText();
            if (e == null) return;
            String text = done;
            if (!open.isEmpty()) text = text.isEmpty() ? open : text + " " + open;
            if (!text.isEmpty()) text = lead + text;
            int st = Math.min(start, e.length());
            int en = Math.min(st + len, e.length());
            int before = e.length();
            e.replace(st, en, text);
            len = Math.max(0, e.length() - (before - (en - st)));
            try { field.setSelection(Math.min(st + len, e.length())); } catch (Throwable ignored) { }
        }
    }
}
