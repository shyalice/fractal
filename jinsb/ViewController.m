#import "ViewController.h"
#import "Fractal/Views/FractalRunView.h"
#import "Fractal/Views/FractalSettingsViewController.h"
#import "Fractal/Views/FractalTabBarController.h"
#import "Fractal/Views/FractalAppsViewController.h"
#import "Fractal/Views/FractalWindow.h"
#import "Prefs.h"
#import "Sources.h"
#import "AppInject.h"
#import "Bridge.h"
#import "Kernel.h"
#import "Script.h"
#import "Resident.h"
#import "KeepRunning.h"
#import "Inject.h"
#include <stdatomic.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <mach/mach.h>
#include <objc/message.h>
#include <pthread.h>
#include <stdlib.h>

extern int inject_bootstrap(void);
extern int g_inj_local;
extern int inject_local(void);
extern int g_inj_ready;
extern void rl_selftest(void);
extern void respring_present(UIViewController *host);

static NSString *const kInjectOnLaunch = @"injectOnLaunch";
static NSString *const kReturnHome = @"returnToHomeScreen";
static NSString *const kUnsettled = @"injectUnsettled";
static BOOL pref_on(NSString *key) { return [NSUserDefaults.standardUserDefaults boolForKey:key]; }
static BOOL g_unasked;

static UIImage *FractalLoadAppIcon(NSString *bundle) {
    if (!bundle.length) return nil;
    static NSCache<NSString *, UIImage *> *cache;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ cache = [NSCache new]; });
    UIImage *cached = [cache objectForKey:bundle];
    if (cached) return cached;

    NSString *directory = [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES).firstObject
                           stringByAppendingPathComponent:@"fractal-app-icons"];
    [NSFileManager.defaultManager createDirectoryAtPath:directory withIntermediateDirectories:YES attributes:nil error:NULL];
    NSString *filename = [[bundle stringByReplacingOccurrencesOfString:@"/" withString:@"_"] stringByAppendingPathExtension:@"png"];
    NSString *path = [directory stringByAppendingPathComponent:filename];
    UIImage *image = [UIImage imageWithContentsOfFile:path];
    if (!image && g_rl_ready && rl_app_icon(bundle, path) == 0) image = [UIImage imageWithContentsOfFile:path];
    if (image) [cache setObject:image forKey:bundle];
    return image;
}

static void inject_hook(void) {
    int result = inject_bootstrap();
    app_log(result == 2 ? "[INJ] RESULT: target threads armed" :
            result ? "[INJ] RESULT: bootstrap failed" :
            "[INJ] RESULT: SpringBoard call channel ready");
}

#define LOG_MAX 4000000
NSString *const AppLogDidChange = @"AppLogDidChange";
static NSMutableString *gLog;
static NSUInteger gLogStart;
static FILE *gLogFile;
static BOOL gLogFlushPending;
static _Atomic int gLogNotificationQueued;
static dispatch_queue_t gLogIO;
static NSString *Docs(void) { return NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject; }
static void ensure_log_loaded(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        gLog = [NSMutableString string];
        gLogIO = dispatch_queue_create("wtf.killed.fractal.log-io", DISPATCH_QUEUE_SERIAL);
        NSString *path = [Docs() stringByAppendingPathComponent:@"jinsb_log.txt"];
        NSString *old = [NSString stringWithContentsOfFile:path encoding:NSUTF8StringEncoding error:nil];
        if (old.length) [gLog appendString:old];
    });
}
static void persist_log_line(NSString *line) {
    if (gLogFile && ftell(gLogFile) > LOG_MAX) { fclose(gLogFile); gLogFile = NULL; }
    if (!gLogFile) {
        NSString *path = [Docs() stringByAppendingPathComponent:@"jinsb_log.txt"];
        struct stat st;
        if (!stat(path.fileSystemRepresentation, &st) && st.st_size > LOG_MAX) {
            rename(path.fileSystemRepresentation, [Docs() stringByAppendingPathComponent:@"jinsb_log_old.txt"].fileSystemRepresentation);
        }
        gLogFile = fopen(path.fileSystemRepresentation, "a");
        if (gLogFile) fseek(gLogFile, 0, SEEK_END);
    }
    if (gLogFile) {
        BOOL durable = [line hasPrefix:@"[INJ]"] || [line hasPrefix:@"[HOOK]"] || [line hasPrefix:@"[K]"] || [line hasPrefix:@"==="];
        fprintf(gLogFile, "%s\n", line.UTF8String ?: "(non-utf8 line)");
        if (durable) {
            fflush(gLogFile);
            fcntl(fileno(gLogFile), F_FULLFSYNC);
        } else if (!gLogFlushPending) {
            gLogFlushPending = YES;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 250 * NSEC_PER_MSEC), gLogIO, ^{
                if (gLogFile) fflush(gLogFile);
                gLogFlushPending = NO;
            });
        }
    }
}
void app_log(const char *line) {
    ensure_log_loaded();
    NSString *s = [NSString stringWithUTF8String:line ?: ""] ?: @"(non-utf8 line)";
    @synchronized (gLog) {
        [gLog appendFormat:@"%@\n", s];
        if (gLog.length > 1500000) {
            NSRange newline = [gLog rangeOfString:@"\n" options:0 range:NSMakeRange(500000, gLog.length - 500000)];
            NSUInteger end = newline.location == NSNotFound ? gLog.length : NSMaxRange(newline);
            [gLog deleteCharactersInRange:NSMakeRange(0, end)];
            gLogStart += end;
        }
        dispatch_async(gLogIO, ^{
            persist_log_line(s);
            NSLog(@"[jinsb] %@", s);
        });
    }
    if (!atomic_exchange(&gLogNotificationQueued, 1)) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 50 * NSEC_PER_MSEC), dispatch_get_main_queue(), ^{
            atomic_store(&gLogNotificationQueued, 0);
            [NSNotificationCenter.defaultCenter postNotificationName:AppLogDidChange object:nil];
        });
    }
}
NSString *app_log_text(void) { ensure_log_loaded(); @synchronized (gLog) { return [gLog copy]; } }

static NSString *log_updates(NSUInteger *cursor, BOOL *reset, NSUInteger rowLimit) {
    ensure_log_loaded();
    @synchronized (gLog) {
        NSUInteger end = gLogStart + gLog.length;
        NSUInteger start = (*reset || *cursor < gLogStart || *cursor > end) ? gLogStart : *cursor;
        NSUInteger offset = start - gLogStart, from = gLog.length;
        for (NSUInteger row = 0; row <= rowLimit && from > offset; row++) {
            // gLog normally ends with a newline, which adds no row.
            NSRange newline = [gLog rangeOfString:@"\n" options:NSBackwardsSearch range:NSMakeRange(offset, from - offset)];
            if (newline.location == NSNotFound) { from = offset; break; }
            from = newline.location;
        }
        *reset |= start != *cursor || from > offset;
        if (from > offset) offset = from + 1;
        *cursor = end;
        return [gLog substringFromIndex:offset];
    }
}
static BOOL has_log_lines(void) {
    ensure_log_loaded();
    @synchronized (gLog) { return gLog.length != 0; }
}

