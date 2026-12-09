package instafel.app.activity;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Typeface;
import android.media.MediaMetadataRetriever;
import android.os.Bundle;
import android.util.LruCache;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;

import java.text.DateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import instafel.app.R;
import instafel.app.media.MediaSaver;
import instafel.app.media.MediaScanner;

/**
 * Lists the media Instagram has stored on this device (reels, stories, highlights, profile pictures,
 * chat media, voice messages, music tracks) and saves a chosen one to the gallery.
 * Built from code so it needs no layout resources.
 */
public class ifl_a_media_saver extends Activity {

    private static final long MAX_AGE_MS = 3L * 24 * 60 * 60 * 1000;
    private static final int MAX_ITEMS = 300;

    private final ExecutorService scanExecutor = Executors.newSingleThreadExecutor();
    private final ExecutorService thumbExecutor = Executors.newFixedThreadPool(2);
    private final LruCache<String, Bitmap> thumbs = new LruCache<>(80);
    private final LruCache<String, String> details = new LruCache<>(400);

    private final List<MediaScanner.Item> all = new ArrayList<>();
    private final List<MediaScanner.Item> shown = new ArrayList<>();
    private MediaScanner.Kind filter = null; // null = everything
    private ItemAdapter adapter;
    private TextView status;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        // Instagram's own theme lacks attributes plain TextViews need, so use a framework theme.
        setTheme(android.R.style.Theme_DeviceDefault_NoActionBar);
        super.onCreate(savedInstanceState);
        setContentView(buildUi());
        reload();
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        scanExecutor.shutdownNow();
        thumbExecutor.shutdownNow();
    }

    // ---- UI -----------------------------------------------------------------------------------

    private View buildUi() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.parseColor("#101418"));
        root.setPadding(dp(12), dp(40), dp(12), dp(8));

        TextView title = new TextView(this);
        title.setText(R.string.ifl_media_title);
        title.setTextColor(Color.WHITE);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 20);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        root.addView(title);

        TextView hint = new TextView(this);
        hint.setText(R.string.ifl_media_hint);
        hint.setTextColor(Color.parseColor("#9AA4AE"));
        hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        hint.setPadding(0, dp(4), 0, dp(8));
        root.addView(hint);

        LinearLayout filters = new LinearLayout(this);
        filters.setOrientation(LinearLayout.HORIZONTAL);
        filters.addView(filterButton(R.string.ifl_media_all, null));
        filters.addView(filterButton(R.string.ifl_media_video, MediaScanner.Kind.VIDEO));
        filters.addView(filterButton(R.string.ifl_media_image, MediaScanner.Kind.IMAGE));
        filters.addView(filterButton(R.string.ifl_media_audio, MediaScanner.Kind.AUDIO));
        Button refresh = new Button(this);
        refresh.setText(R.string.ifl_media_refresh);
        refresh.setOnClickListener(v -> reload());
        filters.addView(refresh);
        root.addView(filters);

        status = new TextView(this);
        status.setTextColor(Color.parseColor("#9AA4AE"));
        status.setPadding(0, dp(8), 0, dp(8));
        status.setGravity(Gravity.CENTER_HORIZONTAL);
        root.addView(status);

        ListView list = new ListView(this);
        adapter = new ItemAdapter();
        list.setAdapter(adapter);
        list.setDividerHeight(0);
        list.setOnItemClickListener((AdapterView<?> parent, View view, int position, long id) -> save(shown.get(position)));
        root.addView(list, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private Button filterButton(int label, final MediaScanner.Kind kind) {
        Button b = new Button(this);
        b.setText(label);
        b.setAllCaps(false);
        b.setOnClickListener(v -> {
            filter = kind;
            applyFilter();
        });
        return b;
    }

    // ---- data ---------------------------------------------------------------------------------

    private void reload() {
        status.setText(R.string.ifl_media_scanning);
        final Context app = getApplicationContext();
        scanExecutor.execute(() -> {
            final List<MediaScanner.Item> result;
            try {
                result = MediaScanner.scan(app, MAX_AGE_MS, MAX_ITEMS);
            } catch (Throwable t) {
                runOnUiThread(() -> status.setText(getString(R.string.ifl_media_save_failed, String.valueOf(t.getMessage()))));
                return;
            }
            runOnUiThread(() -> {
                all.clear();
                all.addAll(result);
                applyFilter();
            });
        });
    }

    private void applyFilter() {
        shown.clear();
        for (MediaScanner.Item i : all) if (filter == null || i.kind == filter) shown.add(i);
        adapter.notifyDataSetChanged();
        status.setText(shown.isEmpty() ? getString(R.string.ifl_media_empty) : getString(R.string.ifl_media_count, shown.size()));
    }

    private void save(final MediaScanner.Item item) {
        final Context app = getApplicationContext();
        scanExecutor.execute(() -> {
            String message;
            try {
                message = app.getString(R.string.ifl_media_saved, MediaSaver.save(app, item));
            } catch (Throwable t) {
                message = app.getString(R.string.ifl_media_save_failed, String.valueOf(t.getMessage()));
            }
            final String text = message;
            runOnUiThread(() -> Toast.makeText(app, text, Toast.LENGTH_LONG).show());
        });
    }

    // ---- list ---------------------------------------------------------------------------------

    private final class ItemAdapter extends BaseAdapter {
        @Override public int getCount() { return shown.size(); }
        @Override public Object getItem(int position) { return shown.get(position); }
        @Override public long getItemId(int position) { return position; }

        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            Row row;
            if (convertView == null) {
                row = new Row(parent.getContext());
                convertView = row.root;
                convertView.setTag(row);
            } else {
                row = (Row) convertView.getTag();
            }
            bind(row, shown.get(position));
            return convertView;
        }
    }

    private final class Row {
        final LinearLayout root;
        final ImageView thumb;
        final TextView line1;
        final TextView line2;
        volatile String boundKey;

        Row(Context c) {
            root = new LinearLayout(c);
            root.setOrientation(LinearLayout.HORIZONTAL);
            root.setGravity(Gravity.CENTER_VERTICAL);
            root.setPadding(0, dp(6), 0, dp(6));
            thumb = new ImageView(c);
            thumb.setScaleType(ImageView.ScaleType.CENTER_CROP);
            thumb.setBackgroundColor(Color.parseColor("#1D252D"));
            root.addView(thumb, new LinearLayout.LayoutParams(dp(72), dp(72)));
            LinearLayout texts = new LinearLayout(c);
            texts.setOrientation(LinearLayout.VERTICAL);
            texts.setPadding(dp(12), 0, 0, 0);
            line1 = new TextView(c);
            line1.setTextColor(Color.WHITE);
            line1.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
            line2 = new TextView(c);
            line2.setTextColor(Color.parseColor("#9AA4AE"));
            line2.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
            texts.addView(line1);
            texts.addView(line2);
            root.addView(texts, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        }
    }

    private void bind(final Row row, final MediaScanner.Item item) {
        final String key = item.file.getAbsolutePath() + ":" + item.modified;
        row.boundKey = key;
        row.line1.setText(kindLabel(item) + "  ·  " + formatSize(item.size));
        String when = DateFormat.getDateTimeInstance(DateFormat.SHORT, DateFormat.SHORT).format(new Date(item.modified));
        String extra = details.get(key);
        row.line2.setText(extra == null ? when : when + "  ·  " + extra);

        Bitmap cached = thumbs.get(key);
        if (cached != null) {
            row.thumb.setImageBitmap(cached);
            return;
        }
        row.thumb.setImageBitmap(null);
        thumbExecutor.execute(() -> {
            final Bitmap bmp = makeThumb(item);
            final String info = describe(item);
            if (bmp != null) thumbs.put(key, bmp);
            if (info != null) details.put(key, info);
            runOnUiThread(() -> {
                if (key.equals(row.boundKey)) {
                    if (bmp != null) row.thumb.setImageBitmap(bmp);
                    if (info != null) row.line2.setText(row.line2.getText() + "  ·  " + info);
                }
            });
        });
    }

    private String kindLabel(MediaScanner.Item item) {
        switch (item.kind) {
            case IMAGE: return getString(R.string.ifl_media_image);
            case AUDIO: return getString(R.string.ifl_media_audio);
            default: return getString(R.string.ifl_media_video);
        }
    }

    private Bitmap makeThumb(MediaScanner.Item item) {
        try {
            if (item.kind == MediaScanner.Kind.IMAGE) {
                BitmapFactory.Options o = new BitmapFactory.Options();
                o.inJustDecodeBounds = true;
                BitmapFactory.decodeFile(item.file.getAbsolutePath(), o);
                int sample = 1;
                while (o.outWidth / (sample * 2) >= 160 && o.outHeight / (sample * 2) >= 160) sample *= 2;
                o = new BitmapFactory.Options();
                o.inSampleSize = sample;
                return BitmapFactory.decodeFile(item.file.getAbsolutePath(), o);
            }
            if (item.kind == MediaScanner.Kind.VIDEO) {
                MediaMetadataRetriever r = new MediaMetadataRetriever();
                try {
                    r.setDataSource(item.file.getAbsolutePath());
                    Bitmap frame = r.getFrameAtTime(0);
                    return frame == null ? null : Bitmap.createScaledBitmap(frame, 160, Math.max(1, 160 * frame.getHeight() / Math.max(1, frame.getWidth())), true);
                } finally {
                    r.release();
                }
            }
        } catch (Throwable ignored) {
            // A thumbnail is optional; the file can still be saved.
        }
        return null;
    }

    /** Duration for audio/video, pixel size for images. */
    private String describe(MediaScanner.Item item) {
        try {
            if (item.kind == MediaScanner.Kind.IMAGE) {
                BitmapFactory.Options o = new BitmapFactory.Options();
                o.inJustDecodeBounds = true;
                BitmapFactory.decodeFile(item.file.getAbsolutePath(), o);
                return o.outWidth > 0 ? o.outWidth + "x" + o.outHeight : null;
            }
            MediaMetadataRetriever r = new MediaMetadataRetriever();
            try {
                r.setDataSource(item.file.getAbsolutePath());
                String d = r.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION);
                String hasVideo = r.extractMetadata(MediaMetadataRetriever.METADATA_KEY_HAS_VIDEO);
                long ms = d == null ? 0 : Long.parseLong(d);
                String time = String.format(Locale.US, "%d:%02d", ms / 60000, (ms / 1000) % 60);
                boolean audioOnly = item.kind == MediaScanner.Kind.VIDEO && !"yes".equals(hasVideo);
                return audioOnly ? getString(R.string.ifl_media_audio) + " " + time : time;
            } finally {
                r.release();
            }
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String formatSize(long bytes) {
        if (bytes < 1024 * 1024) return String.format(Locale.US, "%.0f KB", bytes / 1024.0);
        return String.format(Locale.US, "%.1f MB", bytes / (1024.0 * 1024.0));
    }

    private int dp(int v) {
        return Math.round(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, getResources().getDisplayMetrics()));
    }
}
