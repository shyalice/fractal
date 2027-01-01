#import "MWHeaders.h"
#import "MWWindowView.h"
#import "MWPassthroughWindow.h"
#import "MWSceneHelper.h"
#import "MWBackgrounderManager.h"
#import "MWThemeManager.h"
#import "MWKeyboard.h"

#define SCALE_MODE_PLIST @"/var/mobile/Library/Preferences/com.milkyway.reborn.scalemode.plist"
#define MW_LOG(fmt, ...) NSLog(@"[MilkyWayReborn] " fmt, ##__VA_ARGS__)

// Static retention for RBSAssertions — prevents ARC from releasing them
static NSMutableDictionary *_activeAssertions = nil;
static BOOL mwEnabled = YES;
static NSUInteger mwGeneration;
static char mwSceneOwner;
static NSMutableArray<UILongPressGestureRecognizer *> *mwGestures;
static NSMutableDictionary<NSString *, dispatch_source_t> *mwLaunchTimers;
static void mw_installSceneHooks(void);
static void mw_setupPassthroughWindowIfNeeded(void);

static BOOL mw_hasManagedScenes(void) {
    MWBackgrounderManager *mgr = [MWBackgrounderManager sharedInstance];
    return mwEnabled && (mgr.foregroundBundleIDs.count || mgr.foregroundSceneIDs.count);
}
static void mw_attachLongPress(UIView *view) {
    if (!mwEnabled || !view || objc_getAssociatedObject(view, "mw_gr")) return;
    if (![view respondsToSelector:@selector(mw_longPressAction:)]) return;
    UILongPressGestureRecognizer *gesture = [[UILongPressGestureRecognizer alloc]
        initWithTarget:view action:@selector(mw_longPressAction:)];
    [view addGestureRecognizer:gesture];
    objc_setAssociatedObject(view, "mw_gr", gesture, OBJC_ASSOCIATION_RETAIN);
    if (!mwGestures) mwGestures = [NSMutableArray array];
    // Detached switcher views should not leave a growing list of recognizers.
    if (mwGestures.count >= 64) {
        for (UILongPressGestureRecognizer *old in [mwGestures copy])
            if (!old.view) [mwGestures removeObject:old];
    }
    [mwGestures addObject:gesture];
}

// Helper: find appLayout by walking superview chain
static id mw_findAppLayout(UIView *view) {
    UIView *current = view;
    while (current) {
        if ([current respondsToSelector:@selector(appLayout)]) {
            id layout = [(id)current appLayout];
            if (layout) return layout;
        }
        current = current.superview;
    }
    return nil;
}

// Helper: get bundle ID from SBAppLayout
static NSString *mw_bundleIDFromLayout(id appLayout) {
    if (!appLayout) return nil;

    // Try allItems first (iOS 17+)
    if ([appLayout respondsToSelector:@selector(allItems)]) {
        NSArray *items = [appLayout allItems];
        for (id item in items) {
            if ([item respondsToSelector:@selector(bundleIdentifier)]) {
                NSString *bid = [item bundleIdentifier];
                if (bid) return bid;
            }
        }
    }

    // Try centerItem
    if ([appLayout respondsToSelector:@selector(centerItem)]) {
        id item = [appLayout centerItem];
        if ([item respondsToSelector:@selector(bundleIdentifier)])
            return [item bundleIdentifier];
    }

    // Fallback: rolesToLayoutItemsMap (iOS 13-16)
    id map = nil;
    if ([appLayout respondsToSelector:@selector(rolesToLayoutItemsMap)])
        map = [appLayout rolesToLayoutItemsMap];
    if (!map) map = MW_GetIvar(appLayout, "_rolesToLayoutItemsMap");
    if (map) {
        NSArray *values = [map allValues];
        if ([values count] > 0) {
            id item = values[0];
            if ([item respondsToSelector:@selector(bundleIdentifier)])
                return [item bundleIdentifier];
        }
    }
    return nil;
}

// Helper: get scene ID from SBAppLayout
static NSString *mw_sceneIDFromLayout(id appLayout) {
    if (!appLayout) return nil;

    if ([appLayout respondsToSelector:@selector(allItems)]) {
        NSArray *items = [appLayout allItems];
        for (id item in items) {
            if ([item respondsToSelector:@selector(uniqueIdentifier)]) {
                NSString *uid = [item uniqueIdentifier];
                if (uid) return uid;
            }
        }
    }

    if ([appLayout respondsToSelector:@selector(centerItem)]) {
        id item = [appLayout centerItem];
        if ([item respondsToSelector:@selector(uniqueIdentifier)])
            return [item uniqueIdentifier];
    }

    id map = nil;
    if ([appLayout respondsToSelector:@selector(rolesToLayoutItemsMap)])
        map = [appLayout rolesToLayoutItemsMap];
    if (!map) map = MW_GetIvar(appLayout, "_rolesToLayoutItemsMap");
    if (map) {
        NSArray *values = [map allValues];
        if ([values count] > 0) {
            id item = values[0];
            if ([item respondsToSelector:@selector(uniqueIdentifier)])
                return [item uniqueIdentifier];
        }
    }
    return nil;
}

