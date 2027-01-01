#import "FractalTabBarController.h"
#import "Prefs.h"
#import "Sources.h"
#import "AppInject.h"

@interface FractalSectionViewController : UIViewController
- (instancetype)initWithTitle:(NSString *)title symbol:(NSString *)symbol message:(NSString *)message;
@end

@implementation FractalSectionViewController {
    NSString *_symbol;
    NSString *_message;
}

- (instancetype)initWithTitle:(NSString *)title symbol:(NSString *)symbol message:(NSString *)message {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        self.title = title;
        _symbol = [symbol copy];
        _message = [message copy];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.systemBackgroundColor;

    UIImageSymbolConfiguration *configuration = [UIImageSymbolConfiguration configurationWithPointSize:29
                                                                                               weight:UIImageSymbolWeightMedium];
    UIImageView *icon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:_symbol withConfiguration:configuration]];
    icon.tintColor = UIColor.labelColor;
    icon.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *title = [[UILabel alloc] init];
    title.text = self.title;
    title.textColor = UIColor.labelColor;
    title.font = [UIFont preferredFontForTextStyle:UIFontTextStyleTitle2];
    title.adjustsFontForContentSizeCategory = YES;
    title.textAlignment = NSTextAlignmentCenter;
    title.accessibilityTraits |= UIAccessibilityTraitHeader;

    UILabel *message = [[UILabel alloc] init];
    message.text = _message;
    message.textColor = UIColor.secondaryLabelColor;
    message.font = [UIFont preferredFontForTextStyle:UIFontTextStyleSubheadline];
    message.adjustsFontForContentSizeCategory = YES;
    message.textAlignment = NSTextAlignmentCenter;
    message.numberOfLines = 0;

    UIStackView *content = [[UIStackView alloc] initWithArrangedSubviews:@[icon, title, message]];
    content.axis = UILayoutConstraintAxisVertical;
    content.spacing = 6;
    content.translatesAutoresizingMaskIntoConstraints = NO;
    [content setCustomSpacing:13 afterView:icon];
    [self.view addSubview:content];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [content.centerXAnchor constraintEqualToAnchor:safe.centerXAnchor],
        [content.centerYAnchor constraintEqualToAnchor:safe.centerYAnchor],
        [content.leadingAnchor constraintGreaterThanOrEqualToAnchor:safe.leadingAnchor constant:24],
        [content.trailingAnchor constraintLessThanOrEqualToAnchor:safe.trailingAnchor constant:-24]
    ]];
}

@end

@interface FractalTabTransition : NSObject <UIViewControllerAnimatedTransitioning>
@property (nonatomic) BOOL showingHome;
@property (nonatomic) BOOL wasShowingHome;
@property (nonatomic, copy) void (^updateBackdrop)(BOOL showingHome);
@property (nonatomic, copy) void (^restoreSystemAppearance)(void);
@end

@implementation FractalTabTransition

- (NSTimeInterval)transitionDuration:(id<UIViewControllerContextTransitioning>)context {
    return 0.25;
}

- (void)animateTransition:(id<UIViewControllerContextTransitioning>)context {
    UIView *outgoing = [context viewForKey:UITransitionContextFromViewKey];
    UIView *incoming = [context viewForKey:UITransitionContextToViewKey];
    UIViewController *destination = [context viewControllerForKey:UITransitionContextToViewControllerKey];
    if (!incoming || !outgoing || !destination) {
        self.updateBackdrop(self.wasShowingHome);
        self.restoreSystemAppearance();
        [context completeTransition:NO];
        return;
    }

    CGRect destinationFrame = [context finalFrameForViewController:destination];
    incoming.frame = destinationFrame;
    if (outgoing.superview == context.containerView) {
        [context.containerView insertSubview:incoming aboveSubview:outgoing];
    } else {
        [context.containerView addSubview:incoming];
    }
    incoming.alpha = 0;
    [UIView animateWithDuration:[self transitionDuration:context] delay:0
                        options:UIViewAnimationOptionCurveEaseInOut
                     animations:^{
        incoming.alpha = 1;
        outgoing.alpha = 0;
        self.updateBackdrop(self.showingHome);
    } completion:^(BOOL finished) {
        BOOL cancelled = context.transitionWasCancelled;
        [(cancelled ? incoming : outgoing) removeFromSuperview];
        incoming.alpha = 1;
        outgoing.alpha = 1;
        if (cancelled) {
            self.updateBackdrop(self.wasShowingHome);
        }
        self.restoreSystemAppearance();
        [context completeTransition:!cancelled];
    }];
}

