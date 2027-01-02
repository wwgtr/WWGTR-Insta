package venista.app.glass;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.widget.TextView;

/** Kyant0's LiquidButton: a capsule of glass that swells and lights up under the finger. */
public class LiquidButton extends TextView implements Runnable {
    private final GlassPainter painter = new GlassPainter();
    private final Spring press = new Spring(0f, 300f, 0.5f, 0.001f);
    private GlassBackdrop backdrop;
    private int tint = 0;
    private long last;
    private final float dp;

    public LiquidButton(Context c) {
        super(c);
        dp = c.getResources().getDisplayMetrics().density;
        setTextColor(Color.WHITE);
        setTextSize(14);
        setGravity(Gravity.CENTER);
        setPadding(Math.round(16 * dp), 0, Math.round(16 * dp), 0);
        setClickable(true);
        setBackground(null);
        setWillNotDraw(false);
    }

    public void setBackdrop(GlassBackdrop b) {
        backdrop = b;
        invalidate();
    }

    /** Colour laid over the glass (e.g. 0xBF0088FF for the blue accent button). 0 = clear glass. */
    public void setGlassTint(int argb) {
        tint = argb;
        invalidate();
    }

    @Override protected void onDraw(Canvas canvas) {
        if (GlassBackdrop.capturing) return;
        float w = getWidth(), h = getHeight();
        float p = press.value;
        float sc = 1f + p * (4f * dp / Math.max(1f, h));
        canvas.save();
        canvas.scale(sc, sc, w / 2f, h / 2f);
        painter.draw(canvas, this, backdrop, w, h, 12f * dp, false, tint != 0 ? tint : 0x1FFFFFFF, 0.9f);
        if (p > 0f) {
            // the "interactive highlight": a soft white wash that follows the press
            android.graphics.Paint wash = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
            wash.setColor(Color.argb(Math.round(40 * Math.min(1f, p)), 255, 255, 255));
            canvas.drawRoundRect(0, 0, w, h, h / 2f, h / 2f, wash);
        }
        super.onDraw(canvas);
        canvas.restore();
    }

    @Override public boolean onTouchEvent(MotionEvent e) {
        if (!isEnabled()) return false;
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                press.target = 1f;
                kick();
                getParent().requestDisallowInterceptTouchEvent(false);
                return true;
            case MotionEvent.ACTION_UP:
                press.target = 0f;
                kick();
                if (e.getX() >= 0 && e.getX() <= getWidth() && e.getY() >= 0 && e.getY() <= getHeight()) performClick();
                return true;
            case MotionEvent.ACTION_CANCEL:
                press.target = 0f;
                kick();
                return true;
            default:
                return true;
        }
    }

    @Override public boolean performClick() {
        return super.performClick();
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
        boolean more = press.step(dt);
        invalidate();
        if (more) postOnAnimation(this);
    }

    @Override protected void onDetachedFromWindow() {
        removeCallbacks(this);
        super.onDetachedFromWindow();
    }
}