// Helper: create _UISceneLayerHostContainerView across iOS versions
static _UISceneLayerHostContainerView *mw_createSceneContainer(FBScene *scene) {
    Class containerClass = NSClassFromString(@"_UISceneLayerHostContainerView");
    if (!containerClass) return nil;

    _UISceneLayerHostContainerView *container = nil;

    // iOS 26+: initWithScene:debugDescription:
    if ([containerClass instancesRespondToSelector:@selector(initWithScene:debugDescription:)]) {
        container = [[containerClass alloc] initWithScene:scene debugDescription:@"MilkyWayReborn"];
    }
    // iOS 15-18: initWithScene:
    else if ([containerClass instancesRespondToSelector:@selector(initWithScene:)]) {
        container = [[containerClass alloc] initWithScene:scene];
    }

    return container;
}

// Two-display devices: the host window (and with it every app window) follows the display that is in use now.
// Called when a window is made and once a second (folding / unfolding changes the active display).
static void mw_followActiveDisplay(void) {
    MWPassthroughWindow *hostWindow = [MWPassthroughWindow sharedInstance];
    UIWindowScene *activeScene = [MWPassthroughWindow activeWindowScene];
    if (!hostWindow || !activeScene || hostWindow.windowScene == activeScene) return;
    hostWindow.windowScene = activeScene;
    hostWindow.frame = activeScene.screen.bounds;
    MW_LOG(@"Host window moved to the active display scene %@", activeScene);
}
static void mw_followContentOrientation(void) {
    MWPassthroughWindow *hostWindow = [MWPassthroughWindow sharedInstance];
    if (!hostWindow) return;
    [MWPassthroughWindow layoutContentHolder];
    UIView *holder = [MWPassthroughWindow contentHolder];
    for (UIView *v in [holder.subviews copy])
        if ([v isKindOfClass:[MWWindowView class]]) [(MWWindowView *)v followContentOrientation];
}
static dispatch_source_t mw_displayTimer = nil;
static void mw_startFollowingDisplay(void) {
    if (!mw_hasManagedScenes() || mw_displayTimer || ![MWPassthroughWindow followsSceneRotation]) return;
    mw_displayTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
    dispatch_source_set_timer(mw_displayTimer, dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), NSEC_PER_SEC, NSEC_PER_SEC / 5);
    dispatch_source_set_event_handler(mw_displayTimer, ^{ if (!mw_hasManagedScenes()) return; @try { mw_followActiveDisplay(); mw_followContentOrientation(); } @catch (__unused NSException *e) {} });
    dispatch_resume(mw_displayTimer);
}

static void mw_stopFollowingDisplay(void) {
    if (mw_displayTimer) { dispatch_source_cancel(mw_displayTimer); mw_displayTimer = nil; }
}

void mw_windowDidClose(NSString *bundleID) {
    id assertion = _activeAssertions[bundleID];
    if (assertion && [assertion respondsToSelector:@selector(invalidate)]) [assertion invalidate];
    [_activeAssertions removeObjectForKey:bundleID];
    if (!mw_hasManagedScenes()) {
        if (!mwLaunchTimers.count) rl_hooks_set_owner_active(&mwSceneOwner, NO);
        mw_stopFollowingDisplay();
        [[MWPassthroughWindow sharedInstance] setOrientationTracking:NO];
        [MWPassthroughWindow sharedInstance].hidden = YES;
    }
}

