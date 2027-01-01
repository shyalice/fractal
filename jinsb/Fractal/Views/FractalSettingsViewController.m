#import "FractalSettingsViewController.h"
#import "FractalCardLayout.h"
#import "Resident.h"
#import "ViewController.h"
#import "KeepRunning.h"

@interface FractalSettingsTextButton : UIButton
@property (nonatomic) UILabel *actionLabel;
- (instancetype)initWithTitle:(NSString *)title image:(UIImage *)image color:(UIColor *)color
                      leading:(BOOL)leading imageFirst:(BOOL)imageFirst;
@end

@implementation FractalSettingsTextButton

- (instancetype)initWithTitle:(NSString *)title image:(UIImage *)image color:(UIColor *)color
                      leading:(BOOL)leading imageFirst:(BOOL)imageFirst {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        self.isAccessibilityElement = YES;
        self.accessibilityLabel = title;
        self.accessibilityTraits = UIAccessibilityTraitButton;
        self.actionLabel = [[UILabel alloc] init];
        self.actionLabel.text = title;
        self.actionLabel.textColor = color;
        self.actionLabel.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
        self.actionLabel.adjustsFontForContentSizeCategory = YES;
        self.actionLabel.numberOfLines = 0;
        [self.actionLabel setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisVertical];
        self.actionLabel.isAccessibilityElement = NO;

        UIImageView *icon = [[UIImageView alloc] initWithImage:image];
        icon.contentMode = UIViewContentModeScaleAspectFit;
        icon.tintColor = color;
        UIStackView *contents = [[UIStackView alloc] initWithArrangedSubviews:
                                  imageFirst ? @[icon, self.actionLabel] : @[self.actionLabel, icon]];
        contents.alignment = UIStackViewAlignmentCenter;
        contents.spacing = leading ? 10 : 8;
        contents.userInteractionEnabled = NO;
        contents.translatesAutoresizingMaskIntoConstraints = NO;
        [self addSubview:contents];
        [NSLayoutConstraint activateConstraints:@[
            [icon.widthAnchor constraintEqualToConstant:18],
            [icon.heightAnchor constraintEqualToConstant:18],
            [contents.topAnchor constraintEqualToAnchor:self.topAnchor constant:7],
            [contents.bottomAnchor constraintEqualToAnchor:self.bottomAnchor constant:-7],
            leading ? [contents.leadingAnchor constraintEqualToAnchor:self.leadingAnchor] :
                      [contents.centerXAnchor constraintEqualToAnchor:self.centerXAnchor],
            [contents.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.leadingAnchor],
            [contents.trailingAnchor constraintLessThanOrEqualToAnchor:self.trailingAnchor constant:leading ? -24 : -4]
        ]];
    }
    return self;
}

- (void)setHighlighted:(BOOL)highlighted {
    if (highlighted == self.isHighlighted) {
        return;
    }
    [super setHighlighted:highlighted];
    NSTimeInterval duration = UIAccessibilityIsReduceMotionEnabled() ? 0 : (highlighted ? 0.10 : 0.17);
    [UIView animateWithDuration:duration delay:0
                        options:UIViewAnimationOptionCurveEaseInOut | UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        self.actionLabel.alpha = highlighted ? 0.82 : 1;
    } completion:nil];
}

@end

@interface FractalSettingsViewController ()
@property (nonatomic) FractalPalette palette;
@property (nonatomic, copy) void (^onChange)(FractalPalette palette);
@property (nonatomic) UIControl *dimming;
@property (nonatomic) FractalCardPanel *panel;
@property (nonatomic) FractalCardPage *settingsCard;
@property (nonatomic) FractalCardPage *aboutCard;
@property (nonatomic) FractalCardPage *activeCard;
@property (nonatomic) NSLayoutConstraint *panelHeight;
@property (nonatomic) UIScrollView *settingsPage;
@property (nonatomic) UIScrollView *aboutPage;
@property (nonatomic) BOOL transitioning;
@property (nonatomic) NSMutableArray<UIButton *> *paletteButtons;
@property (nonatomic) NSMutableArray<UIImageView *> *paletteCheckmarks;
@property (nonatomic) NSMutableArray<UISwitch *> *switches;
@property (nonatomic, weak) UISwitch *restartToggle;
@property (nonatomic) BOOL opened;
@property (nonatomic) BOOL closing;
@end

@implementation FractalSettingsViewController

