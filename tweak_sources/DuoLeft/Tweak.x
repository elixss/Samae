// DuoLeft - the closed two-display iPhone (iPhone19,4, iOS 27.2.1) for the left hand: dock, status cluster, Dynamic
// Island and the layout of the apps on the left side. Based on DuoMirror of jinsb (https://github.com/34306/jinsb).
//
// Only the closed phone is supported: the wide display is left alone, and nothing is changed while it is in use.
//   dock      SpringBoard can put it on any edge itself (UIRectEdge); it asks one method for the edge.
//   cluster   its place follows the reading direction of the whole system, there is no setting. The bounds origin of
//             the view around it is moved instead: SpringBoard sets frames again and again, never that origin, and
//             touches follow by themselves. The home screen has one cluster (status bar window), every app its own.
//   island    the same, on the view around that of SBSystemApertureViewController (its own subviews are reset with
//             every layout). Its centre is mirrored: the pill goes to the left edge, an expanded island stays.
//   icons     take the column that gets free on the right, below the camera, which cannot move. The App Library and the page of widgets too.
//   apps      SpringBoard tells every app where its bars belong and which corners are taken; the app lays itself out:
//               bar position   1 = horizontal, 2 = leading, 3 = trailing. On the cover display it is always 3; the
//                              left app of the open phone gets 2 - so apps know how to do that.
//               edge insets    84 pt at the right edge for the cluster's column: at the left edge.
//               corner insets  {top left, bottom left, bottom right, top right}: the cluster's corner is mirrored,
//                              the camera's stays taken as well.
//               occlusion      the cluster's rectangle among the scene regions: mirrored.
//   gesture   two taps on a side edge bring everything to that side (the trigger of DuoMirror's Reachability). A narrow
//             transparent window takes them. There is one only at the edge the elements are not at, and not where a
//             keyboard has its keys: a touch that begins on it does not reach the app.
#import <UIKit/UIKit.h>

typedef struct { CGSize topLeft, bottomLeft, bottomRight, topRight; } DLCorners;      // _UICornerInsets

@interface NSObject (DuoLeftPrivate)
- (id)floatingDockController;                            // SBWindowScene
- (id)homeScreenController;
- (NSUInteger)iconManagerContentVisibility;              // SBHomeScreenController: 2 = hidden (an app is in front)
- (NSUInteger)dockEdge;                                  // SBFloatingDockController, SBRootFolderView
- (void)setDockEdge:(NSUInteger)edge animated:(BOOL)animated;
- (void)setDockEdge:(NSUInteger)edge;
- (NSArray *)iconListViews;                              // SBFolderView
- (NSInteger)currentPageIndex;
- (UIScrollView *)scrollView;
- (id)layout;                                            // SBIconListView
- (id)layoutConfiguration;                               // SBIconListFlowLayout
- (UIEdgeInsets)portraitLayoutInsets;                    // SBIconListGridLayoutConfiguration
- (void)setPortraitLayoutInsets:(UIEdgeInsets)insets;
- (void)setIconsNeedLayout;
- (void)layoutIconsNow;
- (UIView *)statusBar;                                   // SBStatusBarWindow
- (UIView *)statusBarWindow;                             // SBWindowSceneStatusBarManager
- (UIView *)foregroundView;                              // STUIStatusBar
- (UIView *)_primaryContainerView;                       // SBSystemApertureViewController
- (id)_associatedWindowScene;                            // the display's SBWindowScene (its view is in a scene of its own)
- (id)_windowScene;                                      // SBDeviceApplicationSceneHandle, SBControlCenterController
- (NSInteger)currentInterfaceOrientation;
- (id)_rootFolderController;                             // SBHomeScreenController
- (CGRect)avoidanceFrame;                                // STUIStatusBar
- (void)setAvoidanceFrame:(CGRect)frame;
- (id)sceneHandle;                                       // SBDeviceApplicationSceneView
- (void)reevaluateSafeAreaSettingsUsingAnimationSettings:(id)settings;      // SBDeviceApplicationSceneHandle
- (NSInteger)preferredBarPositionForOrientation:(NSInteger)orientation;     // _UISceneBarPositionResolver
- (void)dl_edgeTapped:(id)gesture;                       // added to UIWindow below
- (void)dl_clusterTapped:(id)gesture;
- (id)controlCenterController;                           // SBWindowScene
- (void)handleIndirectStatusBarAction;                   // SBControlCenterController
- (id)initWithPreferredBarPositionForPortrait:(NSInteger)portrait landscape:(NSInteger)landscape;
+ (id)metricsForWindowScene:(id)scene;                   // SBSystemApertureLayoutMetrics
- (CGRect)frameForSensorRegionInBounds:(CGRect)bounds orientation:(NSInteger)orientation prefersHorizontalStatusBar:(BOOL)horizontal;
@end

