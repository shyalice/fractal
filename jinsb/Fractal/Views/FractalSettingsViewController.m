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
@property (nonatomic) UIVisualEffectView *glass;
@property (nonatomic) FractalCardPage *settingsCard;
@property (nonatomic) FractalCardPage *aboutCard;
@property (nonatomic) FractalCardPage *activeCard;
@property (nonatomic) UIScrollView *settingsPage;
@property (nonatomic) UIScrollView *aboutPage;
@property (nonatomic) BOOL showingAbout;
@property (nonatomic) BOOL transitioning;
@property (nonatomic) NSMutableArray<UIButton *> *paletteButtons;
@property (nonatomic) NSMutableArray<UIImageView *> *paletteCheckmarks;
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
    [self.view addSubview:self.panel];
    self.glass = self.panel.glass;
    self.settingsCard = [[FractalCardPage alloc] initWithTitle:@"Settings" target:self backAction:NULL closeAction:@selector(closeSettings)];
    self.aboutCard = [[FractalCardPage alloc] initWithTitle:@"About" target:self backAction:@selector(showSettingsPage) closeAction:@selector(closeSettings)];
    [self.settingsCard installInView:self.view];
    [self.aboutCard installInView:self.view];
    self.settingsCard.alpha = 0;
    self.settingsCard.userInteractionEnabled = NO;
    self.aboutCard.hidden = YES;
    self.aboutCard.userInteractionEnabled = NO;
    self.activeCard = self.settingsCard;

    self.paletteButtons = [NSMutableArray array];
    self.paletteCheckmarks = [NSMutableArray array];
    UIView *violet = [self paletteRow:@"Violet" color:[UIColor colorWithRed:0.72 green:0.55 blue:0.96 alpha:1]
                              palette:FractalPaletteViolet];
    UIView *indigo = [self paletteRow:@"Indigo" color:[UIColor colorWithRed:0.44 green:0.56 blue:0.97 alpha:1]
                              palette:FractalPaletteIndigo];
    UIView *plum = [self paletteRow:@"Plum" color:[UIColor colorWithRed:0.82 green:0.47 blue:0.73 alpha:1]
                            palette:FractalPalettePlum];
    [self updatePaletteSelection];
    UIView *divider = [self divider];
    UIView *keepHeader = [self sectionLabel:@"Keep running"];
    UIView *keepRunning = [self keepRow:kKeepRunning title:@"Keep the tweaks running"];
    UIView *keepRestart = [self keepRow:kKeepAfterRestart title:@"Also after a restart"];
    UIView *keepApps = [self keepRow:kKeepApps title:@"Apps with tweaks cannot be swiped away"];
    UIView *stay = [self residentRow];
    UIButton *kill = [self killButton];
    UIStackView *settings = [[UIStackView alloc] initWithArrangedSubviews:@[
        [self sectionLabel:@"Color palette"], violet, indigo, plum, divider, keepHeader, keepRunning, keepRestart, keepApps, stay, kill, [self aboutButton]
    ]];
    [settings setCustomSpacing:6 afterView:plum];
    UIStackView *about = [self aboutContents];
    self.settingsPage = FractalCardScrollPage(settings, self.settingsCard.body);
    self.aboutPage = FractalCardScrollPage(about, self.aboutCard.body);
    FractalCardPageFit(self.settingsCard.body, settings).active = YES;
    FractalCardPageFit(self.aboutCard.body, about).active = YES;
}

- (UIButton *)killButton {
    UIButton *button = [self rowButton:@"Kill all tweaks" symbol:@"power" color:UIColor.systemRedColor];
    button.accessibilityHint = @"Stops resident and local tweak runtimes, including tweaks left running after Fractal was closed.";
    __weak UIButton *weakButton = button;
    [button addAction:[UIAction actionWithHandler:^(__kindof UIAction *action) {
        weakButton.enabled = NO;
        kill_in_background(^(NSString *why) {
            weakButton.enabled = YES;
            if (why.length) {
                UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Could not kill tweaks" message:why preferredStyle:UIAlertControllerStyleAlert];
                [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleCancel handler:nil]];
                [self presentViewController:alert animated:YES completion:nil];
            }
        });
    }] forControlEvents:UIControlEventPrimaryActionTriggered];
    return button;
}