static void reset_persisted_log(void) {
    ensure_log_loaded();
    @synchronized (gLog) {
        gLogStart += gLog.length + 1;
        [gLog setString:@""];
        dispatch_async(gLogIO, ^{
            if (gLogFile) { fclose(gLogFile); gLogFile = NULL; }
            NSString *path = [Docs() stringByAppendingPathComponent:@"jinsb_log.txt"];
            NSString *oldPath = [Docs() stringByAppendingPathComponent:@"jinsb_log_old.txt"];
            [[NSFileManager defaultManager] removeItemAtPath:path error:nil];
            [[NSFileManager defaultManager] removeItemAtPath:oldPath error:nil];
            gLogFlushPending = NO;
        });
    }
}

NSString *clean_old_models(void) {
    if (!g_rl_ready) return T(@"Tap Start first: SpringBoard starts the cleanup.");
    @try {
        id cls = (id)rl_getClass("_DASScheduler"); SEL shared = NSSelectorFromString(@"sharedScheduler"), run = NSSelectorFromString(@"forceRunActivities:");
        id das = [cls respondsToSelector:shared] ? ((id (*)(id, SEL))objc_msgSend)(cls, shared) : nil;
        if (![das respondsToSelector:run]) return T(@"This iOS version has no such cleanup.");
        ((void (*)(id, SEL, id))objc_msgSend)(das, run, @[@"com.apple.aned.danglingModelsGC"]);
    } @catch (id e) { return [e description]; }
    app_log("[CLEAN] iOS was asked to delete old model copies.");
    return nil;
}
static void set_pref(NSString *key, BOOL value) {
    [NSUserDefaults.standardUserDefaults setBool:value forKey:key];
    CFPreferencesAppSynchronize(kCFPreferencesCurrentApplication);
}
static void settled(void) { set_pref(kUnsettled, NO); keep_settled(); }


@interface FractalGlassButton : UIButton
@end


extern double g_inj_latest;
void inject_in_background_until(double latest, void (^done)(NSString *why)) {
    dispatch_async(dispatch_get_main_queue(), ^{
        prefs_keep_copy();
        MainViewController *controller = MainViewController.shared;
        if (g_rl_ready) {
            if (rl_resident_incompatible()) { if (done) done(T(@"Respring SpringBoard before starting this version of Fractal.")); return; }
            if (done) done(controller.needsRelaunch ? T(@"Reopen Fractal before starting tweaks again.") : nil);
            return;
        }
        if (pref_on(kUnsettled) && !controller.busy) {
            app_log("[INJ] shortcut: skipped, the last run ended during or just after an injection");
            if (done) done(T(@"jinsb was closed during an injection or right after it. Open jinsb and tap Inject."));
            return;
        }
        app_log("[INJ] shortcut: injecting in the background");
        UIApplication *application = UIApplication.sharedApplication;
        __block UIBackgroundTaskIdentifier task = [application beginBackgroundTaskWithName:@"inject" expirationHandler:^{
            app_log("[INJ] shortcut: iOS ends the background time");
            [application endBackgroundTask:task];
            task = UIBackgroundTaskInvalid;
        }];
        g_inj_latest = latest ?: CFAbsoluteTimeGetCurrent() + ([NSProcessInfo.processInfo.arguments containsObject:@"late"] ? 1 : 16);
        g_unasked = latest != 0 && !controller.busy;
        [controller loadViewIfNeeded];
        [controller injectThen:^{
            g_inj_latest = 0;
            NSString *why = nil;
            if (rl_resident_incompatible()) why = T(@"Respring SpringBoard before starting this version of Fractal.");
            else if (!g_rl_ready) why = T(@"The injection failed. Open jinsb to see the log.");
            else if (!g_rl_keepalive && application.applicationState == UIApplicationStateBackground) {
                dispatch_async(rl_tweak_queue(), ^{ rl_hooks_remove_all(); });
                why = T(@"iOS does not let jinsb run in the background. Open jinsb instead.");
            }
            if (done) done(why);
            if (task != UIBackgroundTaskInvalid) {
                [application endBackgroundTask:task];
                task = UIBackgroundTaskInvalid;
            }
        }];
    });
}
void inject_in_background(void (^done)(NSString *why)) { inject_in_background_until(0, done); }

BOOL inject_is_busy(void) { return MainViewController.shared.busy; }

void kill_in_background(void (^done)(NSString *why)) {
    dispatch_async(dispatch_get_main_queue(), ^{
        MainViewController *controller = MainViewController.shared;
        if (controller.busy) {
            if (done) done(T(@"Fractal is busy. Wait for the current operation to finish."));
            return;
        }
        if (g_rl_ready) {
            [controller stopRuntimeWithCompletion:done];
        } else {
            inject_in_background(^(NSString *why) {
                if (why.length) { if (done) done(why); return; }
                [controller stopRuntimeWithCompletion:done];
            });
        }
    });
}

@implementation FractalGlassButton

- (void)tintColorDidChange {
    [UIView performWithoutAnimation:^{
        [super tintColorDidChange];
    }];
}

@end

@interface MainViewController ()
@property (nonatomic) UILabel *wordmark;
@property (nonatomic) UIImageView *diamond;
@property (nonatomic) UILabel *version;
@property (nonatomic) UILabel *credits;
@property (nonatomic) FractalRunView *runView;
@property (nonatomic) UIStackView *idleControls;
@property (nonatomic) NSLayoutConstraint *idleBottomSpacing;
@property (nonatomic) NSLayoutConstraint *runBottomSpacing;
@property (nonatomic) NSLayoutConstraint *runToolbarHeight;
@property (nonatomic) CGSize controlsLayoutSize;
@property (nonatomic) UIToolbar *runControls;
@property (nonatomic) UINavigationBar *settingsBar;
@property (nonatomic) UIBarButtonItem *settingsItem;
@property (nonatomic) UIBarButtonItem *refreshItem;
@property (nonatomic) UIButton *startButton;
@property (nonatomic) UIButton *respringButton;
@property (nonatomic) UIBarButtonItem *logCopyButton;
@property (nonatomic) UIBarButtonItem *shareButton;
@property (nonatomic) UIBarButtonItem *clearLogsItem;
@property (nonatomic) UIBarButtonItem *appsItem;
@property (nonatomic) UISelectionFeedbackGenerator *logCopyFeedback;
@property (nonatomic, getter=isRunning) BOOL running;
@property (nonatomic, getter=isInjectionBusy) BOOL injectionBusy;
@property (nonatomic) NSUInteger controlTransitionVersion;
@property (nonatomic) CGRect stableContentFrame;
@property (nonatomic) CGSize stableContentSize;
@property (nonatomic) NSUInteger logCursor, displayedLogCount;
@property (nonatomic) BOOL pendingLogRefresh;
@property (nonatomic) BOOL sceneInactive;
@property (nonatomic) BOOL homeVisible;
@property (nonatomic) BOOL cardOpen;
@property (nonatomic) BOOL stopped;
@property (nonatomic) BOOL stopping;
@property (nonatomic) BOOL requiresFreshProcess;
@property (nonatomic, copy) void (^completionAfterInject)(void);
@end

@implementation MainViewController

+ (instancetype)shared { static MainViewController *controller; static dispatch_once_t once; dispatch_once(&once, ^{ controller = [self new]; }); return controller; }
- (void)injectThen:(void (^)(void))done { self.completionAfterInject = done; [self inject]; }
- (BOOL)busy { return self.isInjectionBusy; }
- (BOOL)needsRelaunch { return self.stopping || self.stopped; }