void rl_when_app_gone_rect(id target, SEL selector, CGRect argument);     // TweakRT.m
void prefs_set(NSString *tweak, NSString *key, id value);                 // Prefs.m
#define DL "DuoLeft"
#define DL_LEFT  2          // UIRectEdgeLeft; also the bar position "leading"
#define DL_RIGHT 8          // UIRectEdgeRight
#define DL_TRAILING 3       // bar position
#define DL_HIDDEN 2         // iconManagerContentVisibility
#define DL_CLUSTER 88.0     // width of the cluster on the cover display
#define DL_AXIS    7.7      // the cluster's box is mirrored; what is seen of it stands 3.8 pt beside the middle of the box, on the
                            // camera's axis. Twice that brings it onto the axis of island, dock and the apps' controls (48 pt).

static dispatch_source_t dlTimer;
static NSArray *dlDocks, *dlRoots, *dlIslands, *dlBars, *dlLibrary, *dlToday; static CFAbsoluteTime dlSearched;
static NSMapTable *dlStockInsets;           // layout configuration -> the insets it came with
static NSMutableDictionary *dlCameras;      // window scene -> the camera's place (CGRectZero: not the cover display)
static CGSize dlCover;                      // size of the cover display
static id dlCoverScene;
static BOOL dlLeft(void) { return rl_pref_bool(DL, "left"); }              // the side; the gesture changes it
static BOOL dlApps(void) { return dlLeft() && rl_pref_bool(DL, "apps"); }

// The camera's place on that scene's display; CGRectZero for every display but the cover. The display is asked, not a
// view: an app in one half of the open phone is about as large as the whole cover display.
static CGRect dlCamera(id scene) {
    if (!scene) return CGRectZero;
    NSValue *key = [NSValue valueWithNonretainedObject:scene], *kept; @synchronized (dlCameras) { kept = dlCameras[key]; } if (kept) return kept.CGRectValue;
    CGRect camera = CGRectZero;
    @try {
        CGSize size = [(UIWindowScene *)scene screen].bounds.size; if (size.width > size.height) size = CGSizeMake(size.height, size.width);
        if (size.width > 300 && size.width < 500) {
            CGRect f = [[objc_getClass("SBSystemApertureLayoutMetrics") metricsForWindowScene:scene] frameForSensorRegionInBounds:CGRectMake(0, 0, size.width, size.height) orientation:1 prefersHorizontalStatusBar:NO];
            if (f.size.width > 0 && CGRectGetMidX(f) > size.width * 0.6) { camera = f; dlCover = size; dlCoverScene = scene; }
        }
        @synchronized (dlCameras) { dlCameras[key] = [NSValue valueWithCGRect:camera]; }
        NSLog(@"[DuoLeft] display %.0f x %.0f: %@", size.width, size.height, CGRectIsEmpty(camera) ? @"left alone" : NSStringFromCGRect(camera));
    } @catch (NSException *e) { NSLog(@"[DuoLeft] camera: %@", e); }
    return camera;
}
static BOOL dlIsCover(id scene) { return !CGRectIsEmpty(dlCamera(scene)); }
// The phone is closed: SpringBoard's scene of the cover display is the one in front (looked at twice a second at most).
static BOOL dlClosed(void) {
    static CFAbsoluteTime looked; static BOOL closed; if (!dlCoverScene) return NO;
    CFAbsoluteTime now = CFAbsoluteTimeGetCurrent(); if (now - looked < 0.5) return closed; looked = now;
    @try { closed = [(UIScene *)dlCoverScene activationState] <= UISceneActivationStateForegroundInactive && [(UIScene *)dlCoverScene activationState] >= 0; } @catch (NSException *e) { NSLog(@"[DuoLeft] closed: %@", e); }
    return closed;
}
static BOOL dlUpright(CGSize s) { return s.width > 0 && s.width < s.height; }
// Without "apps" cluster and island are on the left only while the home screen shows.
static BOOL dlLeftNow(id scene) { if (!dlLeft() || !dlIsCover(scene)) return NO; if (dlApps()) return YES; id home = [scene homeScreenController]; return home && [home iconManagerContentVisibility] != DL_HIDDEN; }

