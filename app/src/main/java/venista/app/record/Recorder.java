package venista.app.record;

import android.app.Activity;
import android.content.Intent;

/** Small facade over the recorder service: start asks for consent, stop ends and saves. */
public final class Recorder {

    private static volatile boolean active;
    private static volatile boolean mic = true;

    private Recorder() {}

    public static boolean isActive() { return active; }

    static void setActive(boolean a) { active = a; }

    /** Whether the microphone is mixed into the recording (toggled by long-press). */
    public static boolean micEnabled() { return mic; }

    public static void setMic(boolean m) { mic = m; }

    public static void toggle(Activity a) {
        try {
            if (active) {
                a.startService(new Intent(a, RecorderService.class).setAction(RecorderService.ACTION_STOP));
            } else {
                a.startActivity(new Intent(a, RecordRequestActivity.class));
            }
        } catch (Throwable ignored) { }
    }
}
