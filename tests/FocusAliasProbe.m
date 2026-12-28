// SPDX-License-Identifier: GPL-3.0-only
// Host-only ABI probe. Does not load iOS code or touch a device.
#import <Foundation/Foundation.h>
#import <objc/runtime.h>

@interface FocusProbe : NSObject
@property(nonatomic) NSUInteger calls;
@end
@implementation FocusProbe
@end

// Models a direct no-argument instance method: x0 is self. An Objective-C
// call supplies extra selector/notification arguments, which this function
// does not consume.
static void DirectToggle(FocusProbe *self) {
    self.calls += 1;
}

int main(void) {
    @autoreleasepool {
        FocusProbe *target = [FocusProbe new];
        SEL callback = sel_registerName("cameraFocusNotification:");
        if (!class_addMethod(FocusProbe.class, callback,
                             (IMP)DirectToggle, "v24@0:8@16")) return 1;
        NSNotificationCenter *center = NSNotificationCenter.defaultCenter;
        [center addObserver:target selector:callback
                     name:@"CameraFocusProbe" object:nil];
        [center postNotificationName:@"CameraFocusProbe" object:nil];
        [center postNotificationName:@"CameraFocusProbe" object:nil];
        [center removeObserver:target];
        NSLog(@"direct-noarg alias calls=%lu", (unsigned long)target.calls);
        return target.calls == 2 ? 0 : 2;
    }
}
