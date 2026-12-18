package wwgtr.trace;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;

import java.io.File;
import java.io.FileWriter;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.text.SimpleDateFormat;
import java.util.ArrayDeque;
import java.util.Date;
import java.util.Locale;

/**
 * A small, self-contained diagnostics layer injected into Honista.
 *
 *  - Crash log: catches any uncaught exception on any thread, writes a readable crash report, then
 *    hands control back to the system's handler so behaviour is unchanged.
 *  - Activity tracing: records every activity lifecycle step in memory and saves the session log
 *    automatically the moment the app is exited (all activities stopped — i.e. sent to background),
 *    and also on a crash.
 *
 * It writes to the app's own external files dir (Android/data/cc.honista.app/files/HonistaTrace),
 * touches nothing in Honista itself, and never throws out of its own code.
 */
public final class Tracer {

    private static volatile boolean crashReady;   // crash handler installed (earliest)
    private static volatile boolean installed;     // full install (lifecycle + activity file)
    private static Context appCtx;
    private static File dir;                                   // fallback for API < 29
    private static android.net.Uri activityUri;               // reused across saves this session
    private static String activityName;
    private static final Object LOCK = new Object();
    private static final ArrayDeque<String> LOG = new ArrayDeque<>();   // ring buffer of events
    private static final int MAX = 4000;
    private static int started;                                         // visible activities
    private static long sessionStart;
    private static String last = "";

    private Tracer() {}

    /**
     * Earliest entry (from App.attachBaseContext): install the crash handler before any app init, so
     * a crash during startup is captured. Does not touch MediaStore (content providers may not be
     * ready yet) — just sets up paths and the handler.
     */
    public static void earlyInstall(Context ctx) {
        if (crashReady || ctx == null) return;
        crashReady = true;
        try {
            sessionStart = System.currentTimeMillis();
            if (appCtx == null) appCtx = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
            if (activityName == null) activityName = "honista_activity_" + stamp() + ".txt";
            if (dir == null) {
                File base = ctx.getExternalFilesDir(null);
                if (base == null) base = ctx.getFilesDir();
                dir = new File(base, "HonistaTrace");
                dir.mkdirs();
            }
            installCrashHandler();
            event("APP", "crash handler armed (attachBaseContext)");
        } catch (Throwable ignored) { }
    }

    /** Full install (from App.onCreate): crash handler (if not already) + lifecycle + activity file. */
    public static void install(Context ctx) {
        if (ctx == null) return;
        earlyInstall(ctx);          // make sure the crash handler is armed
        if (installed) return;
        installed = true;
        try {
            if (appCtx == null) appCtx = ctx.getApplicationContext();
            if (ctx instanceof Application) registerLifecycle((Application) ctx);
            event("APP", "tracer installed (onCreate)");
            flush("start"); // create the session's activity file now, then keep updating it
        } catch (Throwable ignored) { }
    }

    // ---- crash log ----

