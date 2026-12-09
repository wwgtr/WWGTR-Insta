/*
 * (c) 2026 Muhammed Ali Bulut, All rights reserved.
 *
 * See LICENSE file in repository root for copy file of license. For copyright
 * notices, technical issues, feedback, or any other related to this code file or
 * project, please contact me via mamii@mamii.dev or other ways.
 */

package instafel.app.activity;

import static instafel.app.utils.GeneralFn.updateIflUi;
import static instafel.app.utils.localization.LocalizationUtils.updateIflLocale;

import androidx.appcompat.app.AppCompatActivity;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Toast;

import instafel.app.R;
import instafel.app.activity.about.ifl_a_about;
import instafel.app.activity.admin.ifl_a_admin_dashboard;
import instafel.app.activity.admin.ifl_a_admin_login;
import instafel.app.activity.crash_manager.ifl_a_crash_reports;
import instafel.app.activity.devmode.ifl_a_devmode;
import instafel.app.activity.library.ifl_a_library_menu;
import instafel.app.InstafelEnv;
import instafel.app.managers.PreferenceManager;
import instafel.app.ui.TileCompact;
import instafel.app.ui.TileSocials;
import instafel.app.utils.GeneralFn;
import instafel.app.utils.InitializeInstafel;
import instafel.app.utils.InstafelAdminUser;
import instafel.app.utils.InstafelHomeSheet;
import instafel.app.utils.types.PreferenceKeys;
import instafel.app.utils.dialog.InstafelDialog;
import instafel.app.call.CallRecorder;
import instafel.app.font.FontManager;
import instafel.app.ghost.GhostMode;
import instafel.app.voice.VoiceBridge;

