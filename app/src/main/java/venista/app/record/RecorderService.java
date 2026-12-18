package venista.app.record;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.hardware.display.DisplayManager;
import android.hardware.display.VirtualDisplay;
import android.media.MediaRecorder;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.net.Uri;
import android.os.Build;
import android.os.IBinder;
import android.util.DisplayMetrics;
import android.view.WindowManager;
import android.widget.Toast;

import java.io.File;

/**
 * Foreground service that records the screen (video) with microphone audio via MediaProjection,
 * then saves the clip to the gallery. It is a self-contained subsystem: it never touches Instagram's
 * own code, and every step is wrapped so a failure stops recording cleanly instead of crashing.
 *
 * Internal (in-app) audio capture needs a separate AudioRecord + muxing path and is a later phase;
 * this records the microphone, which is the reliable, universally-supported source.
 */
public final class RecorderService extends Service {

    public static final String ACTION_STOP = "venista.record.STOP";
    public static final String EXTRA_CODE = "code";
    public static final String EXTRA_DATA = "data";
    private static final String CHANNEL = "venista_recorder";
    private static final int NOTIF_ID = 0x5EC0;

    private MediaProjection projection;
    private MediaRecorder recorder;
    private VirtualDisplay display;
    private File outFile;
    private boolean running;

    @Override public IBinder onBind(Intent intent) { return null; }