    private static void installCrashHandler() {
        final Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            @Override public void uncaughtException(Thread thread, Throwable err) {
                try {
                    writeCrash(thread, err);
                    flush("crash");
                } catch (Throwable ignored) { }
                if (prev != null) prev.uncaughtException(thread, err); // keep normal crash behaviour
            }
        });
    }

    private static void writeCrash(Thread thread, Throwable err) {
        try {
            // walk to the deepest cause — that is usually the exact reason
            Throwable root = err;
            int guard = 0;
            while (root.getCause() != null && root.getCause() != root && guard++ < 20) root = root.getCause();

            StringWriter sw = new StringWriter();
            PrintWriter pw = new PrintWriter(sw);
            err.printStackTrace(pw);   // includes the full "Caused by" chain
            pw.flush();

            StringBuilder b = new StringBuilder();
            b.append("Honista crash report\n");
            b.append("Time: ").append(now()).append('\n');
            b.append("Thread: ").append(thread != null ? thread.getName() : "?").append('\n');
            b.append("Package: cc.honista.app\n");
            b.append("Android: ").append(Build.VERSION.RELEASE).append(" (SDK ").append(Build.VERSION.SDK_INT).append(")\n");
            b.append("Device: ").append(Build.MANUFACTURER).append(' ').append(Build.MODEL).append("\n\n");
            b.append("=== EXACT CAUSE ===\n");
            b.append("Thrown : ").append(err.getClass().getName()).append(": ").append(String.valueOf(err.getMessage())).append('\n');
            b.append("Root   : ").append(root.getClass().getName()).append(": ").append(String.valueOf(root.getMessage())).append('\n');
            StackTraceElement[] rst = root.getStackTrace();
            if (rst != null && rst.length > 0) b.append("At     : ").append(rst[0].toString()).append('\n');
            String blame = firstFrame(err, "honista", "instagram", "wwgtr");
            if (blame != null) b.append("In app : ").append(blame).append('\n');
            b.append("\n=== FULL STACK ===\n");
            b.append(sw);
            saveCrash("honista_crash_" + stamp() + ".txt", b.toString());
        } catch (Throwable ignored) { }
    }

    // ---- activity tracing ----

    private static void registerLifecycle(Application app) {
        app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
            @Override public void onActivityCreated(Activity a, Bundle s) { event("ACT", "created " + name(a)); }
            @Override public void onActivityStarted(Activity a) { started++; }
            @Override public void onActivityResumed(Activity a) { event("ACT", "resumed " + name(a)); flush("resume"); }
            @Override public void onActivityPaused(Activity a) { event("ACT", "paused " + name(a)); flush("pause"); }
            @Override public void onActivityStopped(Activity a) {
                event("ACT", "stopped " + name(a));
                if (--started <= 0) started = 0;
                flush("stop"); // save on every screen change, and on exit
            }
            @Override public void onActivitySaveInstanceState(Activity a, Bundle b) { }
            @Override public void onActivityDestroyed(Activity a) { }
        });
    }

    private static String name(Activity a) {
        try { return a.getClass().getName(); } catch (Throwable t) { return "?"; }
    }

    // ---- shared ----

    public static void event(String tag, String msg) {
        try {
            String line = time() + " | " + tag + " | " + msg;
            synchronized (LOCK) {
                LOG.addLast(line);
                while (LOG.size() > MAX) LOG.removeFirst();
            }
        } catch (Throwable ignored) { }
    }

    /** Write the in-memory activity log to a file. Safe to call repeatedly. */
    private static void flush(String why) {
        try {
            if (dir == null) return;
            StringBuilder b = new StringBuilder();
            b.append("Honista activity log\n");
            b.append("Saved: ").append(now()).append(" (").append(why).append(")\n");
            b.append("Session start: ").append(new Date(sessionStart)).append('\n');
            b.append("Package: cc.honista.app  Android ").append(Build.VERSION.SDK_INT).append("  ")
             .append(Build.MANUFACTURER).append(' ').append(Build.MODEL).append("\n\n");
            synchronized (LOCK) { for (String s : LOG) b.append(s).append('\n'); }
            String content = b.toString();
            if (content.equals(last)) return; // nothing new since the last save
            last = content;
            saveActivity(content);
        } catch (Throwable ignored) { }
    }

    // ---- writing to the public Downloads folder (Download/HonistaTrace) ----

    /**
     * Write a crash file to BOTH the app's external files dir (always works, even during an early
     * startup crash before MediaStore is ready) and the public Downloads folder (best effort, so
     * it's easy to find). A launch crash is thus never lost.
     */
    private static void saveCrash(String name, String content) {
        legacyWrite(name, content);
        if (android.os.Build.VERSION.SDK_INT >= 29 && appCtx != null) {
            try { insertDownload(name, content); } catch (Throwable ignored) { }
        }
    }

    /** First stack frame (across the cause chain) whose class contains one of the needles. */
    private static String firstFrame(Throwable err, String... needles) {
        try {
            Throwable t = err; int guard = 0;
            while (t != null && guard++ < 20) {
                StackTraceElement[] st = t.getStackTrace();
                if (st != null) for (StackTraceElement e : st) {
                    String cn = e.getClassName().toLowerCase(Locale.US);
                    for (String n : needles) if (cn.contains(n)) return e.toString();
                }
                t = t.getCause() == t ? null : t.getCause();
            }
        } catch (Throwable ignored) { }
        return null;
    }

    /** One activity file per session in Downloads, overwritten on each save. */
    private static void saveActivity(String content) {
        if (android.os.Build.VERSION.SDK_INT >= 29 && appCtx != null) {
            try {
                if (activityUri == null) {
                    activityUri = insertDownload(activityName, content);
                    if (activityUri != null) return;
                } else {
                    java.io.OutputStream os = appCtx.getContentResolver().openOutputStream(activityUri, "wt");
                    if (os != null) { os.write(content.getBytes("UTF-8")); os.flush(); os.close(); return; }
                }
            } catch (Throwable ignored) { }
        }
        legacyWrite(activityName, content);
    }

    /** Insert a text file into MediaStore Downloads/HonistaTrace; returns its Uri or null. */
    private static android.net.Uri insertDownload(String name, String content) {
        try {
            android.content.ContentResolver cr = appCtx.getContentResolver();
            android.content.ContentValues v = new android.content.ContentValues();
            v.put(android.provider.MediaStore.Downloads.DISPLAY_NAME, name);
            v.put(android.provider.MediaStore.Downloads.MIME_TYPE, "text/plain");
            v.put(android.provider.MediaStore.Downloads.RELATIVE_PATH,
                    android.os.Environment.DIRECTORY_DOWNLOADS);
            v.put(android.provider.MediaStore.Downloads.IS_PENDING, 1);
            android.net.Uri uri = cr.insert(android.provider.MediaStore.Downloads.EXTERNAL_CONTENT_URI, v);
            if (uri == null) return null;
            java.io.OutputStream os = cr.openOutputStream(uri);
            os.write(content.getBytes("UTF-8")); os.flush(); os.close();
            v.clear(); v.put(android.provider.MediaStore.Downloads.IS_PENDING, 0);
            cr.update(uri, v, null, null);
            return uri;
        } catch (Throwable t) { return null; }
    }

    /** Fallback for API < 29 (or if MediaStore fails): the app's external files dir. */
    private static void legacyWrite(String name, String content) {
        FileWriter w = null;
        try { w = new FileWriter(new File(dir, name), false); w.write(content); w.flush(); }
        catch (Throwable ignored) { }
        finally { if (w != null) try { w.close(); } catch (Throwable ignored) { } }
    }

    private static String now() {
        return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss Z", Locale.US).format(new Date());
    }
    private static String time() {
        return new SimpleDateFormat("HH:mm:ss.SSS", Locale.US).format(new Date());
    }
    private static String stamp() {
        return new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date());
    }
}
