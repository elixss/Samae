#ifndef terminus_bridge_h
#define terminus_bridge_h

#include <stdbool.h>
#import <Foundation/Foundation.h>

// iOS 27.0 - 27.2.1 path: Terminus (ANE kernel read/write, kernel
// patchfinder) instead of the Darksword exploit.
//
// The bridge is adapted from FilzaJailed27's Terminus integration. It keeps
// the cached sandbox tokens private (Application Support) instead of putting
// them in the user-visible Documents directory. Status and the crash-attempt
// counter remain in Documents for diagnostics/recovery.

// True on builds 24Axxx / 24Bxxx (27.0 through 27.2.1). 27.3 fixed both the
// ANE parser bug and the KASLR disclosure.
bool terminus_os_supported(void);

// Consume the sandbox tokens cached by an earlier run in this boot. Returns
// true when the process can now write outside its container. Cheap: no
// kernel work at all.
bool terminus_consume_cached_tokens(void);

// Full run: kernel read/write, read-write sandbox extension tokens for "/"
// and the data volume, consume them, cache them for the rest of the boot.
// Returns 0 on success.
//
// Only file access is provided on this path. The kernel-write helpers used
// on older systems (apfs_own, sandbox_elevate_to_root) stay off: Terminus'
// non-zero store is not safe on MTE-tagged heap objects.
int terminus_sandbox_escape(void);

// Root paths (typically "/" and "/private/var") whose tokens were consumed by
// the most recent successful cached/full run. Empty before a successful run.
NSArray<NSString *> * _Nonnull terminus_consumed_paths(void);

// Last bridge status line ("OK: ...", "krw_init failed ...", "disabled: ...").
// Empty before a run.
NSString * _Nonnull terminus_last_status(void);

// Used by the one-shot SpringBoard path while KRW is still initialized.
// Issues, caches and consumes the same file-access tokens as the normal path.
bool terminus_issue_tokens_in_active_session(NSString * _Nullable * _Nullable error);

// Exact iPhone18,2/24B156 one-shot live SpringBoard animation speed.
// 1.0 is stock, values below 1.0 are faster. This uses a boot-scoped
// RemoteCall handler and therefore permits only one attempt per boot.
// A reboot restores the stock in-memory speed.
bool samae_animation_speed_supported(void);
bool samae_animation_speed_requires_reboot(void);
bool samae_animation_speed_apply(double coefficient,
                                 NSString * _Nullable * _Nullable error);

// One-shot batch on the same exact target. 1.0 leaves drag at stock speed;
// zeroWake and zeroBacklightFade opt into additional SpringBoard in-memory
// changes. These two candidates need visual validation on 24B156 before a
// release UI may claim they work. A reboot restores the original behavior.
bool samae_live_tweaks_apply(double coefficient, bool zeroWake,
                            bool zeroBacklightFade,
                            NSString * _Nullable * _Nullable error);

// Links a Camera Control press to SpringBoard's own flashlight toggle until
// the next restart, locked or unlocked, without opening an app. Shares the
// one attempt per boot with animation speed, so a coefficient below or above
// 1.0 (iPhone18,2/24B156 only) can be applied in the same run.
bool samae_camera_flashlight_supported(void);
// True after a run in this boot registered the link.
bool samae_camera_flashlight_linked(void);
bool samae_camera_flashlight_apply(double coefficient,
                                   NSString * _Nullable * _Nullable error);

#endif