static void run_cleanup_in_background(dispatch_block_t work) {
    UIApplication *app = UIApplication.sharedApplication;
    __block UIBackgroundTaskIdentifier task = UIBackgroundTaskInvalid;
    void (^end)(void) = ^{
        if (task == UIBackgroundTaskInvalid) return;
        [app endBackgroundTask:task];
        task = UIBackgroundTaskInvalid;
    };
    task = [app beginBackgroundTaskWithExpirationHandler:end];
    dispatch_async(rl_tweak_queue(), ^{
        work();
        dispatch_async(dispatch_get_main_queue(), end);
    });
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    self.view.backgroundColor = UIColor.clearColor;

    self.runView = [[FractalRunView alloc] initWithFrame:CGRectZero];
    __weak typeof(self) weakSelf = self;
    self.runView.selectLogEntry = ^(FractalLogEntry *entry) {
        [weakSelf showSelectableLog:entry];
    };
    self.runView.scrollingEnded = ^{
        if (weakSelf.pendingLogRefresh) {
            weakSelf.pendingLogRefresh = NO;
            [weakSelf appendCurrentLogLines];
        }
    };
    self.wordmark = [self label:@"fractal" size:32 weight:UIFontWeightMedium];
    self.wordmark.font = [UIFont systemFontOfSize:32 weight:UIFontWeightMedium width:UIFontWidthExpanded];
    self.wordmark.adjustsFontSizeToFitWidth = NO;
    self.wordmark.bounds = CGRectMake(0, 0, ceil(self.wordmark.intrinsicContentSize.width) + 12,
                                     ceil(self.wordmark.font.lineHeight) + 6);
    self.wordmark.accessibilityTraits |= UIAccessibilityTraitHeader;
    self.diamond = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"DiamondMark"]];
    self.diamond.contentMode = UIViewContentModeScaleAspectFit;
    self.version = [self label:@"iOS 27.0 – 27.2.1" size:16 weight:UIFontWeightMedium];
    self.credits = [self label:@"by shyalice, jinsb by 34306" size:15 weight:UIFontWeightRegular];
    self.credits.textColor = [UIColor.whiteColor colorWithAlphaComponent:0.66];

    self.startButton = [self glassButton:@"Start" handler:^(UIAction *action) {
        [weakSelf inject];
    }];
    self.respringButton = [self glassButton:@"Respring" handler:^(UIAction *action) {
        [weakSelf respringPreview];
    }];
    self.respringButton.accessibilityHint = @"Shows whether Respring is available";
    self.idleControls = [[UIStackView alloc] initWithArrangedSubviews:@[self.startButton, self.respringButton]];
    self.idleControls.axis = UILayoutConstraintAxisVertical;
    self.idleControls.alignment = UIStackViewAlignmentCenter;
    self.idleControls.spacing = 8;

    self.runControls = [[UIToolbar alloc] init];
    UIBarButtonItem *stop = [[UIBarButtonItem alloc] initWithTitle:@"Stop" style:UIBarButtonItemStylePlain
                                                           target:self action:@selector(stopInjection)];
    stop.tintColor = UIColor.systemRedColor;

    self.logCopyButton = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"doc.on.doc"]
                                                        style:UIBarButtonItemStylePlain target:self action:@selector(copyLogs)];
    self.logCopyButton.accessibilityLabel = @"Copy logs";
    self.logCopyFeedback = [UISelectionFeedbackGenerator feedbackGeneratorForView:self.runControls];
    self.shareButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemAction
                                                                    target:self action:@selector(shareLogs:)];
    self.shareButton.accessibilityLabel = @"Share logs";
    self.clearLogsItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"trash"]
                                                         style:UIBarButtonItemStylePlain target:self action:@selector(clearLogs)];
    self.clearLogsItem.accessibilityLabel = @"Clear logs";
    UIBarButtonItem *apps = [[UIBarButtonItem alloc] initWithTitle:@"Apps" style:UIBarButtonItemStylePlain
                                                           target:self action:@selector(showApps)];
    self.appsItem = apps;
    self.runControls.items = @[stop, UIBarButtonItem.flexibleSpaceItem, self.logCopyButton, self.shareButton, self.clearLogsItem,
                               UIBarButtonItem.flexibleSpaceItem, apps];
    [self updateLogActions];

    self.settingsBar = [[UINavigationBar alloc] init];
    UINavigationItem *header = [[UINavigationItem alloc] initWithTitle:@""];
    UIBarButtonItem *gear = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"gearshape"]
                                                          style:UIBarButtonItemStylePlain target:self action:@selector(showSettings)];
    gear.accessibilityLabel = @"Settings";
    self.settingsItem = gear;
    self.refreshItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"arrow.clockwise"]
                                                       style:UIBarButtonItemStylePlain target:self action:@selector(refreshPreview)];
    self.refreshItem.accessibilityLabel = @"Refresh";
    self.refreshItem.sharesBackground = NO;
    self.refreshItem.enabled = NO;
    header.rightBarButtonItem = gear;
    self.settingsBar.items = @[header];

    for (UIView *view in @[self.runView, self.diamond, self.wordmark, self.version, self.credits,
                           self.idleControls, self.runControls, self.settingsBar]) {
        [self.view addSubview:view];
    }
    [self installActionConstraints];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(logsDidChange:)
                                               name:AppLogDidChange object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(sourcesDidChange:)
                                               name:SourcesChanged object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(sceneActivityChanged:)
                                               name:UISceneWillDeactivateNotification object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(sceneActivityChanged:)
                                               name:UISceneDidActivateNotification object:nil];
    [NSNotificationCenter.defaultCenter addObserverForName:UIApplicationDidEnterBackgroundNotification object:nil
                                                      queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *note) {
        if (!g_rl_ready || !self.isRunning || self.stopping || self.stopped || g_rl_keepalive || g_inj_local) return;
        run_cleanup_in_background(^{
            app_log("[HOOK] going to the background without keep-alive: removing hooks");
            if (inj_target_alive()) rl_hooks_remove_all();
        });
    }];
    [NSNotificationCenter.defaultCenter addObserverForName:UIApplicationWillEnterForegroundNotification object:nil
                                                      queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *note) {
        if (g_rl_ready && self.isRunning && !self.stopping && !self.stopped && !g_rl_keepalive && !g_inj_local) {
            dispatch_async(rl_tweak_queue(), ^{ if (inj_target_alive()) rl_hooks_install_pending(); });
        }
    }];

    [self applyVisibility];
    [self applyControlsWithoutAnimation];
    [self appendCurrentLogLines];

    NSArray *args = NSProcessInfo.processInfo.arguments;
    if ([args containsObject:@"inject"]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ [self inject]; });
    } else if ([args containsObject:@"respring"]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ [self respringPreview]; });
    } else if (pref_on(kInjectOnLaunch) && !pref_on(kUnsettled)) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ [self inject]; });
    } else if (pref_on(kInjectOnLaunch) && pref_on(kUnsettled)) {
        app_log("[INJ] inject on launch skipped: the last run ended during or just after an injection");
    }
}

- (void)dealloc {}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if (!self.needsRelaunch) keep_still_here();
    self.homeVisible = YES;
    [self updateLogActivity];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self updateRefreshVisibility];
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    self.homeVisible = NO;
    [self updateLogActivity];
}

- (void)sceneActivityChanged:(NSNotification *)notification {
    UIWindow *window = self.tabBarController.viewIfLoaded.window ?: self.view.window;
    if (notification.object != window.windowScene) return;
    self.sceneInactive = [notification.name isEqualToString:UISceneWillDeactivateNotification];
    [self updateLogActivity];
}