// Helper: create a windowed view from a bundle ID
void mw_createWindowForApp(NSString *bundleID, NSString *sceneID) {
    if (!mwEnabled || !bundleID || [[MWBackgrounderManager sharedInstance] isForeground:bundleID]) return;
    mw_installSceneHooks();
    mw_setupPassthroughWindowIfNeeded();
    NSUInteger generation = mwGeneration;
    MW_LOG(@"Creating window for %@ (scene: %@)", bundleID, sceneID);

    [[MWBackgrounderManager sharedInstance] setForegroundSceneID:(sceneID ?: bundleID) enabled:YES];
    [[MWBackgrounderManager sharedInstance] setForeground:bundleID enabled:YES];
    [MWSceneHelper wakeUpScene:bundleID];

    MWPassthroughWindow *hostWindow = [MWPassthroughWindow sharedInstance];
    if (!hostWindow) {
        MW_LOG(@"ERROR: No host window");
        [[MWBackgrounderManager sharedInstance] setForeground:bundleID enabled:NO];
        [[MWBackgrounderManager sharedInstance] setForegroundSceneID:(sceneID ?: bundleID) enabled:NO];
        [MWSceneHelper sleepScene:bundleID];
        return;
    }
    hostWindow.hidden = NO;
    [hostWindow setOrientationTracking:YES];
    mw_followActiveDisplay();
    mw_startFollowingDisplay();

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 100 * NSEC_PER_MSEC), dispatch_get_main_queue(), ^{
        if (!mwEnabled || generation != mwGeneration) return;
        FBScene *scene = [MWSceneHelper getFBScene:bundleID];
        MW_LOG(@"Scene lookup result: %@", scene);
        if (!scene && sceneID) {
            scene = [MWSceneHelper getFBScene:sceneID];
            MW_LOG(@"Scene retry with sceneID: %@", scene);
        }
        if (!scene) {
            MW_LOG(@"ERROR: Could not find FBScene for %@", bundleID);
            [[MWBackgrounderManager sharedInstance] setForeground:bundleID enabled:NO];
            [[MWBackgrounderManager sharedInstance] setForegroundSceneID:(sceneID ?: bundleID) enabled:NO];
            [MWSceneHelper sleepScene:bundleID];
            mw_windowDidClose(bundleID);
            return;
        }

        // Wake up scene AGAIN right before creating container
        [MWSceneHelper setSceneForeground:scene foreground:YES];

        UIView *contentView = nil;
        _UISceneLayerHostContainerView *container = mw_createSceneContainer(scene);
        MW_LOG(@"Container created: %@", container);

        if (container) {
            // iOS 26: container auto-builds layers in init via _rebuildLayersForReason:
            // iOS 15-16: need manual layer setup
            id containerScene = [container scene];
            if (containerScene && [containerScene respondsToSelector:@selector(layerManager)]) {
                id layerManager = [containerScene layerManager];
                NSArray *layers = [layerManager layers];
                MW_LOG(@"Scene layers count: %lu", (unsigned long)[layers count]);
                if ([layers count] > 0 && [container respondsToSelector:@selector(_createHostViewForLayer:)]) {
                    for (id layer in layers) {
                        UIView *hostView = [container _createHostViewForLayer:layer];
                        if (hostView) {
                            hostView.frame = container.frame;
                            [container addSubview:hostView];
                        }
                    }
                }
            }
            contentView = container;
        }

        if (!contentView) {
            contentView = [MWSceneHelper createLayerHostView:bundleID];
        }
        if (!contentView) {
            MW_LOG(@"ERROR: Could not create content view for %@", bundleID);
            [[MWBackgrounderManager sharedInstance] setForeground:bundleID enabled:NO];
            [[MWBackgrounderManager sharedInstance] setForegroundSceneID:(sceneID ?: bundleID) enabled:NO];
            [MWSceneHelper sleepScene:bundleID];
            mw_windowDidClose(bundleID);
            return;
        }

        contentView.frame = [MWPassthroughWindow screenBoundsForView:hostWindow];

        MWWindowView *windowView = [[MWWindowView alloc] initWithContentView:contentView
                                                                  identifier:bundleID
                                                                       scene:scene];

        Class sbAppCtrl = NSClassFromString(@"SBApplicationController");
        SBApplication *app = [[sbAppCtrl sharedInstance] applicationWithBundleIdentifier:bundleID];
        windowView.titleLabel.text = app.displayName ?: bundleID;

        UIView *targetView = [MWPassthroughWindow contentHolder] ?: (UIView *)hostWindow;
        [MWPassthroughWindow layoutContentHolder];
        [targetView addSubview:windowView];
        [MWPassthroughWindow addWindowedId:bundleID];

        // Start keep-alive timer (Aerial approach - proactively push foreground state)
        [MWSceneHelper startKeepAliveForBundleID:bundleID];

        MW_LOG(@"Window created successfully for %@", bundleID);

        // Acquire RBSAssertion to prevent kernel-level process suspension
        // (Bakgrunnur-style: RBSLegacyAttribute + BKSProcessAssertionPreventTaskSuspend)
        @try {
            Class sbAppCtrl2 = NSClassFromString(@"SBApplicationController");
            SBApplication *theApp = [[sbAppCtrl2 sharedInstance] applicationWithBundleIdentifier:bundleID];
            int pid = 0;
            if ([theApp respondsToSelector:@selector(pid)]) {
                NSInvocation *inv = [NSInvocation invocationWithMethodSignature:
                    [theApp methodSignatureForSelector:@selector(pid)]];
                [inv setSelector:@selector(pid)]; [inv setTarget:theApp]; [inv invoke];
                [inv getReturnValue:&pid];
            }
            if (pid <= 0 && [theApp respondsToSelector:@selector(processState)]) {
                id ps = [theApp processState];
                if (ps && [ps respondsToSelector:@selector(pid)]) {
                    NSInvocation *inv = [NSInvocation invocationWithMethodSignature:
                        [ps methodSignatureForSelector:@selector(pid)]];
                    [inv setSelector:@selector(pid)]; [inv setTarget:ps]; [inv invoke];
                    [inv getReturnValue:&pid];
                }
            }
            MW_LOG(@"App %@ PID: %d", bundleID, pid);

            if (pid > 0) {
                Class rbsTargetClass = NSClassFromString(@"RBSTarget");
                Class rbsLegacyAttrClass = NSClassFromString(@"RBSLegacyAttribute");
                Class rbsAssertionClass = NSClassFromString(@"RBSAssertion");

                if (rbsTargetClass && rbsLegacyAttrClass && rbsAssertionClass) {
                    RBSTarget *target = [rbsTargetClass targetWithPid:pid];
                    NSUInteger flags = BKSProcessAssertionPreventTaskSuspend |
                                       BKSProcessAssertionPreventTaskThrottleDown |
                                       BKSProcessAssertionWantsForegroundResourcePriority |
                                       BKSProcessAssertionPreventThrottleDownUI;
                    RBSLegacyAttribute *attr = [rbsLegacyAttrClass attributeWithReason:BKSProcessAssertionReasonBackgroundUI flags:flags];
                    RBSAssertion *assertion = [[rbsAssertionClass alloc] initWithExplanation:@"MilkyWayReborn keeping app alive"
                                                                                     target:target
                                                                                 attributes:@[attr]];
                    NSError *error = nil;
                    BOOL acquired = [assertion acquireWithError:&error];
                    if (acquired) {
                        windowView.processAssertion = assertion;
                        // Also store in static dict to prevent ARC release
                        if (!_activeAssertions) _activeAssertions = [NSMutableDictionary new];
                        _activeAssertions[bundleID] = assertion;
                        MW_LOG(@"RBSAssertion acquired AND retained for PID %d: %@", pid, assertion);

                        // Resume the process using Mach task_resume
                        // The process may already be suspended at kernel level
                        mach_port_t task = MACH_PORT_NULL;
                        kern_return_t kr = task_for_pid(mach_task_self(), pid, &task);
                        if (kr == KERN_SUCCESS && task != MACH_PORT_NULL) {
                            kr = task_resume(task);
                            MW_LOG(@"task_resume(%d) = %d", pid, kr);
                            mach_port_deallocate(mach_task_self(), task);
                        } else {
                            MW_LOG(@"task_for_pid(%d) failed: %d", pid, kr);
                            // Fallback: use SIGCONT
                            kill(pid, SIGCONT);
                            MW_LOG(@"Sent SIGCONT to %d", pid);
                        }
                    } else {
                        MW_LOG(@"RBSAssertion FAILED for PID %d: %@", pid, error);
                    }
                } else {
                    MW_LOG(@"RBS classes missing: target=%d attr=%d assertion=%d",
                           rbsTargetClass != nil, rbsLegacyAttrClass != nil, rbsAssertionClass != nil);
                }
            } else {
                MW_LOG(@"Could not get PID for %@", bundleID);
            }
        } @catch (NSException *e) {
            MW_LOG(@"RBSAssertion exception: %@", e);
        }

        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 100 * NSEC_PER_MSEC), dispatch_get_main_queue(), ^{
            if (!mwEnabled || generation != mwGeneration || !windowView.superview) return;
            [windowView updateLayers];
            [windowView layoutSubviews];
            void *previous = rl_hook_owner_scope(&mwSceneOwner);
            @try { mw_keyboard_attach(windowView); }
            @finally { rl_hook_owner_scope(previous); }
        });
    });
}

