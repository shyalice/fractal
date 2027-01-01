#import "FractalAppsViewController.h"
#import "FractalCardLayout.h"
#import "Bridge.h"

@interface FractalAppDetailControl : UIControl
@property (nonatomic) UIView *textContent;
@end

@implementation FractalAppDetailControl

- (BOOL)accessibilityActivate {
    [self sendActionsForControlEvents:UIControlEventTouchUpInside];
    return YES;
}

- (void)setHighlighted:(BOOL)highlighted {
    [super setHighlighted:highlighted];
    [UIView animateWithDuration:UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.14 delay:0
                        options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        self.textContent.alpha = highlighted ? 0.80 : 1;
    } completion:nil];
}

@end

@interface FractalAppRowView : UIView
@property (nonatomic) FractalAppDetailControl *detail;
@property (nonatomic) UIImageView *icon;
@property (nonatomic) UILabel *nameLabel;
@property (nonatomic) UILabel *bundleLabel;
@property (nonatomic) UIButton *inject;
@end
@implementation FractalAppRowView
@end

@interface FractalAppCell : UITableViewCell
@property (nonatomic) FractalAppRowView *appRow;
@end
@implementation FractalAppCell
@end

@interface FractalAppsViewController () <UITableViewDataSource, UITableViewDelegate>
@property (nonatomic) FractalPalette palette;
@property (nonatomic) FractalAppCatalog *catalog;
@property (nonatomic) NSDictionary<NSString *, NSNumber *> *rowByBundleIdentifier;
@property (nonatomic, copy) void (^onInject)(FractalApp *, NSArray<NSString *> *, void (^done)(BOOL success, NSString *message));
@property (nonatomic) UIControl *dimming;
@property (nonatomic) FractalCardPanel *panel;
@property (nonatomic) UIVisualEffectView *glass;
@property (nonatomic) FractalCardPage *listCard;
@property (nonatomic) FractalCardPage *detailCard;
@property (nonatomic) FractalCardPage *activeCard;
@property (nonatomic) UITableView *appsPage;
@property (nonatomic) UIScrollView *detailPage;
@property (nonatomic) FractalApp *selectedApp;
@property (nonatomic) NSMutableSet<NSNumber *> *acknowledgedApps;
@property (nonatomic) UIStackView *detailStack;
@property (nonatomic) UIImageView *detailIcon;
@property (nonatomic) UILabel *detailName;
@property (nonatomic) UILabel *detailBundle;
@property (nonatomic) UILabel *detailEmpty;
@property (nonatomic) NSMutableArray<UIStackView *> *tweakRows;
@property (nonatomic) UIStackView *loadingView;
@property (nonatomic) UILabel *loadingLabel;
@property (nonatomic) UIActivityIndicatorView *loadingIndicator;
@property (nonatomic) NSLayoutConstraint *pageHeightConstraint;
@property (nonatomic) NSMutableSet<NSNumber *> *injectingApps;
@property (nonatomic) FractalAppCatalog *pendingCatalog;
@property (nonatomic) BOOL pendingCatalogAnimated;
@property (nonatomic) BOOL opened;
@property (nonatomic) BOOL transitioning;
@property (nonatomic) BOOL closing;
@end

@implementation FractalAppsViewController

- (instancetype)initWithPalette:(FractalPalette)palette catalog:(FractalAppCatalog *)catalog
                       onInject:(void (^)(FractalApp *, NSArray<NSString *> *, void (^done)(BOOL success, NSString *message)))onInject {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _palette = palette;
        [self replaceCatalog:catalog];
        _onInject = [onInject copy];
        self.modalPresentationStyle = UIModalPresentationOverFullScreen;
        self.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    }
    return self;
}

- (UILabel *)label:(NSString *)text style:(UIFontTextStyle)style color:(UIColor *)color {
    UILabel *label = [[UILabel alloc] init];
    label.text = text;
    label.textColor = color;
    label.font = [UIFont preferredFontForTextStyle:style];
    label.adjustsFontForContentSizeCategory = YES;
    label.numberOfLines = 0;
    label.lineBreakMode = NSLineBreakByWordWrapping;
    label.lineBreakStrategy = NSLineBreakStrategyNone;
    return label;
}

- (UILabel *)sectionLabel:(NSString *)text {
    UIColor *color = [UIColor.whiteColor colorWithAlphaComponent:0.60];
    UILabel *label = [self label:text.uppercaseString style:UIFontTextStyleCaption1 color:color];
    label.font = [[UIFontMetrics metricsForTextStyle:UIFontTextStyleCaption1]
                  scaledFontForFont:[UIFont systemFontOfSize:12 weight:UIFontWeightBold]];
    label.attributedText = [[NSAttributedString alloc] initWithString:label.text attributes:@{NSKernAttributeName: @0.8}];
    label.accessibilityTraits |= UIAccessibilityTraitHeader;
    return label;
}

