# Personal fork: iPhone 17 Pro Max and iPhone Duo

This matrix separates a successful build from a change observed on a device.
The fork is based on upstream Samae 3.8.8 and the local Cyanide Terminus Beta 7
repository. Both targets use iOS 27.2.1, but their exact build numbers differ.

| Target | Exact build | Evidence before this merge | Status of this merged Samae build |
| --- | --- | --- | --- |
| iPhone 17 Pro Max (`iPhone18,2`) | `24B156` | The older Samae research branch issued and reused Terminus sandbox tokens and read back a changed SpringBoard drag coefficient. App Data Backup and a synthetic restore passed there. | arm64e Release build passes. No merged-app device run yet. |
| iPhone Duo (`iPhone19,4`) | `24B91034` | Standalone DuoLeft alpha.4 injected cleanly in the seventh run. The user confirmed the Home Screen stays on the same page after switching right to left; the log shows page 103 retained instead of 102. | Exact Terminus profile and DuoLeft native tweak are included. No Samae native injection on the Duo yet. |

## Included from Cyanide and upstream Samae

Upstream Samae 3.8.8 already ports the Cyanide Terminus Beta 8 kernel profiles
and iOS 27 tools: SBCustomizer, Home Layout Extras, one-shot App Library/dot/
Dock/wake/backlight/gesture controls, drag coefficient, App Switcher Grid,
iPad Dock, locked previews, StatBar, NSBar, NiceBar Lite, Powercuff, CarPlay
without Siri, JIT, App Decrypt, Process Viewer, Daemon Manager and related file
tools. The exact `iPhone18,2/24B156` and `iPhone19,4/24B91034` profiles are
present. Their presence and a successful build do not establish that each
effect works on these two device/build pairs. Try one live tweak per session,
and record its visible effect and restore separately.

This fork adds Camera Control Flashlight from the local Cyanide source to the
current Samae Terminus session, gated to the two exact targets. The underlying
behavior was developed and tested in CameraTorch and the older fork; its port
into this merged Samae build has compile and link verification only. Use one
Camera Control owner per boot.

## DuoLeft in Samae Native Runtime

DuoLeft is listed only on the iPhone Duo and is off by default. It includes the
seventh-run Home Screen page fix, the left-side status controls, Dynamic Island
movement and the edge double-tap. Enabling DuoLeft skips DuoMirror for that
native injection. Close the standalone DuoLeft app before starting Samae Native
Runtime: both use SpringBoard hooks. A respring or closing Samae removes the
native tweak. The standalone app's Shortcuts action has not been ported into
Samae.

## Deliberately not claimed as working here

The local Cyanide branch's Force 120 Hz setting asks iOS for that rate; its
README says iOS chooses the actual presented rate. A measured 120 Hz result on
these exact targets is absent, so this fork does not claim or expose it. The
same applies to Cyanide modules without exact-build proof here, including Axon,
Gravity, Dynamic Stage, Location Simulator, QuickLoader and live wallpaper
hooks. Samae's existing wallpaper and theme tools may cover related user
tasks, but their mechanisms and test results are separate.

The [older 17 Pro Max matrix](17pm-feature-matrix.md) records the pre-3.8.8
research branch. Its “missing” entries are historical; use this matrix and
the current app source for the merged fork.
