package venista.app.record;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.media.projection.MediaProjectionManager;
import android.os.Build;
import android.os.Bundle;
import android.widget.Toast;

/**
 * A transparent, no-UI activity that asks for microphone permission (optional) and the system
 * screen-capture consent, then hands the result to {@link RecorderService}. Kept tiny and fail-soft
 * so a denied permission simply finishes without recording.
 */
public final class RecordRequestActivity extends Activity {

    private static final int REQ_AUDIO = 71;
    private static final int REQ_PROJECTION = 72;

    @Override protected void onCreate(Bundle s) {
        super.onCreate(s);
        try {
            if (Recorder.micEnabled() && Build.VERSION.SDK_INT >= 23
                    && checkSelfPermission(android.Manifest.permission.RECORD_AUDIO) != PackageManager.PERMISSION_GRANTED) {
                requestPermissions(new String[]{android.Manifest.permission.RECORD_AUDIO}, REQ_AUDIO);
            } else {
                askProjection();
            }
        } catch (Throwable t) {
            finish();
        }
    }

    @Override public void onRequestPermissionsResult(int req, String[] p, int[] r) {
        // mic is optional — proceed to screen capture regardless of the answer
        askProjection();
    }

    private void askProjection() {
        try {
            MediaProjectionManager mpm = (MediaProjectionManager) getSystemService(Context.MEDIA_PROJECTION_SERVICE);
            startActivityForResult(mpm.createScreenCaptureIntent(), REQ_PROJECTION);
        } catch (Throwable t) {
            Toast.makeText(this, "تعذّر فتح إذن تسجيل الشاشة", Toast.LENGTH_SHORT).show();
            finish();
        }
    }

    @Override protected void onActivityResult(int req, int code, Intent data) {
        super.onActivityResult(req, code, data);
        if (req == REQ_PROJECTION && code == RESULT_OK && data != null) {
            try {
                Intent svc = new Intent(this, RecorderService.class)
                        .putExtra(RecorderService.EXTRA_CODE, code)
                        .putExtra(RecorderService.EXTRA_DATA, data);
                if (Build.VERSION.SDK_INT >= 26) startForegroundService(svc);
                else startService(svc);
            } catch (Throwable t) {
                Toast.makeText(this, "تعذّر بدء التسجيل", Toast.LENGTH_SHORT).show();
            }
        }
        finish();
    }
}