// Everything inside the view is drawn dx points further to the right (0 = as SpringBoard has it).
static BOOL dlShift(UIView *view, CGFloat dx, BOOL keep) {
    if (!view) return NO;
    CGRect b = view.bounds; if (fabs(b.origin.x + dx) < 0.5) return NO;
    if (keep) rl_when_app_gone_rect(view, @selector(setBounds:), CGRectMake(0, b.origin.y, b.size.width, b.size.height));
    b.origin.x = -dx; view.bounds = b; return YES;
}
static void dlIsland(UIViewController *island) {
    UIView *view = island.view; CGSize screen = view.bounds.size; CGFloat dx = 0;
    if (dlUpright(screen) && dlLeftNow([island _associatedWindowScene])) { UIView *pill = [island _primaryContainerView]; if (pill) dx = screen.width - 2 * pill.center.x + rl_pref_double(DL, "islandX"); }
    BOOL was = view.superview.bounds.origin.x != 0;
    if (!dlShift(view.superview, dx, YES)) return;
    // The disc over the camera (below) gets its place with the island's next layout: needed when the side changes, not
    // when the island opens or closes - that would be a layout in the middle of its animation.
    if (was != (dx != 0)) { [view setNeedsLayout]; rl_when_app_gone(view, @selector(setNeedsLayout), 0); }
    NSLog(@"[DuoLeft] island moved by %.0f pt", dx);
}
// How far a status bar's cluster has to go inside the view around it.
static CGFloat dlClusterShift(UIView *bar, UIView *around) {
    CGFloat W = around.bounds.size.width;
    UIView *inner = [bar respondsToSelector:@selector(foregroundView)] ? bar : bar.subviews.firstObject, *cluster = [inner foregroundView];
    CGRect f = cluster ? [cluster convertRect:cluster.bounds toView:around] : CGRectZero;      // (in the coordinates of the view that is shifted: the same before and after)
    CGFloat axis = DL_AXIS + rl_pref_double(DL, "clusterX");
    if (f.size.width <= 0) return DL_CLUSTER - W + axis;                                       // not laid out yet
    if (f.size.width < 140 && CGRectGetMidX(f) > W / 2) return W - 2 * CGRectGetMidX(f) + axis;
    return 0;                                                                                  // a status bar across the screen
}
// (The window is kept, not the cluster's view: SpringBoard exchanges that one when an app opens or closes.)
static void dlCluster(UIWindow *window) {
    UIView *bar = [window statusBar], *around = bar.superview; if (!around) return;
    CGFloat dx = dlUpright(around.bounds.size) && dlLeftNow(window.windowScene) ? dlClusterShift(bar, around) : 0;
    if (dlShift(around, dx, YES)) NSLog(@"[DuoLeft] status cluster moved by %.0f pt", dx);
}
static BOOL dlSameInsets(UIEdgeInsets a, UIEdgeInsets b) {
    return fabs(a.top - b.top) < 0.5 && fabs(a.left - b.left) < 0.5 && fabs(a.bottom - b.bottom) < 0.5 && fabs(a.right - b.right) < 0.5;
}
// The home screen's pages ({54, 27, 70, 115}) and the App Library ({20, 27, 20, 115}) keep a column free on the right for
// cluster and dock: on the left instead. `under`: the pages start below that line (the camera), 0 = no matter.
static BOOL dlSwap(id config, CGFloat top, CGFloat under) {
    UIEdgeInsets now = [config portraitLayoutInsets]; NSValue *kept = [dlStockInsets objectForKey:config];
    if (!kept) {
        UIEdgeInsets stock = now;
        if (fabs(now.left - 100) < 0.5 && now.right < 100) stock = UIEdgeInsetsMake(top, 27, now.bottom, 115);      // set by an earlier run (no respring since): the numbers this phone ships with
        if (stock.right - stock.left < 40) return NO;                             // no column kept free on the right: not this kind of page
        kept = [NSValue valueWithUIEdgeInsets:stock]; [dlStockInsets setObject:kept forKey:config];
    }
    UIEdgeInsets want = kept.UIEdgeInsetsValue; CGFloat side = want.left;
    if (dlLeft()) { want.left = want.right - 15; want.right = side; want.top = MAX(want.top, under); }      // else as this phone ships
    if (dlSameInsets(now, want)) return NO;
    [config setPortraitLayoutInsets:want];
    NSLog(@"[DuoLeft] insets {%.0f, %.0f, %.0f, %.0f} -> {%.0f, %.0f, %.0f, %.0f}", now.top, now.left, now.bottom, now.right, want.top, want.left, want.bottom, want.right);
    return YES;
}
static void dlGrid(NSArray *lists, CGFloat top, CGFloat under) {
    NSMutableSet *seen = [NSMutableSet set]; BOOL changed = NO;
    for (UIView *list in lists) {
        @try {
            id config = [[list layout] layoutConfiguration]; if (!config) continue;
            NSValue *token = [NSValue valueWithNonretainedObject:config];
            if ([seen containsObject:token]) continue; [seen addObject:token];            // (the pages share one configuration)
            changed |= dlSwap(config, top, under);
        } @catch (NSException *e) { NSLog(@"[DuoLeft] grid: %@", e); }
    }
    if (changed) for (UIView *list in lists) { @try { [list setIconsNeedLayout]; [list layoutIconsNow]; } @catch (NSException *e) {} }
}
// The App Library's search field centres itself between other margins; the list of results aligns itself to the field.
%hook SBHSearchBar
- (CGRect)_contentBoundsForBounds:(CGRect)bounds {
    CGRect r = %orig;
    @try { CGFloat W = bounds.size.width; if (dlLeft() && dlCover.width > 0 && fabs(W - dlCover.width) < 1 && r.size.width > 0 && W - CGRectGetMaxX(r) - r.origin.x > 40 && dlIsCover(((UIView *)self).window.windowScene)) r.origin.x = W - CGRectGetMaxX(r); }
    @catch (NSException *e) { NSLog(@"[DuoLeft] search field: %@", e); }
    return r;
}
%end

