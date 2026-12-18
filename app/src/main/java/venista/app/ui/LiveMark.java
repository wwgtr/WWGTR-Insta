package venista.app.ui;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/**
 * A small "live" marker drawn before the name of an account Instagram showed us is currently
 * broadcasting. A red dot with a soft halo and a thin white rim, so it reads as "live now" next
 * to the username in search results and lists. Purely a picture — it carries no state and never
 * touches the network or the database.
 */
public final class LiveMark {

    private LiveMark() {}

    public static final class Dot extends Drawable {
        private final Paint halo = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint rim = new Paint(Paint.ANTI_ALIAS_FLAG);

        public Dot() {
            fill.setColor(0xFFF11E3A); // instagram live red
            rim.setStyle(Paint.Style.STROKE);
            rim.setColor(0xFFFFFFFF);
        }

        @Override public void draw(Canvas c) {
            float w = getBounds().width(), h = getBounds().height();
            float cx = getBounds().left + w / 2f, cy = getBounds().top + h / 2f;
            float r = Math.min(w, h) / 2f;
            // soft halo so it stands out on any background
            halo.setShader(new RadialGradient(cx, cy, r, 0x55F11E3A, 0x00F11E3A, Shader.TileMode.CLAMP));
            c.drawCircle(cx, cy, r, halo);
            // solid dot, a touch smaller than the halo
            float dr = r * 0.6f;
            c.drawCircle(cx, cy, dr, fill);
            // thin white rim around the dot
            rim.setStrokeWidth(Math.max(r * 0.12f, 1f));
            c.drawCircle(cx, cy, dr, rim);
        }

        @Override public void setAlpha(int alpha) { fill.setAlpha(alpha); rim.setAlpha(alpha); halo.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter cf) { }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
}