// ============================================================
#pragma mark - SBApplication: Force Medusa capability
// ============================================================

%group MWScaleHooks
%hook SBApplication
- (BOOL)isMedusaCapable {
    if (!mwEnabled) return %orig;
    static NSDictionary *prefs; static CFAbsoluteTime checked;
    CFAbsoluteTime now = CFAbsoluteTimeGetCurrent();
    if (!checked || now - checked > 10) { prefs = [NSDictionary dictionaryWithContentsOfFile:SCALE_MODE_PLIST]; checked = now; }
    if (prefs) {
        NSString *bid = self.bundleIdentifier;
        id val = prefs[bid];
        if (val) return [val boolValue];
    }
    return %orig;
}
%end
%end

// ============================================================
#pragma mark - SpringBoard: Setup passthrough window on launch
// ============================================================

%hook SpringBoard
- (void)applicationDidFinishLaunching:(id)application {
    %orig;

    if (mwEnabled) mw_setupPassthroughWindowIfNeeded();
}
%end

// ============================================================
#pragma mark - SBAppLayout: Add helper accessors (legacy compat)
// ============================================================

%hook SBAppLayout
%new
- (NSString *)mw_bundleIdentifier {
    return mw_bundleIDFromLayout(self);
}

%new
- (NSString *)mw_sceneIdentifier {
    return mw_sceneIDFromLayout(self);
}

%new
- (id)rolesToLayoutItemsMap {
    return MW_GetIvar(self, "_rolesToLayoutItemsMap");
}
%end

// ============================================================
#pragma mark - App Switcher: Long press to window
// Hook SBFluidSwitcherItemContainer which HAS appLayout on iOS 26
// ============================================================

%hook SBFluidSwitcherItemContainer
- (id)initWithFrame:(CGRect)frame {
    id orig = %orig;
    mw_attachLongPress(orig);
    return orig;
}
- (void)didMoveToWindow {
    %orig;
    if (mwEnabled && [(UIView *)self window]) mw_attachLongPress((UIView *)self);
}