static void dlCatchTap(void);
// ---- cluster and island follow the home screen when "apps" is off ----
static void dlPlace(BOOL animated) {
    void (^place)(void) = ^{
        for (UIWindow *bar in dlBars) { @try { dlCluster(bar); } @catch (NSException *e) { NSLog(@"[DuoLeft] cluster: %@", e); } }
        for (UIViewController *island in dlIslands) { @try { dlIsland(island); } @catch (NSException *e) { NSLog(@"[DuoLeft] island: %@", e); } }
    };
    if (animated) [UIView animateWithDuration:0.35 delay:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:place completion:nil];
    else place();
}
%hook SBHomeScreenController
// SpringBoard sets the dock's edge anew with every app that opens or closes, from this answer
- (NSUInteger)_verticalDockEdgeForScreenRegion:(NSUInteger)region {
    NSUInteger edge = %orig;
    @try { if (edge == DL_RIGHT && region < 2 && dlLeft() && dlIsCover([[(id)self _rootFolderController] viewIfLoaded].window.windowScene)) return DL_LEFT; } @catch (NSException *e) { NSLog(@"[DuoLeft] dock edge: %@", e); }
    return edge;
}
- (void)_updateStatusBarModeAssertionForContentVisibility:(NSUInteger)visibility {
    %orig;
    if (!dlApps()) @try { dlPlace(YES); } @catch (NSException *e) { NSLog(@"[DuoLeft] place: %@", e); }
    dlCatchTap();
}
%end

// The island got another shape or place: mirrored anew, inside the animation SpringBoard is running. The view sends this
// itself with every new centre. (Its controller is told as an observer only now and then: with a hook there the island
// opened in the wrong place and was put right by the timer, seconds later.)
%hook SBSystemApertureContainerView
- (void)_notifyGeometryObserversCenterDidChange:(CGPoint)center {
    %orig;
    for (UIViewController *island in dlIslands) { @try { if (dlIsCover([island _associatedWindowScene])) dlIsland(island); } @catch (NSException *e) { NSLog(@"[DuoLeft] island: %@", e); } }
}
%end
%hook SBSystemApertureViewController
// A black disc covers what the island shows right at the camera. Its place is worked out from the island's view, once per
// layout: with that view moved it stood on the left, and stayed there while the island opened - a hole in the album
// cover. With the island on the left nothing has to be covered (an open one keeps the camera's corner free by itself):
// the disc waits above the screen.
- (CGRect)_magiciansCurtainFrame {
    CGRect f = %orig;
    @try { if (dlLeftNow([(id)self _associatedWindowScene])) f.origin.y = -200 - f.size.height; } @catch (NSException *e) { NSLog(@"[DuoLeft] disc: %@", e); }
    return f;
}
%end

// Pulling down from the cluster opens Control Center. SpringBoard looks for that at the right edge, for every display
// with an upright cluster; "no" makes it the same width at the left edge.
%hook SBControlCenterController
- (BOOL)_trailingStatusBarRegionAnchorsToRightEdge {
    BOOL right = %orig;
    @try { if (right && dlLeftNow([(id)self _windowScene])) return NO; } @catch (NSException *e) { NSLog(@"[DuoLeft] control center: %@", e); }
    return right;
}
%end

