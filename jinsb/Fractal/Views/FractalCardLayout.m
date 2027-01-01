#import "FractalCardLayout.h"

static const CGFloat CardScrollGutter = 13;
static const CGFloat CardScrollPadding = 3;

static void InstallCenteredCard(UIView *card, UIView *root) {
    card.translatesAutoresizingMaskIntoConstraints = NO;
    [root addSubview:card];
    UILayoutGuide *safe = root.safeAreaLayoutGuide;
    NSLayoutConstraint *width = [card.widthAnchor constraintEqualToAnchor:safe.widthAnchor constant:-36];
    width.priority = UILayoutPriorityRequired - 1;
    [NSLayoutConstraint activateConstraints:@[
        [card.centerXAnchor constraintEqualToAnchor:safe.centerXAnchor],
        [card.centerYAnchor constraintEqualToAnchor:safe.centerYAnchor],
        [card.widthAnchor constraintLessThanOrEqualToConstant:540],
        [card.widthAnchor constraintLessThanOrEqualToAnchor:safe.widthAnchor constant:-36],
        [card.heightAnchor constraintLessThanOrEqualToAnchor:safe.heightAnchor constant:-24],
        width
    ]];
}

static CAShapeLayer *PageClipLayer(FractalCardPage *page) {
    CAShapeLayer *mask = (CAShapeLayer *)page.layer.mask;
    if (![mask isKindOfClass:CAShapeLayer.class]) {
        mask = [CAShapeLayer layer];
        page.layer.mask = mask;
    }
    mask.frame = page.bounds;
    return mask;
}

static CGPathRef PageClipPath(FractalCardPage *page, CGRect rect, UIView *root) {
    CGRect local = [page convertRect:rect fromView:root];
    return CGPathCreateCopy([UIBezierPath bezierPathWithRoundedRect:local cornerRadius:30].CGPath);
}

static void SetPageClipRect(FractalCardPage *page, CGRect rect, UIView *root) {
    CAShapeLayer *mask = PageClipLayer(page);
    CGPathRef path = PageClipPath(page, rect, root);
    mask.path = path;
    CGPathRelease(path);
}

static void AnimatePageClip(FractalCardPage *page, CGRect from, CGRect to,
                            UIView *root, NSTimeInterval duration) {
    CAShapeLayer *mask = PageClipLayer(page);
    CGPathRef start = PageClipPath(page, from, root);
    CGPathRef end = PageClipPath(page, to, root);
    mask.path = end;
    if (duration > 0) {
        CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"path"];
        animation.fromValue = (__bridge id)start;
        animation.toValue = (__bridge id)end;
        animation.duration = duration;
        animation.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
        [mask addAnimation:animation forKey:@"fractal.card.clip"];
    }
    CGPathRelease(start);
    CGPathRelease(end);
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

- (void)installInView:(UIView *)root {
    InstallCenteredCard(self, root);
}

@end

@implementation FractalCardPage

- (instancetype)initWithTitle:(NSString *)title target:(id)target
                   backAction:(SEL)backAction closeAction:(SEL)closeAction {
    self = [super initWithFrame:CGRectZero];
    if (!self) return nil;
    self.translatesAutoresizingMaskIntoConstraints = NO;
    self.clipsToBounds = YES;
    self.layer.cornerRadius = 30;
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

- (void)installInView:(UIView *)root {
    InstallCenteredCard(self, root);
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
        AnimatePageClip(outgoing, current, destination, root, duration);
        AnimatePageClip(incoming, current, destination, root, duration);
        panel.frame = destination;
        outgoing.alpha = 0;
        incoming.alpha = 1;
    } completion:^(BOOL finished) {
        outgoing.hidden = YES;
        outgoing.layer.mask = nil;
        incoming.layer.mask = nil;
        incoming.userInteractionEnabled = YES;
        completion();
    }];
}

void FractalCardResizePage(UIView *root, FractalCardPanel *panel, FractalCardPage *page,
                           void (^layout)(void), void (^alongside)(void), void (^completion)(void)) {
    [root layoutIfNeeded];
    CGRect current = panel.frame;
    [UIView performWithoutAnimation:^{
        layout();
        [root layoutIfNeeded];
        SetPageClipRect(page, current, root);
    }];
    CGRect destination = page.frame;
    NSTimeInterval duration = UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.30;
    [UIView animateWithDuration:duration delay:0
                        options:UIViewAnimationOptionCurveEaseInOut
                     animations:^{
        AnimatePageClip(page, current, destination, root, duration);
        panel.frame = destination;
        alongside();
    } completion:^(BOOL finished) {
        panel.frame = page.frame;
        page.layer.mask = nil;
        completion();
    }];
}