- (void)updateLogActivity {
    [self.runView setKeepsRunning:keep_is_on(kKeepRunning)];
    BOOL active = self.isRunning && !self.sceneInactive && (self.homeVisible || self.cardOpen);
    if (active && !self.runView.active) [self appendCurrentLogLines];
    self.runView.active = active;
}

- (UILabel *)label:(NSString *)text size:(CGFloat)size weight:(UIFontWeight)weight {
    UILabel *label = [[UILabel alloc] init];
    label.text = text;
    label.textColor = UIColor.whiteColor;
    label.textAlignment = NSTextAlignmentCenter;
    label.font = [UIFont systemFontOfSize:size weight:weight];
    label.adjustsFontSizeToFitWidth = YES;
    label.minimumScaleFactor = 0.72;
    label.baselineAdjustment = UIBaselineAdjustmentAlignCenters;
    return label;
}

- (UIButton *)glassButton:(NSString *)title handler:(UIActionHandler)handler {
    UIButtonConfiguration *configuration = [UIButtonConfiguration glassButtonConfiguration];
    configuration.buttonSize = UIButtonConfigurationSizeLarge;
    configuration.title = title;
    UIAction *action = [UIAction actionWithTitle:title image:nil identifier:nil handler:handler];
    FractalGlassButton *button = [[FractalGlassButton alloc] initWithFrame:CGRectZero];
    button.configuration = configuration;
    [button addAction:action forControlEvents:UIControlEventPrimaryActionTriggered];
    return button;
}

- (void)installActionConstraints {
    self.idleControls.translatesAutoresizingMaskIntoConstraints = NO;
    self.runControls.translatesAutoresizingMaskIntoConstraints = NO;
    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    NSLayoutConstraint *toolbarWidth = [self.runControls.widthAnchor constraintEqualToAnchor:safe.widthAnchor];
    toolbarWidth.priority = UILayoutPriorityRequired - 1;
    self.idleBottomSpacing = [self.idleControls.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-17];
    self.runBottomSpacing = [self.runControls.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-17];
    self.runToolbarHeight = [self.runControls.heightAnchor constraintEqualToConstant:[self.runControls sizeThatFits:CGSizeMake(480, 0)].height];
    [NSLayoutConstraint activateConstraints:@[
        [self.idleControls.centerXAnchor constraintEqualToAnchor:safe.centerXAnchor],
        [self.idleControls.leadingAnchor constraintGreaterThanOrEqualToAnchor:safe.leadingAnchor],
        [self.idleControls.trailingAnchor constraintLessThanOrEqualToAnchor:safe.trailingAnchor],
        self.idleBottomSpacing,
        [self.runControls.centerXAnchor constraintEqualToAnchor:safe.centerXAnchor],
        [self.runControls.widthAnchor constraintLessThanOrEqualToConstant:480],
        [self.runControls.widthAnchor constraintLessThanOrEqualToAnchor:safe.widthAnchor],
        toolbarWidth, self.runBottomSpacing, self.runToolbarHeight
    ]];
}

- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
    CGSize size = self.view.bounds.size;
    if (!CGSizeEqualToSize(self.controlsLayoutSize, size)) {
        self.controlsLayoutSize = size;
        BOOL compact = size.height < 500;
        self.idleControls.axis = compact ? UILayoutConstraintAxisHorizontal : UILayoutConstraintAxisVertical;
        self.idleBottomSpacing.constant = compact ? -8 : -17;
        self.runBottomSpacing.constant = compact ? -8 : -17;
        self.runToolbarHeight.constant = [self.runControls sizeThatFits:CGSizeMake(MIN(480, size.width), 0)].height;
    }
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    [UIView performWithoutAnimation:^{ [self arrangeViews]; }];
}

- (CGRect)unobstructedContentFrame {
    CGRect bounds = self.view.bounds;
    UITabBarController *tabs = self.tabBarController;
    BOOL presenting = self.presentedViewController || tabs.presentedViewController ||
                      self.transitionCoordinator.isAnimated || tabs.transitionCoordinator.isAnimated;
    if (presenting && CGSizeEqualToSize(self.stableContentSize, bounds.size) && !CGRectIsEmpty(self.stableContentFrame)) {
        return self.stableContentFrame;
    }

    CGRect content = UIEdgeInsetsInsetRect(bounds, self.view.safeAreaInsets);
    if (tabs.viewIfLoaded && !CGRectIsEmpty(tabs.contentLayoutGuide.layoutFrame)) {
        CGRect guide = [tabs.view convertRect:tabs.contentLayoutGuide.layoutFrame toView:self.view];
        CGRect intersection = CGRectIntersection(content, guide);
        if (!CGRectIsEmpty(intersection)) {
            content = intersection;
        }
    }
    if (!presenting && !CGRectIsEmpty(content)) {
        self.stableContentSize = bounds.size;
        self.stableContentFrame = content;
    }
    return content;
}

- (void)arrangeViews {
    CGRect bounds = self.view.bounds;
    CGRect content = [self unobstructedContentFrame];
    CGFloat width = bounds.size.width;
    CGFloat height = bounds.size.height;
    CGFloat usableWidth = content.size.width;
    CGFloat centerX = CGRectGetMidX(content);
    CGFloat contentTop = CGRectGetMinY(content);
    BOOL compactHeight = content.size.height < 500;
    CGFloat headerInset = MAX(22, (usableWidth - 610) / 2);
    CGFloat barInset = MAX(0, headerInset - 16);
    CGFloat headerWidth = MAX(0, usableWidth - 2 * barInset);
    CGFloat headerHeight = [self.settingsBar sizeThatFits:CGSizeMake(headerWidth, 0)].height;
    self.settingsBar.frame = CGRectMake(centerX - headerWidth / 2, contentTop, headerWidth, headerHeight);

    CGFloat idleTop = CGRectGetMinY([self.idleControls convertRect:self.idleControls.bounds toView:self.view]);
    CGFloat actionY = CGRectGetMinY([self.runControls convertRect:self.runControls.bounds toView:self.view]);

    CGFloat headerTop = contentTop + (compactHeight ? 4 : 15);
    CGFloat panelTop = headerTop + (compactHeight ? 70 : 108);
    CGFloat panelHeight = MAX(0, height - panelTop);
    self.runView.bounds = CGRectMake(0, 0, width, panelHeight);
    self.runView.center = CGPointMake(width / 2, panelTop + panelHeight / 2);
    self.runView.actionTop = actionY - panelTop;
    CGFloat wordHeight = self.wordmark.bounds.size.height;
    CGFloat wordLeft = CGRectGetMinX(content) + headerInset;
    CGFloat wordWidth = self.wordmark.bounds.size.width;
    CGFloat compactBarInset = self.isRunning ? 120 : 66;
    CGFloat infoRight = compactHeight ? CGRectGetMaxX(self.settingsBar.frame) - compactBarInset : CGRectGetMaxX(content) - headerInset;
    CGFloat infoWidth = MAX(0, infoRight - wordLeft - wordWidth - 12);
    CGFloat versionWidth = MIN(infoWidth, ceil(self.version.intrinsicContentSize.width) + 4);
    CGFloat creditWidth = MIN(infoWidth, ceil(self.credits.intrinsicContentSize.width) + 4);
    CGFloat infoLineHeight = ceil(MAX(self.version.font.lineHeight, self.credits.font.lineHeight)) + 4;
    self.version.bounds = CGRectMake(0, 0, versionWidth, infoLineHeight);
    self.credits.bounds = CGRectMake(0, 0, creditWidth, infoLineHeight);
    CGFloat infoY;
    if (self.isRunning) {
        CGFloat logoWidth = compactHeight ? 68 : 111;
        CGFloat logoHeight = logoWidth * 112 / 124;
        self.wordmark.center = CGPointMake(wordLeft + wordWidth / 2, headerTop + (compactHeight ? 15.5 : 19.5));
        self.diamond.frame = CGRectMake(wordLeft + (wordWidth - logoWidth) / 2, headerTop + (compactHeight ? 8 : 14),
                                        logoWidth, logoHeight);

        infoY = (compactHeight ? headerTop + 9 : CGRectGetMaxY(self.settingsBar.frame) + 4) + infoLineHeight / 2;
        self.version.center = CGPointMake(infoRight - versionWidth / 2, infoY);
        self.credits.center = CGPointMake(infoRight - creditWidth / 2, infoY + infoLineHeight - 1);
    } else {
        CGFloat titleY = compactHeight ? MAX(contentTop + 6, (contentTop + idleTop) / 2 - 54)
                                       : MIN(height * 0.38, idleTop - 150);
        CGFloat logoWidth = compactHeight ? 87 : 118;
        CGFloat logoHeight = logoWidth * 112 / 124;
        self.wordmark.center = CGPointMake(centerX, titleY + wordHeight / 2);
        self.diamond.frame = CGRectMake(centerX - logoWidth / 2, titleY + (compactHeight ? 4 : 12), logoWidth, logoHeight);
        infoY = titleY + (compactHeight ? 75 : 103) + infoLineHeight / 2;
        self.version.center = CGPointMake(centerX, infoY);
        self.credits.center = CGPointMake(centerX, infoY + infoLineHeight - 1);
    }
    [self.runView layoutIfNeeded];
}