@end

@interface FractalTabBarController () <UITabBarControllerDelegate>
@property (nonatomic) FractalBackdrop *backdrop;
@property (nonatomic) UIView *launchCover;
@property (nonatomic) NSURL *paletteFile;
@property (nonatomic) BOOL launchHandoffComplete;
@property (nonatomic) BOOL cardPresented;
@property (nonatomic) BOOL sceneInactive;
@property (nonatomic) BOOL showingHomeBackdrop;
@end

@implementation FractalTabBarController

- (void)applyTabBarAppearance {
    self.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    self.tabBar.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    UITabBarAppearance *appearance = [UITabBarAppearance new];
    [appearance configureWithTransparentBackground];
    appearance.backgroundColor = [UIColor colorWithWhite:0 alpha:0.22];
    appearance.shadowColor = UIColor.clearColor;
    UIColor *normal = [UIColor.whiteColor colorWithAlphaComponent:0.82];
    UIColor *selected = FractalPaletteAccentColor(self.homePalette);
    for (UITabBarItemAppearance *items in @[appearance.stackedLayoutAppearance,
                                             appearance.inlineLayoutAppearance,
                                             appearance.compactInlineLayoutAppearance]) {
        items.normal.iconColor = normal;
        items.normal.titleTextAttributes = @{ NSForegroundColorAttributeName: normal };
        items.selected.iconColor = selected;
        items.selected.titleTextAttributes = @{ NSForegroundColorAttributeName: selected };
    }
    self.tabBar.standardAppearance = appearance;
    if (@available(iOS 15.0, *)) self.tabBar.scrollEdgeAppearance = appearance;
}

- (instancetype)initWithHomeController:(UIViewController *)home {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        NSURL *support = [NSFileManager.defaultManager URLForDirectory:NSApplicationSupportDirectory inDomain:NSUserDomainMask
                                                    appropriateForURL:nil create:YES error:NULL];
        _paletteFile = [support URLByAppendingPathComponent:@"appearance.plist" isDirectory:NO];
        _homePalette = FractalReadPalette(_paletteFile, NSUserDefaults.standardUserDefaults);
        self.delegate = self;
        home.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
        [self applyTabBarAppearance];
        home.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"fractal" image:[UIImage imageNamed:@"DiamondTab"] tag:0];

        FractalSectionViewController *tweaks = [[FractalSectionViewController alloc] initWithTitle:@"Tweaks"
                                                                                          symbol:@"slider.horizontal.3"
                                                                                         message:@"Loading tweaks…"];
        tweaks.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"Tweaks" image:[UIImage systemImageNamed:@"slider.horizontal.3"] tag:1];
        FractalSectionViewController *sources = [[FractalSectionViewController alloc] initWithTitle:@"Sources"
                                                                                           symbol:@"shippingbox"
                                                                                          message:@"Loading sources…"];
        sources.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"Sources" image:[UIImage systemImageNamed:@"shippingbox"] tag:2];
        self.viewControllers = @[home, tweaks, sources];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self applyTabBarAppearance];
    self.view.backgroundColor = UIColor.systemBackgroundColor;
    self.backdrop = [[FractalBackdrop alloc] initWithFrame:self.view.bounds palette:self.homePalette];
    self.backdrop.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view insertSubview:self.backdrop atIndex:0];
    [self updateBackdropForHome:!self.selectedViewController || self.selectedIndex == 0];
    [self applyPaletteAccent];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(sceneActivityChanged:)
                                               name:UISceneWillDeactivateNotification object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(sceneActivityChanged:)
                                               name:UISceneDidActivateNotification object:nil];

    UIStoryboard *launch = [UIStoryboard storyboardWithName:@"LaunchScreen" bundle:nil];
    self.launchCover = [launch instantiateInitialViewController].view;
    self.launchCover.frame = self.view.bounds;
    self.launchCover.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.launchCover.accessibilityElementsHidden = YES;
    [self.view addSubview:self.launchCover];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    if (self.launchCover) {
        [self.view bringSubviewToFront:self.launchCover];
    }
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self applyPaletteAccent];

    UIView *cover = self.launchCover;
    self.launchCover = nil;
    if (!cover) {
        return;
    }
    [self.backdrop setPalette:self.homePalette animated:NO];
    self.launchHandoffComplete = YES;
    if (UIAccessibilityIsReduceMotionEnabled()) {
        [cover removeFromSuperview];
        [self setNeedsStatusBarAppearanceUpdate];
        return;
    }
    [UIView animateWithDuration:0.28 delay:0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
        cover.backgroundColor = self.backdrop.backgroundColor;
        cover.alpha = 0;
        [self setNeedsStatusBarAppearanceUpdate];
    } completion:^(BOOL finished) {
        [cover removeFromSuperview];
    }];
}