- (UIView *)residentRow {
    UIView *row = [[UIView alloc] init];
    UILabel *title = [self label:@"Stay without Fractal" style:UIFontTextStyleBody color:UIColor.whiteColor];
    UILabel *subtitle = [self label:@"Scripts can keep running after Fractal closes." style:UIFontTextStyleFootnote color:[UIColor.whiteColor colorWithAlphaComponent:0.62]];
    subtitle.numberOfLines = 0;
    UIStackView *texts = [[UIStackView alloc] initWithArrangedSubviews:@[title, subtitle]];
    texts.axis = UILayoutConstraintAxisVertical;
    texts.spacing = 2;
    texts.translatesAutoresizingMaskIntoConstraints = NO;
    UISwitch *toggle = [UISwitch new];
    toggle.on = rl_resident_wanted();
    toggle.accessibilityLabel = @"Stay without Fractal";
    toggle.translatesAutoresizingMaskIntoConstraints = NO;
    toggle.onTintColor = FractalPaletteAccentColor(self.palette);
    [toggle setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [toggle setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [toggle.widthAnchor constraintEqualToConstant:51].active = YES;
    [toggle.heightAnchor constraintEqualToConstant:31].active = YES;
    [toggle addAction:[UIAction actionWithHandler:^(__kindof UIAction *action) {
        BOOL on = ((UISwitch *)action.sender).on;
        [NSUserDefaults.standardUserDefaults setObject:@(on) forKey:kResident];
        CFPreferencesAppSynchronize(kCFPreferencesCurrentApplication);
    }] forControlEvents:UIControlEventValueChanged];
    [row addSubview:texts];
    [row addSubview:toggle];
    [NSLayoutConstraint activateConstraints:@[
        [texts.leadingAnchor constraintEqualToAnchor:row.leadingAnchor],
        [texts.topAnchor constraintEqualToAnchor:row.topAnchor constant:4],
        [texts.bottomAnchor constraintEqualToAnchor:row.bottomAnchor constant:-4],
        [texts.trailingAnchor constraintLessThanOrEqualToAnchor:toggle.leadingAnchor constant:-12],
        [toggle.trailingAnchor constraintEqualToAnchor:row.trailingAnchor],
        [toggle.centerYAnchor constraintEqualToAnchor:row.centerYAnchor]
    ]];
    return row;
}

- (UIView *)keepRow:(NSString *)option title:(NSString *)title {
    UIView *row = [[UIView alloc] init];
    UILabel *label = [self label:title style:UIFontTextStyleBody color:UIColor.whiteColor];
    label.numberOfLines = 0;
    label.translatesAutoresizingMaskIntoConstraints = NO;
    UISwitch *toggle = [UISwitch new];
    toggle.on = keep_is_on(option);
    toggle.accessibilityLabel = title;
    toggle.translatesAutoresizingMaskIntoConstraints = NO;
    toggle.onTintColor = FractalPaletteAccentColor(self.palette);
    [toggle setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [toggle setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [toggle.widthAnchor constraintEqualToConstant:51].active = YES;
    [toggle.heightAnchor constraintEqualToConstant:31].active = YES;
    if ([option isEqualToString:kKeepAfterRestart]) toggle.enabled = keep_is_on(kKeepRunning);
    [toggle addAction:[UIAction actionWithHandler:^(__kindof UIAction *action) {
        keep_set(option, ((UISwitch *)action.sender).on);
        if ([option isEqualToString:kKeepRunning]) {
            // The restart policy only has meaning while Keep Running is enabled.
            // The row is rebuilt by the settings card on the next presentation.
        }
    }] forControlEvents:UIControlEventValueChanged];
    [row addSubview:label];
    [row addSubview:toggle];
    [NSLayoutConstraint activateConstraints:@[
        [label.leadingAnchor constraintEqualToAnchor:row.leadingAnchor],
        [label.topAnchor constraintEqualToAnchor:row.topAnchor constant:4],
        [label.bottomAnchor constraintEqualToAnchor:row.bottomAnchor constant:-4],
        [label.trailingAnchor constraintLessThanOrEqualToAnchor:toggle.leadingAnchor constant:-12],
        [toggle.trailingAnchor constraintEqualToAnchor:row.trailingAnchor],
        [toggle.centerYAnchor constraintEqualToAnchor:row.centerYAnchor]
    ]];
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
    [button.heightAnchor constraintGreaterThanOrEqualToConstant:38].active = YES;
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
    [self showAbout:YES];
}

- (void)showSettingsPage {
    [self showAbout:NO];
}

- (void)finishContentTransition {
    self.activeCard.alpha = 1;
    self.activeCard.userInteractionEnabled = YES;
    self.transitioning = NO;
    UIAccessibilityPostNotification(UIAccessibilityScreenChangedNotification, self.activeCard.heading);
}

- (void)showAbout:(BOOL)showing {
    if (!self.opened || self.transitioning || self.closing || showing == self.showingAbout) return;
    self.transitioning = YES;
    self.showingAbout = showing;
    FractalCardPage *destination = showing ? self.aboutCard : self.settingsCard;
    FractalCardChangePage(self.view, self.panel, self.activeCard, destination, ^{
        self.activeCard = destination;
        [self finishContentTransition];
    });
}

- (UILabel *)label:(NSString *)text style:(UIFontTextStyle)style color:(UIColor *)color {
    UILabel *label = [[UILabel alloc] init];
    label.text = text;
    label.textColor = color;
    label.font = [UIFont preferredFontForTextStyle:style];
    label.adjustsFontForContentSizeCategory = YES;
    label.numberOfLines = 0;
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
    [self.paletteButtons enumerateObjectsUsingBlock:^(UIButton *button, NSUInteger index, BOOL *stop) {
        BOOL selected = button.tag == self.palette;
        self.paletteCheckmarks[index].hidden = !selected;
        self.paletteCheckmarks[index].tintColor = FractalPaletteAccentColor(self.palette);
        button.accessibilityTraits = UIAccessibilityTraitButton | (selected ? UIAccessibilityTraitSelected : 0);
    }];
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
        self.glass.effect = [self paletteGlass];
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
    self.panel.transform = [self transitionScale:0.76];
    self.activeCard.transform = self.panel.transform;
    [UIView animateWithDuration:UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.48
                          delay:0 usingSpringWithDamping:0.90 initialSpringVelocity:0.65
                        options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        self.glass.effect = [self paletteGlass];
        self.panel.transform = CGAffineTransformIdentity;
        self.activeCard.transform = CGAffineTransformIdentity;
        self.dimming.backgroundColor = [UIColor.blackColor colorWithAlphaComponent:0.19];
        self.activeCard.alpha = 1;
    } completion:^(BOOL finished) {
        if (!self.closing) {
            self.activeCard.alpha = 1;
            self.activeCard.userInteractionEnabled = YES;
            [self finishContentTransition];
        }
    }];
}

- (BOOL)accessibilityPerformEscape {
    if (self.showingAbout) {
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
        self.glass.effect = nil;
        self.panel.transform = [self transitionScale:0.82];
        self.activeCard.transform = self.panel.transform;
        self.dimming.backgroundColor = UIColor.clearColor;
    } completion:^(BOOL finished) {
        [self dismissViewControllerAnimated:NO completion:self.onClose];
    }];
}

@end
