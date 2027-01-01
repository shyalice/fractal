#import "FractalCardLayout.h"

static const CGFloat CardScrollGutter = 13;
static const CGFloat CardScrollPadding = 3;

static void SetPageClipMask(FractalCardPage *page) {
    CAShapeLayer *mask = (CAShapeLayer *)page.layer.mask;
    if (![mask isKindOfClass:CAShapeLayer.class]) {
        mask = [CAShapeLayer layer];
        page.layer.mask = mask;
    }
    mask.frame = page.bounds;
    mask.path = [UIBezierPath bezierPathWithRoundedRect:page.bounds cornerRadius:30].CGPath;
}

static void SetPageClipRect(FractalCardPage *page, CGRect rect, UIView *root) {
    CAShapeLayer *mask = (CAShapeLayer *)page.layer.mask;
    if (![mask isKindOfClass:CAShapeLayer.class]) {
        mask = [CAShapeLayer layer];
        page.layer.mask = mask;
    }
    mask.frame = page.bounds;
    CGRect local = [page convertRect:rect fromView:root];
    mask.path = [UIBezierPath bezierPathWithRoundedRect:local cornerRadius:30].CGPath;
}

@implementation FractalCardPanel

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        _glass = [[UIVisualEffectView alloc] initWithEffect:nil];
        _glass.cornerConfiguration = [UICornerConfiguration configurationWithUniformRadius:[UICornerRadius fixedRadius:30]];
        _glass.userInteractionEnabled = NO;
        _glass.frame = self.bounds;
        _glass.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [self addSubview:_glass];
    }
    return self;
}

@end

@implementation FractalCardPage

- (instancetype)initWithTitle:(NSString *)title target:(id)target
                   backAction:(SEL)backAction closeAction:(SEL)closeAction {
    self = [super initWithFrame:CGRectZero];
    if (!self) return nil;
    self.translatesAutoresizingMaskIntoConstraints = NO;
    self.clipsToBounds = YES;
    _heading = [[UILabel alloc] init];
    _heading.text = title;
    _heading.textColor = UIColor.labelColor;
    _heading.font = [[UIFontMetrics metricsForTextStyle:UIFontTextStyleTitle2]
                     scaledFontForFont:[UIFont systemFontOfSize:26 weight:UIFontWeightBold]];
    _heading.adjustsFontForContentSizeCategory = YES;
    _heading.numberOfLines = 0;
    _heading.accessibilityTraits |= UIAccessibilityTraitHeader;

    NSMutableArray<UIView *> *items = [NSMutableArray array];
    if (backAction) {
        UIButtonConfiguration *configuration = [UIButtonConfiguration plainButtonConfiguration];
        configuration.image = [UIImage systemImageNamed:@"chevron.backward" withConfiguration:
            [UIImageSymbolConfiguration configurationWithPointSize:18 weight:UIImageSymbolWeightSemibold]];
        configuration.buttonSize = UIButtonConfigurationSizeSmall;
        configuration.contentInsets = NSDirectionalEdgeInsetsMake(9, 0, 9, 4);
        UIButton *back = [UIButton buttonWithConfiguration:configuration primaryAction:nil];
        back.accessibilityLabel = @"Back";
        [back addTarget:target action:backAction forControlEvents:UIControlEventTouchUpInside];
        [back setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
        [back setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
        [items addObject:back];
    }
    [items addObject:_heading];
    UIButton *close = [UIButton buttonWithType:UIButtonTypeClose];
    close.accessibilityLabel = @"Close";
    [close addTarget:target action:closeAction forControlEvents:UIControlEventTouchUpInside];
    [close setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [close setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [items addObject:close];
    UIStackView *header = [[UIStackView alloc] initWithArrangedSubviews:items];
    header.alignment = UIStackViewAlignmentCenter;
    header.spacing = 6;
    header.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:header];

    _body = [[UIView alloc] init];
    _body.clipsToBounds = YES;
    _body.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:_body];
    [NSLayoutConstraint activateConstraints:@[
        [header.topAnchor constraintEqualToAnchor:self.topAnchor constant:17],
        [header.leadingAnchor constraintEqualToAnchor:self.leadingAnchor constant:18],
        [header.trailingAnchor constraintEqualToAnchor:self.trailingAnchor constant:-18],
        [_body.topAnchor constraintEqualToAnchor:header.bottomAnchor constant:11],
        [_body.leadingAnchor constraintEqualToAnchor:self.leadingAnchor constant:18],
        [_body.trailingAnchor constraintEqualToAnchor:self.trailingAnchor constant:-6],
        [_body.bottomAnchor constraintEqualToAnchor:self.bottomAnchor constant:-16]
    ]];
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    SetPageClipMask(self);
}

- (void)installInView:(UIView *)root {
    [root addSubview:self];
    UILayoutGuide *safe = root.safeAreaLayoutGuide;
    NSLayoutConstraint *width = [self.widthAnchor constraintEqualToAnchor:safe.widthAnchor constant:-36];
    width.priority = UILayoutPriorityRequired - 1;
    [NSLayoutConstraint activateConstraints:@[
        [self.centerXAnchor constraintEqualToAnchor:safe.centerXAnchor],
        [self.centerYAnchor constraintEqualToAnchor:safe.centerYAnchor],
        [self.widthAnchor constraintLessThanOrEqualToConstant:540],
        [self.widthAnchor constraintLessThanOrEqualToAnchor:safe.widthAnchor constant:-36],
        [self.heightAnchor constraintLessThanOrEqualToAnchor:safe.heightAnchor constant:-24],
        width
    ]];
}

@end

UIScrollView *FractalCardScrollPage(UIStackView *contents, UIView *host) {
    contents.axis = UILayoutConstraintAxisVertical;
    contents.translatesAutoresizingMaskIntoConstraints = NO;
    UIScrollView *scroll = [[UIScrollView alloc] init];
    scroll.translatesAutoresizingMaskIntoConstraints = NO;
    scroll.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    scroll.automaticallyAdjustsScrollIndicatorInsets = NO;
    scroll.indicatorStyle = UIScrollViewIndicatorStyleWhite;
    scroll.showsHorizontalScrollIndicator = NO;
    [host addSubview:scroll];
    [scroll addSubview:contents];
    UILayoutGuide *guide = scroll.contentLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [scroll.topAnchor constraintEqualToAnchor:host.topAnchor],
        [scroll.bottomAnchor constraintEqualToAnchor:host.bottomAnchor],
        [scroll.leadingAnchor constraintEqualToAnchor:host.leadingAnchor],
        [scroll.trailingAnchor constraintEqualToAnchor:host.trailingAnchor],
        [contents.topAnchor constraintEqualToAnchor:guide.topAnchor constant:CardScrollPadding],
        [contents.bottomAnchor constraintEqualToAnchor:guide.bottomAnchor constant:-CardScrollPadding],
        [contents.leadingAnchor constraintEqualToAnchor:guide.leadingAnchor],
        [contents.trailingAnchor constraintEqualToAnchor:guide.trailingAnchor constant:-CardScrollGutter],
        [contents.widthAnchor constraintEqualToAnchor:scroll.frameLayoutGuide.widthAnchor constant:-CardScrollGutter]
    ]];
    return scroll;
}

