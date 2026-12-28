# Camera Control → Focus picker: static research

Status: **candidate only**. Exact target: `iPhone18,2` / `24B156`.
No device RemoteCall, observer registration, or button test was performed for
this candidate. It is not exposed in Samae.

## Relevant SpringBoard path

The existing Camera Control link observes
`SBCaptureHardwareButtonPressNotification`, which is emitted once per button
down on the tested 17 Pro Max, locked and unlocked. SpringBoard retains an
`SBFocusActivityManager` as `_focusActivityManager` in
`SBAppIntentsCoordinator`.

In the exact 24B156 SpringBoard dyld cache,
`-[SBFocusActivityManager toggleActivityPickerPresentation]` starts at
`0x22750def0`. Its first argument is only `self` in `x0`; it does not read
`x1` or `x2`. It opens or dismisses the native Focus picker. It is absent from
the class's Objective-C method list, so registering its name directly as an
`NSNotificationCenter` selector will not work. The picker controller's
`_canShowWhileLocked` at `0x22726c068` returns `YES`. This confirms that the
controller supports lock-screen presentation, not that every surrounding
policy gate will permit this button route.

One possible adapter is a one-argument alias added to the live manager class
with `class_addMethod`. The alias would point to the existing no-argument
function. The notification and selector arguments are extra registers that
this function does not consume. A host-only
[`FocusAliasProbe.m`](../tests/FocusAliasProbe.m) posted two notifications
and observed two calls. This proves the basic ABI idea on macOS only.

## Pointer-authentication requirement

In this cache, `class_addMethod` at `0x1804217f4` calls its internal
`addMethod`, which applies `autiza` to the supplied IMP and then re-signs it
with `pacia` for the method-list slot. A raw pointer from the cache address
would fail. The existing RemoteCall PAC signer can produce an IA signature
using SpringBoard's target key and modifier zero, but using that signature
as a method IMP remains untested. The static `0x22750def0` address also needs
the exact target shared-cache slide and a read-only identity/byte check before
any class mutation. The existing address translator expects a function mapped
in the app's local dyld images, so it cannot be used directly for this
SpringBoard-only function.

## Limits before a device experiment

- This path presents the Focus **picker**. It does not toggle a configured
  Focus mode without interaction.
- The notification's posting thread must be suitable for UI presentation.
  That has not been established by the flashlight test.
- `class_addMethod` on this system class, target-key IMP signing, and the
  observer's behavior under lock need a bounded on-device proof.
- The manager and class must be resolved and type-checked again in the live
  SpringBoard, as the flashlight link does. A failed preflight must leave the
  class and notification center untouched.
- Any test must be one-shot for a fresh boot, memory-only, and require a
  restart before retry. The Action Button's authentication and suppression
  rules are not automatically inherited by this direct picker route.

Silent Mode does not have the same no-argument receiver in this cache. Its
native system action uses a block that reads the ringer state and calls a
multi-parameter setter; the Focus-picker alias does not solve that action.