- (UIImageView *)iconForApp:(FractalApp *)app size:(CGFloat)size {
    UIImageView *icon = [[UIImageView alloc] init];
    icon.tintColor = UIColor.whiteColor;
    icon.contentMode = UIViewContentModeCenter;
    icon.layer.cornerRadius = size * 0.225;
    icon.layer.cornerCurve = kCACornerCurveContinuous;
    icon.clipsToBounds = YES;
    [self configureIcon:icon app:app size:size];
    [NSLayoutConstraint activateConstraints:@[
        [icon.widthAnchor constraintEqualToConstant:size],
        [icon.heightAnchor constraintEqualToConstant:size]
    ]];
    return icon;
}

- (void)configureIcon:(UIImageView *)icon app:(FractalApp *)app size:(CGFloat)size {
    if (app.icon) {
        icon.image = app.icon;
        icon.contentMode = UIViewContentModeScaleAspectFill;
        icon.backgroundColor = UIColor.clearColor;
        return;
    }
    icon.contentMode = UIViewContentModeCenter;
    UIImageSymbolConfiguration *configuration = [UIImageSymbolConfiguration configurationWithPointSize:size * 0.49
                                                                                                 weight:UIImageSymbolWeightMedium];
    icon.image = [UIImage systemImageNamed:app.symbol withConfiguration:configuration] ?: [UIImage systemImageNamed:@"app.fill"];
    NSUInteger hex = app.iconColor;
    icon.backgroundColor = [UIColor colorWithRed:((hex >> 16) & 255) / 255.0
                                           green:((hex >> 8) & 255) / 255.0 blue:(hex & 255) / 255.0 alpha:1];
}

- (void)replaceCatalog:(FractalAppCatalog *)catalog {
    NSMutableDictionary<NSString *, NSNumber *> *rows = [NSMutableDictionary dictionaryWithCapacity:catalog.apps.count];
    [catalog.apps enumerateObjectsUsingBlock:^(FractalApp *app, NSUInteger index, BOOL *stop) {
        NSString *identifier = app.bundleIdentifier;
        if (identifier.length && !rows[identifier]) {
            rows[identifier] = @(index);
        }
    }];
    self.catalog = catalog;
    self.rowByBundleIdentifier = rows;
}

- (void)setIcon:(UIImage *)icon forApp:(FractalApp *)app {
    if (self.closing || !icon || !app.bundleIdentifier.length) return;
    app.icon = icon;
    NSNumber *row = self.rowByBundleIdentifier[app.bundleIdentifier];
    if (row && self.catalog.apps[row.unsignedIntegerValue] == app) {
        NSIndexPath *path = [NSIndexPath indexPathForRow:row.integerValue inSection:0];
        FractalAppCell *cell = (FractalAppCell *)[self.appsPage cellForRowAtIndexPath:path];
        if (cell.appRow) [self configureIcon:cell.appRow.icon app:app size:38];
    }
    if (self.selectedApp == app && self.detailIcon) {
        [self configureIcon:self.detailIcon app:app size:44];
    }
}