// ---- apps ----
// The cluster of an app's page. The island pushes a cluster down (its "avoidance frame"): the island's place on the
// screen - now the left side, where no cluster is, as far as the clusters know. SpringBoard works that frame out once and
// hands it to every cluster it keeps, 80 to 150 of them (one hook on the cluster itself held SpringBoard up for 0.1 to
// 0.2 s each time the island changed its shape: its animation stuttered). So it is mirrored back once, where it is set.
static BOOL dlOnCover(UIView *view, CGSize size) {
    id scene = view.window.windowScene;       // none yet: the page of an app that is about to open. Its size tells the display, to the point.
    return scene ? dlIsCover(scene) : dlCover.width > 0 && fabs(size.width - dlCover.width) < 0.5 && fabs(size.height - dlCover.height) < 0.5;
}
static BOOL dlMirrored(CGRect *f) { if (f->size.width <= 0 || dlCover.width <= 0 || CGRectGetMaxX(*f) > dlCover.width / 2) return NO; f->origin.x = dlCover.width - CGRectGetMaxX(*f); return YES; }
static void dlAppCluster(UIView *bar) {
    static int kept; UIView *around = bar.superview; if (!around) return;
    CGSize size = around.bounds.size; CGFloat dx = dlApps() && dlUpright(size) && dlOnCover(bar, size) ? dlClusterShift(bar, around) : 0;
    if (!dlShift(around, dx, kept < 60)) return;
    if (kept++ < 60) NSLog(@"[DuoLeft] an app's status cluster moved by %.0f pt", dx);
    UIView *inner = [bar respondsToSelector:@selector(avoidanceFrame)] ? bar : bar.subviews.firstObject; if (!dx || ![inner respondsToSelector:@selector(avoidanceFrame)]) return;
    CGRect f = [inner avoidanceFrame]; if (dlMirrored(&f)) [inner setAvoidanceFrame:f];
}
%hook SBDeviceApplicationSceneViewController
- (void)_layoutStatusBar {
    %orig;
    @try { Ivar v = class_getInstanceVariable(objc_getClass("SBDeviceApplicationSceneViewController"), "_statusBar"); if (v) dlAppCluster(object_getIvar(self, v)); }
    @catch (NSException *e) { NSLog(@"[DuoLeft] app cluster: %@", e); }
}
%end
%hook SBWindowSceneStatusBarManager
- (void)setAvoidanceFrame:(CGRect)f reason:(id)reason statusBar:(id)bar animationSettings:(id)settings options:(NSUInteger)options {
    @try { if (f.size.width > 0 && CGRectGetMaxX(f) < 300 && dlIsCover([(UIWindow *)[(id)self statusBarWindow] windowScene])) dlMirrored(&f); } @catch (NSException *e) { NSLog(@"[DuoLeft] avoidance: %@", e); }
    %orig(f, reason, bar, settings, options);
}
%end
// A cluster on the screen gets the frame converted: into the space its owner names (an app in front does), else into its
// own coordinates (nil; the home screen's cluster), and those are moved with the view around it. The screen's instead,
// which the frame is in already.
%hook SBStatusBarReusePool
- (id)coordinateSpaceForHostedStatusBar:(id)bar {
    id space = %orig;
    @try { if (space || !dlLeft()) return space; UIWindow *window = [(UIView *)bar window]; if (window && [(UIView *)bar superview].bounds.origin.x > 0 && dlIsCover(window.windowScene)) return [window.screen coordinateSpace]; }
    @catch (NSException *e) { NSLog(@"[DuoLeft] avoidance: %@", e); }
    return space;
}
%end

// where the app's bars belong
%hook SBDeviceApplicationSceneHandle
- (id)_barPositionResolverForVerticallyCompact:(BOOL)compact isContinuityDisplay:(BOOL)continuity {
    id resolver = %orig;
    @try {
        NSInteger turned = [(id)self currentInterfaceOrientation];       // (sideways the app keeps what SpringBoard says)
        if (!resolver || !dlApps() || turned == 3 || turned == 4 || !dlIsCover([(id)self _windowScene]) || [resolver preferredBarPositionForOrientation:1] != DL_TRAILING) return resolver;
        NSInteger a = [resolver preferredBarPositionForOrientation:3], b = [resolver preferredBarPositionForOrientation:4], landscape = a == b ? a : 1;
        static NSMutableDictionary *made; if (!made) made = [NSMutableDictionary dictionary];      // (SpringBoard compares it with the one the scene has)
        id left = made[@(landscape)];
        if (!left) { left = [[objc_getClass("_UISceneBarPositionResolver") alloc] initWithPreferredBarPositionForPortrait:DL_LEFT landscape:landscape]; if (!left) return resolver; made[@(landscape)] = left; NSLog(@"[DuoLeft] bars of upright apps on the left (landscape %ld / %ld)", (long)a, (long)b); }
        return left;
    } @catch (NSException *e) { NSLog(@"[DuoLeft] bar position: %@", e); }
    return resolver;
}
%end

