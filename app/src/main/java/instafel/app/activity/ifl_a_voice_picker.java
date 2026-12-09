package instafel.app.activity;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;

import instafel.app.voice.VoiceBridge;

/**
 * Invisible helper that lets Instagram's chat screen open the audio picker and receive the result.
 * Instagram's own activity cannot forward onActivityResult to Instafel, so this one does it.
 */
public class ifl_a_voice_picker extends Activity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        if (savedInstanceState == null) {
            VoiceBridge.pickAudio(this);
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        VoiceBridge.handleActivityResult(this, requestCode, resultCode, data);
        finish();
    }
}
