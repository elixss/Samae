# JinSB integration and Samae Native Runtime

Initially reviewed [34306/jinsb](https://github.com/34306/jinsb) at tag **1.0.13**
(`6a774cb`); the native runtime is now updated to tag **1.0.14** (`4c60d89`). The project describes iOS 27.0–27.2.1 and the betas from
27.0 beta 3 to 27.2.

## 3.8.7: one Terminus, Samae naming, native sources

Samae previously carried two Terminus engines: its own newer core and the
older snapshot inside the embedded JinSB runtime. That duplication is gone.

- **No second Terminus.** The JinSB `terminus/` tree is not compiled. The only
  part of the runtime that needed it, `Kernel.m`, is now
  `Sources/Access/SamaeNative/runtime/SamaeNativeKernel.m`. It opens Samae's
  engine through `terminus_warm_kernel_backend()`, gets the root sandbox
  extensions through `terminus_sbx_escape()`, and uses the engine's own
  `krw_*`, `proc_self()`/`task_self()` and pointer-decoding helpers. After the
  hook runs it closes the session through `SamaeTerminusReleaseKernelSession()`,
  matching JinSB's original "inject once, close the kernel session" flow.
- **One app binary.** The native runtime is compiled into the Samae app target
  instead of an embedded framework. Its tweak tables are found through the
  app's Mach-O header and its resources (`default_source.json`,
  `respring.html`) live in the app bundle. The build no longer signs or embeds
  a second framework.
- **No duplicate Cylinder.** JinSB's native Cylinder implementation and its
  `cylinder_lua` copy were removed. Samae's existing Cylinder implementation,
  scripts and Lua runtime remain the single Cylinder path until that tool is
  ported to native hooks in a later pass.
- **Samae naming.** Runtime paths and identifiers now use `SamaeNativeRuntime`,
  `SamaeNativeKernel`, `SamaeNativeBundle` and `Sources/Access/SamaeNative`.
  The Tools entry is **Samae Native Runtime**; the standalone source screen is
  **Tweak Sources**. Built-in source/package identifiers use the
  `com.hitori.samae` prefix and the source name **Samae**.
- **JinSB stays credited.** The original JinSB attribution is kept in
  `Sources/Access/SamaeNative/NOTICE-JinSB.txt`, `THIRD_PARTY_NOTICES.md`,
  the README and the in-app Credits screen. Upstream tags 1.0.13 and 1.0.14 do not declare
  an explicit licence for the runtime, MilkyWay, DuoMirror, NetHUD, 2nd, Dock5,
  the source format or the JavaScript source. Those parts are included on the
  author's permission, confirmed by the user, and are not presented as GPL.
  Atria is GPL-3.0.
- **Native sources.** Tweak Sources now uses JinSB's source manager and
  JavaScript runtime: `source.json` plus `tweaks/<Name>/package.json`,
  `tweak.js` and an optional `icon.png`. The repository includes a Samae
  `source_template/`, a `source/` folder for the built-in tweaks and
  `tools/make_source.py` to build either an inline source or a folder source.
  Installed JavaScript tweaks run through the native hook runtime after
  injection. Samae's RemoteCall Live Tweaks screen no longer offers its old
  "Run downloaded JavaScript tweaks" mode.
- **Built-in RemoteCall tools remain.** StatBar, NSBar, NiceBar Lite,
  SBCustomizer, Layout Extras, App Switcher Grid, Locked Previews, Hide Home
  Bar, Carrier Alias, FastLockX, Powercuff, OneShot, Cylinder and the other
  existing Terminus actions are unchanged for this pass. Converting those to
  native hooks is a separate, larger project.
- **Not device-validated.** This build has compile and static validation only.
  The injector installs hooks inside SpringBoard, so a bad hook can freeze or
  restart SpringBoard. It needs arm64e and iOS 27.0–27.2.1. Native mode is
  process-scoped; terminate Samae to return to its own Terminus route.

## 3.8.8: JinSB 1.0.14 runtime fix

JinSB tag **1.0.14** (`4c60d89`) fixes a freeze when the app is closed while
SpringBoard is inside one of its hooks and shortens the injector's lock hold.
Only `Hook.m` and `Inject.m` changed; the Terminus, source-format and bundled
tweaks were untouched. Both files are ported into
`Sources/Access/SamaeNative/runtime`.

- **Closing inside a hook.** The dead-man switch now arms a process-exit
  source and keeps a prepared "run on unchanged" reply for the exception the
  app was working on. A hook call returns through a per-depth gate entry
  instead of the invalid `FA_RET` address. If the app ends first, SpringBoard
  opens the gate and runs on; a late return is forwarded to the hooked
  method's caller instead of leaving SpringBoard's main thread waiting.