// which corners are taken. SpringBoard makes these objects for the cover display only: portrait has the top right
// corner alone; the cluster's has nothing in the other orientations, the camera's has a corner in each.
%hook _UISceneSafeAreaCornerInsetConcreteResolver
- (id)initWithSafeAreaCornerInsetsForPortrait:(DLCorners)p landscapeLeft:(DLCorners)l portaitUpsideDown:(DLCorners)u landscapeRight:(DLCorners)r {
    BOOL only = p.topRight.width > 20 && p.topRight.width < 140 && !p.topLeft.width && !p.topLeft.height && !p.bottomLeft.width && !p.bottomRight.width;
    if (only && dlApps() && dlClosed()) {
        BOOL cluster = !l.bottomRight.width && !r.topLeft.width; CGSize camera = p.topRight;
        if (cluster) camera = CGSizeMake(84, 82);              // what SpringBoard gives for the camera alone
        p.topLeft = p.topRight; p.topRight = rl_pref_bool(DL, "cameraApps") ? camera : CGSizeZero;
    }
    return %orig(p, l, u, r);
}
%end

// the cluster's column ("rotating": the value for upside down follows the one for upright)
%hook _UISceneSafeAreaEdgeInsetConcreteResolver
- (id)initWithRotatingSafeAreaEdgeInsetsForPortrait:(UIEdgeInsets)p landscapeLeft:(UIEdgeInsets)l {
    if (p.right > 60 && p.right < 120 && !p.left && !p.top && !p.bottom && dlApps() && dlClosed()) { p.left = p.right; p.right = 0; }
    return %orig(p, l);
}
%end

%hook SBSceneRegionsUpdater
- (CGRect)_statusBarOcclusionFrame {
    CGRect f = %orig;
    @try { if (dlApps() && dlCover.width > 0 && f.size.width > 0 && f.size.width < 140 && f.origin.x > dlCover.width / 2 && fabs(CGRectGetMaxX(f) - dlCover.width) < 1 && dlIsCover([(id)self windowScene])) f.origin.x = dlCover.width - CGRectGetMaxX(f); }
    @catch (NSException *e) { NSLog(@"[DuoLeft] occlusion: %@", e); }
    return f;
}
%end

// Every app that has a page gets its values again.
static void dlTellApps(void) {
    int n = 0; static NSMutableSet *known; if (!known) known = [NSMutableSet set];
    for (UIView *view in rl_find_views("SBDeviceApplicationSceneView")) {
        @try {
            if (!dlIsCover(view.window.windowScene)) continue;
            id handle = [view sceneHandle]; if (!handle) continue;
            if (known.count < 40) { [known addObject:[NSValue valueWithNonretainedObject:handle]]; rl_when_app_gone(handle, @selector(reevaluateSafeAreaSettingsUsingAnimationSettings:), 0); }
            [handle reevaluateSafeAreaSettingsUsingAnimationSettings:nil]; n++;
        } @catch (NSException *e) { NSLog(@"[DuoLeft] app: %@", e); }
    }
    for (UIView *bar in rl_find_views("STUIStatusBar_Wrapper")) { @try { if ([bar.window isKindOfClass:objc_getClass("SBMainSwitcherWindow")]) dlAppCluster(bar); } @catch (NSException *e) { NSLog(@"[DuoLeft] app cluster: %@", e); } }
    NSLog(@"[DuoLeft] %d app page(s) laid out again", n);
}

