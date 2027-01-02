package venista.app.glass;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.view.MotionEvent;
import android.view.View;

/**
 * Kyant0's LiquidBottomTabs: a glass bar of tabs with a glass indicator that slides to the chosen
 * tab on a spring and swells into a lens (bending the labels under it) while it is held or dragged.
 */
public class LiquidBottomTabs extends View implements Runnable {
    public interface Listener { void onSelected(int index); }

    private final float dp;
    private final GlassPainter painter = new GlassPainter();
    private final GlassPainter barPainter = new GlassPainter();
    private final Spring pos = new Spring(0f, 500f, 0.8f, 0.0005f);
    private final Spring press = new Spring(0f, 1000f, 1f, 0.001f);
    private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private String[] labels = new String[0];
    private int selected;
    private int accent = 0xFF0088FF;
    private GlassBackdrop backdrop;
    private Bitmap scene;
    private Canvas sceneCanvas;
    private Listener listener;
    private long last;

    public LiquidBottomTabs(Context c) {
        super(c);
        dp = c.getResources().getDisplayMetrics().density;
        setClickable(true);
        text.setTextAlign(Paint.Align.CENTER);
        text.setTextSize(13 * dp);
        text.setTypeface(Typeface.DEFAULT_BOLD);
    }

    public void setTabs(String[] names, int selected) {
        labels = names;
        this.selected = Math.max(0, Math.min(names.length - 1, selected));
        pos.value = pos.target = this.selected;
        requestLayout();
        invalidate();
    }

    public void setAccent(int argb) { accent = argb; invalidate(); }
    public void setListener(Listener l) { listener = l; }
    public void setBackdrop(GlassBackdrop b) { backdrop = b; invalidate(); }
    public int getSelected() { return selected; }

    @Override protected void onMeasure(int w, int h) {
        int width = MeasureSpec.getMode(w) == MeasureSpec.UNSPECIFIED ? Math.round(320 * dp) : MeasureSpec.getSize(w);
        setMeasuredDimension(width, Math.round(56 * dp));
    }

    private float cell() { return (getWidth() - 8 * dp) / Math.max(1, labels.length); }

    private boolean rtl() { return getLayoutDirection() == View.LAYOUT_DIRECTION_RTL; }

    /** Centre x of the visual slot for tab position {@code i} (fractional while sliding). */
    private float slotX(float i) {
        float c = cell();
        float x = 4 * dp + c * (i + 0.5f);
        return rtl() ? getWidth() - x : x;
    }

    private void paintScene(Canvas c, float s, float lens) {
        float w = getWidth() * s, h = getHeight() * s;
        fill.setColor(0x40202830);
        c.drawRoundRect(0, 0, w, h, h / 2f, h / 2f, fill);
        text.setTextSize(13 * dp * s);
        float base = h / 2f - (text.ascent() + text.descent()) / 2f;
        for (int i = 0; i < labels.length; i++) {
            float dist = Math.min(1f, Math.abs(pos.value - i));
            text.setColor(lerp(accent, 0xFFE6EAEE, dist));
            c.drawText(labels[i], slotX(i) * s, base, text);
        }
    }

    private static int lerp(int a, int b, float t) {
        return Color.argb(255,
                Math.round(Color.red(a) + (Color.red(b) - Color.red(a)) * t),
                Math.round(Color.green(a) + (Color.green(b) - Color.green(a)) * t),
                Math.round(Color.blue(a) + (Color.blue(b) - Color.blue(a)) * t));
    }

    @Override protected void onDraw(Canvas canvas) {
        if (GlassBackdrop.capturing || labels.length == 0) return;
        float w = getWidth(), h = getHeight();
        float p = press.value;
        // the bar itself: glass over whatever is behind the view
        barPainter.draw(canvas, this, backdrop, w, h, 10f * dp, false, 0x30202830, 0.8f);
        paintScene(canvas, 1f, p);
        float iw = cell() * (1f + 0.12f * p), ih = h - 8 * dp + 4 * dp * p;
        float cx = slotX(pos.value), cy = h / 2f;
        if (iw < 1f) return;
        canvas.save();
        canvas.translate(cx - iw / 2f, cy - ih / 2f);
        int s = 2;
        int sw = Math.max(2, getWidth() / s), sh = Math.max(2, getHeight() / s);
        if (scene == null || scene.getWidth() != sw || scene.getHeight() != sh) {
            scene = Bitmap.createBitmap(sw, sh, Bitmap.Config.ARGB_8888);
            sceneCanvas = new Canvas(scene);
        }
        scene.eraseColor(Color.TRANSPARENT);
        paintScene(sceneCanvas, 1f / s, p);
        painter.drawLocal(canvas, this, scene, s, cx - iw / 2f, cy - ih / 2f, iw, ih, (4f + 6f * p) * dp, true,
                Color.argb(Math.round(40 + 40 * (1f - p)), 255, 255, 255), 1f);
        canvas.restore();
    }

    private int indexAt(float x) {
        float c = cell();
        float rel = rtl() ? (getWidth() - x) : x;
        int i = (int) ((rel - 4 * dp) / c);
        return Math.max(0, Math.min(labels.length - 1, i));
    }

    @Override public boolean onTouchEvent(MotionEvent e) {
        if (labels.length == 0) return false;
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                getParent().requestDisallowInterceptTouchEvent(true);
                press.target = 1f;
                pos.target = indexAt(e.getX());
                kick();
                return true;
            case MotionEvent.ACTION_MOVE:
                pos.target = indexAt(e.getX());
                kick();
                return true;
            case MotionEvent.ACTION_UP: {
                press.target = 0f;
                int i = indexAt(e.getX());
                pos.target = i;
                boolean changed = i != selected;
                selected = i;
                kick();
                if (changed && listener != null) listener.onSelected(i);
                return true;
            }
            default:
                press.target = 0f;
                pos.target = selected;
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
        boolean a = pos.step(dt), b = press.step(dt);
        invalidate();
        if (a || b) postOnAnimation(this);
    }

    @Override protected void onDetachedFromWindow() {
        removeCallbacks(this);
        super.onDetachedFromWindow();
    }
}