- (UIStackView *)appLabels:(FractalApp *)app {
    UILabel *name = [self label:app.name style:UIFontTextStyleBody color:UIColor.whiteColor];
    UILabel *bundle = [self label:app.bundleIdentifier style:UIFontTextStyleCaption1
                            color:[UIColor.whiteColor colorWithAlphaComponent:0.62]];
    UIStackView *labels = [[UIStackView alloc] initWithArrangedSubviews:@[name, bundle]];
    labels.axis = UILayoutConstraintAxisVertical;
    labels.spacing = 3;
    [labels setContentCompressionResistancePriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];
    return labels;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    self.view.tintColor = FractalPaletteAccentColor(self.palette);
    self.view.accessibilityViewIsModal = YES;
    self.view.layer.mask = nil;
    self.injectingApps = [NSMutableSet set];

    self.dimming = [[UIControl alloc] initWithFrame:self.view.bounds];
    self.dimming.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.dimming.backgroundColor = UIColor.clearColor;
    [self.dimming addTarget:self action:@selector(closeApps) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.dimming];

    self.panel = [[FractalCardPanel alloc] initWithFrame:CGRectZero];
    [self.view addSubview:self.panel];
    self.glass = self.panel.glass;
    self.listCard = [[FractalCardPage alloc] initWithTitle:@"Apps" target:self backAction:NULL closeAction:@selector(closeApps)];
    [self.listCard installInView:self.view];
    self.listCard.alpha = 0;
    self.listCard.userInteractionEnabled = NO;
    self.activeCard = self.listCard;
    UIView *pageHost = self.listCard.body;

    self.acknowledgedApps = [NSMutableSet set];
    self.appsPage = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.appsPage.translatesAutoresizingMaskIntoConstraints = NO;
    self.appsPage.backgroundColor = UIColor.clearColor;
    self.appsPage.dataSource = self;
    self.appsPage.delegate = self;
    self.appsPage.rowHeight = UITableViewAutomaticDimension;
    self.appsPage.estimatedRowHeight = 68;
    self.appsPage.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.appsPage.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    self.appsPage.automaticallyAdjustsScrollIndicatorInsets = NO;
    self.appsPage.contentInset = UIEdgeInsetsMake(3, 0, 3, 0);
    self.appsPage.indicatorStyle = UIScrollViewIndicatorStyleWhite;
    self.appsPage.showsHorizontalScrollIndicator = NO;
    [self.appsPage registerClass:FractalAppCell.class forCellReuseIdentifier:@"app"];
    UIGlassContainerEffect *container = [[UIGlassContainerEffect alloc] init];
    container.spacing = 0;
    UIVisualEffectView *glassGroup = [[UIVisualEffectView alloc] initWithEffect:container];
    glassGroup.translatesAutoresizingMaskIntoConstraints = NO;
    [pageHost addSubview:glassGroup];
    [glassGroup.contentView addSubview:self.appsPage];
    [NSLayoutConstraint activateConstraints:@[
        [glassGroup.topAnchor constraintEqualToAnchor:pageHost.topAnchor],
        [glassGroup.bottomAnchor constraintEqualToAnchor:pageHost.bottomAnchor],
        [glassGroup.leadingAnchor constraintEqualToAnchor:pageHost.leadingAnchor],
        [glassGroup.trailingAnchor constraintEqualToAnchor:pageHost.trailingAnchor],
        [self.appsPage.topAnchor constraintEqualToAnchor:glassGroup.contentView.topAnchor],
        [self.appsPage.bottomAnchor constraintEqualToAnchor:glassGroup.contentView.bottomAnchor],
        [self.appsPage.leadingAnchor constraintEqualToAnchor:glassGroup.contentView.leadingAnchor],
        [self.appsPage.trailingAnchor constraintEqualToAnchor:glassGroup.contentView.trailingAnchor]
    ]];
    self.pageHeightConstraint = [pageHost.heightAnchor constraintEqualToConstant:MAX(150, 6 + 68 * self.catalog.apps.count)];
    self.pageHeightConstraint.priority = UILayoutPriorityDefaultHigh - 1;
    self.pageHeightConstraint.active = YES;

    self.loadingLabel = [self label:@"Loading apps…" style:UIFontTextStyleSubheadline
                              color:[UIColor.whiteColor colorWithAlphaComponent:0.68]];
    self.loadingLabel.textAlignment = NSTextAlignmentCenter;
    self.loadingIndicator = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleMedium];
    self.loadingIndicator.color = [UIColor.whiteColor colorWithAlphaComponent:0.78];
    UIStackView *loading = [[UIStackView alloc] initWithArrangedSubviews:@[self.loadingIndicator, self.loadingLabel]];
    self.loadingView = loading;
    loading.axis = UILayoutConstraintAxisVertical;
    loading.alignment = UIStackViewAlignmentCenter;
    loading.spacing = 10;
    loading.translatesAutoresizingMaskIntoConstraints = NO;
    [pageHost addSubview:loading];
    [NSLayoutConstraint activateConstraints:@[
        [loading.centerXAnchor constraintEqualToAnchor:pageHost.centerXAnchor],
        [loading.centerYAnchor constraintEqualToAnchor:pageHost.centerYAnchor]
    ]];
    BOOL waiting = self.catalog.apps.count == 0 && g_rl_ready;
    self.loadingLabel.text = self.catalog.apps.count ? @"" : waiting ? @"Loading apps…" : @"Tap Start on the Log tab first";
    if (waiting) [self.loadingIndicator startAnimating]; else [self.loadingIndicator stopAnimating];
    self.loadingIndicator.hidden = !waiting;
    loading.hidden = self.catalog.apps.count != 0;
    self.appsPage.hidden = !self.catalog.apps.count;
}

