# iPhone 17 Pro Max: UI feature acceptance matrix

Target: `iPhone18,2`, iOS 27.2.1, build `24B156`. This tracks the interface and customization features discussed for one Samae app. **Source present** means a route exists in this checkout; it does not mean that Samae has applied that feature on this exact device and build. A feature is complete only after its effect and its restore path have been observed on the device.

## Foundation

| Requirement | Source status | Device status on `24B156` | Evidence |
| --- | --- | --- | --- |
| Exact Terminus kernel read/write profile | Samae's vendored [profile table](../Sources/Access/terminus/krw/target_profile.m) now contains the exact `iPhone18,2/24B156` row from the [locally tested profile](../../Terminus/sources/krw/target_profile.m). | Local Terminus has passed bounded kernel reads, writes and restore. Samae selected the profile on-device, but three attempts stopped at `zero64` with `no ANE resources`; kernel I/O in Samae remains **unverified**. | [17PM status](../../Terminus/17PM-STATUS.md) |
| Sandbox file access | Samae [issues tokens and immediately deinitializes KRW](../Sources/Access/terminus_bridge.m); [TerminusAccess](../Sources/Core/TerminusAccess.swift) consumes cached tokens on later launches. | Open for Samae on this device. The local Terminus proof does not validate this bridge. | [Samae access route](../Sources/Access/terminus_bridge.m) |
| Live SpringBoard changes | Samae now includes an exact-target one-shot [RemoteCall bridge](../Sources/Access/terminus_animation_bridge.m) for the drag coefficient. It issues file tokens in the same KRW session. Local Terminus separately reports a SpringBoard `getpid` RemoteCall and an animated overlay on this build. | The new bridge **builds but has not reached SpringBoard on-device**. Its handler requires a reboot before another attempt. Other live tweaks are not yet integrated. | [17PM RemoteCall evidence](../../Terminus/17PM-STATUS.md), [Cyanide Terminus Beta 1](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-1) |

## Features

| Feature | Samae now | Dependency for this target | Acceptance on `24B156` |
| --- | --- | --- | --- |
| **Animation speed** (`UIAnimationDragCoefficient`) | Dedicated [Animation Speed](../Sources/App/AnimationSpeedTool.swift) control and exact-target native bridge are present. The bridge writes and compares the value and revision sentinel inside SpringBoard, with rollback on partial failure. | One guarded RemoteCall session; a reboot restores the in-memory default before another attempt. The [Cyanide method](https://github.com/kolbicz/DarkSword-Tweaks/blob/main/override_drag_coefficient.m) is the upstream reference. | Slider changes measured launch/close animations, and restart restores the original behavior. **Open: source build only.** Cyanide Beta 1 lists the tweak as applied on `iPhone18,2/24A446`, with visual confirmation incomplete for some listed tweaks, not on this build. |
| Disable icon fly-in | [Existing preference toggle](../Sources/Core/SpringBoard.swift) (`SBDisableIconFlyInAnimation`). | Sandbox file access and SpringBoard reload. | Visual effect and restore **open**. |
| Zero wake animation and backlight fade | No dedicated controls. | Live SpringBoard process access, following [Cyanide's tested tweak list](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-1). | Wake, lock and restore **open**. |
| Double-tap to lock | No control. | SpringBoard gesture hook / RemoteCall. | Home Screen gesture, exclusions and removal **open**. |
| Disable App Library | No control; icon theme code can [move original icons into the Library](../Sources/Core/IconLayout.swift), which is a different behavior. | SpringBoard object change / RemoteCall. | Library page hidden without losing apps; restore **open**. |
| Home Screen grid, dock slots and icon labels | [Home Screen presets](../Sources/Core/IconLayout.swift) save placements; they do not alter grid capacity or label rendering. | SpringBoard layout changes / RemoteCall. | Grid, widgets, orientation and restore **open**. |
| Home/dock spacing and icon scale | Icon themes and presets exist; Cyanide's live layout adjustments do not. | SpringBoard layout changes / RemoteCall. | Visual values and restore **open**. |
| App Switcher grid and grouped notifications | No equivalents. Cyanide Beta 1 says Axon Lite is [not working on iOS 27 yet](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-1). | SpringBoard hooks / RemoteCall. | **Open; upstream iOS 27 behavior unproven.** |
| Live battery/RAM/network overlays | [Status Bar](../Sources/App/StatusBarTool.swift) edits static overrides, not live readings. | Running SpringBoard code or a retained helper. | Live updates, background lifetime and removal **open**. |
| Icon themes and Home Screen presets | [Present](../Sources/App/ThemesView.swift) and [documented](../README.md). | Sandbox file access. | Apply and restore in Samae on this build **open**. |
| Animated wallpapers, passcode/dialer themes and Wallet artwork | [Present](../Sources/App/WallpapersHome.swift), [Themes](../Sources/App/ThemesView.swift), and [documented](../README.md). | Sandbox file access. | Apply and restore in Samae on this build **open**. |
| Status bar, badges, Camera and Liquid Glass | [Present in Tools](../Sources/App/ToolsView.swift), [Apps](../Sources/App/AppsView.swift), and [documented](../README.md). | Mostly sandbox file access; individual private keys may be ignored on this iOS build. | Check each visible effect and restore **open**. |

For live tweaks, [Cyanide 2 Beta 1](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-1) is the relevant upstream behavior reference. Its reported successful run was on `iPhone18,2/24A446` (iOS 27.0.1). Its release notes explicitly distinguish *applied* from *visually confirmed*. No entry in this matrix treats that run, a static build, or the local Terminus proof as a substitute for a Samae test on `24B156`.

## Build and next device check

The 17PM-specific app must be built as `arm64e`; use `xcodebuild -project Samae.xcodeproj -scheme Samae -configuration Release -sdk iphoneos -arch arm64e CODE_SIGNING_ALLOWED=NO build`. A static check against the local `24B156` dyld cache found the iOS 27 drag setter and the guarded double value, revision slot and revision counter at the layout the bridge expects. Target-process address translation and visible effect remain runtime checks.

A signed build should first run with `--sbx-dry` on a fresh boot to inspect the token lookup without changing the extension length. The previous three Samae launches in the old boot stopped earlier, at `zero64` with `no ANE resources`; none reached the lookup or the new animation bridge. Normal app launch defers automatic Terminus initialization on this exact target so Animation Speed can use the first ANE session when selected.
