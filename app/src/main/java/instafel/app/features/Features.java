package instafel.app.features;

import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;

import java.lang.reflect.Method;

/** On/off switches for the small patches. Read from patched Instagram code, so they never throw. */
public final class Features {
    private static final String PREFS = "ifl_features";
    public static final String SCREENSHOT_SHIELD = "screenshot_shield";
    public static final String EMPLOYEE = "employee";

    private static volatile Boolean shield;
    private static volatile Boolean employee;

    private Features() {}

    /** True while screenshot alerts must not be reported to other people. */
    public static boolean screenshotShield() {
        Boolean v = shield;
        if (v == null) { v = read(SCREENSHOT_SHIELD, false); shield = v; }
        return v;
    }

    /** True while Instagram should believe this is an employee build. */
    public static boolean employee() {
        Boolean v = employee;
        if (v == null) { v = read(EMPLOYEE, true); employee = v; }
        return v;
    }

    public static void set(Context context, String key, boolean on) {
        context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putBoolean(key, on).apply();
        if (SCREENSHOT_SHIELD.equals(key)) shield = on;
        if (EMPLOYEE.equals(key)) employee = on;
    }

    public static boolean get(Context context, String key) {
        boolean def = EMPLOYEE.equals(key);
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE).getBoolean(key, def);
    }

    private static boolean read(String key, boolean def) {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Method m = at.getMethod("currentApplication");
            Application app = (Application) m.invoke(null);
            if (app == null) return def;
            SharedPreferences p = app.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            return p.getBoolean(key, def);
        } catch (Throwable t) {
            return def;
        }
    }
}
