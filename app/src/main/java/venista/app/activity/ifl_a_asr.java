package venista.app.activity;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import venista.app.asr.Asr;
import venista.app.asr.AsrEngine;
import venista.app.asr.AsrLangs;
import venista.app.asr.AsrModels;
import venista.app.asr.T;

/**
 * Everything about voice dictation in one place: on/off, language, the Arabic dialect, the model
 * download (with a progress bar), speed against accuracy, and a box to try it in.
 */
public class ifl_a_asr extends Activity {
    private static final int BG = 0xFF0C1014, CARD = 0xFF1A1F24, LABEL = 0xFFA8B0B8, BLUE = 0xFF0095F6,
            RED = 0xFFE5484D, GREEN = 0xFF2ECC71;
    private static final int REQ_MIC = 7742;

    private LinearLayout root;
    private EditText trial;
    private TextView trialButton;

    @Override protected void onCreate(Bundle b) {
        setTheme(android.R.style.Theme_DeviceDefault_NoActionBar);
        super.onCreate(b);
        ScrollView sv = new ScrollView(this);
        sv.setBackgroundColor(BG);
        sv.setFillViewport(true);
        root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(16), dp(40), dp(16), dp(28));
        sv.addView(root);
        setContentView(sv);
        render();
    }

    @Override protected void onResume() {
        super.onResume();
        AsrModels.setListener(this::render);
    }

    @Override protected void onPause() {
        super.onPause();
        AsrModels.setListener(null);
    }

    private String t(String ar, String en) { return T.t(this, ar, en); }

    private void render() {
        // keep what was typed in the trial box across redraws
        String typed = trial == null ? "" : trial.getText().toString();
        root.removeAllViews();
        glass.clear();
        root.addView(text(t("الإملاء الصوتي", "Voice dictation"), 24, Color.WHITE, true));
        TextView d = text(t("يحوّل كلامك لنص بدون إنترنت (بعد تنزيل النموذج). يشتغل بزر المايك بالخاص وبكل حقول الكتابة.",
                "Turns speech into text offline (after the model is downloaded). Works from the chat's mic button and in every text field."), 13, LABEL, false);
        d.setPadding(0, dp(6), 0, dp(12));
        root.addView(d);

        // ---- switches
        LinearLayout sw = card();
        sw.addView(switchRow(t("تشغيل الإملاء الصوتي", "Enable dictation"), Asr.enabled(this), on -> Asr.setEnabled(this, on)));
        sw.addView(switchRow(t("زر المايك فوق حقول الكتابة", "Mic button over text fields"), Asr.fieldButton(this), on -> Asr.setFieldButton(this, on)));
        root.addView(sw, lp());

        // ---- language + dialect
        final AsrLangs.Lang lang = AsrLangs.find(Asr.lang(this));
        LinearLayout lg = card();
        lg.addView(choiceRow(t("لغة الإملاء", "Language"), t(lang.ar, lang.en), this::pickLanguage));
        if ("ar".equals(lang.code))
            lg.addView(choiceRow(t("اللهجة", "Dialect"), AsrLangs.dialectName(Asr.dialect(this), T.arabic(this)), this::pickDialect));
        root.addView(lg, lp());

        // ---- the model
        root.addView(modelCard(lang), lp());

        // ---- speed / memory
        LinearLayout q = card();
        q.addView(choiceRow(t("الدقة والسرعة", "Speed / accuracy"), beamName(Asr.beam(this)), this::pickBeam));
        q.addView(maxRow());
        q.addView(choiceRow(t("إبقاء النموذج بالذاكرة", "Keep model in memory"), keepName(Asr.keepSeconds(this)), this::pickKeep));
        root.addView(q, lp());

        // ---- microphone + trial
        LinearLayout m = card();
        final boolean granted = checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED;
        TextView perm = text(t("إذن المايك: ", "Microphone permission: ") + (granted ? t("مسموح ✓", "allowed ✓") : t("غير مسموح", "not allowed")),
                14, granted ? GREEN : RED, false);
        m.addView(perm);
        if (!granted) {
            venista.app.glass.LiquidButton allow = button(t("اسمح للمايك", "Allow microphone"), BLUE);
            allow.setOnClickListener(v -> requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, REQ_MIC));
            m.addView(allow, btnLp());
        }
        trial = new EditText(this);
        trial.setHint(t("جرّب الإملاء هنا", "Try dictation here"));
        trial.setHintTextColor(LABEL);
        trial.setTextColor(Color.WHITE);
        trial.setMinLines(3);
        trial.setGravity(Gravity.TOP | Gravity.START);
        trial.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        trial.setText(typed);
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(-1, -2);
        tl.topMargin = dp(10);
        m.addView(trial, tl);
        trialButton = button(t("ابدأ الإملاء", "Start dictation"), GREEN);
        trialButton.setOnClickListener(v -> AsrEngine.toggle(this, trial, state -> trialButton.setText(
                state == AsrEngine.IDLE ? t("ابدأ الإملاء", "Start dictation")
                        : state == AsrEngine.LOADING ? t("جاري التجهيز…", "Getting ready…") : t("إيقاف", "Stop"))));
        m.addView(trialButton, btnLp());
        root.addView(m, lp());
        root.post(() -> {
            View decor = getWindow().getDecorView();
            for (venista.app.glass.LiquidButton l : glass) l.setBackdrop(venista.app.glass.GlassBackdrop.fromView(decor, l));
        });
    }

    // ---- the model card with its progress bar ------------------------------------------------------

    private View modelCard(AsrLangs.Lang lang) {
        final String model = lang.model;
        LinearLayout c = card();
        boolean ready = AsrModels.ready(this, model);
        boolean busy = AsrModels.downloading();
        boolean mine = busy && model.equals(AsrModels.downloadingModel());
        c.addView(text(t("نموذج الصوت", "Speech model") + "  (" + model + ")", 16, Color.WHITE, true));
        String status;
        if (mine) status = t("جاري التنزيل… ", "Downloading… ") + AsrModels.percent() + "%";
        else if (ready) status = t("منزّل ✓  ", "Downloaded ✓  ") + (AsrModels.sizeOnDisk(this, model) / (1024 * 1024)) + " MB";
        else status = t("غير منزّل (~30–38 ميغا)", "Not downloaded (~30–38 MB)");
        TextView st = text(status, 14, ready && !mine ? GREEN : LABEL, false);
        st.setPadding(0, dp(4), 0, dp(6));
        c.addView(st);
        if (mine || busy) {
            ProgressBar bar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
            bar.setMax(100);
            bar.setProgress(mine ? AsrModels.percent() : 0);
            bar.getProgressDrawable().setColorFilter(BLUE, android.graphics.PorterDuff.Mode.SRC_IN);
            c.addView(bar, new LinearLayout.LayoutParams(-1, dp(10)));
        }
        String err = AsrModels.lastError();
        if (!busy && !err.isEmpty() && !ready) c.addView(text(t("فشل التنزيل: ", "Download failed: ") + err, 13, RED, false));
        if (mine) {
            venista.app.glass.LiquidButton cancel = button(t("إلغاء التنزيل", "Cancel download"), RED);
            cancel.setOnClickListener(v -> AsrModels.cancel());
            c.addView(cancel, btnLp());
        } else if (!ready) {
            venista.app.glass.LiquidButton get = button(t("تنزيل النموذج", "Download model"), BLUE);
            get.setEnabled(!busy);
            get.setAlpha(busy ? 0.5f : 1f);
            get.setOnClickListener(v -> AsrModels.start(this, model));
            c.addView(get, btnLp());
        } else {
            venista.app.glass.LiquidButton del = button(t("حذف النموذج", "Delete model"), RED);
            del.setOnClickListener(v -> new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                    .setMessage(t("تحذف النموذج من الجهاز؟ تگدر تنزّله مرة ثانية.", "Delete the model from this phone? You can download it again."))
                    .setPositiveButton(t("احذف", "Delete"), (x, y) -> { AsrModels.delete(this, model); render(); })
                    .setNegativeButton(t("إلغاء", "Cancel"), null).show());
            c.addView(del, btnLp());
        }
        return c;
    }

    // ---- pickers -----------------------------------------------------------------------------------

    private void pickLanguage() {
        final String[] names = new String[AsrLangs.ALL.length];
        int sel = 0;
        for (int i = 0; i < names.length; i++) {
            AsrLangs.Lang l = AsrLangs.ALL[i];
            names[i] = t(l.ar, l.en) + (AsrModels.ready(this, l.model) ? "  ✓" : "");
            if (l.code.equals(Asr.lang(this))) sel = i;
        }
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle(t("لغة الإملاء  (✓ = نموذجها منزّل)", "Language  (✓ = model downloaded)"))
                .setSingleChoiceItems(names, sel, (d, which) -> { Asr.setLang(this, AsrLangs.ALL[which].code); d.dismiss(); render(); })
                .show();
    }

    private void pickDialect() {
        final String[] names = new String[AsrLangs.DIALECTS.length];
        int sel = 0;
        for (int i = 0; i < names.length; i++) {
            names[i] = T.arabic(this) ? AsrLangs.DIALECTS[i][1] : AsrLangs.DIALECTS[i][2];
            if (AsrLangs.DIALECTS[i][0].equals(Asr.dialect(this))) sel = i;
        }
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle(t("اللهجة العربية", "Arabic dialect"))
                .setSingleChoiceItems(names, sel, (d, which) -> { Asr.setDialect(this, AsrLangs.DIALECTS[which][0]); d.dismiss(); render(); })
                .show();
    }

    private void pickBeam() {
        final int[] v = {1, 2, 4};
        String[] names = {beamName(1), beamName(2), beamName(4)};
        int sel = Asr.beam(this) <= 1 ? 0 : Asr.beam(this) <= 2 ? 1 : 2;
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle(t("الدقة والسرعة", "Speed / accuracy"))
                .setSingleChoiceItems(names, sel, (d, which) -> { Asr.setBeam(this, v[which]); d.dismiss(); render(); })
                .show();
    }

    private String beamName(int b) {
        return b <= 1 ? t("أسرع (أقل دقة)", "Fastest") : b <= 2 ? t("متوازن", "Balanced") : t("أدق (أبطأ شوي)", "Most accurate");
    }

    private View maxRow() {
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(0, dp(8), 0, dp(4));
        LinearLayout top = new LinearLayout(this);
        top.setGravity(Gravity.CENTER_VERTICAL);
        top.addView(text(t("أطول إملاء", "Longest dictation"), 15, Color.WHITE, false), new LinearLayout.LayoutParams(0, -2, 1f));
        final TextView val = text(Asr.maxSeconds(this) + t(" ثانية", " s"), 14, BLUE, true);
        top.addView(val);
        col.addView(top);
        venista.app.glass.LiquidSlider sl = new venista.app.glass.LiquidSlider(this);
        sl.setRange(10, 600, 10);
        sl.setValue(Asr.maxSeconds(this), false);
        sl.setListener((v, user) -> { if (user) { Asr.setMaxSeconds(this, v); val.setText(v + t(" ثانية", " s")); } });
        col.addView(sl, new LinearLayout.LayoutParams(-1, -2));
        return col;
    }

    private void pickMax() {
        final int[] v = {30, 60, 120, 180, 300, 600};
        String[] names = new String[v.length];
        int sel = 3;
        for (int i = 0; i < v.length; i++) { names[i] = v[i] + t(" ثانية", " s"); if (v[i] == Asr.maxSeconds(this)) sel = i; }
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle(t("أطول إملاء", "Longest dictation"))
                .setSingleChoiceItems(names, sel, (d, which) -> { Asr.setMaxSeconds(this, v[which]); d.dismiss(); render(); })
                .show();
    }

    private String keepName(int s) {
        return s <= 0 ? t("حرّرها فوراً", "Free at once") : s >= 3600 ? t("دائماً", "Always")
                : s >= 60 ? (s / 60) + t(" دقيقة", " min") : s + t(" ثانية", " s");
    }

    private void pickKeep() {
        final int[] v = {0, 45, 180, 600, 3600};
        String[] names = new String[v.length];
        int sel = 1;
        for (int i = 0; i < v.length; i++) { names[i] = keepName(v[i]); if (v[i] == Asr.keepSeconds(this)) sel = i; }
        new AlertDialog.Builder(this, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle(t("إبقاء النموذج بالذاكرة (~120 ميغا رام)", "Keep model in memory (~120 MB RAM)"))
                .setSingleChoiceItems(names, sel, (d, which) -> { Asr.setKeepSeconds(this, v[which]); d.dismiss(); render(); })
                .show();
    }

    @Override public void onRequestPermissionsResult(int code, String[] perms, int[] res) {
        super.onRequestPermissionsResult(code, perms, res);
        if (code == REQ_MIC) render();
    }

    // ---- small view helpers ------------------------------------------------------------------------

    private interface OnSwitch { void set(boolean on); }

    private View switchRow(String label, boolean on, OnSwitch cb) {
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, dp(6), 0, dp(6));
        TextView l = text(label, 15, Color.WHITE, false);
        row.addView(l, new LinearLayout.LayoutParams(0, -2, 1f));
        venista.app.glass.LiquidToggle s = new venista.app.glass.LiquidToggle(this);
        s.setAccent(GREEN);
        s.setOn(on);
        s.setListener(cb::set);
        row.addView(s);
        return row;
    }

    private View choiceRow(String label, String value, Runnable tap) {
        LinearLayout row = new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, dp(10), 0, dp(10));
        row.addView(text(label, 15, Color.WHITE, false), new LinearLayout.LayoutParams(0, -2, 1f));
        row.addView(text(value + "  ›", 14, BLUE, true));
        row.setOnClickListener(v -> tap.run());
        return row;
    }

    private LinearLayout card() {
        LinearLayout c = new LinearLayout(this);
        c.setOrientation(LinearLayout.VERTICAL);
        c.setPadding(dp(14), dp(10), dp(14), dp(12));
        GradientDrawable g = new GradientDrawable();
        g.setColor(CARD);
        g.setCornerRadius(dp(14));
        c.setBackground(g);
        return c;
    }

    private LinearLayout.LayoutParams lp() {
        LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-1, -2);
        l.bottomMargin = dp(12);
        return l;
    }

    private LinearLayout.LayoutParams btnLp() {
        LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-1, -2);
        l.topMargin = dp(10);
        return l;
    }

    private final java.util.List<venista.app.glass.LiquidButton> glass = new java.util.ArrayList<>();

    private venista.app.glass.LiquidButton button(String label, int color) {
        venista.app.glass.LiquidButton b = new venista.app.glass.LiquidButton(this);
        b.setText(label);
        b.setGlassTint((color & 0x00FFFFFF) | 0xB0000000);
        b.setMinHeight(dp(46));
        glass.add(b);
        return b;
    }

    private TextView text(String s, int sp, int color, boolean bold) {
        TextView v = new TextView(this);
        v.setText(s);
        v.setTextSize(sp);
        v.setTextColor(color);
        if (bold) v.setTypeface(v.getTypeface(), android.graphics.Typeface.BOLD);
        return v;
    }

    private int dp(int v) { return Math.round(v * getResources().getDisplayMetrics().density); }
}
