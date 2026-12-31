//
//  SamaeTerminusStatBar.h
//  StatBar port: reads battery temp + free RAM in our app process, then
//  installs/updates a dedicated SpringBoard overlay UIWindow via the
//  remote-call bridge.
//

#ifndef SamaeTerminusStatBarH
#define SamaeTerminusStatBarH

#import <stdbool.h>

bool SamaeTerminusStatBarApply(bool celsius, bool showNet, bool showCPU, bool showLabels, bool networkOnly);
bool SamaeTerminusStatBarApplyInSession(bool celsius, bool showNet, bool showCPU, bool showLabels, bool networkOnly);
bool SamaeTerminusStatBarStopInSession(void);
void SamaeTerminusStatBarForgetRemoteState(void);

#endif