NSLayoutConstraint *FractalCardPageFit(UIView *host, UIStackView *contents) {
    NSLayoutConstraint *fit = [host.heightAnchor constraintEqualToAnchor:contents.heightAnchor constant:2 * CardScrollPadding];
    fit.priority = UILayoutPriorityDefaultHigh - 1;
    return fit;
}

void FractalCardChangePage(UIView *root, FractalCardPanel *panel,
                           FractalCardPage *outgoing, FractalCardPage *incoming,
                           void (^completion)(void)) {
    outgoing.userInteractionEnabled = NO;
    incoming.userInteractionEnabled = NO;
    [UIView performWithoutAnimation:^{
        incoming.alpha = 0;
        incoming.hidden = NO;
        [root layoutIfNeeded];
    }];
    CGRect destination = incoming.frame;
    CGRect current = panel.frame;
    NSTimeInterval duration = UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.34;
    SetPageClipRect(outgoing, current, root);
    SetPageClipRect(incoming, current, root);
    [UIView animateWithDuration:duration delay:0
                        options:UIViewAnimationOptionCurveEaseInOut
                     animations:^{
        [CATransaction begin];
        [CATransaction setAnimationDuration:duration];
        [CATransaction setAnimationTimingFunction:[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut]];
        SetPageClipRect(outgoing, destination, root);
        SetPageClipRect(incoming, destination, root);
        [CATransaction commit];
        panel.frame = destination;
        outgoing.alpha = 0;
        incoming.alpha = 1;
    } completion:^(BOOL finished) {
        outgoing.hidden = YES;
        SetPageClipMask(outgoing);
        SetPageClipMask(incoming);
        incoming.userInteractionEnabled = YES;
        completion();
    }];
}