// The whole view tree of SpringBoard is searched only when needed (a search is thousands of calls): the views are
// kept, and looked for again when one of them has left its window, and otherwise once in five minutes.
static void dlSearch(void) {
    dlDocks = rl_find_views("SBFloatingDockView"); dlRoots = rl_find_views("SBRootFolderView"); dlBars = rl_find_views("SBStatusBarWindow"); dlLibrary = rl_find_views("_SBHLibraryPodIconListView");
    NSMutableArray *today = [NSMutableArray array];         // the page of widgets left of the first one
    for (UIView *content in rl_find_views("_SBHTodayContentView")) { @try { for (UIView *v in content.subviews) if ([v isKindOfClass:objc_getClass("SBIconListView")]) [today addObject:v]; } @catch (NSException *e) {} }
    dlToday = today;
    NSMutableArray *found = [NSMutableArray array]; Class cls = objc_getClass("SBSystemApertureViewController");
    for (UIView *pill in rl_find_views("SBSystemApertureContainerView")) {
        @try {
            UIResponder *r = pill; for (int i = 0; r && i < 12 && ![r isKindOfClass:cls]; i++) r = r.nextResponder;
            if (r && [r isKindOfClass:cls] && ![found containsObject:r]) [found addObject:r];
        } @catch (NSException *e) {}
    }
    dlIslands = found; dlSearched = CFAbsoluteTimeGetCurrent();
    NSLog(@"[DuoLeft] found %lu library page(s), %lu widget page(s), %lu dock(s), %lu home screen(s), %lu status bar(s), %lu island(s)", (unsigned long)dlLibrary.count, (unsigned long)dlToday.count, (unsigned long)dlDocks.count, (unsigned long)dlRoots.count, (unsigned long)dlBars.count, (unsigned long)found.count);
}
// ---- the gesture ----
#define DL_EDGE 16.0            // width of the window that takes the taps
static UIWindow *dlStrip;
%hook UIWindow
%new
- (void)dl_edgeTapped:(id)gesture {
    @try {
        BOOL left = !dlLeft(); NSLog(@"[DuoLeft] two taps on the %@ edge", left ? @"left" : @"right");
        UIImpactFeedbackGenerator *tick = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium]; [tick impactOccurred];
        prefs_set(@DL, @"left", @(left));           // the handler of rl_pref_changed does the rest
    } @catch (NSException *e) { NSLog(@"[DuoLeft] gesture: %@", e); }
}
%new
- (void)dl_clusterTapped:(id)gesture {
    @try { NSLog(@"[DuoLeft] a tap on the cluster's window"); [[((UIWindow *)self).windowScene controlCenterController] handleIndirectStatusBarAction]; }
    @catch (NSException *e) { NSLog(@"[DuoLeft] control center: %@", e); }
}
%end
// A tap on an app's cluster opens Control Center (SpringBoard's own way; the line tells that the tap got there).
%hook SBDeviceApplicationSceneViewController
- (void)_statusBarSingleTapped:(id)gesture { NSLog(@"[DuoLeft] a tap on an app's cluster"); %orig; }
%end
// In case it does not get there ("tapWindow", off): a window over the cluster of the app in front takes the tap. Below the
// lock screen (level 1050), above the status bar (999).
static UIWindow *dlButton;
static void dlCatchTap(void) {
    @try {
        BOOL on = rl_pref_bool(DL, "tapWindow") && dlApps() && dlCoverScene && dlClosed() && [[dlCoverScene homeScreenController] iconManagerContentVisibility] == DL_HIDDEN;
        if (!dlButton) {
            if (!on) return;
            dlButton = [[UIWindow alloc] initWithWindowScene:dlCoverScene]; dlButton.windowLevel = 1000; dlButton.backgroundColor = [UIColor clearColor];
            dlButton.frame = CGRectMake(0, 70, DL_CLUSTER, 130);
            [dlButton addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:dlButton action:@selector(dl_clusterTapped:)]];
            rl_when_app_gone(dlButton, @selector(setHidden:), YES); NSLog(@"[DuoLeft] a window takes the taps on the cluster of apps");
        }
        if (dlButton.hidden == on) dlButton.hidden = !on;
    } @catch (NSException *e) { NSLog(@"[DuoLeft] tap window: %@", e); }
}
static void dlGesture(void) {
    @try {
        BOOL on = rl_pref_bool(DL, "gesture") && dlCover.width > 0;
        if (!dlStrip) {
            UIWindow *home = nil; for (UIView *root in dlRoots) if (dlIsCover(root.window.windowScene)) { home = root.window; break; }
            if (!on || !home) return;
            dlStrip = [[UIWindow alloc] initWithWindowScene:home.windowScene];
            dlStrip.windowLevel = 1099; dlStrip.backgroundColor = [UIColor clearColor];
            UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:dlStrip action:@selector(dl_edgeTapped:)]; tap.numberOfTapsRequired = 2;
            [dlStrip addGestureRecognizer:tap];
            rl_when_app_gone(dlStrip, @selector(setHidden:), YES);
            NSLog(@"[DuoLeft] two taps on a side edge change the side");
        }
        // below island and cluster, above the keys of a keyboard (its top is at about 415 of 678 pt)
        CGRect place = CGRectMake(dlLeft() ? dlCover.width - DL_EDGE : 0, 120, DL_EDGE, 280);
        if (!CGRectEqualToRect(dlStrip.frame, place)) dlStrip.frame = place;
        if (dlStrip.hidden == on) dlStrip.hidden = !on;
    } @catch (NSException *e) { NSLog(@"[DuoLeft] gesture: %@", e); }
}