- (void)applyVisibility {
    BOOL running = self.isRunning;
    self.runView.alpha = running ? 1 : 0;
    self.runView.transform = running || UIAccessibilityIsReduceMotionEnabled() ? CGAffineTransformIdentity
                                                                                : CGAffineTransformMakeTranslation(0, 24);
    [self updateLogActivity];
    self.runView.accessibilityElementsHidden = !running;
}

- (void)applyControlsWithoutAnimation {
    self.controlTransitionVersion++;
    [self setVisibleControls];
    self.idleControls.userInteractionEnabled = !self.isRunning;
    self.runControls.userInteractionEnabled = self.isRunning;
}

- (void)setVisibleControls {
    self.runControls.hidden = !self.isRunning;
    self.runControls.alpha = self.isRunning ? 1 : 0;
    self.idleControls.hidden = self.isRunning;
    self.idleControls.alpha = self.isRunning ? 0 : 1;
}

- (void)transitionControls {
    NSUInteger version = ++self.controlTransitionVersion;
    self.idleControls.userInteractionEnabled = NO;
    self.runControls.userInteractionEnabled = NO;
    self.runControls.hidden = NO;
    self.idleControls.hidden = NO;
    [UIView animateWithDuration:0.36 delay:0
                        options:UIViewAnimationOptionCurveEaseInOut | UIViewAnimationOptionBeginFromCurrentState
                     animations:^{
        self.runControls.alpha = self.isRunning ? 1 : 0;
        self.idleControls.alpha = self.isRunning ? 0 : 1;
    } completion:^(BOOL finished) {
        if (version == self.controlTransitionVersion) {
            [self setVisibleControls];
            self.idleControls.userInteractionEnabled = !self.isRunning;
            self.runControls.userInteractionEnabled = self.isRunning;
        }
    }];
}

- (void)animateLayoutOver:(NSTimeInterval)duration completion:(void (^)(void))completion {
    if (UIAccessibilityIsReduceMotionEnabled()) {
        [self applyVisibility];
        [self applyControlsWithoutAnimation];
        [self arrangeViews];
        if (completion) completion();
        return;
    }
    [self transitionControls];
    [UIView animateWithDuration:duration delay:0
                        options:UIViewAnimationOptionCurveEaseInOut | UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        [self applyVisibility];
        [self arrangeViews];
    } completion:^(BOOL finished) {
        if (completion) completion();
    }];
}

- (void)animateLayoutOver:(NSTimeInterval)duration {
    [self animateLayoutOver:duration completion:nil];
}

- (void)appendCurrentLogLines {
    static const NSUInteger visibleLimit = 250, rebuildAt = 350;
    if (self.runView.isUserScrolling) {
        self.pendingLogRefresh = YES;
        return;
    }
    self.pendingLogRefresh = NO;
    NSUInteger cursor = self.logCursor;
    BOOL reset = NO;
    NSString *delta = log_updates(&cursor, &reset, visibleLimit);
    if (!delta.length && !reset) return;
    NSArray<NSString *> *lines = [delta componentsSeparatedByString:@"\n"];
    if (!reset && self.displayedLogCount + lines.count > rebuildAt) {
        reset = YES;
        lines = [log_updates(&cursor, &reset, visibleLimit) componentsSeparatedByString:@"\n"];
    }
    if (reset) {
        [self.runView resetLogs];
        self.displayedLogCount = 0;
    }
    self.logCursor = cursor;
    NSMutableArray<FractalLogEntry *> *entries = [NSMutableArray array];
    for (NSString *line in lines) {
        if (!line.length) continue;
        FractalLogKind kind = ([line hasPrefix:@"==="] || [line containsString:@"RESULT:"] || [line containsString:@"started"])
            ? FractalLogKindStep : FractalLogKindInfo;
        [entries addObject:[[FractalLogEntry alloc] initWithMessage:line kind:kind]];
    }
    self.displayedLogCount += entries.count;
    [self.runView appendLogEntries:entries];
    [self updateLogActions];
}

- (void)logsDidChange:(NSNotification *)notification {
    if (self.runView.active && !self.sceneInactive && self.viewIfLoaded.window) [self appendCurrentLogLines];
}

- (void)startInjection {
    if (self.cardOpen || self.isRunning || self.isInjectionBusy) return;
    [self inject];
}

