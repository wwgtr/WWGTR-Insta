package dev.tracer;

import android.app.Activity;
import android.app.Application;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.provider.MediaStore;

import java.io.File;
import java.io.FileWriter;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.text.SimpleDateFormat;
import java.util.ArrayDeque;
import java.util.Date;
import java.util.Locale;

/**
 * Tracer — a small, self-contained diagnostics module meant to be compiled into an app FROM SOURCE.
 *
 * Two jobs:
 *   1. Crash log   — catches uncaught exceptions on any thread, writes a readable crash report with
 *                    the exact thrown + root cause, then CHAINS to the handler that was already set
 *                    so the app's normal crash behaviour is preserved.
 *   2. Activity log — records every activity lifecycle step and saves the session log automatically
 *                     whenever the app is sent to the background (i.e. exited) and on a crash.
 *
 * Reusable: nothing is hard-coded to one app. The package name is read from the Context and the
 * output folder is derived from the app label, so the same file drops into any project.
 *
 * Output: the public Downloads folder — Download/<AppLabel>Trace/ via MediaStore on API 29+, with a
 * fallback to the app's external files dir on older systems. Fail-soft throughout: the module never
 * throws out of its own code and never changes app behaviour.
 *
 * Integration (see README): call {@link #install(Application)} ONCE, and call it LATE in
 * Application.onCreate (after the app installs its own UncaughtExceptionHandler) so Tracer wraps it
 * rather than being overwritten.
 *
 * License: 0BSD — do whatever you want, no attribution required.
 */
public final class Tracer {

    private static volatile boolean installed;
    private static Context appCtx;
    private static String pkg = "app";
    private static String folder = "AppTrace";
    private static File fallbackDir;                 // API < 29
    private static Uri sessionUri;                   // reused across saves this session
    private static String sessionName;
    private static long sessionStart;
    private static String lastWritten = "";

    private static final Object LOCK = new Object();
    private static final ArrayDeque<String> LOG = new ArrayDeque<String>();
    private static final int MAX_EVENTS = 4000;
    private static int startedActivities;

    private Tracer() {}

    /** Install once, late in Application.onCreate. Safe to call more than once. */
    public static void install(Application app) {
        if (installed || app == null) return;
        installed = true;
        try {
            appCtx = app.getApplicationContext() != null ? app.getApplicationContext() : app;
            sessionStart = System.currentTimeMillis();
            pkg = safePackage(appCtx);
            folder = appLabel(appCtx) + "Trace";
            sessionName = folder.toLowerCase(Locale.US) + "_" + stamp() + ".txt";

            File base = appCtx.getExternalFilesDir(null);
            if (base == null) base = appCtx.getFilesDir();
            fallbackDir = new File(base, folder);
            fallbackDir.mkdirs();

            armCrashHandler();
            registerLifecycle(app);
            event("APP", "tracer installed");
            flush("start");
        } catch (Throwable ignored) { }
    }

    // ---- crash log ----

