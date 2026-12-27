# iPhone 17 Pro Max / 24B156: Samae animation proof

On 2026-12-27, a signed `arm64e` Debug build from commit `0479b44` plus an
explicit `--samae-animation-selftest` launch hook ran on the user's
`iPhone18,2` with iOS 27.2.1 (`24B156`). The test requested a SpringBoard
animation-duration coefficient of `2/3` (a nominal 1.5× speed).

## Observed

- `krw_init` reached ready with capabilities `0xfef`.
- Samae located its own `proc` via the bounded PID hash, found the sandbox
  extension and issued tokens for `/` and `/private/var` in the same KRW run.
  The tokens were consumed and `/private/var/mobile/Library` was readable.
- The SpringBoard RemoteCall resolved PID 37 and returned `getpid=37`.
- The drag operation logged `RC DRAG PASS coefficient=0.667 ... readback=1`.
  The Double value and sentinel matched via target-process `memcmp`.
- The RemoteCall restored its temporary state, fields and task guard. The
  exception handler remains retained until reboot, as on the original H18
  RemoteCall route. The PAC helper logged `cleanup quarantined=1` after a
  failed `thread_terminate`; this needs a separate lifecycle review before
  claiming full cleanup or running another RemoteCall in this boot.
- The app wrote `readback verified; visual effect untested` to its durable
  self-test result. No kernel panic or app termination was observed during
  this test.
- After Samae was terminated and relaunched in the same boot for a read-only
  Status Bar diagnostic, it consumed the cached `/` and `/private/var` tokens
  (`handle 1` and `handle 2`) without another `krw_init`. The diagnostic read
  the iOS 27 status bar route. This verifies boot-local token reuse.

## Still open

- Observe and, if possible, measure app open/close animation duration against
  the stock value on a fresh boot. Writing and reading the UIKitCore value
  does not by itself prove a visible timing change.
- Test actual file tools and their restore paths separately. The token-reuse
  diagnostic proves access to its status bar data, not every system location.
- Review the PAC-helper quarantine result before further live-tweak trials.

The complete console log is kept locally at
`/tmp/samae17pm-animation-selftest.log` and the copied device result at
`/tmp/samae17pm-animation-selftest.txt`. The token-reuse console log is at
`/tmp/samae17pm-token-reuse.log`. They are not checked into Git.
