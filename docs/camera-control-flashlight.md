# Camera Control → flashlight

A Camera Control press toggles the system flashlight, locked or unlocked,
without opening an app. The link lives in SpringBoard's memory and is gone
after a restart. No system file is written.

## How it works

SpringBoard posts `SBCaptureHardwareButtonPressNotification` once per press
from `-[SBCaptureHardwareButton _handleButtonDownAtTimestamp:isAccessibilityEvent:]`,
also when the target is **None**. The selector
`-[SBFlashlightActivityManager flashlightActivityElementRequestsTogglingFlashlight:]`
ignores its argument and calls the native toggle. One RemoteCall registers the
live manager as an observer, resolved by name through
`UIApplication.sharedApplication.appIntentsCoordinator`. SpringBoard creates
that manager once, in `_completeStartupAfterMainSceneConnect:`, and keeps it.

The code is `Sources/Access/terminus/remote/camera_flashlight.inc`.

## Setup

1. Settings → Camera → Camera Control: **None**, Single Click.
2. After each restart: Samae → Tools → **Camera Control Flashlight** → Activate.

It uses the one SpringBoard attempt per boot that Animation Speed also needs.
On the 17 Pro Max the speed can be set in the same run.

## Device results

| | iPhone18,2 / 24B156 | iPhone19,4 / 24B91034 |
| --- | --- | --- |
| SpringBoard code checked | yes | yes, same structure |
| RemoteCall on this build | yes | proven by the Terminus demo, not by Samae |
| Link registered | 2026-12-28, clean cleanup | **not run yet** |
| Unlocked press | on, then off | not run yet |
| Locked, display off | 4 presses, 4 toggles | not run yet |

Presses were sent with XCUITest `XCUIDevice.press(.camera)`
(`TorchTap/tests/DirectFlashlightUITests.swift`). SpringBoard's log showed one
`Toggling flashlight` line per `Capture Button Down`.

## Limits

- With an app assigned, the button opens that app and also toggles the light.
- The post also happens inside a camera app that handles the button, so a
  shutter press there also requests a toggle. Not tested.
- With None, SpringBoard still prewarms Visual Intelligence on each press.
- The only way to remove the link is a restart.
