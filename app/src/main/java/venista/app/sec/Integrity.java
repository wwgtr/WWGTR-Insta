package venista.app.sec;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.pm.SigningInfo;

import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

import venista.app.trace.Trace;

/**
 * Self-signature pinning for OUR OWN build (anti-repackaging). At startup it reads the app's own
 * signing certificate(s), takes the SHA-256, and compares against the pinned fingerprint(s) of the
 * key Venista is actually signed with. If none match, the APK was re-signed by someone else
 * (repackaged).
 *
 * Rollout is two-phase and fail-safe:
 *   - Phase 1 (now): DETECT ONLY. It logs the result via Trace and never closes the app, so we can
 *     confirm on-device that our own legit build reads as a match (no risk of bricking ourselves).
 *   - Phase 2 (later): set RemoteConfig "integrity_enforce" = 1 to make a mismatch refuse to run.
 *     Enforcement is remote-controlled so it can be turned off instantly if it ever misfires.
 *
 * NOTE on strength: the current pin is Venista's present signing cert. If that is the public AOSP
 * testkey, this only stops re-signers who use a different key (the common case) — not someone who
 * signs with the same public testkey. Real strength needs signing Venista with a private key and
 * pinning that; see the devkit notes.
 */
public final class Integrity {

    // SHA-256 fingerprints accepted as "us" (lowercase hex, no colons). Add the private-key
    // fingerprint here once Venista is signed with it.
    private static final String[] PINS = {
        "a40da80a59d170caa950cf15c18c454d47a39b26989d8b640ecd745ba71bf5dc" // current signing cert (testkey)
    };

    private static volatile boolean done;

    private Integrity() {}

    public static void install(Context ctx) {
        if (done || ctx == null) return;
        done = true;
        try {
            List<String> fps = ownFingerprints(ctx);
            boolean ok = false;
            for (String fp : fps) for (String pin : PINS) if (pin.equalsIgnoreCase(fp)) { ok = true; break; }

            Trace.event("SEC", "integrity: signature " + (ok ? "OK" : "MISMATCH")
                    + " seen=" + fps + (ok ? "" : " (not in pins)"));

            if (!ok) {
                boolean enforce = RemoteConfig.value("integrity_enforce", 0) != 0; // default OFF (phase 1)
                if (enforce) {
                    Trace.event("SEC", "integrity: enforcing — refusing to run (repackaged build)");
                    // give the log a moment to flush, then end the process cleanly
                    try { Thread.sleep(150); } catch (Throwable ignored) { }
                    android.os.Process.killProcess(android.os.Process.myPid());
                    System.exit(10);
                }
            }
        } catch (Throwable t) {
            // never let the check itself break the app
            Trace.fail("SEC", t);
        }
    }

    /** SHA-256 of each signing certificate of this app, lowercase hex, no separators. */
    private static List<String> ownFingerprints(Context ctx) {
        List<String> out = new ArrayList<>();
        try {
            PackageManager pm = ctx.getPackageManager();
            String pkg = ctx.getPackageName();
            Signature[] sigs;
            if (android.os.Build.VERSION.SDK_INT >= 28) {
                PackageInfo pi = pm.getPackageInfo(pkg, PackageManager.GET_SIGNING_CERTIFICATES);
                SigningInfo si = pi.signingInfo;
                if (si == null) return out;
                sigs = si.hasMultipleSigners() ? si.getApkContentsSigners() : si.getSigningCertificateHistory();
            } else {
                @SuppressWarnings("deprecation")
                PackageInfo pi = pm.getPackageInfo(pkg, PackageManager.GET_SIGNATURES);
                sigs = pi.signatures;
            }
            if (sigs == null) return out;
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            for (Signature s : sigs) {
                byte[] d = md.digest(s.toByteArray());
                StringBuilder sb = new StringBuilder(d.length * 2);
                for (byte b : d) sb.append(Character.forDigit((b >> 4) & 0xF, 16)).append(Character.forDigit(b & 0xF, 16));
                out.add(sb.toString().toLowerCase(Locale.US));
            }
        } catch (Throwable ignored) { }
        return out;
    }
}
