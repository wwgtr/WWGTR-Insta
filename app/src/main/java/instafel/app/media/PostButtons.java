package instafel.app.media;

import android.app.Activity;
import android.app.Application;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.PixelCopy;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.OvershootInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.Toast;

import instafel.app.diag.Diag;
import instafel.app.features.Features;
import instafel.app.ui.Icons;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.WeakHashMap;

/**
 * Round download buttons drawn over Instagram's posts and reels.
 *
 * Instagram keeps readable view id names, so the buttons find the post action bar by name
 * (row_feed_button_save, clips_video_container...) while you scroll and float next to it. A tap
 * saves the photo as it is shown on screen, or the video that Instagram is fetching for that kind
 * of post. Everything here is guarded: a failure only hides the buttons, it never reaches Instagram.
 */
public final class PostButtons {
    private static final long SCAN_MS = 350;
    private static final WeakHashMap<Activity, Controller> ACTIVE = new WeakHashMap<>();
    private static volatile Application app;

    private PostButtons() {}

    public static void install(final Application application) {
        if (app != null) return;
        app = application;
        try {
            application.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                @Override public void onActivityResumed(Activity a) { start(a); }
                @Override public void onActivityPaused(Activity a) { stop(a); }
                @Override public void onActivityCreated(Activity a, Bundle b) { }
                @Override public void onActivityStarted(Activity a) { }
                @Override public void onActivityStopped(Activity a) { }
                @Override public void onActivitySaveInstanceState(Activity a, Bundle b) { }
                @Override public void onActivityDestroyed(Activity a) { stop(a); }
            });
        } catch (Throwable t) {
            Diag.note("post.error", String.valueOf(t));
        }
    }

    private static void start(Activity a) {
        try {
            if (a.getClass().getName().startsWith("instafel.")) return;
            if (!Features.get(a, Features.POST_BUTTONS)) return;
            if (ACTIVE.containsKey(a)) return;
            Controller c = new Controller(a);
            ACTIVE.put(a, c);
            c.begin();
        } catch (Throwable t) {
            Diag.note("post.error", String.valueOf(t));
        }
    }

    private static void stop(Activity a) {
        Controller c = ACTIVE.remove(a);
        if (c != null) c.end();
    }

    private static final class Controller implements Runnable {
        final Activity activity;
        final Handler handler = new Handler(Looper.getMainLooper());
        final FrameLayout layer;
        final List<ImageView> pool = new ArrayList<>();
        final int idSave, idLike, idClips, idPhoto, idCarouselImg, idCarouselVid, idVideo;
        boolean running;

        Controller(Activity a) {
            activity = a;
            layer = new FrameLayout(a);
            layer.setClickable(false);
            String pkg = a.getPackageName();
            idSave = id("row_feed_button_save", pkg);
            idLike = id("row_feed_button_like", pkg);
            idClips = id("clips_video_container", pkg);
            idPhoto = id("row_feed_photo_imageview", pkg);
            idCarouselImg = id("carousel_image", pkg);
            idCarouselVid = id("carousel_video_image", pkg);
            idVideo = id("video_container", pkg);
        }

        int id(String name, String pkg) {
            return activity.getResources().getIdentifier(name, "id", pkg);
        }

        void begin() {
            ViewGroup decor = (ViewGroup) activity.getWindow().getDecorView();
            decor.addView(layer, new FrameLayout.LayoutParams(-1, -1));
            running = true;
            handler.postDelayed(this, SCAN_MS);
        }

        void end() {
            running = false;
            handler.removeCallbacks(this);
            try {
                ((ViewGroup) activity.getWindow().getDecorView()).removeView(layer);
            } catch (Throwable ignored) { }
        }

        @Override public void run() {
            if (!running) return;
            try {
                scan();
            } catch (Throwable t) {
                Diag.note("post.error", String.valueOf(t));
            }
            handler.postDelayed(this, SCAN_MS);
        }

        // ---- finding posts -----------------------------------------------------------------------

        void scan() {
            View decor = activity.getWindow().getDecorView();
            List<View> saves = new ArrayList<>();
            View[] clips = new View[1];
            collect(decor, saves, clips, 0);
            int used = 0;
            for (View save : saves) {
                ImageView b = button(used++);
                place(b, save, false);
                b.setTag(new Object[]{"feed", save});
            }
            if (saves.isEmpty() && clips[0] != null) {
                ImageView b = button(used++);
                placeReel(b, clips[0]);
                b.setTag(new Object[]{"reel", clips[0]});
            }
            for (int i = used; i < pool.size(); i++) pool.get(i).setVisibility(View.GONE);
        }

        void collect(View v, List<View> saves, View[] clips, int depth) {
            if (v.getVisibility() != View.VISIBLE || depth > 40) return;
            int vid = v.getId();
            if (vid != View.NO_ID) {
                if (vid == idSave && idSave != 0 && v.getGlobalVisibleRect(new Rect())) saves.add(v);
                else if (vid == idClips && idClips != 0 && v.getGlobalVisibleRect(new Rect())) clips[0] = v;
            }
            if (v instanceof ViewGroup) {
                ViewGroup g = (ViewGroup) v;
                for (int i = 0; i < g.getChildCount(); i++) collect(g.getChildAt(i), saves, clips, depth + 1);
            }
        }

        // ---- the buttons -------------------------------------------------------------------------

        ImageView button(int index) {
            while (pool.size() <= index) {
                ImageView b = new ImageView(activity);
                int size = dp(34);
                b.setImageDrawable(Icons.download());
                b.setElevation(dp(4));
                b.setClickable(true);
                b.setVisibility(View.GONE);
                b.setOnClickListener(v -> onTap((ImageView) v));
                layer.addView(b, new FrameLayout.LayoutParams(size, size));
                pool.add(b);
            }
            return pool.get(index);
        }

        void place(ImageView b, View anchor, boolean unused) {
            int[] a = new int[2];
            int[] d = new int[2];
            anchor.getLocationOnScreen(a);
            layer.getLocationOnScreen(d);
            boolean rtl = anchor.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL;
            int size = dp(34);
            int x = rtl ? a[0] - d[0] + anchor.getWidth() + dp(10) : a[0] - d[0] - size - dp(10);
            int y = a[1] - d[1] + (anchor.getHeight() - size) / 2;
            show(b, x, y);
        }

        void placeReel(ImageView b, View clips) {
            int w = layer.getWidth(), h = layer.getHeight();
            boolean rtl = clips.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL;
            int size = dp(34);
            show(b, rtl ? dp(14) : w - size - dp(14), (int) (h * 0.30f));
        }

        void show(ImageView b, int x, int y) {
            boolean wasHidden = b.getVisibility() != View.VISIBLE;
            b.setTranslationX(0);
            ((FrameLayout.LayoutParams) b.getLayoutParams()).leftMargin = x;
            ((FrameLayout.LayoutParams) b.getLayoutParams()).topMargin = y;
            b.requestLayout();
            b.setVisibility(View.VISIBLE);
            if (wasHidden) {
                b.setScaleX(0f);
                b.setScaleY(0f);
                b.animate().scaleX(1f).scaleY(1f).setDuration(320).setInterpolator(new OvershootInterpolator()).start();
            }
        }

        int dp(int v) {
            return Math.round(v * activity.getResources().getDisplayMetrics().density);
        }

        // ---- saving ------------------------------------------------------------------------------

        void onTap(ImageView b) {
            Icons.pop(b);
            Object[] tag = (Object[]) b.getTag();
            if (tag == null) return;
            String kind = (String) tag[0];
            View anchor = (View) tag[1];
            View media = "feed".equals(kind) ? mediaAbove(anchor) : null;
            boolean video = "reel".equals(kind) || (media != null && isVideoView(media));
            if (video) saveVideo("reel".equals(kind) ? "CLIPS" : "FEED");
            else if (media != null) savePicture(media);
            else toast("لم أجد المنشور");
        }

        boolean isVideoView(View v) {
            int i = v.getId();
            return i != 0 && (i == idCarouselVid || i == idVideo);
        }

        /** The photo or video view of the same post: the closest one above the action bar. */
        View mediaAbove(View anchor) {
            List<View> found = new ArrayList<>();
            findMedia(activity.getWindow().getDecorView(), found, 0);
            Rect ar = new Rect();
            anchor.getGlobalVisibleRect(ar);
            View best = null;
            int bestGap = Integer.MAX_VALUE;
            for (View m : found) {
                Rect r = new Rect();
                if (!m.getGlobalVisibleRect(r)) continue;
                int gap = ar.top - r.bottom;
                if (gap < -dp(40)) continue;           // below the action bar: another post
                if (gap < bestGap) { bestGap = gap; best = m; }
            }
            return best;
        }

        void findMedia(View v, List<View> out, int depth) {
            if (v.getVisibility() != View.VISIBLE || depth > 40) return;
            int i = v.getId();
            if (i != View.NO_ID && i != 0 && (i == idPhoto || i == idCarouselImg || i == idCarouselVid || i == idVideo)) out.add(v);
            if (v instanceof ViewGroup) {
                ViewGroup g = (ViewGroup) v;
                for (int k = 0; k < g.getChildCount(); k++) findMedia(g.getChildAt(k), out, depth + 1);
            }
        }

        void savePicture(View media) {
            final Rect r = new Rect();
            if (!media.getGlobalVisibleRect(r) || r.width() < 20 || r.height() < 20 || Build.VERSION.SDK_INT < 26) {
                toast("تعذّر التقاط الصورة");
                return;
            }
            final Bitmap bmp = Bitmap.createBitmap(r.width(), r.height(), Bitmap.Config.ARGB_8888);
            toast("جارٍ الحفظ…");
            PixelCopy.request(activity.getWindow(), r, bmp, copyResult -> {
                if (copyResult != PixelCopy.SUCCESS) { toast("تعذّر التقاط الصورة"); return; }
                new Thread(() -> {
                    try {
                        UrlDownloader.saveBitmap(activity, bmp);
                        toast("تم حفظ الصورة في المعرض ✓");
                    } catch (Throwable t) {
                        Diag.note("post.error", "save: " + t);
                        toast("فشل الحفظ");
                    }
                }, "IflPostSave").start();
            }, handler);
        }

        void saveVideo(final String wanted) {
            final UrlCatalog.Entry e = pickVideo(wanted);
            if (e == null) { toast("شغّل الفيديو أولاً ثم اضغط"); return; }
            toast("جارٍ تنزيل الفيديو…");
            new Thread(() -> {
                try {
                    UrlDownloader.save(activity, e);
                    toast("تم حفظ الفيديو ✓");
                } catch (Throwable t) {
                    Diag.note("post.error", "video: " + t);
                    toast("فشل التنزيل");
                }
            }, "IflPostSave").start();
        }

        /** The newest video track of the right kind (reel or feed) that Instagram requested. */
        UrlCatalog.Entry pickVideo(String wanted) {
            UrlCatalog.Entry any = null;
            for (UrlCatalog.Entry e : UrlCatalog.snapshot(UrlCatalog.Kind.VIDEO)) {
                if (any == null) any = e;
                if (tagOf(e.url).contains(wanted)) return e;
            }
            return any;
        }

        String tagOf(String url) {
            try {
                int i = url.indexOf("efg=");
                if (i < 0) return "";
                int end = url.indexOf('&', i);
                String raw = end < 0 ? url.substring(i + 4) : url.substring(i + 4, end);
                raw = java.net.URLDecoder.decode(raw, "UTF-8");
                byte[] b = android.util.Base64.decode(raw, android.util.Base64.URL_SAFE | android.util.Base64.NO_PADDING | android.util.Base64.NO_WRAP);
                return new String(b, "UTF-8").toUpperCase(Locale.US);
            } catch (Throwable t) {
                return "";
            }
        }

        void toast(final String text) {
            handler.post(() -> Toast.makeText(activity, text, Toast.LENGTH_SHORT).show());
        }
    }
}
