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

    /**
     * Where the words go. An ordinary EditText, or a Jetpack Compose text field (Instagram's chat
     * composer) written through its accessibility "set text" action.
     */
    public interface Sink {
        /** Main thread, once, before any words: remember where they start. */
        void begin();
        /** Main thread: the whole dictated stretch so far (final words, then the still-open ones). */
        void set(String done, String open);
        /** False once the field is gone; the dictation then stops by itself. */
        boolean alive();
    }

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService WORKER = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "venista-asr");
        t.setPriority(Thread.MAX_PRIORITY - 1);
        return t;
    });
    private static final int REQ_MIC = 7741;

    private static volatile boolean running, stopReq;
    private static long models;
    private static String modelKey = "";
    private static final Runnable UNLOAD = () -> WORKER.execute(AsrEngine::unload);

    private AsrEngine() {}

    public static boolean active() { return running; }

    /** Stops the running dictation (its last words are still typed in). */
    public static void stop() { stopReq = true; }

    /** Tap on the microphone button: starts dictating into {@code field}, or stops. */
    public static void toggle(Activity a, EditText field, Ui ui) {
        toggle(a, new EditSink(field), ui);
    }

    /** Same, into any sink. */
    public static void toggle(Activity a, Sink sink, Ui ui) {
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
        WORKER.execute(() -> run(a, app, sink, ui));
    }

    private static void run(Activity a, Context app, Sink sink, Ui ui) {
        long session = 0;
        AudioRecord rec = null;
        try {
            if (!Native.init(app)) {
                toast(app, "محرك التعرف على الصوت غير موجود بهالنسخة");
                return;
            }
            String lang = Asr.code(app);
            String key = AsrModels.modelFor(Asr.lang(app));
            if (!AsrModels.ready(app, key)) {
                if (AsrModels.downloading()) {
                    toast(app, "النموذج قاعد يتنزّل من الإعدادات، انتظر يخلص");
                    return;
                }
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
            session = Native.sessionNew(models, lang, Asr.beam(app));
            if (session == 0) {
                String first = Native.lang(models, 0);
                if (first != null) session = Native.sessionNew(models, first, Asr.beam(app));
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
            final Region region = new Region(sink);
            MAIN.post(region::begin);
            rec.startRecording();
            post(ui, LISTENING);
            float[] buf = new float[1600];
            long t0 = System.currentTimeMillis();
            final long maxMs = Asr.maxSeconds(app) * 1000L;
            while (!stopReq && sink.alive() && System.currentTimeMillis() - t0 < maxMs) {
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
            MAIN.postDelayed(UNLOAD, Asr.keepSeconds(app) * 1000L);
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

    /** The stretch of the text the dictation owns: rewritten as the recognizer revises it. */
    private static final class Region {
        final Sink sink;
        final List<String> committed = new ArrayList<>();
        volatile String partial = "";

        Region(Sink s) { sink = s; }

        void begin() { sink.begin(); }

        void set(String done, String open) { sink.set(done, open); }
    }

    /** A plain Android text field. */
    private static final class EditSink implements Sink {
        final EditText field;
        int start, len;
        String lead = "";

        EditSink(EditText f) { field = f; }

        @Override public boolean alive() { return field.isAttachedToWindow(); }

        @Override public void begin() {
            Editable e = field.getText();
            if (e == null) return;
            int sel = Math.max(0, field.getSelectionEnd());
            start = Math.min(sel, e.length());
            len = 0;
            lead = start > 0 && !Character.isWhitespace(e.charAt(start - 1)) ? " " : "";
        }

        @Override public void set(String done, String open) {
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