- (instancetype)initWithPalette:(FractalPalette)palette onChange:(void (^)(FractalPalette))onChange {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _palette = palette >= FractalPaletteViolet && palette < FractalPaletteCount ? palette : FractalPaletteViolet;
        _onChange = [onChange copy];
        self.modalPresentationStyle = UIModalPresentationOverFullScreen;
        self.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    self.view.tintColor = FractalPaletteAccentColor(self.palette);
    self.view.accessibilityViewIsModal = YES;

    self.dimming = [[UIControl alloc] initWithFrame:self.view.bounds];
    self.dimming.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.dimming.backgroundColor = UIColor.clearColor;
    [self.dimming addTarget:self action:@selector(closeSettings) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.dimming];

    self.panel = [[FractalCardPanel alloc] initWithFrame:CGRectZero];
    self.panel.layer.cornerRadius = 30;
    self.panel.layer.cornerCurve = kCACornerCurveContinuous;
    self.panel.clipsToBounds = YES;
    [self.panel installInView:self.view];
    self.settingsCard = [[FractalCardPage alloc] initWithTitle:@"Settings" target:self backAction:NULL closeAction:@selector(closeSettings)];
    self.aboutCard = [[FractalCardPage alloc] initWithTitle:@"About" target:self backAction:@selector(showSettingsPage) closeAction:@selector(closeSettings)];
    [self installPage:self.settingsCard];
    [self installPage:self.aboutCard];
    self.settingsCard.alpha = 0;
    self.settingsCard.userInteractionEnabled = NO;
    self.aboutCard.hidden = YES;
    self.aboutCard.userInteractionEnabled = NO;
    self.activeCard = self.settingsCard;
    self.panelHeight = [self.panel.heightAnchor constraintEqualToAnchor:self.settingsCard.heightAnchor];
    self.panelHeight.active = YES;

    self.paletteButtons = [NSMutableArray array];
    self.paletteCheckmarks = [NSMutableArray array];
    self.switches = [NSMutableArray array];
    UIView *violet = [self paletteRow:@"Violet" color:[UIColor colorWithRed:0.72 green:0.55 blue:0.96 alpha:1]
                              palette:FractalPaletteViolet];
    UIView *indigo = [self paletteRow:@"Indigo" color:[UIColor colorWithRed:0.44 green:0.56 blue:0.97 alpha:1]
                              palette:FractalPaletteIndigo];
    UIView *plum = [self paletteRow:@"Plum" color:[UIColor colorWithRed:0.82 green:0.47 blue:0.73 alpha:1]
                            palette:FractalPalettePlum];
    UIView *paletteDivider = [self divider];
    UIView *actionsDivider = [self divider];
    UIView *paletteHeader = [self sectionLabel:@"Color palette"];
    UIView *keepHeader = [self sectionLabel:@"Keep running"];
    UIView *keepRunning = [self keepRow:kKeepRunning title:@"Keep the tweaks running"];
    UIView *keepRestart = [self keepRow:kKeepAfterRestart title:@"Also after a restart"];
    UIView *keepApps = [self keepRow:kKeepApps title:@"Apps with tweaks cannot be swiped away"];
    UIView *stay = [self residentRow];
    UIButton *kill = [self killButton];
    UIStackView *settings = [[UIStackView alloc] initWithArrangedSubviews:@[
        paletteHeader, violet, indigo, plum, paletteDivider,
        keepHeader, keepRunning, keepRestart, keepApps, stay, actionsDivider,
        kill, [self aboutButton]
    ]];
    settings.spacing = 4;
    [settings setCustomSpacing:8 afterView:plum];
    [settings setCustomSpacing:12 afterView:paletteDivider];
    [settings setCustomSpacing:8 afterView:stay];
    [settings setCustomSpacing:8 afterView:actionsDivider];
    [self updatePaletteSelection];
    UIStackView *about = [self aboutContents];
    self.settingsPage = FractalCardScrollPage(settings, self.settingsCard.body);
    self.aboutPage = FractalCardScrollPage(about, self.aboutCard.body);
    FractalCardPageFit(self.settingsCard.body, settings).active = YES;
    FractalCardPageFit(self.aboutCard.body, about).active = YES;
}

