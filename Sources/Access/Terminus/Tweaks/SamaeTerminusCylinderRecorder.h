// SPDX-License-Identifier: AGPL-3.0-only
//
//  Adapted for Samae from the Cylinder implementation in
//  https://github.com/vishalvinjapuri/ios-cylinder by vishalvinjapuri,
//  itself adapted from Cyanide. The Cylinder effect scripts and Lua runtime
//  are MIT-licensed; see Cylinder/LICENSE-Cylinder and Cylinder/LICENSE-Lua.
//

//
//  SamaeTerminusCylinderRecorder.h
//  Samae
//
//  Runs Cylinder's effect scripts here, in Cyanide, over a whole page swipe and
//  keeps what they do to the page and its icons as keyframes. Knows nothing of
//  SpringBoard, so the tests can run every effect on the Mac.
//

#ifndef SamaeTerminusCylinderRecorder_h
#define SamaeTerminusCylinderRecorder_h

#import <Foundation/Foundation.h>
#import <QuartzCore/QuartzCore.h>

// The screen and a page's grid, as SpringBoard has them.
typedef struct {
    CGSize page, screen;
    long columns, rows, maxIcons;
    double looseness;      // 0 or 1: exact to the eye; more: fewer keyframes
} SamaeTerminusCylinderGeometry;

// What happens to one layer from "one page to the right" (time 0) through "in
// place" (time 1/2) to "one page to the left" (time 1). Either may be nil: the
// effect leaves that alone.
@interface SamaeTerminusCylinderTrack : NSObject
@property (nonatomic) CAKeyframeAnimation *move;    // "transform", on top of the layer's own
@property (nonatomic) CAKeyframeAnimation *fade;    // "opacity"
@end

@interface SamaeTerminusCylinderRecording : NSObject
@property (nonatomic) SamaeTerminusCylinderTrack *page;                  // nil if icons move by themselves
@property (nonatomic) NSArray<SamaeTerminusCylinderTrack *> *icons;      // in the order given; nil if only the page moves
@property (nonatomic) NSUInteger keyframes;
@end

// Effects are named "author/effect", or just "effect" for Cyanide's own.
NSArray<NSString *> *SamaeTerminusCylinderAllEffects(void);
NSString *SamaeTerminusCylinderEffectTitle(NSString *effect);
NSString *SamaeTerminusCylinderEffectAuthor(NSString *effect);

// Runs `effects` one after the other, as Cylinder does. `icons` are frames on
// the page, in reading order. If the effect moves the page and also its icons,
// or `onIcons` is set, the page's part is worked into the icons' tracks, so only
// one kind of layer ever needs animations. nil and `error` if a script fails.
SamaeTerminusCylinderRecording *SamaeTerminusCylinderRecord(NSArray<NSString *> *effects, SamaeTerminusCylinderGeometry geometry, NSArray<NSValue *> *icons,
                         BOOL onIcons, NSString **error);

#endif /* SamaeTerminusCylinderRecorder_h */