- **Shorter injection lock.** The injector polls the helper lock every 3 ms
  instead of 50 ms, remembers the previous stack slot so later injections
  find the helper faster, limits the candidate threads from seven to three,
  and logs how long the lock was held.
- **Larger hook names.** The selector buffer in a hook entry grows from 128
  to 768 bytes, with generation tracking for gate re-arming and a lost-thread
  path if SpringBoard runs on by itself.
- **Same local boundary.** The 1.0.14 changes are in JinSB's hook/injector
  layer, not its Terminus. They therefore apply unchanged to Samae's single
  Terminus engine and keep Samae's naming and permission attribution.
- **Not device-validated.** The build has compile and static verification
  only. The freeze scenario addressed by 1.0.14 still needs a physical device
  to confirm.

## Permission and the two engines

The native hook engine and Samae's Terminus core both use SpringBoard's
exception/hook channel. They are never active at the same time. Starting native
mode stops Samae Live Tweaks, releases Samae's Terminus kernel session and
keeps Samae's Terminus routes disabled for the rest of that process run. The
native runtime runs on Samae's single Terminus engine for kernel work; it no
longer carries a second Terminus.

## What else was ported into Samae's Terminus (GPL-3.0)

1. **Terminus store-visibility timing** from `jinsb/terminus/krw/krw_ext.{h,m}`
   (GPL-3.0). After the bulk acknowledgement cache is frozen, Terminus probes
   three unsigned-max stores through `host_statistics64`. Only if all three
   probes complete does it replace the fixed waits:

   - a two-map exact store settle of 1.2 s becomes zero when stores are
     visible on return, otherwise three times the worst measured time plus
     20 ms, capped by the original 1.2 s;
   - the 1.5 s transport unload delay becomes the same calibrated bound when
     available.

   Missing or inconclusive probes keep the original fixed waits. The launch
   argument `--no-store-calibration` disables calibration entirely. Samae
   implementation: `Sources/Access/Terminus/Engine/Sources/KRW/SamaeTerminusStoreTiming.*`.
2. **Socket receive-tail visibility wait.** A two-map socket install now waits
   for the tail store before the next `send()`; previously it could consume a
   stale tail.
3. **Complete 5 App Dock path.** The standalone action uses SBCustomizer's
   all-scene dock patch for counts 4–7, so the iPhone Duo's per-scene floating
   Docks are reached. The Home Screen grid is untouched.
4. **Terminus beta-build fixes** from 1.0.13. The KASLR function-start scan
   accepts directly-called functions without a `bti c` landing pad, the host
   statistics scan recognises the 27.0-beta `umaddl` signature, and the engine
   rejects the first two iOS 27.0 beta builds before kernel work because their
   ANE driver takes two more objects from the forged context.

Samae's Terminus core was not replaced. It has newer device manifests, derived
RemoteCall layouts, MTE handling, Duo sessions, A13 legacy support and sandbox
grants. JinSB's app was faster because it injects a small set of native hooks
once, not because its older KRW primitive is newer. The native hook layer has
now been adopted on top of Samae's newer engine.

## Feature coverage

| JinSB feature | Samae status |
|---|---|
| Native runtime / hooks | Adapted into the app and running on Samae's single Terminus engine. |
| MilkyWay, DuoMirror, Dock5, 2nd, NetHUD, Atria | Included as native tweaks; enabled from the Samae Native Runtime panel. |
| Cylinder | Samae's existing implementation remains on RemoteCall for now; JinSB's duplicate native Cylinder and Lua copy were removed. |
| Source format and source manager | Adopted as Samae's Tweak Sources format; `source_template/` and `source/` are included. |
| ClearDock, LabelFade, NoPageDots | Included as built-in JavaScript source packages under the Samae source. |
| Tweak Sources UI | Samae's old RepoTweaks JSON-feed engine was removed; the native source manager/UI is used. |

## The runtime was deferred in 3.8.4 and 3.8.5

Those releases did not copy the native runtime because upstream tag 1.0.13 had
no explicit licence for it and the hook channel was a separate high-risk
architecture. That permission was confirmed by the user for 3.8.6. The 3.8.6
build embedded the runtime as a separate framework with its own copy of
Terminus; 3.8.7 removes that duplication and keeps only Samae's engine.

## 1.0.13 runtime updates included

The embedded runtime includes JinSB 1.0.13's forwarded-method type lookup for
hosted scenes, faster Atria slider updates, JavaScript pointer pass-through,
settings backup, MilkyWay's "Open in Window" action and landscape orientation
fix, NetHUD's top-line persistence and 2nd's clock matching for seconds.
