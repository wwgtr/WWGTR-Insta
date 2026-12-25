# Honista's protection system — what we know and how we know it

Honista (`cc.honista.app`) ships packed with a native app-protector, not a plain Gradle-built APK.
This document separates what was **proven on-device** (controlled logcat comparison via Shizuku,
no PC) from what is **inferred** from static structure, so nobody treats a hypothesis as fact later.

## 1. Packing components (static facts, from APK structure)

| Component | Role |
|---|---|
| `libdextricks-early.so` | Loads very early (before any Java code runs); unpacks/prepares the compressed dex before the ClassLoader can reach it |
| `libtamper.so` | Anti-tamper checks — name implies integrity/signature checks, but the internal mechanism is opaque native code; not disassembled |
| `libnc.so` | Likely an additional native-code protector or a bridge between the native and Java layers |
| `libobf.so` | Extra obfuscation layer |
| `SuperpackSoSource` | Custom source that loads `.so` libraries from a packed archive instead of the normal Android lib path |
| `assets/lib/libs.spo` | The real dex, compressed in a proprietary format — not a plain `.dex` readable directly by apktool/baksmali |

## 2. Custom code-loading scheme

Instead of standard `MultiDex`:
- Overrides `AppComponentFactory` and calls `requestVanillaClassLoader` — forces the system to hand
  back an unmodified ("vanilla") classloader.
- A custom `MultiDexInstaller` runs on that vanilla classloader, unpacks `libs.spo` via
  `libdextricks-early.so`, and injects the real dex into memory at boot, before
  `Application.onCreate()` even starts.

**Implication:** any conventional modding pipeline (apktool decode → smali edit → rebuild → append
a new `classesN.dex` → re-sign) never touches the real code — it operates on the shell/stub dex, not
the dex packed inside `libs.spo`. A patch built that way is foreign to the structure the protector
expects, which is why naive repackaging breaks the app.

## 3. Runtime structure

- App class: `com.instagram.app.App` (extends `InstagramAppShell`), has `attachBaseContext()` and
  `onCreate()`.
- Launcher: `com.app.launcher_0`.
- Plugin loader: `com.lib.app.manager.PluginManagerProvider` — a `ContentProvider` running in a
  separate `:plugin` process, apparently managing extra module loading isolated from the main
  process.
- 20 dex files (`classes.dex` .. `classes19.dex`); the `App` class lives in `classes19` — a typical
  layout for output split up by a protector.

## 4. Main-thread Handler hook + custom crash handler

- Honista hooks the main `Handler` (obfuscated class `X.mh`) — main-thread messages (including
  lifecycle and system events) pass through its own layer before reaching Android's default
  dispatch.
- It installs its own `UncaughtExceptionHandler` (class `LX/Bm`) **after** app init — any crash
  tracer installed earlier gets silently overwritten and loses its hook unless it chains after
  Honista's own install point.

## 5. What was actually proven (controlled comparison, Shizuku logcat, on-device, no PC)

**Stock build:** launches normally — launcher shown, `:plugin` provider process up, the analytics
service (AppMetrica) starts ~3.5s in. No crash, no signature/tamper log line of any kind.

**Repackaged build** (apktool decode → inject → rebuild → append dex → re-sign): crashes with

```
java.lang.NullPointerException: Null reference used for synchronization (monitor-enter)
at android.app.ActivityThread.completeRemoveProvider
```

dispatched through the same hooked Handler (`X.mh`), with a standard system crash dialog — the
process dies, it is not silently killed.

**Proven conclusion:** the crash is caused by the repackaging itself, **not** a signature/integrity
check deliberately killing the process, because:
1. The stock build runs fine — a general "kill on mismatched signature" check would still need to
   let the stock-signed build through, and it does, with no anomalous behavior either way.
2. No signature/integrity log line precedes the crash — the exception is a standard framework NPE,
   not an exception thrown by protection code.
3. The crash site is exactly where ContentProvider registration/removal happens — exactly where the
   custom code-loading scheme intervenes (plus likely interaction with `PluginManagerProvider`).

## 6. Strong hypothesis (not 100% confirmed, but consistent with the evidence above)

Standard apktool rebuild + an appended dex is incompatible with `SuperpackSoSource` +
`libdextricks-early.so`'s assumptions about dex/resource structure, corrupting ContentProvider
registration and causing the framework to NPE during cleanup.

## 7. What remains unconfirmed

- Whether the original native code performs an explicit signature check at all (the `libtamper.so`
  name suggests it, but the native code is packed and was not disassembled instruction-by-instruction).
- Whether the protector separately validates `libs.spo`'s own integrity (an internal checksum)
  independent of the APK signature.
- The "crash = packing conflict, not a deliberate security check" conclusion rests on the **absence
  of evidence for a deliberate check**, not on a full internal teardown of the protector.

## 8. Practical consequence

Because of this architecture, any post-build binary modification of the Honista APK is unreliable
and unmaintainable — it breaks on every update and collides with the protector in unpredictable
ways. The only durable approach is **source integration** (compiling the addition into the
developer's own build), which is why `tracer-devkit.zip` (see `README.md` in this folder) was
delivered as a source module for the Honista developer to integrate directly, instead of binary
injection.
