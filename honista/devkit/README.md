# Tracer — crash log + activity tracing (source-integration devkit)

A small, self-contained diagnostics module to compile **into the app from source**. It records
uncaught crashes (with the exact cause) and the activity-lifecycle timeline, auto-saving on
every exit/background and on crash, into the public **Downloads** folder.

It is deliberately **source-integrated, not injected into a built APK** — see "Why source"
below; that choice is backed by on-device evidence, not preference.

---

## Files

- `Tracer.java` — the whole module (one file, package `dev.tracer`, ~200 lines, 0BSD).

No dependencies, no AndroidX, no reflection into the framework. Java 8, `minSdk 21+`.

---

## Integration (2 steps)

1. Drop `Tracer.java` into the app source (keep or change the package; update the `package`
   line accordingly).

2. In the app's `Application` class, call it **once and late** in `onCreate()`:

   ```java
   @Override
   public void onCreate() {
       super.onCreate();
       // ... app's own init, including the app's own UncaughtExceptionHandler ...
       dev.tracer.Tracer.install(this);   // call LAST so Tracer wraps (chains to) the app's handler
   }
   ```

   **Ordering matters.** `setDefaultUncaughtExceptionHandler` is last-writer-wins. If the app
   sets its own handler during init, call `Tracer.install(this)` **after** that, so Tracer wraps
   it and chains back to it (crash behaviour is preserved). If Tracer is installed first and the
   app overwrites it afterwards, Tracer's crash capture will be bypassed.

   Optional: for the earliest possible coverage you may also call it from
   `attachBaseContext(Context)` — but the late-`onCreate` call is the reliable one.

---

## What it produces

In `Download/<AppLabel>Trace/`:

- `…_<timestamp>.txt` — the session **activity log**: one file per launch, updated on every
  screen change and saved automatically when the app goes to the background (exit).
- `crash_<timestamp>.txt` — a **crash report** per uncaught exception, with:
  - `Thrown` (the thrown exception), `Root` (deepest cause), `At` (root's first frame),
    `App` (first non-framework frame), and the full stack with the whole `Caused by` chain.

On API 29+ it writes via `MediaStore` (no storage permission needed). On older systems it falls
back to the app's external files dir. Every path is wrapped — the module never throws out of
itself and never alters app behaviour.

---

## Requirements

- `minSdk 21+`, Java 8.
- No special permissions on API 29+ (MediaStore Downloads).
- API < 29 fallback writes to the app's own external files dir (no permission needed either).

---

## Build & verify

Build the app normally from source (the app's own toolchain / packer). Then:

- Launch the app → confirm `Download/<AppLabel>Trace/…_<timestamp>.txt` appears and updates as
  you move between screens.
- Force a test crash in a debug build → confirm a `crash_<timestamp>.txt` with a populated
  `EXACT CAUSE` section.

---

## Why source (and not APK injection) — evidence

We first tried injecting this via APK repackaging (apktool decode/rebuild + an extra dex +
re-sign). On a TECNO device running Android 16 we captured a controlled comparison with logcat
(via Shizuku, no PC):

- **Stock build:** launches and runs (launcher activity shown, `:plugin` provider process up,
  analytics service started ~3.5s in). No crash.
- **Repackaged build:** crashes on the main thread with
  `java.lang.NullPointerException: Null reference used for synchronization (monitor-enter)` at
  `android.app.ActivityThread.completeRemoveProvider`, dispatched through the app's own hooked
  main `Handler`. Crash dialog, process dies.

**Proven:** the crash is introduced by the repackaging itself — not a signature/integrity check
(stock runs fine; no signature/tamper log precedes the crash), and not an Android 16 bug.

**Strong hypothesis for the mechanism:** the app loads its real code through a custom scheme
(`AppComponentFactory requestVanillaClassLoader`, `MultiDexInstaller` vanilla classloader,
`SuperpackSoSource` + compressed dex `libs.spo` + `libdextricks-early.so`). Standard apktool
rebuild + an appended `classesN.dex` is incompatible with that packer/loader, which corrupts
ContentProvider registration → the framework NPEs when removing the provider.

**Conclusion:** post-hoc binary repackaging fights the app's own packer and is not maintainable.
Compiling Tracer into the source build packs it the same way as the rest of the code, runs with
the original signature (no re-sign, no signature concern), and survives updates.
