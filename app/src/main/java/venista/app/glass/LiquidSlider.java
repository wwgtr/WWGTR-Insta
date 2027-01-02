package venista.app.glass;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.view.MotionEvent;
import android.view.View;

/** Kyant0's LiquidSlider: a track that fills with the accent, and a thumb that becomes glass while held. */
public class LiquidSlider extends View implements Runnable {
    public interface Listener { void onChanged(int value, boolean fromUser); }

    private final float dp;
    private final GlassPainter painter = new GlassPainter();
    private final Spring press = new Spring(0f, 1000f, 1f, 0.001f);
    private final Spring shown = new Spring(0f, 700f, 1f, 0.0005f);
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private Bitmap scene;
    private Canvas sceneCanvas;
    private int min = 0, max = 100, step = 1, value;
    private int accent = 0xFF0088FF;
    private long last;
    private Listener listener;

    public LiquidSlider(Context c) {
        super(c);
        dp = c.getResources().getDisplayMetrics().density;
        setClickable(true);
    }

    public void setRange(int min, int max, int step) {
        this.min = min;
        this.max = Math.max(min + 1, max);
        this.step = Math.max(1, step);
        setValue(value, false);
    }

    public void setAccent(int argb) { accent = argb; invalidate(); }
    public void setListener(Listener l) { listener = l; }
    public int getValue() { return value; }

    public void setValue(int v, boolean fromUser) {
        int snapped = min + Math.round((Math.max(min, Math.min(max, v)) - min) / (float) step) * step;
        snapped = Math.max(min, Math.min(max, snapped));
        shown.target = (snapped - min) / (float) (max - min);
        boolean changed = snapped != value;
        value = snapped;
        kick();
        if (changed && listener != null) listener.onChanged(value, fromUser);
    }

    @Override protected void onMeasure(int w, int h) {
        int width = MeasureSpec.getMode(w) == MeasureSpec.UNSPECIFIED ? Math.round(240 * dp) : MeasureSpec.getSize(w);
        setMeasuredDimension(width, Math.round(44 * dp));
    }

    private float trackLeft() { return 22 * dp; }
    private float trackRight() { return getWidth() - 22 * dp; }

    private void paintScene(Canvas c, float s) {
        float th = 6 * dp, cy = getHeight() / 2f;
        float l = trackLeft() * s, r = trackRight() * s;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setColor(0x33787878);
        c.drawRoundRect(l, cy * s - th * s / 2f, r, cy * s + th * s / 2f, th * s / 2f, th * s / 2f, p);
        float x = l + (r - l) * shown.value;
        p.setColor(accent);
        c.drawRoundRect(l, cy * s - th * s / 2f, x, cy * s + th * s / 2f, th * s / 2f, th * s / 2f, p);
    }

    @Override protected void onDraw(Canvas canvas) {
        if (GlassBackdrop.capturing) return;
        paintScene(canvas, 1f);
        float p = press.value;
        float bw = 40 * dp, bh = 24 * dp, cy = getHeight() / 2f;
        float cx = trackLeft() + (trackRight() - trackLeft()) * shown.value;
        float scale = 1f + 0.25f * p;
        canvas.save();
        canvas.translate(cx, cy);
        canvas.scale(scale * (1f + 0.15f * p), scale);
        canvas.translate(-bw / 2f, -bh / 2f);
        if (p > 0.02f) {
            int s = 2;
            int w = Math.max(2, getWidth() / s), h = Math.max(2, getHeight() / s);
            if (scene == null || scene.getWidth() != w || scene.getHeight() != h) {
                scene = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
                sceneCanvas = new Canvas(scene);
            }
            scene.eraseColor(Color.TRANSPARENT);
            paintScene(sceneCanvas, 1f / s);
            painter.drawLocal(canvas, this, scene, s, cx - bw / 2f, cy - bh / 2f, bw, bh, 5f * dp * p, true, 0x14FFFFFF, p);
        }
        paint.setColor(Color.argb(Math.round(255 * (1f - p)), 255, 255, 255));
        if (p < 0.99f) canvas.drawRoundRect(0, 0, bw, bh, bh / 2f, bh / 2f, paint);
        canvas.restore();
    }

    private void fromX(float x) {
        float f = (x - trackLeft()) / Math.max(1f, trackRight() - trackLeft());
        setValue(Math.round(min + Math.max(0f, Math.min(1f, f)) * (max - min)), true);
    }

    @Override public boolean onTouchEvent(MotionEvent e) {
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                getParent().requestDisallowInterceptTouchEvent(true);
                press.target = 1f;
                fromX(e.getX());
                return true;
            case MotionEvent.ACTION_MOVE:
                fromX(e.getX());
                return true;
            default:
                press.target = 0f;
                kick();
                return true;
        }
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
        boolean a = shown.step(dt), b = press.step(dt);
        invalidate();
        if (a || b) postOnAnimation(this);
    }

    @Override protected void onDetachedFromWindow() {
        removeCallbacks(this);
        super.onDetachedFromWindow();
    }
}