- (void)applyPendingCatalog {
    FractalAppCatalog *catalog = self.pendingCatalog;
    BOOL animated = self.pendingCatalogAnimated;
    self.pendingCatalog = nil;
    if (catalog) [self setCatalog:catalog animated:animated];
}

- (void)setCatalog:(FractalAppCatalog *)catalog animated:(BOOL)animated {
    if (!catalog) return;
    if (!NSThread.isMainThread) {
        dispatch_async(dispatch_get_main_queue(), ^{ [self setCatalog:catalog animated:animated]; });
        return;
    }
    if (self.closing) return;
    if (!self.isViewLoaded) {
        [self replaceCatalog:catalog];
        return;
    }
    if (self.transitioning) {
        self.pendingCatalog = catalog;
        self.pendingCatalogAnimated = animated;
        return;
    }

    BOOL hasApps = catalog.apps.count > 0;
    BOOL revealList = animated && self.opened && self.activeCard == self.listCard &&
        !self.loadingView.hidden && hasApps && !UIAccessibilityIsReduceMotionEnabled();
    void (^update)(void) = ^{
        [self replaceCatalog:catalog];
        self.pageHeightConstraint.constant = hasApps ? 6 + 68 * catalog.apps.count : 150;
        self.appsPage.alpha = revealList ? 0 : 1;
        self.appsPage.hidden = !hasApps;
        [self.appsPage reloadData];
    };
    void (^finish)(void) = ^{
        [self.loadingIndicator stopAnimating];
        self.loadingIndicator.hidden = YES;
        self.loadingLabel.text = hasApps ? @"" : @"No apps found";
        self.loadingView.hidden = hasApps;
        self.loadingView.alpha = 1;
        self.appsPage.userInteractionEnabled = YES;
    };

    if (!revealList) {
        [UIView performWithoutAnimation:^{
            update();
            finish();
            [self.view layoutIfNeeded];
        }];
        return;
    }

    self.transitioning = YES;
    self.appsPage.userInteractionEnabled = NO;
    FractalCardResizePage(self.view, self.panel, self.listCard, update, ^{
        self.loadingView.alpha = 0;
        self.appsPage.alpha = 1;
    }, ^{
        finish();
        self.transitioning = NO;
        [self applyPendingCatalog];
    });
}