    @Override public int onStartCommand(Intent intent, int flags, int startId) {
        if (intent != null && ACTION_STOP.equals(intent.getAction())) {
            stopSelf();
            return START_NOT_STICKY;
        }
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                startForeground(NOTIF_ID, buildNotification(),
                        android.content.pm.ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION);
            } else {
                startForeground(NOTIF_ID, buildNotification());
            }
        } catch (Throwable t) {
            toast("تعذّر بدء خدمة التسجيل");
            stopSelf();
            return START_NOT_STICKY;
        }
        int code = intent != null ? intent.getIntExtra(EXTRA_CODE, 0) : 0;
        Intent data = intent != null ? (Intent) intent.getParcelableExtra(EXTRA_DATA) : null;
        if (data == null || code == 0 || !begin(code, data)) {
            toast("تعذّر بدء التسجيل");
            stopSelf();
            return START_NOT_STICKY;
        }
        Recorder.setActive(true);
        running = true;
        toast("بدأ التسجيل");
        return START_STICKY;
    }

    private boolean begin(int code, Intent data) {
        try {
            MediaProjectionManager mpm = (MediaProjectionManager) getSystemService(Context.MEDIA_PROJECTION_SERVICE);
            projection = mpm.getMediaProjection(code, data);
            if (projection == null) return false;
            // if the projection stops (user revokes), tear down cleanly
            projection.registerCallback(new MediaProjection.Callback() {
                @Override public void onStop() { stopSelf(); }
            }, new android.os.Handler(getMainLooper()));

            DisplayMetrics m = new DisplayMetrics();
            WindowManager wm = (WindowManager) getSystemService(Context.WINDOW_SERVICE);
            wm.getDefaultDisplay().getRealMetrics(m);
            int w = Math.min(m.widthPixels, 1080);
            int h = w == m.widthPixels ? m.heightPixels : Math.round(m.heightPixels * (1080f / m.widthPixels));
            w = even(w); h = even(h);

            outFile = new File(getCacheDir(), "venista_rec_" + System.currentTimeMillis() + ".mp4");

            recorder = Build.VERSION.SDK_INT >= 31 ? new MediaRecorder(this) : new MediaRecorder();
            boolean mic = Recorder.micEnabled() && hasMicPermission();
            if (mic) recorder.setAudioSource(MediaRecorder.AudioSource.MIC);
            recorder.setVideoSource(MediaRecorder.VideoSource.SURFACE);
            recorder.setOutputFormat(MediaRecorder.OutputFormat.MPEG_4);
            recorder.setVideoEncoder(MediaRecorder.VideoEncoder.H264);
            if (mic) recorder.setAudioEncoder(MediaRecorder.AudioEncoder.AAC);
            recorder.setVideoSize(w, h);
            recorder.setVideoFrameRate(30);
            recorder.setVideoEncodingBitRate(8_000_000);
            recorder.setOutputFile(outFile.getAbsolutePath());
            recorder.prepare();

            display = projection.createVirtualDisplay("venista-rec", w, h, m.densityDpi,
                    DisplayManager.VIRTUAL_DISPLAY_FLAG_AUTO_MIRROR, recorder.getSurface(), null, null);

            recorder.start();
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static int even(int v) { return v % 2 == 0 ? v : v - 1; }

    private boolean hasMicPermission() {
        try {
            return checkSelfPermission(android.Manifest.permission.RECORD_AUDIO)
                    == android.content.pm.PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) { return false; }
    }

    @Override public void onDestroy() {
        Recorder.setActive(false);
        boolean ok = false;
        try {
            if (recorder != null && running) { recorder.stop(); ok = true; }
        } catch (Throwable ignored) { }
        try { if (recorder != null) recorder.release(); } catch (Throwable ignored) { }
        try { if (display != null) display.release(); } catch (Throwable ignored) { }
        try { if (projection != null) projection.stop(); } catch (Throwable ignored) { }
        recorder = null; display = null; projection = null; running = false;
        if (ok && outFile != null && outFile.exists() && outFile.length() > 0) saveToGallery();
        else toast("انتهى التسجيل بدون حفظ");
        super.onDestroy();
    }

    /** Copy the finished clip into the gallery (Movies/Venista) and drop the cache file. */
    private void saveToGallery() {
        try {
            String name = "Venista_" + System.currentTimeMillis() + ".mp4";
            android.content.ContentValues v = new android.content.ContentValues();
            v.put(android.provider.MediaStore.Video.Media.DISPLAY_NAME, name);
            v.put(android.provider.MediaStore.Video.Media.MIME_TYPE, "video/mp4");
            if (Build.VERSION.SDK_INT >= 29) {
                v.put(android.provider.MediaStore.Video.Media.RELATIVE_PATH, "Movies/Venista");
                v.put(android.provider.MediaStore.Video.Media.IS_PENDING, 1);
            }
            Uri uri = getContentResolver().insert(android.provider.MediaStore.Video.Media.EXTERNAL_CONTENT_URI, v);
            if (uri == null) { toast("تعذّر الحفظ بالمعرض"); return; }
            java.io.OutputStream os = getContentResolver().openOutputStream(uri);
            java.io.FileInputStream is = new java.io.FileInputStream(outFile);
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = is.read(buf)) > 0) os.write(buf, 0, n);
            os.flush(); os.close(); is.close();
            if (Build.VERSION.SDK_INT >= 29) {
                v.clear();
                v.put(android.provider.MediaStore.Video.Media.IS_PENDING, 0);
                getContentResolver().update(uri, v, null, null);
            }
            outFile.delete();
            toast("انحفظ بالمعرض: Movies/Venista");
        } catch (Throwable t) {
            toast("تعذّر الحفظ بالمعرض");
        }
    }

    private Notification buildNotification() {
        NotificationManager nm = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationChannel ch = new NotificationChannel(CHANNEL, "تسجيل الشاشة", NotificationManager.IMPORTANCE_LOW);
            ch.setShowBadge(false);
            nm.createNotificationChannel(ch);
        }
        Intent stop = new Intent(this, RecorderService.class).setAction(ACTION_STOP);
        android.app.PendingIntent pi = android.app.PendingIntent.getService(this, 0, stop,
                android.app.PendingIntent.FLAG_UPDATE_CURRENT | (Build.VERSION.SDK_INT >= 23 ? android.app.PendingIntent.FLAG_IMMUTABLE : 0));
        Notification.Builder b = Build.VERSION.SDK_INT >= 26 ? new Notification.Builder(this, CHANNEL) : new Notification.Builder(this);
        return b.setContentTitle("Venista يسجّل الشاشة")
                .setContentText("اضغط لإيقاف الحفظ")
                .setSmallIcon(android.R.drawable.ic_menu_camera)
                .setOngoing(true)
                .addAction(new Notification.Action.Builder((android.graphics.drawable.Icon) null, "إيقاف", pi).build())
                .setContentIntent(pi)
                .build();
    }

    private void toast(final String msg) {
        try {
            new android.os.Handler(getMainLooper()).post(() -> Toast.makeText(getApplicationContext(), msg, Toast.LENGTH_SHORT).show());
        } catch (Throwable ignored) { }
    }
}
