package venista.app.record;

import android.app.Activity;
import android.app.Application;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;

import venista.app.features.Features;
import venista.app.trace.Trace;

/**
 * A small, draggable floating button over Instagram that starts and stops screen recording. It is
 * attached once per Instagram activity to the window decor (no overlay permission needed) and is
 * purely our own view — it never touches Instagram's layout. A tap toggles recording; the icon is a
 * red dot when idle and a red square while recording.
 */
public final class RecordButton {

    private static boolean installed;

    private RecordButton() {}

    public static void start(Application app) {
        if (installed) return;
        installed = true;
        app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
            @Override public void onActivityResumed(Activity a) {
                try {
                    if (!a.getClass().getName().startsWith("com.instagram")) return;
                    if (!Features.recorder()) return;
                    final ViewGroup decor = (ViewGroup) a.getWindow().getDecorView();
                    if (decor.getTag(0x7f0f1f0b) != null) return;
                    final ImageView b = new ImageView(a);
                    final Dot icon = new Dot();
                    b.setImageDrawable(icon);
                    b.setLayerType(View.LAYER_TYPE_SOFTWARE, null);
                    int size = Math.round(44 * a.getResources().getDisplayMetrics().density);
                    FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(size, size);
                    lp.gravity = Gravity.TOP | Gravity.START;
                    float d = a.getResources().getDisplayMetrics().density;
                    b.setX(12 * d);
                    b.setY(decor.getHeight() * 0.35f);
                    b.setOnClickListener(v -> {
                        Trace.event("ACT", "Venista screen recorder toggle");
                        Recorder.toggle(a);
                        v.postDelayed(() -> icon.setRecording(Recorder.isActive()), 400);
                    });
                    attachDrag(b, d);
                    decor.addView(b, lp);
                    decor.setTag(0x7f0f1f0b, b);
                    icon.setRecording(Recorder.isActive());
                } catch (Throwable ignored) { }
            }
            @Override public void onActivityCreated(Activity a, Bundle s) { }
            @Override public void onActivityStarted(Activity a) { }
            @Override public void onActivityPaused(Activity a) { }
            @Override public void onActivityStopped(Activity a) { }
            @Override public void onActivitySaveInstanceState(Activity a, Bundle b) { }
            @Override public void onActivityDestroyed(Activity a) { }
        });
    }

    // drag to reposition; a small move still counts as a click
    private static void attachDrag(final View b, final float density) {
        b.setOnTouchListener(new View.OnTouchListener() {
            float dx, dy, startX, startY; boolean moved;
            @Override public boolean onTouch(View v, MotionEvent e) {
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        dx = v.getX() - e.getRawX(); dy = v.getY() - e.getRawY();
                        startX = e.getRawX(); startY = e.getRawY(); moved = false;
                        return false;
                    case MotionEvent.ACTION_MOVE:
                        if (Math.abs(e.getRawX() - startX) > 8 * density || Math.abs(e.getRawY() - startY) > 8 * density) moved = true;
                        if (moved) { v.setX(e.getRawX() + dx); v.setY(e.getRawY() + dy); }
                        return moved;
                    case MotionEvent.ACTION_UP:
                        if (moved) return true; // consumed as a drag, not a click
                        return false;
                }
                return false;
            }
        });
    }

    /** Red dot when idle, red rounded square while recording, with a soft shadow. */
    static final class Dot extends Drawable {
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
        private boolean recording;

        Dot() {
            fill.setColor(0xFFF11E3A);
            ring.setStyle(Paint.Style.STROKE);
            ring.setColor(0xFFFFFFFF);
        }

        void setRecording(boolean r) { recording = r; invalidateSelf(); }

        @Override public void draw(Canvas c) {
            Rect b = getBounds();
            float s = Math.min(b.width(), b.height());
            float cx = b.exactCenterX(), cy = b.exactCenterY(), r = s * 0.5f;
            ring.setStrokeWidth(s * 0.08f);
            fill.setShadowLayer(s * 0.08f, 0, s * 0.03f, 0x88000000);
            // white backing circle
            Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG);
            bg.setColor(0x66000000);
            c.drawCircle(cx, cy, r * 0.96f, bg);
            c.drawCircle(cx, cy, r * 0.9f, ring);
            if (recording) {
                float h = s * 0.26f;
                c.drawRoundRect(cx - h, cy - h, cx + h, cy + h, s * 0.06f, s * 0.06f, fill);
            } else {
                c.drawCircle(cx, cy, s * 0.26f, fill);
            }
        }

        @Override public void setAlpha(int a) { fill.setAlpha(a); ring.setAlpha(a); }
        @Override public void setColorFilter(ColorFilter cf) { }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
}