- (void)installPage:(FractalCardPage *)page {
    // Both pages share one rounded viewport, including while its height animates.
    page.layer.cornerRadius = 0;
    [self.panel addSubview:page];
    [NSLayoutConstraint activateConstraints:@[
        [page.topAnchor constraintEqualToAnchor:self.panel.topAnchor],
        [page.leadingAnchor constraintEqualToAnchor:self.panel.leadingAnchor],
        [page.trailingAnchor constraintEqualToAnchor:self.panel.trailingAnchor],
        [page.heightAnchor constraintLessThanOrEqualToAnchor:self.view.safeAreaLayoutGuide.heightAnchor constant:-24]
    ]];
}

- (UIButton *)killButton {
    UIButton *button = [self rowButton:@"Kill all tweaks" symbol:@"power" color:UIColor.systemRedColor];
    button.accessibilityHint = @"Stops resident and local tweak runtimes, including tweaks left running after Fractal was closed.";
    __weak UIButton *weakButton = button;
    __weak typeof(self) weakSelf = self;
    [button addAction:[UIAction actionWithHandler:^(__kindof UIAction *action) {
        weakButton.enabled = NO;
        kill_in_background(^(NSString *why) {
            weakButton.enabled = YES;
            if (why.length) {
                UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Could not kill tweaks" message:why preferredStyle:UIAlertControllerStyleAlert];
                [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleCancel handler:nil]];
                [weakSelf presentViewController:alert animated:YES completion:nil];
            }
        });
    }] forControlEvents:UIControlEventPrimaryActionTriggered];
    return button;
}

- (UIView *)residentRow {
    UISwitch *toggle = [UISwitch new];
    toggle.on = rl_resident_wanted();
    [toggle addAction:[UIAction actionWithHandler:^(__kindof UIAction *action) {
        BOOL on = ((UISwitch *)action.sender).on;
        [NSUserDefaults.standardUserDefaults setObject:@(on) forKey:kResident];
        CFPreferencesAppSynchronize(kCFPreferencesCurrentApplication);
    }] forControlEvents:UIControlEventValueChanged];
    return [self switchRowWithTitle:@"Stay without Fractal"
                           subtitle:@"Scripts can keep running after Fractal closes." toggle:toggle];
}

- (UIView *)keepRow:(NSString *)option title:(NSString *)title {
    UISwitch *toggle = [UISwitch new];
    toggle.on = keep_is_on(option);
    if ([option isEqualToString:kKeepAfterRestart]) {
        self.restartToggle = toggle;
        toggle.enabled = keep_is_on(kKeepRunning);
    }
    __weak typeof(self) weakSelf = self;
    [toggle addAction:[UIAction actionWithHandler:^(__kindof UIAction *action) {
        UISwitch *sender = (UISwitch *)action.sender;
        keep_set(option, sender.isOn);
        if ([option isEqualToString:kKeepRunning]) {
            weakSelf.restartToggle.enabled = sender.isOn;
        }
    }] forControlEvents:UIControlEventValueChanged];
    return [self switchRowWithTitle:title subtitle:nil toggle:toggle];
}

