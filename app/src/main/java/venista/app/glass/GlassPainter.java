package venista.app.glass;

import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.os.Build;

import androidx.annotation.RequiresApi;

/**
 * Draws one "liquid glass" capsule: the blurred backdrop seen through a lens that bends the picture
 * near the rim (an AGSL shader on Android 13+, plain blur below), a tint, and a lit rim.
 */
final class GlassPainter {
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint tint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint rim = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF box = new RectF();
    private final Matrix m = new Matrix();
    private final int[] loc = new int[2];
    private Object lens;
    private LinearGradient rimGradient;
    private float rimW = -1, rimH = -1;
    private BitmapShader shader;
    private Bitmap shaderBmp;

    GlassPainter() {
        rim.setStyle(Paint.Style.STROKE);
    }

    /** Draws a capsule of w×h at the canvas origin, looking through the shader set up in {@code m}. */
    private void shape(Canvas c, float w, float h, BitmapShader bs, float depth, boolean chroma,
                       int tintColor, float rimAlpha, float density) {
        box.set(0, 0, w, h);
        float rad = h / 2f;
        if (bs != null) {
            boolean done = false;
            if (Build.VERSION.SDK_INT >= 33 && depth > 0.5f) {
                try {
                    if (lens == null) lens = new Lens33();
                    ((Lens33) lens).apply(fill, bs, w, h, depth, chroma);
                    c.drawRoundRect(box, rad, rad, fill);
                    fill.setShader(null);
                    done = true;
                } catch (Throwable t) {
                    lens = null;
                }
            }
            if (!done) {
                fill.setShader(bs);
                c.drawRoundRect(box, rad, rad, fill);
                fill.setShader(null);
            }
        } else {
            tint.setColor(0x33FFFFFF);
            c.drawRoundRect(box, rad, rad, tint);
        }
        if (Color.alpha(tintColor) > 0) {
            tint.setColor(tintColor);
            c.drawRoundRect(box, rad, rad, tint);
        }
        if (rimAlpha > 0f) {
            if (rimGradient == null || rimW != w || rimH != h) {
                rimGradient = new LinearGradient(0, 0, w, h,
                        new int[]{0xCCFFFFFF, 0x00FFFFFF, 0x00FFFFFF, 0x80FFFFFF},
                        new float[]{0f, 0.35f, 0.65f, 1f}, Shader.TileMode.CLAMP);
                rimW = w;
                rimH = h;
            }
            rim.setShader(rimGradient);
            rim.setStrokeWidth(Math.max(1f, 1.2f * density));
            rim.setAlpha(Math.round(255 * Math.min(1f, rimAlpha)));
            float in = rim.getStrokeWidth() / 2f;
            box.inset(in, in);
            c.drawRoundRect(box, rad - in, rad - in, rim);
        }
    }

    private BitmapShader shaderFor(GlassBackdrop b) {
        if (b == null || b.bmp == null || b.bmp.isRecycled()) return null;
        if (shader == null || shaderBmp != b.bmp) {
            shader = new BitmapShader(b.bmp, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            shaderBmp = b.bmp;
        }
        return shader;
    }

    /** Glass over a screen-space backdrop (a picture of the screen behind {@code v}). */
    void draw(Canvas c, android.view.View v, GlassBackdrop b, float w, float h, float depth,
              boolean chroma, int tintColor, float rimAlpha) {
        BitmapShader bs = shaderFor(b);
        if (bs != null) {
            v.getLocationOnScreen(loc);
            m.setScale(b.scale, b.scale);
            m.postTranslate(b.left - loc[0], b.top - loc[1]);
            bs.setLocalMatrix(m);
        }
        shape(c, w, h, bs, depth, chroma, tintColor, rimAlpha, v.getResources().getDisplayMetrics().density);
    }

    /**
     * Glass over a picture the widget painted itself. {@code bmp} spans the widget's own area;
     * the capsule drawn at the canvas origin sits at (offX, offY) inside it.
     */
    void drawLocal(Canvas c, android.view.View v, Bitmap bmp, float bmpScale, float offX, float offY,
                   float w, float h, float depth, boolean chroma, int tintColor, float rimAlpha) {
        if (shader == null || shaderBmp != bmp) {
            shader = new BitmapShader(bmp, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            shaderBmp = bmp;
        }
        m.setScale(bmpScale, bmpScale);
        m.postTranslate(-offX, -offY);
        shader.setLocalMatrix(m);
        shape(c, w, h, shader, depth, chroma, tintColor, rimAlpha, v.getResources().getDisplayMetrics().density);
    }

    @RequiresApi(33)
    private static final class Lens33 {
        static final String SRC =
                "uniform shader img;\n"
              + "uniform float2 size;\n"
              + "uniform float depth;\n"
              + "uniform float chroma;\n"
              + "half4 main(float2 c) {\n"
              + "  float r = size.y * 0.5;\n"
              + "  float2 p = c - size * 0.5;\n"
              + "  float2 inner = size * 0.5 - float2(r, r);\n"
              + "  float2 q = abs(p) - inner;\n"
              + "  float d = length(max(q, float2(0.0, 0.0))) + min(max(q.x, q.y), 0.0) - r;\n"
              + "  float2 sg = float2(1.0, 1.0);\n"
              + "  if (p.x < 0.0) sg.x = -1.0;\n"
              + "  if (p.y < 0.0) sg.y = -1.0;\n"
              + "  float2 g = float2(0.0, 0.0);\n"
              + "  if (q.x > 0.0 && q.y > 0.0) { g = normalize(q) * sg; }\n"
              + "  else if (q.x > q.y) { g = float2(sg.x, 0.0); }\n"
              + "  else { g = float2(0.0, sg.y); }\n"
              + "  float t = clamp(-d / depth, 0.0, 1.0);\n"
              + "  float k = (1.0 - t) * (1.0 - t);\n"
              + "  float2 off = g * k * depth;\n"
              + "  half4 col = img.eval(c - off);\n"
              + "  if (chroma > 0.5) {\n"
              + "    col.r = img.eval(c - off * 1.15).r;\n"
              + "    col.b = img.eval(c - off * 0.85).b;\n"
              + "  }\n"
              + "  return col;\n"
              + "}\n";

        private final RuntimeShader rs = new RuntimeShader(SRC);

        void apply(Paint p, BitmapShader bs, float w, float h, float depth, boolean chroma) {
            rs.setInputShader("img", bs);
            rs.setFloatUniform("size", w, h);
            rs.setFloatUniform("depth", depth);
            rs.setFloatUniform("chroma", chroma ? 1f : 0f);
            p.setShader(rs);
        }
    }
}
