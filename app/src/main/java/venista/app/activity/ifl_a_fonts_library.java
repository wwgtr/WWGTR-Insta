package venista.app.activity;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ContentValues;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.provider.MediaStore;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.text.DateFormat;
import java.util.Date;
import java.util.List;

import venista.app.font.FontLibrary;
import venista.app.font.FontManager;

/**
 * Every font / emoji set already downloaded from the store, kept on the phone: shown with a live
 * sample drawn from the real file, and each one can be applied (as the main/Arabic font, as the
 * English font, or as the emoji), exported to Downloads, or deleted.
 */
public class ifl_a_fonts_library extends Activity {
    private static final int BG = 0xFF0C1014, CARD = 0xFF1A1F24, LABEL = 0xFFA8B0B8, BLUE = 0xFF0095F6, RED = 0xFFE5484D, GREEN = 0xFF2ECC71;

    private LinearLayout list;

    @Override protected void onCreate(Bundle b) {
        setTheme(android.R.style.Theme_DeviceDefault_NoActionBar);
        super.onCreate(b);
        ScrollView sv = new ScrollView(this);
        sv.setBackgroundColor(BG);
        list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(dp(16), dp(40), dp(16), dp(24));
        sv.addView(list);
        setContentView(sv);
        render();
    }

    private void render() {
        list.removeAllViews();
        list.addView(text("الخطوط والإيموجي المحمّلة", 22, Color.WHITE, true));
        TextView d = text("كل شي نزّلته من المتجر محفوظ هنا — طبّقه بدون إنترنت، صدّره أو احذفه.", 13, LABEL, false);
        d.setPadding(0, dp(6), 0, dp(12));
        list.addView(d);
        List<FontLibrary.Entry> all = FontLibrary.list(this);
        if (all.isEmpty()) {
            list.addView(text("ماكو شي محمّل لحد الآن — نزّل خطوط من «متجر الخطوط والإيموجي» أول.", 14, LABEL, false));
            return;
        }
        for (FontLibrary.Entry e : all) list.addView(card(e), cardLp());
    }

    private LinearLayout.LayoutParams cardLp() {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = dp(12);
        return lp;
    }