%new
- (void)mw_longPressAction:(UIGestureRecognizer *)gesture {
    if (!mwEnabled || gesture.state != UIGestureRecognizerStateBegan) return;

    MW_LOG(@"Long press detected on SBFluidSwitcherItemContainer");

    id appLayout = nil;
    if ([self respondsToSelector:@selector(appLayout)])
        appLayout = [(id)self appLayout];
    if (!appLayout)
        appLayout = mw_findAppLayout((UIView *)self);

    MW_LOG(@"appLayout: %@", appLayout);
    if (!appLayout) return;

    NSString *bundleID = mw_bundleIDFromLayout(appLayout);
    NSString *sceneID = mw_sceneIDFromLayout(appLayout);
    MW_LOG(@"bundleID: %@, sceneID: %@", bundleID, sceneID);
    if (!bundleID) return;

    Class sbAppCtrl = NSClassFromString(@"SBApplicationController");
    SBApplication *app = [[sbAppCtrl sharedInstance] applicationWithBundleIdentifier:bundleID];
    id processState = [app processState];
    if (!processState || ![processState isRunning]) {
        MW_LOG(@"App not running: %@", bundleID);
        return;
    }

    NSUInteger generation = mwGeneration;
    dispatch_async(dispatch_get_main_queue(), ^{ if (generation == mwGeneration) mw_createWindowForApp(bundleID, sceneID); });

    // Dismiss switcher
    Class mainSwitcher = NSClassFromString(@"SBMainSwitcherViewController");
    if (mainSwitcher) {
        id switcher = [mainSwitcher sharedInstance];
        Class appLayoutClass = NSClassFromString(@"SBAppLayout");
        if ([switcher respondsToSelector:@selector(_dismissSwitcherNoninteractivelyToAppLayout:dismissFloatingSwitcher:animated:)] &&
            [appLayoutClass respondsToSelector:@selector(homeScreenAppLayout)]) {
            [switcher _dismissSwitcherNoninteractivelyToAppLayout:[appLayoutClass homeScreenAppLayout]
                                          dismissFloatingSwitcher:YES animated:YES];
        }
    }
}
%end

// Also hook SBAppSwitcherPageView as fallback for older iOS
%hook SBAppSwitcherPageView
- (id)initWithFrame:(CGRect)frame {
    id orig = %orig;
    mw_attachLongPress(orig);
    return orig;
}
- (void)didMoveToWindow {
    %orig;
    if (mwEnabled && [(UIView *)self window]) mw_attachLongPress((UIView *)self);
}

%new
- (void)mw_longPressAction:(UIGestureRecognizer *)gesture {
    if (!mwEnabled || gesture.state != UIGestureRecognizerStateBegan) return;

    MW_LOG(@"Long press detected on SBAppSwitcherPageView");

    // Walk superview chain to find container with appLayout
    id appLayout = mw_findAppLayout((UIView *)self);
    MW_LOG(@"appLayout from superview walk: %@", appLayout);
    if (!appLayout) return;

    NSString *bundleID = mw_bundleIDFromLayout(appLayout);
    NSString *sceneID = mw_sceneIDFromLayout(appLayout);
    MW_LOG(@"bundleID: %@, sceneID: %@", bundleID, sceneID);
    if (!bundleID) return;

    Class sbAppCtrl = NSClassFromString(@"SBApplicationController");
    SBApplication *app = [[sbAppCtrl sharedInstance] applicationWithBundleIdentifier:bundleID];
    id processState = [app processState];
    if (!processState || ![processState isRunning]) return;

    NSUInteger generation = mwGeneration;
    dispatch_async(dispatch_get_main_queue(), ^{ if (generation == mwGeneration) mw_createWindowForApp(bundleID, sceneID); });

    Class mainSwitcher = NSClassFromString(@"SBMainSwitcherViewController");
    if (mainSwitcher) {
        id switcher = [mainSwitcher sharedInstance];
        Class appLayoutClass = NSClassFromString(@"SBAppLayout");
        if ([switcher respondsToSelector:@selector(_dismissSwitcherNoninteractivelyToAppLayout:dismissFloatingSwitcher:animated:)] &&
            [appLayoutClass respondsToSelector:@selector(homeScreenAppLayout)]) {
            [switcher _dismissSwitcherNoninteractivelyToAppLayout:[appLayoutClass homeScreenAppLayout]
                                          dismissFloatingSwitcher:YES animated:YES];
        }
    }
}
%end

// ============================================================
#pragma mark - FBScene: Force foreground for managed scenes
// ============================================================

%group MWSceneHooks
%hook FBScene
- (void)updateSettings:(id)settings withTransitionContext:(id)ctx completion:(id)completion {
    if (!mw_hasManagedScenes()) { %orig; return; }
    MWBackgrounderManager *mgr = [MWBackgrounderManager sharedInstance];
    if ([mgr shouldKeepForeground:self]) {
        // ALWAYS let the update through but force foreground=YES
        // Blocking updates prevents RunningBoard from keeping the process alive
        @try {
            id mutableSettings = [settings mutableCopy];
            if (mutableSettings && [mutableSettings respondsToSelector:@selector(setForeground:)]) {
                [mutableSettings setForeground:YES];
                %orig(mutableSettings, ctx, completion);
                return;
            }
        } @catch (NSException *e) {}
    }
    %orig;
}
%end

