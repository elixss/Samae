# Camera Control → flashlight

A single Camera Control press toggles the system flashlight, locked or
unlocked. If iOS is set to double click, its second click still opens the
selected app and leaves the flashlight unchanged. The link lives in
SpringBoard's memory and is gone after a respring or reboot. No system file is
written. The current fork ports the local Cyanide implementation to Samae's
3.8.8 Terminus session; that merged port has not been run on a device.

## How it works

SpringBoard posts `SBCaptureHardwareButtonPressNotification` once per press
from `-[SBCaptureHardwareButton _handleButtonDownAtTimestamp:isAccessibilityEvent:]`,
also when the target is **None**. The selector
`-[SBFlashlightActivityManager flashlightActivityElementRequestsTogglingFlashlight:]`
ignores its argument and calls the native toggle. One RemoteCall registers the
live manager as an observer, resolved by name through
`UIApplication.sharedApplication.appIntentsCoordinator`. SpringBoard creates
that manager once, in `_completeStartupAfterMainSceneConnect:`, and keeps it.

The current code is
`Sources/Access/Terminus/Tweaks/SamaeTerminusCameraControlFlashlight.m`.
The older direct bridge is preserved under `research/legacy-17pm/remote`.

## Setup

1. Settings → Camera → Camera Control: choose Single Click or Double Click.
2. After each restart: Samae → Tools → **Camera Control Flashlight** → Activate.

Restart before activation if CameraTorch or another Camera Control link has
already run this boot. The current Samae session permits one SpringBoard tweak
per app process; reopen Samae for another tweak.

## Device results

| | iPhone18,2 / 24B156 | iPhone19,4 / 24B91034 |
| --- | --- | --- |
| SpringBoard code checked | yes | yes, same structure |
| RemoteCall on this build | yes | proven by the Terminus demo, not by Samae |
| Older direct-bridge link registered | 2026-12-28, clean cleanup | **not run yet** |
| Older direct-bridge unlocked press | on, then off | not run yet |
| Older direct-bridge locked, display off | 4 presses, 4 toggles | not run yet |
| Current merged Samae port | build and link only | build and link only |

Presses were sent with XCUITest `XCUIDevice.press(.camera)`
(`TorchTap/tests/DirectFlashlightUITests.swift`). SpringBoard's log showed one
`Toggling flashlight` line per `Capture Button Down`.

## Limits

- The current port defers a single-click toggle when iOS expects a possible
  second click. Check the actual iOS setting on each device.
- The post also happens inside a camera app that handles the button; shutter
  behavior with the port is untested.
- A respring or reboot removes the link.