- (void)inject {
    if (self.cardOpen || self.isInjectionBusy) return;
    if (g_rl_ready) {
        if (rl_resident_incompatible()) { [self promptForEngineRespring]; return; }
        if (self.stopped) {
            if (self.requiresFreshProcess || !inj_target_alive()) [self promptForRelaunch];
            else [self resumeStoppedRuntime];
            return;
        }
        [self appendCurrentLogLines];
        self.running = YES;
        [self updateRefreshVisibility];
        [self animateLayoutOver:0.34];
        return;
    }
    [self beginFreshSession];
    self.injectionBusy = YES;
    self.running = YES;
    self.stopped = NO;
    self.startButton.enabled = NO;
    self.startButton.accessibilityValue = @"Starting";
    set_pref(kUnsettled, YES);
    keep_injecting(!g_unasked);
    g_unasked = NO;
    UIApplication.sharedApplication.idleTimerDisabled = YES;
    [self updateRefreshVisibility];
    [self animateLayoutOver:0.34];
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        app_log("[INJ] Preparing kernel R/W");
        int kernelResult = kernel_run(inject_hook);
        app_log(kernelResult == 0 ? "[INJ] Kernel R/W phase complete" : "[INJ] Kernel R/W phase failed");
        extern int g_inj_armed;
        extern int inject_target_phase2(void);
        if (g_inj_armed) {
            app_log("[INJ] Preparing target phase 2");
            int phase2Result = inject_target_phase2();
            app_log(phase2Result == 0 ? "[INJ] Target phase 2 complete" : "[INJ] Target phase 2 failed");
        }
        app_log("[INJ] Starting tweak runtime");
        int error = kernelResult || !g_inj_ready || rl_start();
        if (!error) {
            app_log("[INJ] Acquiring keep-alive");
            rl_keepalive();
            keep_injected();
            if ([NSProcessInfo.processInfo.arguments containsObject:@"selftest"]) rl_selftest();
            app_log("=== ready ===");
            if (keep_is_on(kKeepRunning)) rl_log(@"Injected");
            else rl_log(@"Keep this app open in the background: closing it or a respring removes the tweaks.");
        } else {
            if (rl_resident_incompatible()) {
                keep_stopping();
                app_log("[INJ] RESULT: respring required for a different resident engine");
            } else app_log("[INJ] RESULT: bootstrap failed");
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            self.injectionBusy = NO;
            self.startButton.enabled = YES;
            self.startButton.accessibilityValue = nil;
            if (error) {
                self.running = NO;
                settled();
                UIApplication.sharedApplication.idleTimerDisabled = NO;
            } else {
                [self.runView setPreviewComplete:YES animated:YES];
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 60 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
                    settled();
                });
                if (g_rl_keepalive && pref_on(kReturnHome) && UIApplication.sharedApplication.applicationState == UIApplicationStateActive) {
                    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                        [UIApplication.sharedApplication performSelector:NSSelectorFromString(@"suspend")];
                    });
                }
            }
            [self appendCurrentLogLines];
            [self updateRefreshVisibility];
            [self animateLayoutOver:0.28];
            void (^done)(void) = self.completionAfterInject;
            self.completionAfterInject = nil;
            if (done) done();
            if (error && rl_resident_incompatible()) [self promptForEngineRespring];
        });
    });
}

- (void)beginFreshSession {
    [self clearSessionLogState];
    [self.runView setPreviewComplete:NO animated:NO];
    [self updateLogActions];
}

- (void)clearSessionLogState {
    reset_persisted_log();
    self.displayedLogCount = 0;
    [self.runView resetLogs];
    [self updateLogActions];
}

- (void)promptForRelaunch {
    if (!self.view.window || self.presentedViewController || self.tabBarController.presentedViewController) return;
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:T(@"Restart Fractal")
                                                                   message:T(@"This session needs a fresh process. Close Fractal, reopen it and tap Start.")
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:T(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:T(@"Close Fractal") style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        app_log("[INJ] closing Fractal after Stop");
        dispatch_async(gLogIO, ^{ exit(EXIT_SUCCESS); });
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)resumeStoppedRuntime {
    self.injectionBusy = YES;
    self.startButton.enabled = NO;
    self.startButton.accessibilityValue = @"Starting";
    [self.runView setPreviewComplete:NO animated:NO];
    app_log("[INJ] starting a new tweak set on the existing session");
    run_cleanup_in_background(^{
        BOOL reusable = script_can_resume();
        BOOL ok = NO;
        BOOL unloaded = YES;
        if (reusable) {
            keep_injecting(YES);
            ok = script_resume_all();
            if (ok) {
                rl_keepalive();
                keep_injected();
                app_log("=== ready ===");
            } else {
                keep_stopping();
                BOOL detach = !script_can_resume();
                unloaded = script_kill_all(detach);
                reusable = !detach && unloaded;
                if (unloaded) rl_stop_keepalive();
            }
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            self.injectionBusy = NO;
            self.startButton.enabled = YES;
            self.startButton.accessibilityValue = nil;
            self.requiresFreshProcess = !reusable;
            self.running = ok || !unloaded;
            self.stopped = !ok && unloaded;
            self.stopping = !unloaded;
            if (ok) {
                UIApplication.sharedApplication.idleTimerDisabled = YES;
                [self.runView setPreviewComplete:YES animated:YES];
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 60 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
                    if (self.isRunning && !self.needsRelaunch) settled();
                });
            }
            [self appendCurrentLogLines];
            [self updateRefreshVisibility];
            [self animateLayoutOver:0.28];
            if (!ok) {
                if (!unloaded) [self showPreviewAlertWithTitle:@"Start" message:@"Cleanup is still pending. Try Stop again before restarting." button:@"OK"];
                else if (self.requiresFreshProcess) [self promptForRelaunch];
                else [self showPreviewAlertWithTitle:@"Start" message:@"Could not start the new tweak session. Try Start again." button:@"OK"];
            }
        });
    });
}

- (void)stopInjection {
    if (!self.cardOpen) [self stopRuntimeWithCompletion:nil];
}

- (void)stopRuntimeWithCompletion:(void (^)(NSString *why))done {
    if (self.isInjectionBusy || !g_rl_ready) {
        if (done) done(T(@"Fractal cannot stop the tweak session right now."));
        return;
    }
    if (self.stopped) {
        if (done) done(nil);
        return;
    }
    self.injectionBusy = YES;
    self.stopping = YES;
    self.startButton.enabled = NO;
    [self updateRefreshVisibility];
    app_log("[INJ] stopping: unloading tweak runtimes");
    BOOL alreadyRequiresFreshProcess = self.requiresFreshProcess;
    run_cleanup_in_background(^{
        BOOL detach = alreadyRequiresFreshProcess || !script_can_resume();
        keep_stopping();
        BOOL stopped = script_kill_all(detach);
        if (stopped) rl_stop_keepalive();
        app_log(stopped ? (detach ? "[INJ] stop complete; native hooks require a fresh app process" : "[INJ] stop complete; session ready for Start") :
                          "[INJ] stop incomplete: tap Stop to retry");
        dispatch_async(dispatch_get_main_queue(), ^{
            self.injectionBusy = NO;
            self.stopping = !stopped;
            self.requiresFreshProcess = detach;
            self.startButton.enabled = YES;
            if (stopped) {
                self.running = NO;
                self.stopped = YES;
                UIApplication.sharedApplication.idleTimerDisabled = NO;
            }
            [self appendCurrentLogLines];
            [self updateRefreshVisibility];
            [self animateLayoutOver:0.34];
            if (done) done(stopped ? nil : T(@"Cleanup is still pending. Try Stop again."));
        });
    });
}

- (void)updateRefreshVisibility {
    // Refresh is an explicit runtime recovery/reload action, not only a dirty
    // indicator. Source tweaks can change live, but a user may still need to
    // rebuild the active hook/runtime state at any time.
    self.refreshItem.enabled = self.isRunning && !self.isInjectionBusy && !self.stopping && g_rl_ready;
    NSArray<UIBarButtonItem *> *items = self.isRunning ? @[self.settingsItem, self.refreshItem] : @[self.settingsItem];
    [self.settingsBar.topItem setRightBarButtonItems:items animated:!UIAccessibilityIsReduceMotionEnabled()];
    self.appsItem.enabled = self.refreshItem.enabled;
}

- (void)sourcesDidChange:(NSNotification *)notification {
    if (self.isRunning) [self updateRefreshVisibility];
}

