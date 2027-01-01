package venista.app.ui;

import android.app.Activity;
import android.app.Application;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.text.InputType;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;

import java.util.List;

import venista.app.asr.Asr;
import venista.app.asr.AsrEngine;

/**
 * A microphone button over whatever text field has the keyboard (comments, captions, messages,
 * bio, search...): tap, talk, and the words are typed in (tinyasr, on the phone, no network once
 * the model is downloaded). Tap again to stop.
 */
public final class DictationButton extends Overlay {
    private static final DictationButton INSTANCE = new DictationButton();

    private DictationButton() {}

    public static void start(Application application) {
        INSTANCE.install(application);
    }

    @Override protected boolean enabled(Activity a) {
        return Asr.enabled(a) && Asr.fieldButton(a);
    }

    @Override protected int sizeDp() {
        return 36;
    }

    @Override protected void anchors(Screen screen, List<View> out) {
        View f = screen.decor.findFocus();
        if (!(f instanceof EditText) || !f.isEnabled() || f.getWidth() < screen.dp(60)) return;
        int type = ((EditText) f).getInputType();
        int cls = type & InputType.TYPE_MASK_CLASS, var = type & InputType.TYPE_MASK_VARIATION;
        if (cls == InputType.TYPE_CLASS_NUMBER || cls == InputType.TYPE_CLASS_PHONE || cls == InputType.TYPE_CLASS_DATETIME) return;
        if (cls == InputType.TYPE_CLASS_TEXT && (var == InputType.TYPE_TEXT_VARIATION_PASSWORD
                || var == InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD || var == InputType.TYPE_TEXT_VARIATION_WEB_PASSWORD
                || var == InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS || var == InputType.TYPE_TEXT_VARIATION_URI)) return;
        out.add(f);
    }

    @Override protected ImageView create(Screen screen, View anchor) {
        final ImageView b = new ImageView(screen.activity);
        final MicDrawable mic = new MicDrawable();
        b.setImageDrawable(mic);
        b.setContentDescription("إملاء صوتي");
        b.setOnClickListener(v -> {
            Icons.pop(v);
            AsrEngine.toggle(screen.activity, (EditText) anchor, state -> mic.setState(state, b));
        });
        return b;
    }

    @Override protected boolean place(Screen screen, View anchor, int size, int[] out) {
        screen.locate(anchor, out);
        boolean rtl = anchor.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL;
        int x = rtl ? out[0] + screen.dp(6) : out[0] + anchor.getWidth() - size - screen.dp(6);
        int above = out[1] - size - screen.dp(4);
        // a tall multi-line field: inside its corner; otherwise just above it, clear of the send button
        out[1] = anchor.getHeight() > size * 3 || above < screen.dp(24) ? out[1] + screen.dp(6) : above;
        out[0] = x;
        return true;
    }

    /** Round dark button with a microphone; red while listening, dim while the model loads. */
    private static final class MicDrawable extends Drawable {
        private final Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG), fg = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path body = new Path();
        private int state;

        MicDrawable() {
            bg.setColor(0xE61A1F24);
            fg.setColor(0xFFFFFFFF);
            fg.setStrokeCap(Paint.Cap.ROUND);
        }

        void setState(int s, View host) {
            state = s;
            bg.setColor(s == AsrEngine.LISTENING ? 0xF0E5484D : s == AsrEngine.LOADING ? 0xE63A4550 : 0xE61A1F24);
            fg.setAlpha(s == AsrEngine.LOADING ? 140 : 255);
            invalidateSelf();
            host.setContentDescription(s == AsrEngine.LISTENING ? "إيقاف الإملاء" : "إملاء صوتي");
        }

        @Override public void draw(Canvas c) {
            float w = getBounds().width(), h = getBounds().height(), cx = w / 2f, cy = h / 2f, u = Math.min(w, h) / 36f;
            c.drawCircle(cx, cy, Math.min(w, h) / 2f, bg);
            fg.setStyle(Paint.Style.FILL);
            c.drawRoundRect(new RectF(cx - 4f * u, cy - 10f * u, cx + 4f * u, cy + 3f * u), 4f * u, 4f * u, fg);
            fg.setStyle(Paint.Style.STROKE);
            fg.setStrokeWidth(2f * u);
            body.reset();
            body.addArc(new RectF(cx - 7f * u, cy - 7f * u, cx + 7f * u, cy + 7f * u), 0f, 180f);
            c.drawPath(body, fg);
            c.drawLine(cx, cy + 7f * u, cx, cy + 11f * u, fg);
            c.drawLine(cx - 4f * u, cy + 11f * u, cx + 4f * u, cy + 11f * u, fg);
        }

        @Override public void setAlpha(int a) { }
        @Override public void setColorFilter(ColorFilter f) { }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
}
