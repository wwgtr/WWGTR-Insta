package venista.app.glass;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.view.MotionEvent;
import android.view.View;

/** Kyant0's LiquidToggle: a green track and a thumb that turns into a lens of glass while held. */
public class LiquidToggle extends View implements Runnable {
    public interface Listener { void onChanged(boolean on); }

    private final float dp;
    private final GlassPainter painter = new GlassPainter();
    private final Spring fraction = new Spring(0f, 1000f, 1f, 0.001f);
    private final Spring press = new Spring(0f, 1000f, 1f, 0.001f);
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private Bitmap track;
    private Canvas trackCanvas;
    private boolean on;
    private boolean dragged;
    private float downX, downFraction;
    private long last;
    private Listener listener;
    private int accent = 0xFF34C759;
    private int trackOff = 0x33787878;

    public LiquidToggle(Context c) {
        super(c);
        dp = c.getResources().getDisplayMetrics().density;
        setClickable(true);
    }

    public void setAccent(int argb) { accent = argb; invalidate(); }
    public void setListener(Listener l) { listener = l; }
    public boolean isOn() { return on; }

    public void setOn(boolean v) {
        on = v;
        fraction.target = v ? 1f : 0f;
        kick();
    }

    @Override protected void onMeasure(int w, int h) {
        setMeasuredDimension(Math.round(64 * dp) + Math.round(8 * dp), Math.round(28 * dp) + Math.round(10 * dp));
    }

    private static int lerp(int a, int b, float t) {
        return Color.argb(
                Math.round(Color.alpha(a) + (Color.alpha(b) - Color.alpha(a)) * t),
                Math.round(Color.red(a) + (Color.red(b) - Color.red(a)) * t),
                Math.round(Color.green(a) + (Color.green(b) - Color.green(a)) * t),
                Math.round(Color.blue(a) + (Color.blue(b) - Color.blue(a)) * t));
    }

    @Override protected void onDraw(Canvas canvas) {
        if (GlassBackdrop.capturing) return;
        float tw = 64 * dp, th = 28 * dp;
        float ox = (getWidth() - tw) / 2f, oy = (getHeight() - th) / 2f;
        float f = fraction.value, p = press.value;
        int col = lerp(trackOff, accent, Math.max(0f, Math.min(1f, f)));
        paint.setColor(col);
        canvas.drawRoundRect(ox, oy, ox + tw, oy + th, th / 2f, th / 2f, paint);

        float bw = 40 * dp, bh = 24 * dp, pad = 2 * dp, travel = tw - bw - 2 * pad;
        float scale = 1f + 0.5f * p * 0.5f;
        float cx = ox + pad + bw / 2f + travel * f;
        float cy = oy + th / 2f;
        canvas.save();
        canvas.translate(cx, cy);
        canvas.scale(scale * (1f + 0.2f * p), scale);
        canvas.translate(-bw / 2f, -bh / 2f);
        if (p > 0.02f) {
            // the track, painted small, is what the thumb's lens bends
            int s = 2;
            int bwPx = Math.max(2, Math.round(getWidth() / (float) s)), bhPx = Math.max(2, Math.round(getHeight() / (float) s));
            if (track == null || track.getWidth() != bwPx || track.getHeight() != bhPx) {
                track = Bitmap.createBitmap(bwPx, bhPx, Bitmap.Config.ARGB_8888);
                trackCanvas = new Canvas(track);
            }
            track.eraseColor(Color.TRANSPARENT);
            trackCanvas.save();
            trackCanvas.scale(1f / s, 1f / s);
            Paint tp = new Paint(Paint.ANTI_ALIAS_FLAG);
            tp.setColor(col);
            trackCanvas.drawRoundRect(ox, oy, ox + tw, oy + th, th / 2f, th / 2f, tp);
            trackCanvas.restore();
            painter.drawLocal(canvas, this, track, s, cx - bw / 2f, cy - bh / 2f, bw, bh, 5f * dp * p, true, 0x14FFFFFF, p);
        }
        // at rest the thumb is plain white; it fades out as the glass takes over
        paint.setColor(Color.argb(Math.round(255 * (1f - p)), 255, 255, 255));
        if (p < 0.99f) canvas.drawRoundRect(0, 0, bw, bh, bh / 2f, bh / 2f, paint);
        canvas.restore();
    }

    @Override public boolean onTouchEvent(MotionEvent e) {
        float travelPx = 20 * dp;
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                downX = e.getX();
                downFraction = fraction.target;
                dragged = false;
                press.target = 1f;
                getParent().requestDisallowInterceptTouchEvent(true);
                kick();
                return true;
            case MotionEvent.ACTION_MOVE: {
                float dx = e.getX() - downX;
                if (Math.abs(dx) > 2 * dp) dragged = true;
                if (dragged) {
                    boolean rtl = getLayoutDirection() == View.LAYOUT_DIRECTION_RTL;
                    float f = downFraction + (rtl ? -dx : dx) / travelPx;
                    fraction.target = Math.max(0f, Math.min(1f, f));
                    kick();
                }
                return true;
            }
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL: {
                boolean next = dragged ? fraction.target >= 0.5f : !on;
                if (e.getActionMasked() == MotionEvent.ACTION_CANCEL) next = on;
                press.target = 0f;
                set(next, e.getActionMasked() == MotionEvent.ACTION_UP);
                return true;
            }
            default:
                return true;
        }
    }

    private void set(boolean v, boolean notify) {
        boolean changed = v != on;
        on = v;
        fraction.target = v ? 1f : 0f;
        kick();
        if (changed && notify && listener != null) listener.onChanged(v);
    }

    private void kick() {
        last = System.nanoTime();
        removeCallbacks(this);
        postOnAnimation(this);
    }

    @Override public void run() {
        long now = System.nanoTime();
        float dt = (now - last) / 1e9f;
        last = now;
        boolean a = fraction.step(dt), b = press.step(dt);
        invalidate();
        if (a || b) postOnAnimation(this);
    }

    @Override protected void onDetachedFromWindow() {
        removeCallbacks(this);
        super.onDetachedFromWindow();
    }
}