- (UIStackView *)switchRowWithTitle:(NSString *)title subtitle:(NSString *)subtitle toggle:(UISwitch *)toggle {
    UILabel *label = [self label:title style:UIFontTextStyleBody color:UIColor.whiteColor];
    UIView *text = label;
    if (subtitle.length) {
        UILabel *detail = [self label:subtitle style:UIFontTextStyleFootnote color:UIColor.secondaryLabelColor];
        UIStackView *labels = [[UIStackView alloc] initWithArrangedSubviews:@[label, detail]];
        labels.axis = UILayoutConstraintAxisVertical;
        labels.spacing = 3;
        text = labels;
        toggle.accessibilityHint = subtitle;
    }

    toggle.accessibilityLabel = title;
    [toggle setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [toggle setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [toggle setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisVertical];
    [self.switches addObject:toggle];

    UIStackView *row = [[UIStackView alloc] initWithArrangedSubviews:@[text, toggle]];
    row.alignment = UIStackViewAlignmentCenter;
    row.spacing = 12;
    row.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(9, 0, 9, 3);
    row.layoutMarginsRelativeArrangement = YES;
    [row.heightAnchor constraintGreaterThanOrEqualToConstant:48].active = YES;
    return row;
}

- (UIView *)divider {
    UIView *line = [[UIView alloc] init];
    line.backgroundColor = UIColor.separatorColor;
    [line.heightAnchor constraintEqualToConstant:1 / MAX(1, self.traitCollection.displayScale)].active = YES;
    return line;
}

- (UIStackView *)aboutContents {
    UILabel *author = [self label:@"Made by shyalice" style:UIFontTextStyleTitle3 color:UIColor.labelColor];
    UILabel *credits = [self label:@"jinsb by 34306" style:UIFontTextStyleSubheadline color:UIColor.secondaryLabelColor];
    NSBundle *bundle = NSBundle.mainBundle;
    NSString *version = [bundle objectForInfoDictionaryKey:@"CFBundleShortVersionString"] ?: @"—";
    NSString *build = [bundle objectForInfoDictionaryKey:@"CFBundleVersion"] ?: @"—";
    NSString *system = UIDevice.currentDevice.systemVersion;
    UILabel *footer = [self label:[NSString stringWithFormat:@"fractal %@ (%@)\niOS %@", version, build, system]
                            style:UIFontTextStyleFootnote color:UIColor.secondaryLabelColor];
    author.textAlignment = credits.textAlignment = footer.textAlignment = NSTextAlignmentCenter;

    UIButton *source = [self linkButton:@"Source Code" symbol:@"chevron.left.forwardslash.chevron.right"
                                     URL:@"https://github.com/shyalice/fractal" prominent:YES];
    UIButton *shyalice = [self linkButton:@"shyalice" symbol:@"arrow.up.right"
                                       URL:@"https://github.com/shyalice" prominent:NO];
    UIButton *contributor = [self linkButton:@"34306" symbol:@"arrow.up.right"
                                           URL:@"https://github.com/34306" prominent:NO];
    UIStackView *profiles = [[UIStackView alloc] initWithArrangedSubviews:@[shyalice, contributor]];
    profiles.axis = UIContentSizeCategoryIsAccessibilityCategory(self.traitCollection.preferredContentSizeCategory) ?
                    UILayoutConstraintAxisVertical : UILayoutConstraintAxisHorizontal;
    profiles.distribution = UIStackViewDistributionFillEqually;
    profiles.spacing = 8;

    UIView *divider = [[UIView alloc] init];
    divider.backgroundColor = [UIColor.whiteColor colorWithAlphaComponent:0.25];
    [divider.heightAnchor constraintEqualToConstant:1].active = YES;
    UIStackView *content = [[UIStackView alloc] initWithArrangedSubviews:@[author, credits, divider, source, profiles, footer]];
    content.spacing = 7;
    [content setCustomSpacing:13 afterView:credits];
    [content setCustomSpacing:13 afterView:divider];
    [content setCustomSpacing:13 afterView:source];
    [content setCustomSpacing:11 afterView:profiles];
    return content;
}

- (UIButton *)aboutButton {
    UIButton *button = [self rowButton:@"About" symbol:@"info.circle" color:nil];
    [button addTarget:self action:@selector(showAboutPage) forControlEvents:UIControlEventTouchUpInside];
    [self addAccessory:@"chevron.forward" toButton:button];
    return button;
}

- (UIButton *)linkButton:(NSString *)title symbol:(NSString *)symbol URL:(NSString *)address prominent:(BOOL)prominent {
    NSURL *url = [NSURL URLWithString:address];
    UIColor *color = prominent ? UIColor.whiteColor : [UIColor.whiteColor colorWithAlphaComponent:0.72];
    UIButton *button = [[FractalSettingsTextButton alloc] initWithTitle:title image:[UIImage systemImageNamed:symbol]
                                                                 color:color leading:NO imageFirst:prominent];
    if (prominent) {
        button.backgroundColor = [UIColor.whiteColor colorWithAlphaComponent:0.09];
        button.layer.cornerRadius = 13;
        button.layer.cornerCurve = kCACornerCurveContinuous;
        [button.heightAnchor constraintGreaterThanOrEqualToConstant:52].active = YES;
    }
    button.accessibilityTraits |= UIAccessibilityTraitLink;
    [button addAction:[UIAction actionWithHandler:^(__kindof UIAction *action) {
        [UIApplication.sharedApplication openURL:url options:@{} completionHandler:nil];
    }] forControlEvents:UIControlEventPrimaryActionTriggered];
    return button;
}

- (UIImage *)rowImage:(NSString *)symbol color:(UIColor *)color {
    UIImageSymbolConfiguration *size = [UIImageSymbolConfiguration configurationWithPointSize:15 weight:UIImageSymbolWeightMedium];
    UIImage *image = [UIImage systemImageNamed:symbol withConfiguration:size];
    UIImage *ink = [image imageWithTintColor:color ?: UIColor.whiteColor renderingMode:UIImageRenderingModeAlwaysOriginal];
    CGSize canvas = CGSizeMake(20, 20);
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:canvas];
    UIImage *aligned = [renderer imageWithActions:^(UIGraphicsImageRendererContext *context) {
        CGFloat factor = MIN(1, MIN(18 / MAX(1, ink.size.width), 18 / MAX(1, ink.size.height)));
        CGSize size = CGSizeMake(ink.size.width * factor, ink.size.height * factor);
        [ink drawInRect:CGRectMake((canvas.width - size.width) / 2, (canvas.height - size.height) / 2, size.width, size.height)];
    }];
    return [aligned imageWithRenderingMode:color ? UIImageRenderingModeAlwaysOriginal : UIImageRenderingModeAlwaysTemplate];
}

- (UIButton *)rowButton:(NSString *)title symbol:(NSString *)symbol color:(UIColor *)color {
    UIButton *button = [[FractalSettingsTextButton alloc] initWithTitle:title image:[self rowImage:symbol color:color]
                                                                 color:UIColor.whiteColor leading:YES imageFirst:YES];
    [button.heightAnchor constraintGreaterThanOrEqualToConstant:44].active = YES;
    return button;
}

- (void)addAccessory:(NSString *)symbol toButton:(UIButton *)button {
    UIImageView *chevron = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:symbol]];
    chevron.tintColor = UIColor.secondaryLabelColor;
    chevron.contentMode = UIViewContentModeScaleAspectFit;
    chevron.translatesAutoresizingMaskIntoConstraints = NO;
    [button addSubview:chevron];
    [NSLayoutConstraint activateConstraints:@[
        [chevron.trailingAnchor constraintEqualToAnchor:button.trailingAnchor constant:-2],
        [chevron.centerYAnchor constraintEqualToAnchor:button.centerYAnchor],
        [chevron.widthAnchor constraintEqualToConstant:12],
        [chevron.heightAnchor constraintEqualToConstant:12]
    ]];
}