    private static void armCrashHandler() {
        final Thread.UncaughtExceptionHandler previous = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            @Override public void uncaughtException(Thread thread, Throwable err) {
                try {
                    writeCrash(thread, err);
                    flush("crash");
                } catch (Throwable ignored) { }
                // chain to whatever handler was set before us (keeps the app's normal behaviour)
                if (previous != null) previous.uncaughtException(thread, err);
            }
        });
    }

    private static void writeCrash(Thread thread, Throwable err) {
        try {
            Throwable root = err;
            int guard = 0;
            while (root.getCause() != null && root.getCause() != root && guard++ < 20) root = root.getCause();

            StringWriter sw = new StringWriter();
            PrintWriter pw = new PrintWriter(sw);
            err.printStackTrace(pw);
            pw.flush();

            StringBuilder b = new StringBuilder();
            b.append("Crash report\n");
            b.append("Time   : ").append(now()).append('\n');
            b.append("Thread : ").append(thread != null ? thread.getName() : "?").append('\n');
            b.append("Package: ").append(pkg).append('\n');
            b.append("Android: ").append(Build.VERSION.RELEASE).append(" (SDK ").append(Build.VERSION.SDK_INT).append(")\n");
            b.append("Device : ").append(Build.MANUFACTURER).append(' ').append(Build.MODEL).append("\n\n");
            b.append("=== EXACT CAUSE ===\n");
            b.append("Thrown : ").append(err.getClass().getName()).append(": ").append(String.valueOf(err.getMessage())).append('\n');
            b.append("Root   : ").append(root.getClass().getName()).append(": ").append(String.valueOf(root.getMessage())).append('\n');
            StackTraceElement[] rst = root.getStackTrace();
            if (rst != null && rst.length > 0) b.append("At     : ").append(rst[0].toString()).append('\n');
            String appFrame = firstNonFrameworkFrame(err);
            if (appFrame != null) b.append("App    : ").append(appFrame).append('\n');
            b.append("\n=== FULL STACK ===\n").append(sw);

            saveFile("crash_" + stamp() + ".txt", b.toString(), false);
        } catch (Throwable ignored) { }
    }

    private static String firstNonFrameworkFrame(Throwable err) {
        try {
            Throwable t = err; int guard = 0;
            while (t != null && guard++ < 20) {
                StackTraceElement[] st = t.getStackTrace();
                if (st != null) for (StackTraceElement e : st) {
                    String c = e.getClassName();
                    if (!c.startsWith("android.") && !c.startsWith("java.") && !c.startsWith("javax.")
                            && !c.startsWith("kotlin.") && !c.startsWith("dalvik.") && !c.startsWith("com.android.internal.")) {
                        return e.toString();
                    }
                }
                t = (t.getCause() == t) ? null : t.getCause();
            }
        } catch (Throwable ignored) { }
        return null;
    }

    // ---- activity log ----

    private static void registerLifecycle(Application app) {
        app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
            @Override public void onActivityCreated(Activity a, Bundle s) { event("ACT", "created " + name(a)); }
            @Override public void onActivityStarted(Activity a) { startedActivities++; }
            @Override public void onActivityResumed(Activity a) { event("ACT", "resumed " + name(a)); flush("resume"); }
            @Override public void onActivityPaused(Activity a) { event("ACT", "paused " + name(a)); }
            @Override public void onActivityStopped(Activity a) {
                event("ACT", "stopped " + name(a));
                if (--startedActivities <= 0) { startedActivities = 0; flush("background"); } // exited → auto-save
            }
            @Override public void onActivitySaveInstanceState(Activity a, Bundle b) { }
            @Override public void onActivityDestroyed(Activity a) { }
        });
    }

    private static String name(Activity a) {
        try { return a.getClass().getName(); } catch (Throwable t) { return "?"; }
    }

    // ---- event buffer + flush ----

    public static void event(String tag, String msg) {
        try {
            String line = time() + " | " + tag + " | " + msg;
            synchronized (LOCK) {
                LOG.addLast(line);
                while (LOG.size() > MAX_EVENTS) LOG.removeFirst();
            }
        } catch (Throwable ignored) { }
    }

    private static void flush(String why) {
        try {
            StringBuilder b = new StringBuilder();
            b.append("Activity log\n");
            b.append("Saved  : ").append(now()).append(" (").append(why).append(")\n");
            b.append("Session: ").append(new Date(sessionStart)).append('\n');
            b.append("Package: ").append(pkg).append("  Android ").append(Build.VERSION.SDK_INT)
             .append("  ").append(Build.MANUFACTURER).append(' ').append(Build.MODEL).append("\n\n");
            synchronized (LOCK) { for (String s : LOG) b.append(s).append('\n'); }
            String content = b.toString();
            if (content.equals(lastWritten)) return;
            lastWritten = content;
            saveSession(content);
        } catch (Throwable ignored) { }
    }

    // ---- output: Downloads via MediaStore (API 29+), app-dir fallback otherwise ----

    /** New file each call (used for crash reports), written to both Downloads and the fallback dir. */
    private static void saveFile(String name, String content, boolean reuseSession) {
        legacyWrite(name, content);
        if (Build.VERSION.SDK_INT >= 29 && appCtx != null) {
            try { insertDownload(name, content); } catch (Throwable ignored) { }
        }
    }

    /** One file per session for the activity log, overwritten each save. */
    private static void saveSession(String content) {
        if (Build.VERSION.SDK_INT >= 29 && appCtx != null) {
            try {
                if (sessionUri == null) {
                    sessionUri = insertDownload(sessionName, content);
                    if (sessionUri != null) return;
                } else {
                    OutputStream os = appCtx.getContentResolver().openOutputStream(sessionUri, "wt");
                    if (os != null) { os.write(content.getBytes("UTF-8")); os.flush(); os.close(); return; }
                }
            } catch (Throwable ignored) { }
        }
        legacyWrite(sessionName, content);
    }

    private static Uri insertDownload(String name, String content) {
        try {
            ContentResolver cr = appCtx.getContentResolver();
            ContentValues v = new ContentValues();
            v.put(MediaStore.Downloads.DISPLAY_NAME, name);
            v.put(MediaStore.Downloads.MIME_TYPE, "text/plain");
            v.put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS + "/" + folder);
            v.put(MediaStore.Downloads.IS_PENDING, 1);
            Uri uri = cr.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, v);
            if (uri == null) return null;
            OutputStream os = cr.openOutputStream(uri);
            os.write(content.getBytes("UTF-8")); os.flush(); os.close();
            v.clear(); v.put(MediaStore.Downloads.IS_PENDING, 0);
            cr.update(uri, v, null, null);
            return uri;
        } catch (Throwable t) { return null; }
    }

    private static void legacyWrite(String name, String content) {
        FileWriter w = null;
        try {
            if (fallbackDir == null) return;
            w = new FileWriter(new File(fallbackDir, name), false);
            w.write(content); w.flush();
        } catch (Throwable ignored) {
        } finally { if (w != null) try { w.close(); } catch (Throwable ignored) { } }
    }

    // ---- small helpers ----

    private static String safePackage(Context c) {
        try { return c.getPackageName(); } catch (Throwable t) { return "app"; }
    }

    private static String appLabel(Context c) {
        try {
            CharSequence l = c.getApplicationInfo().loadLabel(c.getPackageManager());
            String s = l == null ? "" : l.toString().replaceAll("[^A-Za-z0-9]", "");
            return s.isEmpty() ? "App" : s;
        } catch (Throwable t) { return "App"; }
    }

    private static String now()   { return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss Z", Locale.US).format(new Date()); }
    private static String time()  { return new SimpleDateFormat("HH:mm:ss.SSS", Locale.US).format(new Date()); }
    private static String stamp() { return new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()); }
}
