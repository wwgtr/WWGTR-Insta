package venista.app.asr;

import android.content.Context;
import android.content.SharedPreferences;

/** Dictation settings. */
public final class Asr {
    private Asr() {}

    private static SharedPreferences p(Context c) {
        return c.getApplicationContext().getSharedPreferences("venista_asr", Context.MODE_PRIVATE);
    }

    public static boolean enabled(Context c) { return p(c).getBoolean("enabled", true); }
    public static void setEnabled(Context c, boolean v) { p(c).edit().putBoolean("enabled", v).apply(); }

    /** "ar" or "en". */
    public static String lang(Context c) { return p(c).getString("lang", "ar"); }
    public static void setLang(Context c, String l) { p(c).edit().putString("lang", l).apply(); }
}