- (void)showAboutPage {
    [self showPage:self.aboutCard];
}

- (void)showSettingsPage {
    [self showPage:self.settingsCard];
}

- (void)finishContentTransition {
    self.activeCard.alpha = 1;
    self.activeCard.userInteractionEnabled = YES;
    self.transitioning = NO;
    UIScrollView *scroll = self.activeCard == self.settingsCard ? self.settingsPage : self.aboutPage;
    if (scroll.contentSize.height > CGRectGetHeight(scroll.bounds)) [scroll flashScrollIndicators];
    UIAccessibilityPostNotification(UIAccessibilityScreenChangedNotification, self.activeCard.heading);
}

- (void)showPage:(FractalCardPage *)destination {
    if (!self.opened || self.transitioning || self.closing || destination == self.activeCard) return;
    self.transitioning = YES;
    FractalCardPage *outgoing = self.activeCard;
    outgoing.userInteractionEnabled = NO;
    destination.alpha = 0;
    destination.hidden = NO;
    [self.view layoutIfNeeded];
    self.panelHeight.active = NO;
    self.panelHeight = [self.panel.heightAnchor constraintEqualToAnchor:destination.heightAnchor];
    self.panelHeight.active = YES;
    [UIView animateWithDuration:UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.30 animations:^{
        [self.view layoutIfNeeded];
        outgoing.alpha = 0;
        destination.alpha = 1;
    } completion:^(BOOL finished) {
        outgoing.hidden = YES;
        self.activeCard = destination;
        [self finishContentTransition];
    }];
}

- (UILabel *)label:(NSString *)text style:(UIFontTextStyle)style color:(UIColor *)color {
    UILabel *label = [[UILabel alloc] init];
    label.text = text;
    label.textColor = color;
    label.font = [UIFont preferredFontForTextStyle:style];
    label.adjustsFontForContentSizeCategory = YES;
    label.numberOfLines = 0;
    [label setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisVertical];
    return label;
}

- (UILabel *)sectionLabel:(NSString *)text {
    UILabel *section = [self label:text.uppercaseString style:UIFontTextStyleCaption1
                             color:[UIColor.whiteColor colorWithAlphaComponent:0.60]];
    section.font = [[UIFontMetrics metricsForTextStyle:UIFontTextStyleCaption1]
                     scaledFontForFont:[UIFont systemFontOfSize:12 weight:UIFontWeightBold]];
    section.attributedText = [[NSAttributedString alloc] initWithString:section.text attributes:@{NSKernAttributeName: @0.8}];
    section.accessibilityTraits |= UIAccessibilityTraitHeader;
    return section;
}

