package venista.app.glass;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.PixelCopy;
import android.view.View;

/**
 * What the glass looks through: a small, pre-blurred picture of whatever is behind it, plus where
 * on the screen that picture sits. Taken once (or refreshed on demand), never per frame.
 */
public final class GlassBackdrop {
    /** True while a view tree is being painted into a backdrop, so glass can skip painting itself. */
    static volatile boolean capturing;

    public interface Callback { void done(GlassBackdrop b); }

    final Bitmap bmp;
    /** screen pixels per bitmap pixel */
    final float scale;
    final int left, top;

    private GlassBackdrop(Bitmap bmp, float scale, int left, int top) {
        this.bmp = bmp;
        this.scale = scale;
        this.left = left;
        this.top = top;
    }

    static GlassBackdrop of(Bitmap full, int left, int top) {
        int target = 72;
        float f = Math.max(1f, Math.max(full.getWidth(), full.getHeight()) / (float) target);
        int w = Math.max(2, Math.round(full.getWidth() / f)), h = Math.max(2, Math.round(full.getHeight() / f));
        Bitmap small = Bitmap.createScaledBitmap(full, w, h, true);
        blur(small, 2);
        blur(small, 2);
        return new GlassBackdrop(small, full.getWidth() / (float) w, left, top);
    }

    /** Copies the pixels of the activity window under {@code screenRect} (the glass itself is not in it). */
    public static void captureWindow(Activity a, Rect screenRect, Callback cb) {
        try {
            View decor = a.getWindow().getDecorView();
            int[] loc = new int[2];
            decor.getLocationOnScreen(loc);
            Rect r = new Rect(screenRect);
            r.offset(-loc[0], -loc[1]);
            r.intersect(0, 0, decor.getWidth(), decor.getHeight());
            if (r.width() < 2 || r.height() < 2) return;
            final Bitmap full = Bitmap.createBitmap(r.width(), r.height(), Bitmap.Config.ARGB_8888);
            final int sx = r.left + loc[0], sy = r.top + loc[1];
            if (Build.VERSION.SDK_INT < 26) return;
            PixelCopy.request(a.getWindow(), r, full, res -> {
                if (res == PixelCopy.SUCCESS) {
                    try { cb.done(of(full, sx, sy)); } catch (Throwable ignored) { }
                }
            }, new Handler(Looper.getMainLooper()));
        } catch (Throwable ignored) { }
    }

    /** Paints {@code root} (minus any glass views) into a backdrop for the area {@code target} covers. */
    public static GlassBackdrop fromView(View root, View target) {
        try {
            int w = target.getWidth(), h = target.getHeight();
            if (w < 2 || h < 2) return null;
            int[] tl = new int[2], rl = new int[2];
            target.getLocationOnScreen(tl);
            root.getLocationOnScreen(rl);
            float f = Math.max(1f, Math.max(w, h) / 160f);
            int bw = Math.max(2, Math.round(w / f)), bh = Math.max(2, Math.round(h / f));
            Bitmap full = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(full);
            c.scale(1f / f, 1f / f);
            c.translate(rl[0] - tl[0], rl[1] - tl[1]);
            capturing = true;
            try { root.draw(c); } finally { capturing = false; }
            Bitmap small = full;
            blur(small, 2);
            blur(small, 2);
            return new GlassBackdrop(small, f, tl[0], tl[1]);
        } catch (Throwable t) {
            capturing = false;
            return null;
        }
    }

    /** Cheap box blur on a small bitmap, in place. */
    static void blur(Bitmap b, int radius) {
        int w = b.getWidth(), h = b.getHeight();
        int[] px = new int[w * h], tmp = new int[w * h];
        b.getPixels(px, 0, w, 0, 0, w, h);
        pass(px, tmp, w, h, radius, true);
        pass(tmp, px, w, h, radius, false);
        b.setPixels(px, 0, w, 0, 0, w, h);
    }

    private static void pass(int[] src, int[] dst, int w, int h, int r, boolean horizontal) {
        int lines = horizontal ? h : w, len = horizontal ? w : h;
        for (int l = 0; l < lines; l++) {
            for (int i = 0; i < len; i++) {
                int a = 0, rr = 0, g = 0, bb = 0, n = 0;
                for (int k = -r; k <= r; k++) {
                    int j = i + k;
                    if (j < 0 || j >= len) continue;
                    int p = horizontal ? src[l * w + j] : src[j * w + l];
                    a += p >>> 24; rr += (p >> 16) & 255; g += (p >> 8) & 255; bb += p & 255; n++;
                }
                int o = ((a / n) << 24) | ((rr / n) << 16) | ((g / n) << 8) | (bb / n);
                if (horizontal) dst[l * w + i] = o; else dst[i * w + l] = o;
            }
        }
    }
}