// ============================================================
#pragma mark - UIMutableApplicationSceneSettings: Force foreground
// Original MilkyWayCore hooks updateSettings:withTransitionContext:completion:
// on BOTH FBScene AND UIMutableApplicationSceneSettings with the SAME logic:
// get _identifier, check foreground arrays, set _foreground=YES on settings.
// On iOS 26, UIMASS uses setDeactivationReasons: separately, so we hook both.
// ============================================================

%hook UIMutableApplicationSceneSettings
- (void)setDeactivationReasons:(unsigned long long)reasons {
    if (reasons != 0 && mw_hasManagedScenes()) {
        MWBackgrounderManager *mgr = [MWBackgrounderManager sharedInstance];

        // Try to find identifier on self
        NSString *identifier = nil;
        // Try common ivar names
        for (NSString *name in @[@"_identifier", @"_sceneIdentifier", @"_bundleIdentifier"]) {
            identifier = MW_GetIvar(self, [name UTF8String]);
            if (identifier) break;
        }
        if (!identifier && [self respondsToSelector:@selector(identifier)])
            identifier = [(id)self identifier];


        if (identifier) {
            for (NSString *bid in mgr.foregroundBundleIDs) {
                if ([identifier containsString:bid]) {
                    MW_LOG(@"  BLOCKED deactivation (matched bundleID %@)", bid);
                    %orig(0);
                    return;
                }
            }
            for (NSString *sid in mgr.foregroundSceneIDs) {
                if ([sid isEqualToString:identifier]) {
                    MW_LOG(@"  BLOCKED deactivation (matched sceneID %@)", sid);
                    %orig(0);
                    return;
                }
            }
        } else if ([mgr.foregroundBundleIDs count] > 0) {
            %orig(0);
            return;
        }
    }
    %orig;
}
%end

// ============================================================
#pragma mark - SBApplication: Clean up on exit (matching original)
// Original MilkyWayCore: removes bundleID from arrays, then calls original.
// Does NOT block exit - just cleans up tracked state.
// ============================================================

%hook SBApplication
- (void)_didExitWithContext:(id)ctx {
    if (!mw_hasManagedScenes()) { %orig; return; }
    MWBackgrounderManager *mgr = [MWBackgrounderManager sharedInstance];
    if ([self respondsToSelector:@selector(bundleIdentifier)]) {
        NSString *bid = [self bundleIdentifier];
        if (bid) {
            [mgr setForeground:bid enabled:NO];
            [MWPassthroughWindow removeWindowedId:bid];
            mw_keyboard_detach(bid);
            [MWSceneHelper stopKeepAliveForBundleID:bid];
            for (NSString *sid in [mgr.foregroundSceneIDs copy])
                if ([sid containsString:bid]) [mgr setForegroundSceneID:sid enabled:NO];
            mw_windowDidClose(bid);
        }
    }
    %orig;
}
%end

// ============================================================
#pragma mark - _UISceneHostingActivationStateHostComponent:
// This is the THIRD system that controls scene rendering on iOS 26.
// It uses _foregroundAssertionCount to decide if a scene should render.
// Even if FBScene.foreground=YES and deactivationReasons=0,
// this component can independently stop rendering if assertion count is 0.
// ============================================================

%hook _UISceneHostingActivationStateHostComponent
- (void)setForeground:(BOOL)fg {
    if (!fg && mw_hasManagedScenes()) {
        // Check if any managed apps should stay foreground
        MWBackgrounderManager *mgr = [MWBackgrounderManager sharedInstance];
        if ([mgr.foregroundBundleIDs count] > 0 || [mgr.foregroundSceneIDs count] > 0) {
            @try {
                id hostScene = nil;
                if ([self respondsToSelector:@selector(hostScene)])
                    hostScene = [self hostScene];

                NSString *sceneId = nil;
                if (hostScene) {
                    if ([hostScene respondsToSelector:@selector(persistentIdentifier)])
                        sceneId = [hostScene performSelector:@selector(persistentIdentifier)];
                    if (!sceneId && [hostScene respondsToSelector:@selector(identityToken)]) {
                        id token = [hostScene performSelector:@selector(identityToken)];
                        if ([token respondsToSelector:@selector(identifier)])
                            sceneId = [token performSelector:@selector(identifier)];
                    }
                }

                if (sceneId) {
                    for (NSString *bid in mgr.foregroundBundleIDs) {
                        if ([sceneId containsString:bid]) {
                            %orig(YES);
                            return;
                        }
                    }
                    for (NSString *sid in mgr.foregroundSceneIDs) {
                        if ([sceneId containsString:sid]) {
                            %orig(YES);
                            return;
                        }
                    }
                }
            } @catch (NSException *e) {}
        }
    }
    %orig;
}
%end