- (UIView *)paletteRow:(NSString *)name color:(UIColor *)color palette:(FractalPalette)palette {
    UIButton *button = [self rowButton:name symbol:@"circle.fill" color:color];
    button.tag = palette;
    button.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeading;
    [button addTarget:self action:@selector(tapPalette:) forControlEvents:UIControlEventTouchUpInside];

    UIImageView *check = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"checkmark"]];
    check.tintColor = UIColor.labelColor;
    check.contentMode = UIViewContentModeScaleAspectFit;
    check.userInteractionEnabled = NO;
    check.translatesAutoresizingMaskIntoConstraints = NO;
    [button addSubview:check];
    [NSLayoutConstraint activateConstraints:@[
        [check.trailingAnchor constraintEqualToAnchor:button.trailingAnchor constant:-2],
        [check.centerYAnchor constraintEqualToAnchor:button.centerYAnchor],
        [check.widthAnchor constraintEqualToConstant:17],
        [check.heightAnchor constraintEqualToConstant:17]
    ]];
    [self.paletteButtons addObject:button];
    [self.paletteCheckmarks addObject:check];
    return button;
}

- (void)updatePaletteSelection {
    UIColor *accent = FractalPaletteAccentColor(self.palette);
    [self.paletteButtons enumerateObjectsUsingBlock:^(UIButton *button, NSUInteger index, BOOL *stop) {
        BOOL selected = button.tag == self.palette;
        self.paletteCheckmarks[index].hidden = !selected;
        self.paletteCheckmarks[index].tintColor = accent;
        button.accessibilityTraits = UIAccessibilityTraitButton | (selected ? UIAccessibilityTraitSelected : 0);
    }];
    for (UISwitch *toggle in self.switches) toggle.onTintColor = accent;
}

- (void)tapPalette:(UIButton *)sender {
    FractalPalette palette = (FractalPalette)sender.tag;
    if (self.palette == palette) {
        return;
    }
    self.palette = palette;
    self.view.tintColor = FractalPaletteAccentColor(palette);
    [self updatePaletteSelection];
    self.onChange(palette);
    [UIView animateWithDuration:UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.30 animations:^{
        self.panel.glass.effect = [self paletteGlass];
    }];
}

- (UIGlassEffect *)paletteGlass {
    return FractalPaletteGlassEffect(self.palette);
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (CGAffineTransform)transitionScale:(CGFloat)scale {
    return UIAccessibilityIsReduceMotionEnabled() ? CGAffineTransformIdentity : CGAffineTransformMakeScale(scale, scale);
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if (self.opened || self.closing) {
        return;
    }
    self.opened = YES;
    self.transitioning = YES;
    [self.view layoutIfNeeded];
    self.panel.transform = [self transitionScale:0.76];
    [UIView animateWithDuration:UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.48
                          delay:0 usingSpringWithDamping:0.90 initialSpringVelocity:0.65
                        options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        self.panel.glass.effect = [self paletteGlass];
        self.panel.transform = CGAffineTransformIdentity;
        self.dimming.backgroundColor = [UIColor.blackColor colorWithAlphaComponent:0.19];
        self.activeCard.alpha = 1;
    } completion:^(BOOL finished) {
        [self finishContentTransition];
    }];
}

- (BOOL)accessibilityPerformEscape {
    if (self.activeCard == self.aboutCard) {
        [self showSettingsPage];
    } else {
        [self closeSettings];
    }
    return YES;
}

- (void)closeSettings {
    if (self.closing || self.transitioning) {
        return;
    }
    self.closing = YES;
    self.activeCard.userInteractionEnabled = NO;
    [UIView animateWithDuration:UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.30 delay:0
                        options:UIViewAnimationOptionCurveEaseInOut | UIViewAnimationOptionBeginFromCurrentState
                     animations:^{
        self.activeCard.alpha = 0;
        self.panel.glass.effect = nil;
        self.panel.transform = [self transitionScale:0.82];
        self.dimming.backgroundColor = UIColor.clearColor;
    } completion:^(BOOL finished) {
        [self dismissViewControllerAnimated:NO completion:self.onClose];
    }];
}

@end
