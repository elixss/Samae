//
//  SamaeTerminusCarrierAlias.h
//  Samae
//
//  Carrier Alias: shows another name for a carrier in the status bar, Lock
//  Screen and Control Center. The user picks the names; the rules are keyed by
//  the carrier's own name, never by SIM slot or line order, so they stay right
//  when eSIMs trade places. Display only: nothing is sent to CommCenter or the
//  baseband.
//

#ifndef SamaeTerminusCarrierAlias_h
#define SamaeTerminusCarrierAlias_h

#import <Foundation/Foundation.h>
#import <stdbool.h>

// A rule: { kSamaeTerminusCarrierAliasCarrier: real name, kSamaeTerminusCarrierAliasShown: shown name }.
extern NSString * const kSamaeTerminusCarrierAliasCarrier;
extern NSString * const kSamaeTerminusCarrierAliasShown;

// Drops rules without both names, trims them, and keeps the last of several
// rules for one carrier. Names too long for the tweak are dropped too.
NSArray<NSDictionary<NSString *, NSString *> *> *SamaeTerminusCarrierAliasCleanRules(NSArray *rules);
// YES when SpringBoard would treat both as the same carrier.
BOOL SamaeTerminusCarrierAliasSameCarrier(NSString *a, NSString *b);
// Real names of the carriers seen by the last run, to offer in the editor.
NSArray<NSString *> *SamaeTerminusCarrierAliasSeenCarriers(void);

// With no rules it only looks up the carriers' names (and undoes earlier ones).
bool SamaeTerminusCarrierAliasApplyInSession(NSArray *rules);
bool SamaeTerminusCarrierAliasStopInSession(void);
// True while this SpringBoard may still hold the rules, including ones put
// there by an earlier launch of Samae.
bool carrieralias_has_state(void);
void SamaeTerminusCarrierAliasForgetRemoteState(void);

#endif /* SamaeTerminusCarrierAlias_h */