// ============================================================
#pragma mark - FBSceneLayerManager: Notify on layer changes
// ============================================================

%hook FBSceneLayerManager
- (void)_setLayers:(id)layers {
    %orig;
    if (mw_hasManagedScenes()) [MWPassthroughWindow notifyUpdateLayers];
}
%end
%end

static void mw_installSceneHooks(void) {
    static BOOL installed;
    if (!installed) {
        installed = YES;
        void *previous = rl_hook_owner_scope(&mwSceneOwner);
        @try { %init(MWSceneHooks); %init(MWScaleHooks); }
        @finally { rl_hook_owner_scope(previous); }
    }
    rl_hooks_set_owner_active(&mwSceneOwner, YES);
}

// ============================================================
#pragma mark - SBIconView: Context Menu shortcut
// ============================================================

static NSString *const kMWOpenWindowType = @"com.milkyway.reborn.openwindow";

// starts the app in the background and puts its scene into a window as soon as there is one
static void mw_openInWindow(NSString *bundleID) {
    if (!mwEnabled || !bundleID.length || mwLaunchTimers[bundleID]) return;
    mw_installSceneHooks();
    if (!mwLaunchTimers) mwLaunchTimers = [NSMutableDictionary dictionary];
    MW_LOG(@"Open in Window shortcut for %@", bundleID);

    [(SpringBoard *)[UIApplication sharedApplication] launchApplicationWithIdentifier:bundleID suspended:YES];

    __block dispatch_source_t timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
    dispatch_source_set_timer(timer, dispatch_walltime(NULL, 0), 0.3 * NSEC_PER_SEC, 0);
    mwLaunchTimers[bundleID] = timer;
    __block int attempts = 0;
    dispatch_source_set_event_handler(timer, ^{
        if (!mwEnabled || !timer || dispatch_source_testcancel(timer)) return;
        attempts++;
        if (attempts > 20) {
            MW_LOG(@"Timed out waiting for scene for %@", bundleID);
            dispatch_source_cancel(timer);
            [mwLaunchTimers removeObjectForKey:bundleID];
            timer = nil;
            if (!mw_hasManagedScenes() && !mwLaunchTimers.count) rl_hooks_set_owner_active(&mwSceneOwner, NO);
            return;
        }

        FBScene *scene = [MWSceneHelper getFBScene:bundleID];
        if (!scene) return;

        NSString *sceneID = nil;
        if ([scene respondsToSelector:@selector(identifier)])
            sceneID = [scene identifier];
        if (!sceneID) return;

        MW_LOG(@"Scene found: %@ for %@", sceneID, bundleID);
        dispatch_source_cancel(timer);
        [mwLaunchTimers removeObjectForKey:bundleID];
        timer = nil;

        mw_createWindowForApp(bundleID, sceneID);
    });
    dispatch_resume(timer);
}

%hook SBIconView
- (NSArray *)applicationShortcutItems {
    NSArray *orig = %orig;
    if (!mwEnabled) return orig;

    NSString *appID = nil;
    if ([self respondsToSelector:@selector(applicationBundleIdentifier)])
        appID = [self applicationBundleIdentifier];
    else if ([self respondsToSelector:@selector(applicationBundleIdentifierForShortcuts)])
        appID = [self applicationBundleIdentifierForShortcuts];

    if (!appID) return orig;

    Class shortcutClass = NSClassFromString(@"SBSApplicationShortcutItem");
    if (!shortcutClass) return orig;

    SBSApplicationShortcutItem *item = [[shortcutClass alloc] init];
    item.localizedTitle = @"Open in Window";
    item.bundleIdentifierToLaunch = appID;
    item.type = kMWOpenWindowType;

    if (!orig) return @[item];
    return [orig arrayByAddingObject:item];
}

+ (void)activateShortcut:(SBSApplicationShortcutItem *)item withBundleIdentifier:(NSString *)bundleID forIconView:(id)iconView {
    if (!mwEnabled || ![[item type] isEqualToString:kMWOpenWindowType]) {
        %orig;
        return;
    }
    mw_openInWindow(bundleID);
}
%end

// iOS 17 and later (seen on 27): the icon's menu is dispatched by this class, +[SBIconView activateShortcut:...] is
// gone. Not handled here, the item launches the app the normal way.
static BOOL mw_handleShortcut(SBSApplicationShortcutItem *item, NSString *bundleID) {
    if (!mwEnabled || ![item respondsToSelector:@selector(type)] || ![[item type] isEqualToString:kMWOpenWindowType]) return NO;
    NSString *app = bundleID ?: item.bundleIdentifierToLaunch;
    NSUInteger generation = mwGeneration;
    dispatch_async(dispatch_get_main_queue(), ^{ if (generation == mwGeneration) mw_openInWindow(app); });        // the menu closes first
    return YES;
}