- (void)refreshPreview {
    if (self.cardOpen || !self.isRunning || self.injectionBusy || self.stopping || !g_rl_ready) return;
    self.injectionBusy = YES;
    [self updateRefreshVisibility];
    app_log("[INJ] refreshing changed tweak state and active hooks");
    dispatch_async(rl_tweak_queue(), ^{
        BOOL ok = script_reload_all();
        dispatch_async(dispatch_get_main_queue(), ^{
            self.injectionBusy = NO;
            app_log(ok ? "[INJ] refresh complete" : "[INJ] refresh completed with tweak errors");
            [self appendCurrentLogLines];
            [self updateRefreshVisibility];
            if (!ok) [self showPreviewAlertWithTitle:@"Refresh" message:@"Some tweaks could not be refreshed in this session. See the log for details." button:@"OK"];
        });
    });
}

- (NSString *)logText {
    return app_log_text();
}

- (void)updateLogActions {
    BOOL hasLogs = has_log_lines();
    self.logCopyButton.enabled = hasLogs;
    self.shareButton.enabled = hasLogs;
    self.clearLogsItem.enabled = hasLogs;
}

- (void)clearLogs {
    if (self.cardOpen || !has_log_lines()) return;
    reset_persisted_log();
    [self.runView resetLogs];
    self.logCursor = 0;
    self.displayedLogCount = 0;
    [self updateLogActions];
    UIAccessibilityPostNotification(UIAccessibilityAnnouncementNotification, @"Logs cleared");
}

- (void)copyLogs {
    if (self.cardOpen || !has_log_lines()) {
        return;
    }
    UIPasteboard.generalPasteboard.string = [self logText];
    [self.logCopyFeedback selectionChanged];
    UIAccessibilityPostNotification(UIAccessibilityAnnouncementNotification, @"Logs copied");
}

- (void)shareLogs:(UIBarButtonItem *)sender {
    if (self.cardOpen || !has_log_lines()) {
        return;
    }
    UIActivityViewController *share = [[UIActivityViewController alloc] initWithActivityItems:@[[self logText]]
                                                                         applicationActivities:nil];
    share.popoverPresentationController.sourceItem = sender;
    [self presentViewController:share animated:YES completion:nil];
}

- (void)showSelectableLog:(FractalLogEntry *)entry {
    if (self.cardOpen) return;
    NSString *text = entry ? entry.message : [self logText];
    if (text.length == 0) {
        return;
    }

    UIViewController *reader = [[UIViewController alloc] init];
    UITextView *textView = [[UITextView alloc] initWithFrame:CGRectZero textContainer:nil];
    textView.backgroundColor = UIColor.systemBackgroundColor;
    textView.textColor = UIColor.labelColor;
    textView.font = [[UIFontMetrics metricsForTextStyle:UIFontTextStyleBody]
                     scaledFontForFont:[UIFont monospacedSystemFontOfSize:13 weight:UIFontWeightRegular]];
    textView.adjustsFontForContentSizeCategory = YES;
    textView.editable = NO;
    textView.selectable = YES;
    textView.textContainer.lineBreakMode = NSLineBreakByWordWrapping;
    textView.textContainer.widthTracksTextView = YES;
    textView.textContainerInset = UIEdgeInsetsMake(12, 12, 12, 12);
    textView.text = text;
    textView.selectedRange = NSMakeRange(0, 0);
    textView.accessibilityLabel = entry ? @"Log entry" : @"Session logs";
    reader.view = textView;
    reader.title = entry ? @"Log Entry" : @"Logs";
    reader.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                                            target:self action:@selector(closeLogReader)];
    UINavigationController *navigation = [[UINavigationController alloc] initWithRootViewController:reader];
    navigation.modalPresentationStyle = UIModalPresentationPageSheet;
    [self presentViewController:navigation animated:YES completion:nil];
}

- (void)closeLogReader {
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)promptForEngineRespring {
    if (self.cardOpen || self.presentedViewController || self.tabBarController.presentedViewController || !self.view.window) return;
    if (!inj_target_alive()) { [self promptForRelaunch]; return; }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:T(@"Respring required")
        message:T(@"SpringBoard still has the previous Fractal engine. Respring to load this version safely.")
        preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:T(@"Later") style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:T(@"Respring") style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) { [self respringPreview]; }]];
    [alert addAction:[UIAlertAction actionWithTitle:T(@"Skip respring (unsafe)") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *action) {
        [self confirmUnsafeEngineReuse];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)confirmUnsafeEngineReuse {
    if (self.cardOpen || self.presentedViewController || self.tabBarController.presentedViewController || !self.view.window) return;
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:T(@"Skip respring anyway?")
        message:T(@"This reuses the old engine inside SpringBoard. Old hooks may remain active and Fractal or SpringBoard may become unstable. Only continue if you accept that risk.")
        preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:T(@"Cancel") style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:T(@"I accept, continue") style:UIAlertActionStyleDestructive handler:^(UIAlertAction *action) {
        [self retryUnsafeResidentStart];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)retryUnsafeResidentStart {
    if (self.cardOpen || self.isInjectionBusy || !g_rl_ready || !g_inj_ready) return;
    rl_resident_accept_incompatible();
    [self beginFreshSession];
    self.injectionBusy = YES;
    self.running = YES;
    self.stopped = NO;
    self.startButton.enabled = NO;
    self.startButton.accessibilityValue = @"Starting";
    set_pref(kUnsettled, YES);
    keep_injecting(YES);
    UIApplication.sharedApplication.idleTimerDisabled = YES;
    [self updateRefreshVisibility];
    [self animateLayoutOver:0.34];
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        app_log("[INJ] Retrying with the user-approved no-respring override");
        int error = rl_start();
        if (!error) {
            app_log("[INJ] Acquiring keep-alive");
            rl_keepalive();
            keep_injected();
            app_log("=== ready (unsafe no-respring override) ===");
        } else {
            keep_stopping();
            app_log("[INJ] RESULT: unsafe no-respring retry failed");
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            self.injectionBusy = NO;
            self.startButton.enabled = YES;
            self.startButton.accessibilityValue = nil;
            if (error) {
                self.running = NO;
                settled();
                UIApplication.sharedApplication.idleTimerDisabled = NO;
            } else {
                [self.runView setPreviewComplete:YES animated:YES];
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 60 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
                    if (self.isRunning && !self.needsRelaunch) settled();
                });
            }
            [self appendCurrentLogLines];
            [self updateRefreshVisibility];
            [self animateLayoutOver:0.28];
            if (error) [self showPreviewAlertWithTitle:T(@"Start") message:T(@"The no-respring retry failed. Respring SpringBoard before trying again.") button:T(@"OK")];
        });
    });
}

- (void)respringPreview {
    if (self.cardOpen) return;
    settled();
    keep_stopping();
    respring_present(self);
}

- (void)showPreviewAlertWithTitle:(NSString *)title message:(NSString *)message button:(NSString *)button {
    if (self.cardOpen || self.presentedViewController || self.tabBarController.presentedViewController || !self.view.window) return;
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:title message:message
                                                             preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:button style:UIAlertActionStyleCancel handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)beginCardPresentation {
    self.cardOpen = YES;
    self.view.accessibilityElementsHidden = YES;
    [(FractalTabBarController *)self.tabBarController setCardPresented:YES];
    self.runView.behindCard = YES;
    [self updateLogActivity];
}

