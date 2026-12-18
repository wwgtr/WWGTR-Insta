package venista.app.sec;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;

import org.json.JSONObject;

/**
 * Shows the announcement that {@link RemoteConfig} carries (server-side message) once per message
 * id, on the first Instagram screen after launch. Change the message's "id" in config.json to show
 * a new one again. Safe: no message, no dialog; any error is swallowed.
 */
public final class Announce {
    private Announce() {}

    private static final String PREFS = "ifl_announce";
    private static boolean shown; // once per process

    public static void start(Application app) {
        if (app == null) return;
        app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
            @Override public void onActivityResumed(Activity a) {
                if (shown) return;
                if (!a.getClass().getName().startsWith("com.instagram")) return;
                try { maybeShow(a); } catch (Throwable ignored) { }
            }
            @Override public void onActivityCreated(Activity a, Bundle b) { }
            @Override public void onActivityStarted(Activity a) { }
            @Override public void onActivityPaused(Activity a) { }
            @Override public void onActivityStopped(Activity a) { }
            @Override public void onActivitySaveInstanceState(Activity a, Bundle b) { }
            @Override public void onActivityDestroyed(Activity a) { }
        });
    }

    private static void maybeShow(Activity a) {
        JSONObject m = RemoteConfig.message();
        if (m == null) return;
        String id = m.optString("id", "");
        String title = m.optString("title", "");
        String body = m.optString("body", "");
        final String link = m.optString("link", "");
        if (title.isEmpty() && body.isEmpty()) return;
        Context c = a.getApplicationContext();
        if (!id.isEmpty() && c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString("seen", "").equals(id)) return;
        shown = true;
        if (!id.isEmpty()) c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString("seen", id).apply();

        AlertDialog.Builder d = new AlertDialog.Builder(a, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle(title.isEmpty() ? " " : title)
                .setMessage(body)
                .setPositiveButton(android.R.string.ok, null);
        if (!link.isEmpty()) d.setNeutralButton("فتح", (dd, w) -> {
            try { a.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(link))); } catch (Throwable ignored) { }
        });
        d.show();
    }
}
