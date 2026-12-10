package instafel.app.trace;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;

import instafel.app.diag.Diag;
import instafel.app.ota.IflEnvironment;
import instafel.app.utils.CrashExporter;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.text.SimpleDateFormat;
import java.util.ArrayDeque;
import java.util.Date;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * A flight recorder for building new patches. It keeps the last few thousand events in memory
 * (screens opened, network requests, taps with the id names of the views that were touched) and
 * writes them to Downloads/Instafel on request.
 *
 * Privacy: it records metadata only. Network lines keep the host, path and the NAMES of query
 * parameters, never their values, bodies or headers. Tap lines keep view id names and classes,
 * never the text on screen.
 */
public final class Trace {
    public static final String PREFS = "ifl_features";
    public static final String KEY_TRACE = "trace";
    public static final String KEY_TAPS = "trace_taps";
    private static final int MAX = 5000;

    private static final ArrayDeque<String> BUFFER = new ArrayDeque<>();
    private static final Map<Window, Boolean> WRAPPED = new WeakHashMap<>();
    private static volatile Application app;
    private static final ThreadLocal<SimpleDateFormat> TIME = new ThreadLocal<SimpleDateFormat>() {
        @Override protected SimpleDateFormat initialValue() { return new SimpleDateFormat("HH:mm:ss.SSS", Locale.US); }
    };

    private Trace() {}

    // ---- switches ---------------------------------------------------------------------------------

    public static boolean enabled() {
        return flag(KEY_TRACE, true);
    }

    private static boolean tapsOn() {
        return flag(KEY_TAPS, false);
    }

    private static boolean flag(String key, boolean def) {
        try {
            Application a = app;
            if (a == null) return false;
            return a.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getBoolean(key, def);
        } catch (Throwable t) {
            return false;
        }
    }

    // ---- recording --------------------------------------------------------------------------------

    private static String lastKey = "";
    private static long lastKeyAt;

    public static void event(String tag, String message) {
        try {
            if (!enabled()) return;
            // Instagram builds the same request object several times in a row: log it once.
            synchronized (BUFFER) {
                String key = tag + message;
                long now = System.currentTimeMillis();
                if (key.equals(lastKey) && now - lastKeyAt < 1500) return;
                lastKey = key;
                lastKeyAt = now;
            }
            String line = TIME.get().format(new Date()) + " " + tag + " " + message;
            synchronized (BUFFER) {
                if (BUFFER.size() >= MAX) BUFFER.removeFirst();
                BUFFER.addLast(line);
            }
        } catch (Throwable ignored) { }
    }

    /** Called from patched smali for every network request. Must never throw. */
    public static void http(String method, String url) {
        try {
            if (!enabled() || url == null) return;
            String clean = url;
            int q = clean.indexOf('?');
            String names = "";
            if (q >= 0) {
                StringBuilder sb = new StringBuilder();
                for (String part : clean.substring(q + 1).split("&")) {
                    int eq = part.indexOf('=');
                    if (sb.length() > 0) sb.append(',');
                    sb.append(eq < 0 ? part : part.substring(0, eq));
                    if (sb.length() > 160) { sb.append("..."); break; }
                }
                names = " ?" + sb;
                clean = clean.substring(0, q);
            }
            if (clean.length() > 200) clean = clean.substring(0, 200) + "...";
            event("HTTP", (method == null ? "?" : method) + " " + clean + names);
        } catch (Throwable ignored) { }
    }

    // ---- screens and taps -------------------------------------------------------------------------