%hook SBHIconViewApplicationShortcutsContextMenuProvider
- (BOOL)shouldActivateApplicationShortcutItem:(SBSApplicationShortcutItem *)item atIndex:(NSUInteger)index forIconView:(id)iconView {
    if (mw_handleShortcut(item, nil)) return NO;          // handled: SpringBoard must not launch anything
    return %orig;
}
+ (void)activateShortcut:(SBSApplicationShortcutItem *)item withBundleIdentifier:(NSString *)bundleID forIconView:(id)iconView {
    if (mw_handleShortcut(item, bundleID)) return;
    %orig;
}
%end

// ============================================================
#pragma mark - Runtime activation (works when injected WITHOUT a respring)
// applicationDidFinishLaunching: (passthrough window) and the switcher-container
// initWithFrame: gesture hooks only run at SpringBoard launch, so an opainject into a
// live SpringBoard misses them. Recreate them against the LIVE objects on inject.
// ============================================================
#import <objc/runtime.h>

static void mw_setupPassthroughWindowIfNeeded(void) {
    if ([MWPassthroughWindow sharedInstance]) return;
    MWPassthroughWindow *window = [[MWPassthroughWindow alloc] init];
    window.frame = [MWPassthroughWindow screenBoundsForView:window];
    window.backgroundColor = [UIColor clearColor];
    window.clipsToBounds = YES;
    if ([MWPassthroughWindow followsSceneRotation]) {
        UIViewController *vc = [[UIViewController alloc] init];
        window.rootViewController = vc;
        MWPassthroughView *ptView = [[MWPassthroughView alloc] init];
        vc.view = ptView;
        vc.view.backgroundColor = [UIColor clearColor];
    }
    window.windowLevel = UIWindowLevelStatusBar - 50;      // above the Home Screen, below the keyboard
    [MWPassthroughWindow setSharedInstance:window];
    window.hidden = YES;
    MW_LOG(@"Passthrough window created at RUNTIME (no respring)");
}

static void mw_runtimeActivate(void) {
    if (!mwEnabled) return;
    NSArray *views = rl_find_views("SBFluidSwitcherItemContainer");
    if (!views.count) views = rl_find_views("SBAppSwitcherPageView");
    for (UIView *view in views) mw_attachLongPress(view);
}

static BOOL mw_setEnabled(BOOL enabled) {
    mwGeneration++;
    mwEnabled = enabled;
    if (enabled) {
        mw_runtimeActivate();
        return YES;
    }

    rl_hooks_set_owner_active(&mwSceneOwner, NO);
    mw_stopFollowingDisplay();
    for (dispatch_source_t timer in mwLaunchTimers.allValues) dispatch_source_cancel(timer);
    [mwLaunchTimers removeAllObjects];

    for (UIGestureRecognizer *gesture in [mwGestures copy]) {
        UIView *view = gesture.view;
        if (view) {
            [view removeGestureRecognizer:gesture];
            objc_setAssociatedObject(view, "mw_gr", nil, OBJC_ASSOCIATION_RETAIN);
        }
    }
    [mwGestures removeAllObjects];

    MWBackgrounderManager *mgr = [MWBackgrounderManager sharedInstance];
    NSArray *bundles = [mgr.foregroundBundleIDs copy];
    [mgr.foregroundBundleIDs removeAllObjects];
    [mgr.foregroundSceneIDs removeAllObjects];
    [MWSceneHelper stopAllKeepAlive];

    UIView *holder = [MWPassthroughWindow contentHolder];
    for (UIView *view in [holder.subviews copy]) {
        if ([view isKindOfClass:[MWWindowView class]]) [(MWWindowView *)view closeButtonAction:nil];
    }
    for (NSString *bundle in bundles) {
        [MWSceneHelper sleepScene:bundle];
        [MWPassthroughWindow removeWindowedId:bundle];
    }
    for (id assertion in _activeAssertions.allValues)
        if ([assertion respondsToSelector:@selector(invalidate)]) [assertion invalidate];
    [_activeAssertions removeAllObjects];
    mw_keyboard_detach_all();
    [[MWPassthroughWindow sharedInstance] setOrientationTracking:NO];
    [MWPassthroughWindow sharedInstance].hidden = YES;
    return YES;
}

// ============================================================
#pragma mark - Constructor
// ============================================================

%ctor {
    @autoreleasepool {
        _activeAssertions = [NSMutableDictionary new];
        [MWBackgrounderManager sharedInstance];
        MW_LOG(@"Loaded (iOS %@)", [[UIDevice currentDevice] systemVersion]);
        %init;
        rl_native_lifecycle("MilkyWay", ^BOOL(BOOL enabled) { return mw_setEnabled(enabled); });
        // If SpringBoard is ALREADY running (opainject, no respring), do the launch-time
        // setup now against the live UI so the app-switcher hold works immediately.
        if ([[[NSBundle mainBundle] bundleIdentifier] isEqualToString:@"com.apple.springboard"]) {
            NSUInteger generation = mwGeneration;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)),
                           dispatch_get_main_queue(), ^{
                @try { if (mwEnabled && generation == mwGeneration) mw_runtimeActivate(); } @catch (__unused NSException *e) {}
            });
        }
    }
}