// When the dock changes its edge SpringBoard can move the home screen by the dock's 84 pt for a moment, and takes the
// page from that place, rounded down: to the right that is the same page, to the left the one before - and there it
// stayed. So the page is kept for a moment after the side has changed, unless a finger moves it.
static UIView *dlHeld; static NSInteger dlHeldPage; static CFAbsoluteTime dlHeldUntil;
static void dlHoldPage(void) {
    for (UIView *root in dlRoots) { @try { if (!dlIsCover(root.window.windowScene)) continue; dlHeldPage = [root currentPageIndex]; dlHeld = root; dlHeldUntil = CFAbsoluteTimeGetCurrent() + 3; return; } @catch (NSException *e) { NSLog(@"[DuoLeft] page: %@", e); } }
}
%hook SBFolderView
- (void)_setCurrentPageIndex:(NSInteger)page deferringPageControlUpdate:(BOOL)deferring {
    @try {
        if (dlHeld && (UIView *)self == dlHeld && page != dlHeldPage && CFAbsoluteTimeGetCurrent() < dlHeldUntil) {
            UIScrollView *scroll = [(id)self scrollView];
            if (scroll.isTracking || scroll.isDragging || scroll.isDecelerating) dlHeldUntil = 0;
            else { NSLog(@"[DuoLeft] home screen stays on page %ld (not %ld)", (long)dlHeldPage, (long)page); page = dlHeldPage; }
        }
    } @catch (NSException *e) { NSLog(@"[DuoLeft] page: %@", e); }
    %orig(page, deferring);
}
%end

static void dlApply(BOOL tell) {
    BOOL search = !dlDocks.count || !dlRoots.count || CFAbsoluteTimeGetCurrent() - dlSearched > 300.0;
    if (!search) { @try { for (UIView *v in dlDocks) if (!v.window) { search = YES; break; } } @catch (NSException *e) { search = YES; } }
    if (search) dlSearch();
    static int side = -1; BOOL turned = side >= 0 && side != dlLeft(); side = dlLeft(); NSUInteger want = side ? DL_LEFT : DL_RIGHT;
    if (turned) { dlHoldPage(); NSLog(@"[DuoLeft] everything to the %@", side ? @"left" : @"right"); dlPlace(YES); }
    for (UIView *dock in dlDocks) {
        @try {
            id scene = dock.window.windowScene; if (!dlIsCover(scene)) continue;
            id ctl = [scene floatingDockController]; NSUInteger edge = ctl ? [ctl dockEdge] : 0; if (edge == want || (edge != DL_LEFT && edge != DL_RIGHT)) continue;
            [ctl setDockEdge:want animated:YES]; NSLog(@"[DuoLeft] dock to the %@", want == DL_LEFT ? @"left" : @"right");
        } @catch (NSException *e) { NSLog(@"[DuoLeft] dock: %@", e); }
    }
    for (UIView *root in dlRoots) {
        @try {
            UIWindow *window = root.window; CGRect camera = dlCamera(window.windowScene); if (CGRectIsEmpty(camera) || !dlUpright(window.bounds.size)) continue;
            NSUInteger edge = [root dockEdge]; if (edge != want && (edge == DL_LEFT || edge == DL_RIGHT)) { [root setDockEdge:want]; [root setNeedsLayout]; }
            dlGrid([root iconListViews], 54, rl_pref_bool(DL, "camera") ? CGRectGetMaxY(camera) + 6 : 0);
        } @catch (NSException *e) { NSLog(@"[DuoLeft] home screen: %@", e); }
    }
    for (UIView *list in dlLibrary) { @try { if (dlIsCover(list.window.windowScene)) dlGrid(@[list], 20, 0); } @catch (NSException *e) { NSLog(@"[DuoLeft] library: %@", e); } }
    for (UIView *list in dlToday) { @try { CGRect camera = dlCamera(list.window.windowScene); if (!CGRectIsEmpty(camera)) dlGrid(@[list], 54, rl_pref_bool(DL, "camera") ? CGRectGetMaxY(camera) + 6 : 0); } @catch (NSException *e) { NSLog(@"[DuoLeft] widgets: %@", e); } }
    if (!turned) dlPlace(NO);
    dlGesture(); dlCatchTap();
    if (turned) for (UIView *bar in rl_find_views("SBHSearchBar")) { @try { [bar setNeedsLayout]; } @catch (NSException *e) {} }
    if (tell) dlTellApps();
}

%ctor {
    dlStockInsets = [NSMapTable strongToStrongObjectsMapTable]; dlCameras = [NSMutableDictionary dictionary];
    __block BOOL first = YES;
    dlTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
    dispatch_source_set_timer(dlTimer, dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC / 2), 4 * NSEC_PER_SEC, NSEC_PER_SEC);
    dispatch_source_set_event_handler(dlTimer, ^{
        static BOOL was; dlApply(first && dlApps()); BOOL closed = dlClosed();
        if (!first && closed != was) { NSLog(@"[DuoLeft] the phone is %@", closed ? @"closed" : @"open: nothing is changed"); if (closed && dlApps()) dlTellApps(); }
        was = closed; first = NO;
    });
    dispatch_resume(dlTimer);
    rl_pref_changed(DL, ^{ dlApply(YES); });
    %init;
}