    public static void install(Application application) {
        try {
            app = application;
            application.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                @Override public void onActivityCreated(Activity a, Bundle b) { event("ACT", "created " + a.getClass().getName()); wrap(a); }
                @Override public void onActivityStarted(Activity a) { }
                @Override public void onActivityResumed(Activity a) { event("ACT", "resumed " + a.getClass().getName()); wrap(a); }
                @Override public void onActivityPaused(Activity a) { event("ACT", "paused " + a.getClass().getSimpleName()); }
                @Override public void onActivityStopped(Activity a) { }
                @Override public void onActivitySaveInstanceState(Activity a, Bundle b) { }
                @Override public void onActivityDestroyed(Activity a) { event("ACT", "destroyed " + a.getClass().getSimpleName()); }
            });
            event("APP", "trace started, Android " + Build.VERSION.RELEASE + " SDK " + Build.VERSION.SDK_INT);
        } catch (Throwable ignored) { }
    }

    /** Wraps the window callback so taps can be named. Only when "trace taps" is switched on. */
    private static void wrap(final Activity activity) {
        try {
            if (!enabled() || !tapsOn()) return;
            final Window w = activity.getWindow();
            if (w == null) return;
            synchronized (WRAPPED) {
                if (WRAPPED.containsKey(w)) return;
            }
            final Window.Callback orig = w.getCallback();
            if (orig == null || Proxy.isProxyClass(orig.getClass())) return;
            Window.Callback proxy = (Window.Callback) Proxy.newProxyInstance(
                    Window.Callback.class.getClassLoader(), new Class<?>[]{Window.Callback.class},
                    new InvocationHandler() {
                        @Override
                        public Object invoke(Object p, Method m, Object[] args) throws Throwable {
                            if ("dispatchTouchEvent".equals(m.getName()) && args != null && args.length == 1
                                    && args[0] instanceof MotionEvent) {
                                try {
                                    MotionEvent e = (MotionEvent) args[0];
                                    if (e.getActionMasked() == MotionEvent.ACTION_UP) tap(activity, e.getRawX(), e.getRawY());
                                } catch (Throwable ignored) { }
                            }
                            try {
                                return m.invoke(orig, args);
                            } catch (InvocationTargetException ex) {
                                throw ex.getCause() != null ? ex.getCause() : ex;
                            }
                        }
                    });
            w.setCallback(proxy);
            synchronized (WRAPPED) { WRAPPED.put(w, Boolean.TRUE); }
        } catch (Throwable ignored) { }
    }

    private static void tap(Activity activity, float x, float y) {
        View root = activity.getWindow().getDecorView();
        View hit = deepest(root, (int) x, (int) y, 0);
        if (hit == null) { event("TAP", "no view at " + (int) x + "," + (int) y); return; }
        StringBuilder chain = new StringBuilder();
        View v = hit;
        int depth = 0;
        while (v != null && depth < 6) {
            if (chain.length() > 0) chain.append(" < ");
            chain.append(v.getClass().getSimpleName()).append('#').append(idName(v));
            if (!(v.getParent() instanceof View)) break;
            v = (View) v.getParent();
            depth++;
        }
        event("TAP", activity.getClass().getSimpleName() + ": " + chain);
    }

    private static View deepest(View v, int x, int y, int level) {
        if (v == null || v.getVisibility() != View.VISIBLE || level > 60) return null;
        int[] loc = new int[2];
        v.getLocationOnScreen(loc);
        Rect r = new Rect(loc[0], loc[1], loc[0] + v.getWidth(), loc[1] + v.getHeight());
        if (!r.contains(x, y)) return null;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = g.getChildCount() - 1; i >= 0; i--) {
                View hit = deepest(g.getChildAt(i), x, y, level + 1);
                if (hit != null) return hit;
            }
        }
        return v;
    }

    private static String idName(View v) {
        int id = v.getId();
        if (id == View.NO_ID) return "-";
        try {
            return v.getResources().getResourceEntryName(id);
        } catch (Throwable t) {
            return "0x" + Integer.toHexString(id);
        }
    }

    // ---- saving -----------------------------------------------------------------------------------

    public static int size() {
        synchronized (BUFFER) { return BUFFER.size(); }
    }

    public static void clear() {
        synchronized (BUFFER) { BUFFER.clear(); }
    }

    /** @return where the report was written, or null. */
    public static String export(Context context) {
        try {
            StringBuilder sb = new StringBuilder();
            sb.append("Instafel trace report\n");
            sb.append("Time: ").append(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss Z", Locale.US).format(new Date())).append('\n');
            try { sb.append("Instafel version: ").append(IflEnvironment.getIflVersion(context)).append('\n'); } catch (Throwable ignored) { }
            try { sb.append("Instagram version: ").append(IflEnvironment.getIgVersion(context)).append('\n'); } catch (Throwable ignored) { }
            sb.append("Android: ").append(Build.VERSION.RELEASE).append(" (SDK ").append(Build.VERSION.SDK_INT).append(")\n");
            sb.append("Device: ").append(Build.BRAND).append(' ').append(Build.MODEL).append('\n');
            sb.append("Switches: trace=").append(enabled()).append(" taps=").append(tapsOn()).append("\n\n");

            sb.append("== EVENTS (oldest first) ==\n");
            synchronized (BUFFER) {
                for (String line : BUFFER) sb.append(line).append('\n');
            }

            sb.append("\n== DIAGNOSTICS ==\n");
            for (Map.Entry<String, Long> e : Diag.counters().entrySet()) sb.append(e.getKey()).append(" = ").append(e.getValue()).append('\n');
            for (Map.Entry<String, String> e : Diag.notes().entrySet()) sb.append(e.getKey()).append(": ").append(e.getValue()).append('\n');

            sb.append("\n== APP LOG TAIL ==\n");
            sb.append(logTail());
            return CrashExporter.exportText(context, "instafel_trace_", sb.toString());
        } catch (Throwable t) {
            return null;
        }
    }

    /** The last lines of this app's own log. Apps may read their own log without any permission. */
    private static String logTail() {
        StringBuilder sb = new StringBuilder();
        Process p = null;
        try {
            p = Runtime.getRuntime().exec(new String[]{"logcat", "-d", "-t", "600", "-v", "time"});
            BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream()));
            String line;
            while ((line = r.readLine()) != null) sb.append(line).append('\n');
        } catch (Throwable t) {
            sb.append("(log unavailable: ").append(t.getClass().getSimpleName()).append(")\n");
        } finally {
            if (p != null) try { p.destroy(); } catch (Throwable ignored) { }
        }
        return sb.toString();
    }
}