- (void)endCardPresentation {
    self.cardOpen = NO;
    self.view.accessibilityElementsHidden = NO;
    FractalWindow *window = (FractalWindow *)self.view.window;
    if ([window isKindOfClass:FractalWindow.class]) window.modalTouchView = nil;
    [(FractalTabBarController *)self.tabBarController setCardPresented:NO];
    self.runView.behindCard = NO;
    [self updateLogActivity];
}

- (void)showSettings {
    FractalTabBarController *tabs = (FractalTabBarController *)self.tabBarController;
    UIViewController *presenter = tabs ?: self;
    if (self.cardOpen || presenter.presentedViewController) return;
    __weak FractalTabBarController *weakTabs = tabs;
    FractalSettingsViewController *settings = [[FractalSettingsViewController alloc] initWithPalette:tabs.homePalette
                                                                                           onChange:^(FractalPalette palette) {
        weakTabs.homePalette = palette;
    }];
    __weak typeof(self) weakSelf = self;
    settings.onClose = ^{ [weakSelf endCardPresentation]; };
    [self beginCardPresentation];
    [settings loadViewIfNeeded];
    FractalWindow *window = (FractalWindow *)self.view.window;
    if ([window isKindOfClass:FractalWindow.class]) window.modalTouchView = settings.view;
    [presenter presentViewController:settings animated:NO completion:nil];
}

- (void)showApps {
    if (self.cardOpen || self.presentedViewController || self.isInjectionBusy || !g_rl_ready) {
        return;
    }
    NSURL *support = [NSFileManager.defaultManager URLForDirectory:NSApplicationSupportDirectory inDomain:NSUserDomainMask
                                                appropriateForURL:nil create:YES error:NULL];
    NSURL *file = [support URLByAppendingPathComponent:@"fractal-apps.plist"];
    FractalAppCatalog *catalog = [[FractalAppCatalog alloc] initWithApps:@[] fileURL:file];
    __weak typeof(self) weakSelf = self;
    FractalAppsViewController *apps = [[FractalAppsViewController alloc] initWithPalette:[(FractalTabBarController *)self.tabBarController homePalette]
                                                                                   catalog:catalog
                                                                                   onInject:^(FractalApp *app, NSArray<NSString *> *enabled, void (^done)(BOOL success, NSString *message)) {
        app_log([[NSString stringWithFormat:@"[APPS] request %@ (%@)", app.name, app.bundleIdentifier] UTF8String]);
        @try {
            NSArray<NSDictionary *> *packages = app_tweaks(app.bundleIdentifier);
            app_log([[NSString stringWithFormat:@"[APPS] selected %lu tweak(s)", (unsigned long)packages.count] UTF8String]);
            for (NSDictionary *package in packages) {
                NSString *identifier = [package[@"id"] isKindOfClass:NSString.class] ? package[@"id"] : nil;
                if (!identifier.length) continue;
                NSString *name = [package[@"name"] isKindOfClass:NSString.class] ? package[@"name"] : identifier;
                rl_tweak_set(identifier, [enabled containsObject:name]);
            }
        } @catch (id exception) {
            NSString *message = [NSString stringWithFormat:@"Could not prepare app tweaks: %@", exception];
            app_log([[NSString stringWithFormat:@"[APPS] %@", message] UTF8String]);
            done(NO, message);
            return;
        }
        app_log([[NSString stringWithFormat:@"[APPS] injecting %@", app.name] UTF8String]);
        app_inject(app.bundleIdentifier, ^(NSString *error) {
            if (error) app_log([[NSString stringWithFormat:@"[APPS] %@", error] UTF8String]);
            else app_log([[NSString stringWithFormat:@"[APPS] tweaks running in %@", app.name] UTF8String]);
            done(error == nil, error);
        });
        (void)weakSelf;
    }];
    [apps loadViewIfNeeded];
    FractalWindow *window = (FractalWindow *)self.view.window;
    if ([window isKindOfClass:FractalWindow.class]) window.modalTouchView = apps.view;
    apps.onClose = ^{
        if ([window isKindOfClass:FractalWindow.class]) window.modalTouchView = nil;
        [weakSelf endCardPresentation];
    };
    [self beginCardPresentation];
    [self presentViewController:apps animated:NO completion:nil];
    __weak FractalAppsViewController *weakApps = apps;
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        NSArray<TargetApp *> *targets = app_list();
        NSMutableDictionary<NSString *, NSMutableArray<NSDictionary *> *> *packagesByApp = [NSMutableDictionary dictionary];
        NSMutableSet<NSString *> *seen = [NSMutableSet set];
        for (NSDictionary *package in sources_installed()) {
            NSString *bundle = [package[@"app"] isKindOfClass:NSString.class] ? package[@"app"] : nil;
            if (!bundle.length || !rl_device_fits(package[@"only"])) continue;
            if (!packagesByApp[bundle]) packagesByApp[bundle] = [NSMutableArray array];
            [packagesByApp[bundle] addObject:package];
        }
        NSMutableArray<FractalApp *> *cards = [NSMutableArray array];
        for (TargetApp *target in targets) {
            NSArray<NSDictionary *> *packages = packagesByApp[target.bundle] ?: @[];
            [seen addObject:target.bundle];
            NSMutableArray<NSString *> *names = [NSMutableArray array];
            for (NSDictionary *package in packages) [names addObject:package[@"name"] ?: package[@"id"]];
            NSUInteger color = 0x5D67B8 ^ target.bundle.hash;
            NSString *symbol = [target.bundle containsString:@"safari"] ? @"safari.fill" :
                               [target.bundle containsString:@"youtube"] ? @"play.fill" :
                               [target.bundle containsString:@"telegram"] ? @"paperplane.fill" : @"app.fill";
            [cards addObject:[[FractalApp alloc] initWithName:target.name ?: target.bundle bundle:target.bundle
                                                            symbol:symbol color:color tweaks:names]];
        }


        for (NSString *bundle in packagesByApp) {
            if ([seen containsObject:bundle]) continue;
            NSArray<NSDictionary *> *packages = packagesByApp[bundle];
            NSMutableArray<NSString *> *names = [NSMutableArray array];
            for (NSDictionary *package in packages) [names addObject:package[@"name"] ?: package[@"id"]];
            [cards addObject:[[FractalApp alloc] initWithName:bundle bundle:bundle symbol:@"app.fill"
                                                             color:(0x5D67B8 ^ bundle.hash) tweaks:names]];
        }
        FractalAppCatalog *loaded = [[FractalAppCatalog alloc] initWithApps:cards fileURL:file];
        for (FractalApp *app in cards) {
            NSMutableArray<NSString *> *enabledNames = [NSMutableArray array];
            for (NSDictionary *package in packagesByApp[app.bundleIdentifier]) {
                NSString *name = package[@"name"] ?: package[@"id"];
                if (rl_tweak_on(package[@"id"])) [enabledNames addObject:name];
            }
            [loaded seedEnabledTweaks:enabledNames forApp:app];
        }
        dispatch_async(dispatch_get_main_queue(), ^{ [weakApps setCatalog:loaded animated:YES]; });


        for (FractalApp *app in cards) {
            UIImage *icon = FractalLoadAppIcon(app.bundleIdentifier);
            if (!icon) continue;
            NSString *bundle = [app.bundleIdentifier copy];
            dispatch_async(dispatch_get_main_queue(), ^{ [weakApps setIcon:icon forBundleIdentifier:bundle]; });
        }
    });
}

@end