- (FractalAppRowView *)appRow:(FractalApp *)app index:(NSUInteger)index {
    FractalAppRowView *row = [[FractalAppRowView alloc] init];
    FractalAppDetailControl *detail = [[FractalAppDetailControl alloc] init];
    detail.translatesAutoresizingMaskIntoConstraints = NO;
    detail.tag = (NSInteger)index;
    detail.isAccessibilityElement = YES;
    detail.accessibilityLabel = [NSString stringWithFormat:@"%@, %@", app.name, app.bundleIdentifier];
    detail.accessibilityTraits = UIAccessibilityTraitButton;
    detail.accessibilityHint = @"Opens tweak settings";
    [detail addTarget:self action:@selector(openApp:) forControlEvents:UIControlEventTouchUpInside];
    [row addSubview:detail];
    row.detail = detail;

    UIImageView *icon = [self iconForApp:app size:38];
    icon.translatesAutoresizingMaskIntoConstraints = NO;
    icon.userInteractionEnabled = NO;
    [detail addSubview:icon];
    row.icon = icon;

    UIStackView *labels = [self appLabels:app];
    labels.translatesAutoresizingMaskIntoConstraints = NO;
    labels.userInteractionEnabled = NO;
    detail.textContent = labels;
    [detail addSubview:labels];
    row.nameLabel = (UILabel *)labels.arrangedSubviews[0];
    row.bundleLabel = (UILabel *)labels.arrangedSubviews[1];

    UIImageSymbolConfiguration *chevronSize = [UIImageSymbolConfiguration configurationWithPointSize:12 weight:UIImageSymbolWeightSemibold];
    UIImageView *chevron = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chevron.forward" withConfiguration:chevronSize]];
    chevron.tintColor = [UIColor.whiteColor colorWithAlphaComponent:0.58];
    chevron.contentMode = UIViewContentModeScaleAspectFit;
    chevron.userInteractionEnabled = NO;
    chevron.translatesAutoresizingMaskIntoConstraints = NO;
    [detail addSubview:chevron];

    UIButtonConfiguration *config = [UIButtonConfiguration glassButtonConfiguration];
    config.title = @"Inject";
    config.buttonSize = UIButtonConfigurationSizeSmall;
    config.contentInsets = NSDirectionalEdgeInsetsMake(8, 10, 8, 10);
    config.cornerStyle = UIButtonConfigurationCornerStyleCapsule;
    UIButton *inject = [UIButton buttonWithConfiguration:config primaryAction:nil];
    inject.translatesAutoresizingMaskIntoConstraints = NO;
    inject.tag = (NSInteger)index;
    inject.accessibilityLabel = [NSString stringWithFormat:@"Inject enabled tweaks into %@", app.name];
    inject.enabled = [self.catalog enabledTweaksForApp:app].count > 0;
    __weak typeof(self) weakSelf = self;
    inject.configurationUpdateHandler = ^(UIButton *button) {
        NSString *title = [weakSelf.acknowledgedApps containsObject:@(button.tag)] ? @"Done" : @"Inject";
        if (![button.configuration.title isEqualToString:title]) {
            UIButtonConfiguration *configuration = button.configuration;
            configuration.title = title;
            button.configuration = configuration;
        }
    };
    [inject setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [inject setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [inject addTarget:self action:@selector(injectApp:) forControlEvents:UIControlEventTouchUpInside];
    [row addSubview:inject];
    row.inject = inject;

    NSLayoutConstraint *injectWidth = [inject.widthAnchor constraintEqualToConstant:MAX(70, ceil(inject.intrinsicContentSize.width))];
    CGFloat injectHeight = MAX(38, ceil(inject.intrinsicContentSize.height));
    [NSLayoutConstraint activateConstraints:@[
        [row.heightAnchor constraintGreaterThanOrEqualToConstant:62],
        [detail.leadingAnchor constraintEqualToAnchor:row.leadingAnchor],
        [detail.trailingAnchor constraintEqualToAnchor:row.trailingAnchor],
        [detail.topAnchor constraintEqualToAnchor:row.topAnchor],
        [detail.bottomAnchor constraintEqualToAnchor:row.bottomAnchor],
        [icon.leadingAnchor constraintEqualToAnchor:detail.leadingAnchor],
        [icon.centerYAnchor constraintEqualToAnchor:detail.centerYAnchor],
        [labels.leadingAnchor constraintEqualToAnchor:icon.trailingAnchor constant:9],
        [labels.trailingAnchor constraintEqualToAnchor:inject.leadingAnchor constant:-7],
        [labels.topAnchor constraintGreaterThanOrEqualToAnchor:detail.topAnchor constant:9],
        [labels.bottomAnchor constraintLessThanOrEqualToAnchor:detail.bottomAnchor constant:-9],
        [labels.centerYAnchor constraintEqualToAnchor:detail.centerYAnchor],
        [chevron.trailingAnchor constraintEqualToAnchor:detail.trailingAnchor constant:-1],
        [chevron.centerYAnchor constraintEqualToAnchor:detail.centerYAnchor],
        [chevron.widthAnchor constraintEqualToConstant:9],
        [chevron.heightAnchor constraintEqualToConstant:14],
        [inject.trailingAnchor constraintEqualToAnchor:chevron.leadingAnchor constant:-7],
        [inject.centerYAnchor constraintEqualToAnchor:row.centerYAnchor],
        [inject.heightAnchor constraintEqualToConstant:injectHeight],
        injectWidth,
        [inject.topAnchor constraintGreaterThanOrEqualToAnchor:row.topAnchor constant:4],
        [inject.bottomAnchor constraintLessThanOrEqualToAnchor:row.bottomAnchor constant:-4]
    ]];
    row.accessibilityElements = @[detail, inject];
    return row;
}

- (void)configureRow:(FractalAppRowView *)row atIndex:(NSUInteger)index {
    FractalApp *app = self.catalog.apps[index];
    row.detail.tag = (NSInteger)index;
    row.detail.accessibilityLabel = [NSString stringWithFormat:@"%@, %@", app.name, app.bundleIdentifier];
    row.nameLabel.text = app.name;
    row.bundleLabel.text = app.bundleIdentifier;
    row.detail.textContent.alpha = 1;
    [self configureIcon:row.icon app:app size:38];
    row.inject.tag = (NSInteger)index;
    row.inject.accessibilityLabel = [NSString stringWithFormat:@"Inject enabled tweaks into %@", app.name];
    [self updateInjectButton:row.inject atIndex:index];

}

- (void)updateInjectButton:(UIButton *)button atIndex:(NSUInteger)index {
    FractalApp *app = self.catalog.apps[index];
    BOOL acknowledged = [self.acknowledgedApps containsObject:@(index)];
    button.enabled = !acknowledged && ![self.injectingApps containsObject:@(index)] && [self.catalog enabledTweaksForApp:app].count > 0;
    [button setNeedsUpdateConfiguration];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.catalog.apps.count;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView { return 1; }

- (NSUInteger)flatIndexForIndexPath:(NSIndexPath *)indexPath {
    return (NSUInteger)indexPath.row;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    FractalAppCell *cell = [tableView dequeueReusableCellWithIdentifier:@"app" forIndexPath:indexPath];
    if (!cell.appRow) {
        cell.backgroundConfiguration = [UIBackgroundConfiguration clearConfiguration];
        cell.backgroundColor = UIColor.clearColor;
        cell.contentView.backgroundColor = UIColor.clearColor;
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        NSUInteger index = [self flatIndexForIndexPath:indexPath];
        cell.appRow = [self appRow:self.catalog.apps[index] index:index];
        cell.appRow.translatesAutoresizingMaskIntoConstraints = NO;
        [cell.contentView addSubview:cell.appRow];
        [NSLayoutConstraint activateConstraints:@[
            [cell.appRow.leadingAnchor constraintEqualToAnchor:cell.contentView.leadingAnchor],
            [cell.appRow.trailingAnchor constraintEqualToAnchor:cell.contentView.trailingAnchor constant:-13],
            [cell.appRow.topAnchor constraintEqualToAnchor:cell.contentView.topAnchor],
            [cell.appRow.bottomAnchor constraintEqualToAnchor:cell.contentView.bottomAnchor]
        ]];
    }
    [self configureRow:cell.appRow atIndex:[self flatIndexForIndexPath:indexPath]];
    return cell;
}

- (void)refreshAppAtIndex:(NSUInteger)index {
    FractalAppCell *cell = [self.appsPage cellForRowAtIndexPath:[NSIndexPath indexPathForRow:(NSInteger)index inSection:0]];
    if (cell.appRow) [self updateInjectButton:cell.appRow.inject atIndex:index];
}

- (void)configureDetailsForApp:(FractalApp *)app {
    if (!self.detailStack) {
        self.detailIcon = [self iconForApp:app size:44];
        UIStackView *labels = [self appLabels:app];
        self.detailName = (UILabel *)labels.arrangedSubviews[0];
        self.detailBundle = (UILabel *)labels.arrangedSubviews[1];
        UIStackView *identity = [[UIStackView alloc] initWithArrangedSubviews:@[self.detailIcon, labels]];
        identity.alignment = UIStackViewAlignmentCenter;
        identity.spacing = 10;
        self.detailStack = [[UIStackView alloc] initWithArrangedSubviews:@[identity, [self sectionLabel:@"Tweaks"]]];
        self.detailStack.axis = UILayoutConstraintAxisVertical;
        self.detailStack.spacing = 2;
        [self.detailStack setCustomSpacing:16 afterView:identity];
        [self.detailStack setCustomSpacing:6 afterView:self.detailStack.arrangedSubviews[1]];
        self.detailEmpty = [self label:@"No tweaks available" style:UIFontTextStyleSubheadline
                                 color:[UIColor.whiteColor colorWithAlphaComponent:0.64]];
        self.tweakRows = [NSMutableArray array];
        self.detailCard = [[FractalCardPage alloc] initWithTitle:@"Tweaks" target:self backAction:@selector(showAppList) closeAction:@selector(closeApps)];
        [self.detailCard installInView:self.view];
        [self.detailCard.heightAnchor constraintLessThanOrEqualToAnchor:self.view.safeAreaLayoutGuide.heightAnchor
                                                           multiplier:0.83].active = YES;
        self.detailCard.hidden = YES;
        self.detailCard.userInteractionEnabled = NO;
        self.detailPage = FractalCardScrollPage(self.detailStack, self.detailCard.body);
        self.detailPage.verticalScrollIndicatorInsets = UIEdgeInsetsMake(0, 0, 0, -2);
        FractalCardPageFit(self.detailCard.body, self.detailStack).active = YES;
    }
    [self configureIcon:self.detailIcon app:app size:44];
    self.detailName.text = app.name;
    self.detailBundle.text = app.bundleIdentifier;
    if (app.tweaks.count > 0 && self.detailEmpty.superview) {
        [self.detailEmpty removeFromSuperview];
    }
    for (NSUInteger index = app.tweaks.count; index < self.tweakRows.count; index++) {
        [self.detailStack removeArrangedSubview:self.tweakRows[index]];
        [self.tweakRows[index] removeFromSuperview];
    }
    if (app.tweaks.count == 0 && !self.detailEmpty.superview) {
        [self.detailStack addArrangedSubview:self.detailEmpty];
    } else if (app.tweaks.count > 0 && self.detailEmpty.superview) {
        [self.detailStack removeArrangedSubview:self.detailEmpty];
        [self.detailEmpty removeFromSuperview];
    }
    [app.tweaks enumerateObjectsUsingBlock:^(NSString *name, NSUInteger index, BOOL *stop) {
        if (index >= self.tweakRows.count) {
            [self.tweakRows addObject:[self tweakRow:name index:index app:app]];
        }
        UIStackView *row = self.tweakRows[index];
        UILabel *label = (UILabel *)row.arrangedSubviews[1];
        UISwitch *toggle = (UISwitch *)row.arrangedSubviews[2];
        label.text = name;
        toggle.accessibilityLabel = name;
        [toggle setOn:[self.catalog isTweakEnabled:name forApp:app] animated:NO];
        if (!row.superview) [self.detailStack addArrangedSubview:row];
    }];
    [self.detailPage setContentOffset:CGPointZero animated:NO];
}

- (UIStackView *)tweakRow:(NSString *)name index:(NSUInteger)index app:(FractalApp *)app {
    UIImageView *icon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"puzzlepiece.extension"]];
    icon.tintColor = [UIColor.whiteColor colorWithAlphaComponent:0.65];
    icon.contentMode = UIViewContentModeScaleAspectFit;
    [NSLayoutConstraint activateConstraints:@[
        [icon.widthAnchor constraintEqualToConstant:18],
        [icon.heightAnchor constraintEqualToConstant:18]
    ]];
    UILabel *label = [self label:name style:UIFontTextStyleBody color:UIColor.whiteColor];
    UISwitch *toggle = [[UISwitch alloc] init];
    toggle.onTintColor = FractalPaletteAccentColor(self.palette);
    toggle.on = [self.catalog isTweakEnabled:name forApp:app];
    toggle.tag = (NSInteger)index;
    toggle.accessibilityLabel = name;
    [toggle addTarget:self action:@selector(toggleTweak:) forControlEvents:UIControlEventValueChanged];
    [toggle setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [toggle setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [toggle setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisVertical];
    UIStackView *row = [[UIStackView alloc] initWithArrangedSubviews:@[icon, label, toggle]];
    row.alignment = UIStackViewAlignmentCenter;
    row.spacing = 10;
    row.layoutMargins = UIEdgeInsetsMake(4, 0, 4, 3);
    row.layoutMarginsRelativeArrangement = YES;
    [row.heightAnchor constraintGreaterThanOrEqualToConstant:40].active = YES;
    return row;
}

- (void)openApp:(UIControl *)sender {
    if (!self.opened || self.closing || self.transitioning || self.selectedApp) {
        return;
    }
    if (sender.tag < 0 || (NSUInteger)sender.tag >= self.catalog.apps.count) {
        return;
    }
    FractalApp *app = self.catalog.apps[(NSUInteger)sender.tag];
    [self transitionToApp:app];
}

- (void)showAppList {
    if (self.selectedApp && !self.transitioning && !self.closing) {
        [self transitionToApp:nil];
    }
}

- (void)transitionToApp:(FractalApp *)app {
    self.transitioning = YES;
    self.selectedApp = app;
    if (app) [self configureDetailsForApp:app];
    FractalCardPage *destination = app ? self.detailCard : self.listCard;
    FractalCardChangePage(self.view, self.panel, self.activeCard, destination, ^{
        self.activeCard = destination;
        self.transitioning = NO;
        if (app && self.detailPage.contentSize.height > CGRectGetHeight(self.detailPage.bounds)) {
            [self.detailPage flashScrollIndicators];
        }
        UIAccessibilityPostNotification(UIAccessibilityScreenChangedNotification, destination.heading);
        [self applyPendingCatalog];
    });
}

- (void)toggleTweak:(UISwitch *)sender {
    FractalApp *app = self.selectedApp;
    if (!app || (NSUInteger)sender.tag >= app.tweaks.count) {
        return;
    }
    NSString *tweak = app.tweaks[(NSUInteger)sender.tag];
    if (![self.catalog setTweak:tweak enabled:sender.isOn forApp:app]) {
        [sender setOn:[self.catalog isTweakEnabled:tweak forApp:app] animated:YES];
        UIAccessibilityPostNotification(UIAccessibilityAnnouncementNotification, @"Unable to save tweak selection");
        return;
    }
    NSUInteger index = [self.catalog.apps indexOfObjectIdenticalTo:app];
    if (index != NSNotFound) {
        [self refreshAppAtIndex:index];
    }
}

- (void)injectApp:(UIButton *)sender {
    if (self.closing || self.transitioning || self.selectedApp || sender.tag < 0 || (NSUInteger)sender.tag >= self.catalog.apps.count ||
        [self.acknowledgedApps containsObject:@(sender.tag)] ||
        [self.injectingApps containsObject:@(sender.tag)]) {
        return;
    }
    FractalApp *app = self.catalog.apps[(NSUInteger)sender.tag];
    NSArray<NSString *> *enabled = [self.catalog enabledTweaksForApp:app];
    if (enabled.count == 0) {
        return;
    }
    NSNumber *identifier = @(sender.tag);
    [self.injectingApps addObject:identifier];
    [self updateInjectButton:sender atIndex:identifier.unsignedIntegerValue];
    [[UISelectionFeedbackGenerator feedbackGeneratorForView:sender] selectionChanged];
    __weak typeof(self) weakSelf = self;
    void (^done)(BOOL, NSString *) = ^(BOOL success, NSString *message) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf.injectingApps removeObject:identifier];
            if (success) {
                [weakSelf.acknowledgedApps addObject:identifier];
                UIAccessibilityPostNotification(UIAccessibilityAnnouncementNotification,
                    [NSString stringWithFormat:@"Injection complete for %@", app.name]);
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.85 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [weakSelf.acknowledgedApps removeObject:identifier];
                    [weakSelf refreshAppAtIndex:identifier.unsignedIntegerValue];
                });
            } else {
                UIAccessibilityPostNotification(UIAccessibilityAnnouncementNotification, message ?: @"Injection failed");
                UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Injection failed"
                                                                                 message:message ?: @"The target could not be injected."
                                                                          preferredStyle:UIAlertControllerStyleAlert];
                [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleCancel handler:nil]];
                if (!weakSelf.closing) [weakSelf presentViewController:alert animated:YES completion:nil];
            }
            [weakSelf refreshAppAtIndex:identifier.unsignedIntegerValue];
        });
    };
    if (self.onInject) self.onInject(app, enabled, done); else done(NO, @"Injection is unavailable");
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    if (!self.transitioning) self.panel.frame = self.activeCard.frame;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if (self.opened || self.closing) {
        return;
    }
    self.opened = YES;
    self.transitioning = YES;
    BOOL reduced = UIAccessibilityIsReduceMotionEnabled();
    self.panel.transform = reduced ? CGAffineTransformIdentity : CGAffineTransformMakeScale(0.76, 0.76);
    self.activeCard.transform = self.panel.transform;
    [UIView animateWithDuration:reduced ? 0 : 0.48 delay:0 usingSpringWithDamping:0.90 initialSpringVelocity:0.65
                        options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        self.glass.effect = FractalPaletteGlassEffect(self.palette);
        self.panel.transform = CGAffineTransformIdentity;
        self.activeCard.transform = CGAffineTransformIdentity;
        self.dimming.backgroundColor = [UIColor.blackColor colorWithAlphaComponent:0.19];
        self.activeCard.alpha = 1;
    } completion:^(BOOL finished) {
        if (!self.closing) {
            self.activeCard.alpha = 1;
            self.activeCard.userInteractionEnabled = YES;
            self.transitioning = NO;
            [self.view layoutIfNeeded];
            self.panel.frame = self.activeCard.frame;
            UIAccessibilityPostNotification(UIAccessibilityScreenChangedNotification, self.activeCard.heading);
            [self applyPendingCatalog];
        }
    }];
}

- (BOOL)accessibilityPerformEscape {
    if (self.selectedApp) {
        [self showAppList];
    } else {
        [self closeApps];
    }
    return YES;
}

- (void)closeApps {
    if (self.closing || self.transitioning) {
        return;
    }
    self.closing = YES;
    self.activeCard.userInteractionEnabled = NO;
    [UIView animateWithDuration:UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.30 delay:0
                        options:UIViewAnimationOptionCurveEaseInOut | UIViewAnimationOptionBeginFromCurrentState
                     animations:^{
        self.activeCard.alpha = 0;
        self.glass.effect = nil;
        self.panel.transform = UIAccessibilityIsReduceMotionEnabled() ? CGAffineTransformIdentity : CGAffineTransformMakeScale(0.82, 0.82);
        self.activeCard.transform = self.panel.transform;
        self.dimming.backgroundColor = UIColor.clearColor;
    } completion:^(BOOL finished) {
        [self dismissViewControllerAnimated:NO completion:self.onClose];
    }];
}

@end
