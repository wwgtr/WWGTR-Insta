package venista.app.asr;

import android.content.Context;

/** Two-language text for the dictation screens: Arabic when the app runs in Arabic, else English. */
public final class T {
    private T() {}

    public static boolean arabic(Context c) {
        try {
            return "ar".equals(c.getResources().getConfiguration().getLocales().get(0).getLanguage());
        } catch (Throwable t) {
            return true;
        }
    }

    public static String t(Context c, String ar, String en) { return arabic(c) ? ar : en; }
}
