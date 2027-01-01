package venista.app.asr;

import android.content.Context;
import android.content.SharedPreferences;

/** Dictation settings (all of them are editable from the dictation settings screen). */
public final class Asr {
    private Asr() {}

    private static SharedPreferences p(Context c) {
        return c.getApplicationContext().getSharedPreferences("venista_asr", Context.MODE_PRIVATE);
    }

    /** Master switch: the mic button over text fields and the dictation item in the chat's mic menu. */
    public static boolean enabled(Context c) { return p(c).getBoolean("enabled", true); }
    public static void setEnabled(Context c, boolean v) { p(c).edit().putBoolean("enabled", v).apply(); }

    /** The small mic button that floats over ordinary text fields (comments, captions, bio...). */
    public static boolean fieldButton(Context c) { return p(c).getBoolean("field_button", true); }
    public static void setFieldButton(Context c, boolean v) { p(c).edit().putBoolean("field_button", v).apply(); }

    /** Base language code of the dictation: "ar", "en", "fr", "ku-Sorani" ... (see {@link AsrLangs}). */
    public static String lang(Context c) { return p(c).getString("lang", "ar"); }
    public static void setLang(Context c, String l) { p(c).edit().putString("lang", l).apply(); }

    /** Arabic dialect code: "ar" (standard), "ar-IQ", "ar-Gulf"... Only used while the language is Arabic. */
    public static String dialect(Context c) { return p(c).getString("dialect", "ar-IQ"); }
    public static void setDialect(Context c, String d) { p(c).edit().putString("dialect", d).apply(); }

    /** The exact language code handed to the recognizer. */
    public static String code(Context c) {
        String l = lang(c);
        return "ar".equals(l) ? dialect(c) : l;
    }

    /** Beam width: 1 = fastest, 4 = most accurate (tinyasr's own default). */
    public static int beam(Context c) { return p(c).getInt("beam", 4); }
    public static void setBeam(Context c, int v) { p(c).edit().putInt("beam", v).apply(); }

    /** Longest single dictation, seconds. */
    public static int maxSeconds(Context c) { return p(c).getInt("max_s", 180); }
    public static void setMaxSeconds(Context c, int v) { p(c).edit().putInt("max_s", v).apply(); }

    /** How long the loaded model stays in memory after a dictation, seconds (0 = free it at once). */
    public static int keepSeconds(Context c) { return p(c).getInt("keep_s", 45); }
    public static void setKeepSeconds(Context c, int v) { p(c).edit().putInt("keep_s", v).apply(); }
}