    private View card(final FontLibrary.Entry e) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(14), dp(12), dp(14), dp(12));
        GradientDrawable g = new GradientDrawable();
        g.setColor(CARD);
        g.setCornerRadius(dp(14));
        card.setBackground(g);

        File f = e.file(this);
        boolean active = e.emoji ? same(f, FontManager.emojiFileNow())
                : same(f, FontManager.textFileNow()) || same(f, FontManager.latinFileNow());
        String title = e.name + (active ? "  ✓ مفعّل" : "");
        card.addView(text(title, 16, active ? GREEN : Color.WHITE, true));
        String meta = (e.emoji ? "إيموجي" : "خط") + " • " + (e.size / 1024) + " KB • "
                + DateFormat.getDateInstance(DateFormat.MEDIUM).format(new Date(e.addedAt))
                + (e.by.isEmpty() ? "" : " • " + e.by);
        card.addView(text(meta, 11, LABEL, false));

        // live sample from the real file — no network, no preview picture needed
        TextView sample = text(e.emoji ? "😀 ❤️ 👍 🔥 😂" : "Aa 123  نص عربي جميل", 26, Color.WHITE, false);
        sample.setPadding(0, dp(10), 0, dp(10));
        try { sample.setTypeface(Typeface.createFromFile(f)); } catch (Throwable ignored) { }
        card.addView(sample);

        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.START);
        if (e.emoji) {
            row.addView(btn("تطبيق", BLUE, v -> apply(e, 0)), btnLp());
        } else {
            row.addView(btn("تطبيق (عربي/موحّد)", BLUE, v -> apply(e, 0)), btnLp());
            row.addView(btn("للإنكليزي", BLUE, v -> apply(e, 1)), btnLp());
        }
        card.addView(row);
        LinearLayout row2 = new LinearLayout(this);
        row2.setOrientation(LinearLayout.HORIZONTAL);
        row2.addView(btn("تصدير للتنزيلات", 0xFF3A4550, v -> export(e)), btnLp());
        row2.addView(btn("حذف", RED, v -> confirmDelete(e)), btnLp());
        LinearLayout.LayoutParams r2 = new LinearLayout.LayoutParams(-1, -2);
        r2.topMargin = dp(6);
        card.addView(row2, r2);
        return card;
    }

    private static boolean same(File a, File b) {
        if (a == null || b == null) return false;
        if (a.length() != b.length()) return false;
        try (FileInputStream x = new FileInputStream(a); FileInputStream y = new FileInputStream(b)) {
            byte[] p = new byte[8192], q = new byte[8192];
            int n;
            while ((n = x.read(p)) > 0) {
                int got = 0;
                while (got < n) { int r = y.read(q, got, n - got); if (r < 0) return false; got += r; }
                for (int i = 0; i < n; i++) if (p[i] != q[i]) return false;
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private LinearLayout.LayoutParams btnLp() {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        lp.rightMargin = dp(8);
        return lp;
    }

    private TextView btn(String label, int color, View.OnClickListener l) {
        TextView t = text(label, 13, Color.WHITE, true);
        t.setGravity(Gravity.CENTER);
        t.setPadding(dp(14), dp(8), dp(14), dp(8));
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(dp(10));
        t.setBackground(g);
        t.setOnClickListener(l);
        return t;
    }

    /** kind: 0 = main text (Arabic / unified) or emoji, 1 = English font. */
    private void apply(final FontLibrary.Entry e, final int kind) {
        new Thread(() -> {
            File f = e.file(this);
            FontManager.Result r = kind == 1 ? FontManager.chooseLatinFile(this, f) : FontManager.chooseFile(this, f, e.emoji);
            runOnUiThread(() -> {
                String m;
                switch (r) {
                    case OK: m = "انطبّق ✓"; break;
                    case NOT_A_FONT: m = "الملف مو خط صالح"; break;
                    case TOO_BIG: m = "الملف كبير جدًا"; break;
                    case NEEDS_TEXT_BASE: m = "اختار خط نص أول قبل هذا الإيموجي"; break;
                    default: m = "صار خطأ"; break;
                }
                Toast.makeText(this, m, Toast.LENGTH_LONG).show();
                render();
            });
        }, "IflFontLibApply").start();
    }

    private void confirmDelete(final FontLibrary.Entry e) {
        new AlertDialog.Builder(this)
                .setMessage("حذف «" + e.name + "» من الجهاز؟")
                .setPositiveButton("حذف", (d, w) -> { FontLibrary.remove(this, e); render(); })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void export(final FontLibrary.Entry e) {
        new Thread(() -> {
            boolean ok = false;
            try {
                String name = e.name.replaceAll("[^\\p{L}\\p{N} ._-]", "").trim();
                if (name.isEmpty()) name = "font";
                name += e.emoji ? "-emoji.ttf" : ".ttf";
                File src = e.file(this);
                OutputStream out;
                if (Build.VERSION.SDK_INT >= 29) {
                    ContentValues cv = new ContentValues();
                    cv.put(MediaStore.Downloads.DISPLAY_NAME, name);
                    cv.put(MediaStore.Downloads.MIME_TYPE, "application/octet-stream");
                    cv.put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS + "/VenistaFonts");
                    Uri u = getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, cv);
                    out = u == null ? null : getContentResolver().openOutputStream(u);
                } else {
                    File dir = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), "VenistaFonts");
                    dir.mkdirs();
                    out = new FileOutputStream(new File(dir, name));
                }
                if (out != null) {
                    try (FileInputStream in = new FileInputStream(src); OutputStream o = out) {
                        byte[] buf = new byte[64 * 1024];
                        int n;
                        while ((n = in.read(buf)) > 0) o.write(buf, 0, n);
                    }
                    ok = true;
                }
            } catch (Throwable ignored) { }
            final boolean done = ok;
            runOnUiThread(() -> Toast.makeText(this, done ? "انحفظت نسخة بـ التنزيلات/VenistaFonts" : "فشل التصدير", Toast.LENGTH_LONG).show());
        }, "IflFontLibExport").start();
    }

    private TextView text(String s, int sp, int color, boolean bold) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextSize(sp);
        t.setTextColor(color);
        if (bold) t.setTypeface(t.getTypeface(), Typeface.BOLD);
        return t;
    }

    private int dp(int v) { return Math.round(v * getResources().getDisplayMetrics().density); }
}