public class ifl_a_menu extends AppCompatActivity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        updateIflUi(this);
        updateIflLocale(this, true);
        setContentView(R.layout.ifl_at_menu);

        PreferenceManager preferenceManager = new PreferenceManager(this);
        boolean showAdminDash = preferenceManager.getPreferenceBoolean(PreferenceKeys.ifl_show_admin_dash_as_tile, false);
        if (showAdminDash) {
            findViewById(R.id.ifl_tile_menu_adminmenu).setVisibility(View.VISIBLE);
            findViewById(R.id.ifl_tile_menu_adminmenu).setOnClickListener(view -> openAdminDashboard());
        }

        boolean showDebugWarning = preferenceManager.getPreferenceBoolean(PreferenceKeys.ifl_enable_debug_mode, false);
        if (showDebugWarning)  {
            boolean showDebugDialogWarning = preferenceManager.getPreferenceBoolean(PreferenceKeys.ifl_debug_mode_warning_dialog, false);
            if (!showDebugDialogWarning) {
                InstafelDialog instafelDialog = InstafelDialog.createSimpleDialog(ifl_a_menu.this,
                        "Warning",
                        "Debug mode enabled, this mode not designed for Instagram runtime. If you don't know what are you doing, disable this mode!",
                        "Okay",
                        null,
                        null,
                        null
                );
                instafelDialog.show();
                preferenceManager.setPreferenceBoolean(PreferenceKeys.ifl_debug_mode_warning_dialog, true);
            }
        }

        addSendAudioTile();
        addGhostTile();
        addMediaSaverTile();
        addCallRecordingTile();
        addFontTiles();

        findViewById(R.id.ifl_tile_menu_crashlogs).setOnClickListener(v -> GeneralFn.startIntent(ifl_a_menu.this, ifl_a_crash_reports.class));
        findViewById(R.id.ifl_tile_menu_library).setOnClickListener(v -> GeneralFn.startIntent(ifl_a_menu.this, ifl_a_library_menu.class));
        findViewById(R.id.ifl_tile_menu_misc).setOnClickListener(v -> GeneralFn.startIntent(ifl_a_menu.this, ifl_a_misc.class));
        findViewById(R.id.ifl_tile_menu_devopt).setOnClickListener(v -> GeneralFn.startIntent(ifl_a_menu.this, ifl_a_devmode.class));
        findViewById(R.id.ifl_tile_menu_ota).setOnClickListener(v -> GeneralFn.startIntent(ifl_a_menu.this, ifl_a_ota.class));

        TileSocials tileSocials = findViewById(R.id.ifl_tile_menu_sections);
        tileSocials.getTileLanguage().setOnClickListener(v -> {
            GeneralFn.startIntent(ifl_a_menu.this, ifl_a_language.class);
        });
        tileSocials.getTileLanguage().setOnLongClickListener(v -> {
            InstafelHomeSheet instafelHomeSheet = new InstafelHomeSheet(ifl_a_menu.this);
            instafelHomeSheet.buildAndShowDialog();
            return false;
        });
        tileSocials.getTileInfo().setOnClickListener(v -> GeneralFn.startIntent(ifl_a_menu.this, ifl_a_about.class));
        tileSocials.getTileChat().setOnClickListener(view -> GeneralFn.openInWebBrowser(ifl_a_menu.this, "https://t.me/instafel"));
        tileSocials.getTileGuide().setOnClickListener(view -> GeneralFn.openInWebBrowser(ifl_a_menu.this, "https://instafel.mamii.dev/wiki"));
        tileSocials.getTileGithub().setOnClickListener(view -> GeneralFn.openInWebBrowser(ifl_a_menu.this, "https://github.com/mamiiblt/instafel"));
        tileSocials.getTileInfo().setOnLongClickListener(view -> {
            if (InstafelEnv.PRODUCTION_MODE) {
                openAdminDashboard();
            } else {
                Toast.makeText(ifl_a_menu.this, "Admin dasboard isn't available on custom generations.", Toast.LENGTH_SHORT).show();
            }
            return false;
        });
    }

    private static final int REQ_FONT = 4101;
    private static final int REQ_EMOJI = 4102;
    private TileCompact fontTile;
    private TileCompact emojiTile;

    /** Adds the app font, app emoji and reset entries. */
    private void addFontTiles() {
        View anchor = findViewById(R.id.ifl_tile_menu_misc);
        if (anchor == null || !(anchor.getParent() instanceof ViewGroup)) return;
        ViewGroup parent = (ViewGroup) anchor.getParent();
        int at = parent.indexOfChild(anchor) + 1;
        fontTile = new TileCompact(this);
        emojiTile = new TileCompact(this);
        TileCompact resetTile = new TileCompact(this);
        fontTile.setOnClickListener(v -> pickFont(REQ_FONT));
        emojiTile.setOnClickListener(v -> pickFont(REQ_EMOJI));
        resetTile.setTitleText(getString(R.string.ifl_font_reset));
        resetTile.setOnClickListener(v -> {
            FontManager.reset(ifl_a_menu.this);
            refreshFontTiles();
            Toast.makeText(ifl_a_menu.this, R.string.ifl_font_was_reset, Toast.LENGTH_SHORT).show();
        });
        for (TileCompact t : new TileCompact[]{fontTile, emojiTile, resetTile}) {
            ViewGroup.LayoutParams ap = anchor.getLayoutParams();
            ViewGroup.MarginLayoutParams lp = ap instanceof ViewGroup.MarginLayoutParams
                    ? new ViewGroup.MarginLayoutParams((ViewGroup.MarginLayoutParams) ap)
                    : new ViewGroup.MarginLayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            parent.addView(t, at++, lp);
        }
        refreshFontTiles();
    }

    private void refreshFontTiles() {
        if (fontTile != null) fontTile.setTitleText(getString(FontManager.hasText() ? R.string.ifl_font_tile_set : R.string.ifl_font_tile));
        if (emojiTile != null) emojiTile.setTitleText(getString(FontManager.hasEmoji() ? R.string.ifl_emoji_tile_set : R.string.ifl_emoji_tile));
    }

    private void pickFont(int request) {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        startActivityForResult(intent, request);
    }

    private void applyPickedFont(final android.net.Uri uri, final boolean emoji) {
        new Thread(() -> {
            final FontManager.Result r = FontManager.choose(ifl_a_menu.this, uri, emoji);
            runOnUiThread(() -> {
                int msg;
                switch (r) {
                    case OK: msg = R.string.ifl_font_applied; break;
                    case NOT_A_FONT: msg = R.string.ifl_font_not_a_font; break;
                    case TOO_BIG: msg = R.string.ifl_font_too_big; break;
                    case NEEDS_TEXT_BASE: msg = R.string.ifl_font_needs_text; break;
                    default: msg = R.string.ifl_font_error; break;
                }
                Toast.makeText(ifl_a_menu.this, msg, Toast.LENGTH_LONG).show();
                refreshFontTiles();
            });
        }, "IflFontImport").start();
    }

    /** Adds the call recording switch. */
    private void addCallRecordingTile() {
        View anchor = findViewById(R.id.ifl_tile_menu_misc);
        if (anchor == null || !(anchor.getParent() instanceof ViewGroup)) return;
        ViewGroup parent = (ViewGroup) anchor.getParent();
        final TileCompact tile = new TileCompact(this);
        tile.setTitleText(getString(CallRecorder.isEnabled() ? R.string.ifl_call_tile_on : R.string.ifl_call_tile_off));
        tile.setOnClickListener(v -> {
            CallRecorder.setEnabled(ifl_a_menu.this, !CallRecorder.isEnabled());
            tile.setTitleText(getString(CallRecorder.isEnabled() ? R.string.ifl_call_tile_on : R.string.ifl_call_tile_off));
        });
        ViewGroup.LayoutParams anchorParams = anchor.getLayoutParams();
        ViewGroup.MarginLayoutParams params = anchorParams instanceof ViewGroup.MarginLayoutParams
                ? new ViewGroup.MarginLayoutParams((ViewGroup.MarginLayoutParams) anchorParams)
                : new ViewGroup.MarginLayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        parent.addView(tile, parent.indexOfChild(anchor) + 1, params);
    }

    /** Adds the "Media saver" entry that lists Instagram's stored media and saves it to the gallery. */
    private void addMediaSaverTile() {
        View anchor = findViewById(R.id.ifl_tile_menu_misc);
        if (anchor == null || !(anchor.getParent() instanceof ViewGroup)) return;
        ViewGroup parent = (ViewGroup) anchor.getParent();
        TileCompact tile = new TileCompact(this);
        tile.setTitleText(getString(R.string.ifl_media_tile));
        tile.setOnClickListener(v -> startActivity(new Intent(ifl_a_menu.this, ifl_a_media_saver.class)));
        ViewGroup.LayoutParams anchorParams = anchor.getLayoutParams();
        ViewGroup.MarginLayoutParams params = anchorParams instanceof ViewGroup.MarginLayoutParams
                ? new ViewGroup.MarginLayoutParams((ViewGroup.MarginLayoutParams) anchorParams)
                : new ViewGroup.MarginLayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        parent.addView(tile, parent.indexOfChild(anchor) + 1, params);
    }

    /** Adds a "Ghost mode" switch (hide story views) under the send-audio tile. */
    private void addGhostTile() {
        View anchor = findViewById(R.id.ifl_tile_menu_misc);
        if (anchor == null || !(anchor.getParent() instanceof ViewGroup)) return;
        final ViewGroup parent = (ViewGroup) anchor.getParent();
        final TileCompact tile = new TileCompact(this);
        updateGhostTitle(tile);
        tile.setOnClickListener(v -> {
            GhostMode.setStoryGhost(ifl_a_menu.this, !GhostMode.isStoryGhost());
            updateGhostTitle(tile);
        });
        ViewGroup.LayoutParams anchorParams = anchor.getLayoutParams();
        ViewGroup.MarginLayoutParams params = anchorParams instanceof ViewGroup.MarginLayoutParams
                ? new ViewGroup.MarginLayoutParams((ViewGroup.MarginLayoutParams) anchorParams)
                : new ViewGroup.MarginLayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        parent.addView(tile, parent.indexOfChild(anchor) + 1, params);
    }

    private void updateGhostTitle(TileCompact tile) {
        tile.setTitleText(getString(GhostMode.isStoryGhost() ? R.string.ifl_ghost_tile_on : R.string.ifl_ghost_tile_off));
    }

    /** Adds "Send audio file as voice message" under the Misc tile, without touching the layout XML. */
    private void addSendAudioTile() {
        View anchor = findViewById(R.id.ifl_tile_menu_misc);
        if (anchor == null || !(anchor.getParent() instanceof ViewGroup)) return;
        ViewGroup parent = (ViewGroup) anchor.getParent();
        TileCompact tile = new TileCompact(this);
        tile.setTitleText(getString(R.string.ifl_voice_tile_title));
        tile.setOnClickListener(v -> VoiceBridge.pickAudio(ifl_a_menu.this));
        ViewGroup.LayoutParams anchorParams = anchor.getLayoutParams();
        ViewGroup.MarginLayoutParams params = anchorParams instanceof ViewGroup.MarginLayoutParams
                ? new ViewGroup.MarginLayoutParams((ViewGroup.MarginLayoutParams) anchorParams)
                : new ViewGroup.MarginLayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        parent.addView(tile, parent.indexOfChild(anchor) + 1, params);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_FONT || requestCode == REQ_EMOJI) {
            if (resultCode == RESULT_OK && data != null && data.getData() != null) {
                applyPickedFont(data.getData(), requestCode == REQ_EMOJI);
            }
            return;
        }
        VoiceBridge.handleActivityResult(this, requestCode, resultCode, data);
    }

    public void openAdminDashboard() {
        if (!InstafelAdminUser.isUserLogged(ifl_a_menu.this)) {
            GeneralFn.startIntent(ifl_a_menu.this, ifl_a_admin_login.class);
        } else {
            GeneralFn.startIntent(ifl_a_menu.this, ifl_a_admin_dashboard.class);
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        PreferenceManager preferenceManager = new PreferenceManager(this);
        boolean prefData = preferenceManager.getPreferenceBoolean(PreferenceKeys.ifl_ui_recreate, false);
        if (prefData) {
            recreate();
            preferenceManager.setPreferenceBoolean(PreferenceKeys.ifl_ui_recreate, false);
        }
    }
}