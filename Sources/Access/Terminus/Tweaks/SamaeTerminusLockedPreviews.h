//
//  SamaeTerminusLockedPreviews.h
//  Terminus
//
//  Locked App Previews: notification previews for apps locked with
//  "Require Face ID" (iOS 18 App Protection). When an app is locked, the
//  bulletin server (BulletinBoard, in SpringBoard) sets that app's preview
//  setting to 3, which hides the content whatever Settings says. This makes
//  -[BBAppProtectionMonitor isApplicationLocked:] answer NO and has the
//  server re-evaluate the locked apps, which turns 3 back into the default,
//  so the normal preview settings apply again. Opening the app still asks
//  for Face ID.
//
//  The preview settings are saved by the server, so they stay after a
//  respring; turning the tweak off locks them again.
//

#ifndef locked_previews_h
#define locked_previews_h

#import <stdbool.h>
#import <stdint.h>

bool SamaeTerminusLockedPreviewsApplyInSession(void);
bool SamaeTerminusLockedPreviewsStopInSession(void);
void SamaeTerminusLockedPreviewsForgetRemoteState(void);
// True after a successful apply until a stop has locked the previews again
// (survives Terminus and SpringBoard restarts, like the saved settings).
bool SamaeTerminusLockedPreviewsRelockPending(void);
// SpringBoard's BBServer instance (0 if not found). Needs an open session.
uint64_t SamaeTerminusLockedPreviewsFindBbserver(void);
// The server's section infos by section ID (0 if unavailable). `server` is
// only needed on iOS 27, which has no +[BBServer savedSectionInfo].
uint64_t SamaeTerminusLockedPreviewsSavedSectionInfo(uint64_t server);

#endif /* locked_previews_h */