- (void)setCardPresented:(BOOL)presented {
    _cardPresented = presented;
    [self updateBackdropMotion];
    self.tabBar.accessibilityElementsHidden = presented;
}

- (void)sceneActivityChanged:(NSNotification *)notification {
    if (notification.object != self.view.window.windowScene) return;
    self.sceneInactive = [notification.name isEqualToString:UISceneWillDeactivateNotification];
    [self updateBackdropMotion];
}

- (void)updateBackdropMotion {
    self.backdrop.motionPaused = self.sceneInactive || self.cardPresented || !self.showingHomeBackdrop;
}

- (void)setHomePalette:(FractalPalette)homePalette {
    if (homePalette < FractalPaletteViolet || homePalette >= FractalPaletteCount) {
        return;
    }
    NSError *error = nil;
    if (!FractalWritePalette(homePalette, self.paletteFile, &error)) {
        NSLog(@"Unable to save the selected palette: %@", error.localizedDescription ?: @"storage unavailable");
    }
    _homePalette = homePalette;
    self.backdrop.palette = homePalette;
    [self applyPaletteAccent];
}

- (void)applyPaletteAccent {
    UIColor *accent = FractalPaletteAccentColor(self.homePalette);
    self.view.tintColor = accent;
    self.tabBar.tintColor = accent;
    self.view.window.tintColor = accent;
    [self applyTabBarAppearance];
}

- (void)traitCollectionDidChange:(UITraitCollection *)previousTraitCollection {
    [super traitCollectionDidChange:previousTraitCollection];
    if (!previousTraitCollection || [self.traitCollection hasDifferentColorAppearanceComparedToTraitCollection:previousTraitCollection]) {
        [self applyTabBarAppearance];
    }
}

- (void)updateBackdropForHome:(BOOL)showingHome {
    self.showingHomeBackdrop = showingHome;
    [self updateBackdropMotion];
    self.backdrop.alpha = showingHome ? 1 : 0;
}

- (UIViewController *)childViewControllerForStatusBarStyle {
    return self.launchHandoffComplete ? self.selectedViewController : nil;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)tabBarController:(UITabBarController *)tabBarController didSelectViewController:(UIViewController *)viewController {
    if (UIAccessibilityIsReduceMotionEnabled()) {
        [self updateBackdropForHome:viewController == self.viewControllers.firstObject];
    } else if (!tabBarController.transitionCoordinator) {
        [self updateBackdropForHome:viewController == self.viewControllers.firstObject];
    } else {
        __weak typeof(self) weakSelf = self;
        [tabBarController.transitionCoordinator animateAlongsideTransition:nil completion:^(id<UIViewControllerTransitionCoordinatorContext> context) {
            [weakSelf updateBackdropForHome:viewController == weakSelf.viewControllers.firstObject];
        }];
    }
    [self setNeedsStatusBarAppearanceUpdate];
}

- (id<UIViewControllerAnimatedTransitioning>)tabBarController:(UITabBarController *)tabBarController
          animationControllerForTransitionFromViewController:(UIViewController *)fromController
                                            toViewController:(UIViewController *)toController {
    if (UIAccessibilityIsReduceMotionEnabled()) {
        return nil;
    }
    FractalTabTransition *transition = [[FractalTabTransition alloc] init];
    transition.showingHome = toController == self.viewControllers.firstObject;
    transition.wasShowingHome = fromController == self.viewControllers.firstObject;
    __weak typeof(self) weakSelf = self;
    transition.updateBackdrop = ^(BOOL home) {
        [weakSelf updateBackdropForHome:home];
    };
    transition.restoreSystemAppearance = ^{};
    return transition;
}

@end
