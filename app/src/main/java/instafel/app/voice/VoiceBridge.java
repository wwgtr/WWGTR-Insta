package instafel.app.voice;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.widget.Toast;

import java.lang.ref.WeakReference;

/**
 * Glue between Instafel's UI and Instagram's own "send voice message" code.
 *
 * Instagram's classes are obfuscated and renamed on every release, so this class never
 * references them. The "send_audio_as_voice" patch generates a small smali class
 * (VoiceGlue) that implements {@link Sender} using the real class names of the build being
 * patched, and registers it here the moment Instagram creates its voice-message controller.
 */
public final class VoiceBridge {

    /** Instagram rejects voice messages shorter than this (checked in its own send handler). */
    public static final int MIN_DURATION_MS = 750;
    public static final int REQUEST_PICK_AUDIO = 4711;

    /** Implemented by the patch-generated VoiceGlue class. Must be called on the main thread. */
    public interface Sender {
        boolean send(String path, int durationMs, float[] levels);
    }

    private static volatile Sender sender;
    private static volatile WeakReference<Object> controller = new WeakReference<>(null);

    private VoiceBridge() {}

    // ---- called from patch-generated smali -------------------------------------------------

    public static void setSender(Sender s) {
        sender = s;
    }

    public static void setController(Object c) {
        controller = new WeakReference<>(c);
    }

    public static Object getController() {
        return controller.get();
    }

    // ---- called from Instafel UI ------------------------------------------------------------

    /** True once Instagram has created a chat composer (i.e. a chat has been opened). */
    public static boolean isReady() {
        return sender != null && controller.get() != null;
    }

    public static void pickAudio(Activity activity) {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("audio/*");
        activity.startActivityForResult(intent, REQUEST_PICK_AUDIO);
    }

    /** @return true if the request code belonged to this feature. */
    public static boolean handleActivityResult(final Activity activity, int requestCode, int resultCode, Intent data) {
        if (requestCode != REQUEST_PICK_AUDIO) return false;
        if (resultCode != Activity.RESULT_OK || data == null || data.getData() == null) return true;

        if (!isReady()) {
            toast(activity, "Open a chat in Instagram first, then try again.");
            return true;
        }

        Uri uri = data.getData();
        toast(activity, "Converting audio...");
        VoiceMessageConverter.convertAsync(activity, uri, VoiceMessageConverter.DEFAULT_MAX_DURATION_MS,
                new VoiceMessageConverter.Callback() {
                    @Override
                    public void onSuccess(VoiceMessageConverter.Result result) {
                        if (result.durationMs < MIN_DURATION_MS) {
                            toast(activity, "Audio is too short (minimum 1 second).");
                            return;
                        }
                        Sender s = sender;
                        boolean ok = false;
                        try {
                            ok = s != null && s.send(result.file.getAbsolutePath(), (int) result.durationMs, result.levels);
                        } catch (Throwable t) {
                            toast(activity, "Send failed: " + t.getClass().getSimpleName());
                            return;
                        }
                        toast(activity, ok ? "Sent as voice message." : "Open a chat in Instagram first, then try again.");
                    }

                    @Override
                    public void onError(Exception error) {
                        toast(activity, "Could not convert this file: " + error.getMessage());
                    }
                });
        return true;
    }

    private static void toast(Activity a, String msg) {
        Toast.makeText(a, msg, Toast.LENGTH_LONG).show();
    }
}
