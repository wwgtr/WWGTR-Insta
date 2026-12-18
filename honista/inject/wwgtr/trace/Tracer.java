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

    private static volatile boolean installed;
    private static File dir;
    private static final Object LOCK = new Object();
    private static final ArrayDeque<String> LOG = new ArrayDeque<>();   // ring buffer of events
    private static final int MAX = 4000;
    private static int started;                                         // visible activities
    private static long sessionStart;
    private static String last = "";

    private Tracer() {}

    /** Call once from Application.onCreate (context = the Application). */
    public static void install(Context ctx) {
        if (installed || ctx == null) return;
        installed = true;
        try {
            sessionStart = System.currentTimeMillis();
            File base = ctx.getExternalFilesDir(null);
            if (base == null) base = ctx.getFilesDir();
            dir = new File(base, "HonistaTrace");
            dir.mkdirs();
            installCrashHandler();
            if (ctx instanceof Application) registerLifecycle((Application) ctx);
            event("APP", "tracer installed");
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
            StringWriter sw = new StringWriter();
            PrintWriter pw = new PrintWriter(sw);
            err.printStackTrace(pw);
            pw.flush();
            StringBuilder b = new StringBuilder();
            b.append("Honista crash report\n");
            b.append("Time: ").append(now()).append('\n');
            b.append("Thread: ").append(thread != null ? thread.getName() : "?").append('\n');
            b.append("Package: cc.honista.app\n");
            b.append("Android: ").append(Build.VERSION.RELEASE).append(" (SDK ").append(Build.VERSION.SDK_INT).append(")\n");
            b.append("Device: ").append(Build.MANUFACTURER).append(' ').append(Build.MODEL).append("\n\n");
            b.append(sw);
            write(new File(dir, "honista_crash_" + stamp() + ".txt"), b.toString());
        } catch (Throwable ignored) { }
    }

    // ---- activity tracing ----

    private static void registerLifecycle(Application app) {
        app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
            @Override public void onActivityCreated(Activity a, Bundle s) { event("ACT", "created " + name(a)); }
            @Override public void onActivityStarted(Activity a) { started++; }
            @Override public void onActivityResumed(Activity a) { event("ACT", "resumed " + name(a)); }
            @Override public void onActivityPaused(Activity a) { }
            @Override public void onActivityStopped(Activity a) {
                event("ACT", "stopped " + name(a));
                if (--started <= 0) { started = 0; flush("session"); } // all activities gone = exited → auto-save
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
            write(new File(dir, "honista_activity.txt"), content);          // rolling latest
        } catch (Throwable ignored) { }
    }

    private static void write(File f, String content) {
        FileWriter w = null;
        try { w = new FileWriter(f, false); w.write(content); w.flush(); }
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
