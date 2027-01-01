#import "FractalBackdrop.h"

typedef struct {
    CGFloat opacity;
    CGFloat x, y;
    CGFloat width, height;
    CGFloat driftX, driftY;
    NSTimeInterval duration;
} FractalGlow;

static const FractalGlow FractalGlows[] = {
    {0.98, 0.10, 0.05, 1.59, 0.78,  0.27,  0.18, 17},
    {0.84, 0.02, 0.33, 1.02, 0.80, -0.07,  0.14, 21},
    {0.90, 0.66, 0.30, 1.48, 0.93, -0.24,  0.12, 19},
    {0.91, 0.10, 0.80, 1.12, 0.84,  0.24, -0.14, 20},
    {0.92, 0.76, 0.65, 1.20, 0.73, -0.26,  0.17, 15},
    {0.73, 1.05, 0.72, 0.91, 0.77, -0.19, -0.18, 18},
    {0.67, 1.15, 0.28, 0.92, 1.04,  0.09,  0.10, 24},
    {0.77, 0.53, 1.13, 1.80, 0.60, -0.18, -0.09, 22}
};

static const NSUInteger FractalPaletteBase[FractalPaletteCount] = {0x33244A, 0x202B4A, 0x3D223C};
static const NSUInteger FractalPaletteGlows[FractalPaletteCount][8] = {
    {0x784BB6, 0x35205D, 0x664696, 0x524A91, 0x7040AC, 0x7B3A92, 0x362748, 0x453262},
    {0x435DB4, 0x1D315F, 0x405896, 0x3E6096, 0x475AB2, 0x414B91, 0x232E50, 0x314872},
    {0xA04D94, 0x4C204D, 0x764373, 0x5E3D83, 0x943F7D, 0x9C4674, 0x472844, 0x583153}
};

static UIColor *FractalColor(NSUInteger hex, CGFloat opacity) {
    return [UIColor colorWithRed:((hex >> 16) & 255) / 255.0
                           green:((hex >> 8) & 255) / 255.0
                            blue:(hex & 255) / 255.0
                           alpha:opacity];
}

UIColor *FractalPaletteAccentColor(FractalPalette palette) {
    static const NSUInteger light[] = {0x6844A8, 0x3D52AC, 0x8B3E73};
    static const NSUInteger dark[] = {0xD6B9FF, 0xA7BBFF, 0xF5A9D6};
    NSUInteger index = palette >= FractalPaletteViolet && palette < FractalPaletteCount ? (NSUInteger)palette : 0;
    return [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *traits) {
        return FractalColor(traits.userInterfaceStyle == UIUserInterfaceStyleDark ? dark[index] : light[index], 1);
    }];
}

UIGlassEffect *FractalPaletteGlassEffect(FractalPalette palette) {
    NSArray<UIColor *> *tints = @[
        [UIColor colorWithRed:0.72 green:0.57 blue:0.91 alpha:0.22],
        [UIColor colorWithRed:0.56 green:0.66 blue:0.94 alpha:0.22],
        [UIColor colorWithRed:0.83 green:0.52 blue:0.75 alpha:0.22]
    ];
    NSUInteger index = palette >= FractalPaletteViolet && palette < FractalPaletteCount ? (NSUInteger)palette : 0;
    UIGlassEffect *glass = [UIGlassEffect effectWithStyle:UIGlassEffectStyleRegular];
    glass.tintColor = tints[index];
    return glass;
}

@interface FractalBackdrop ()
@property (nonatomic) NSArray<CAGradientLayer *> *glows;
@property (nonatomic) CGSize arrangedSize;
@end

@implementation FractalBackdrop

- (instancetype)initWithFrame:(CGRect)frame {
    return [self initWithFrame:frame palette:FractalPaletteViolet];
}

- (instancetype)initWithFrame:(CGRect)frame palette:(FractalPalette)palette {
    self = [super initWithFrame:frame];
    if (self) {
        self.userInteractionEnabled = NO;
        self.clipsToBounds = YES;
        NSMutableArray<CAGradientLayer *> *layers = [NSMutableArray array];
        for (NSUInteger index = 0; index < sizeof(FractalGlows) / sizeof(FractalGlows[0]); index++) {
            CAGradientLayer *layer = [CAGradientLayer layer];
            layer.type = kCAGradientLayerRadial;
            layer.startPoint = CGPointMake(0.5, 0.5);
            layer.endPoint = CGPointMake(1, 1);
            layer.locations = @[@0, @0.38, @0.70, @1];
            [self.layer addSublayer:layer];
            [layers addObject:layer];
        }
        self.glows = layers;
        [self setPalette:palette animated:NO];
        [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(updateMotion:)
                                                   name:UIAccessibilityReduceMotionStatusDidChangeNotification object:nil];
    }
    return self;
}

- (void)setPalette:(FractalPalette)palette {
    [self setPalette:palette animated:self.window != nil && !UIAccessibilityIsReduceMotionEnabled()];
}

- (void)setPalette:(FractalPalette)palette animated:(BOOL)animated {
    if (palette < FractalPaletteViolet || palette >= FractalPaletteCount) {
        palette = FractalPaletteViolet;
    }
    _palette = palette;
    UIColor *base = FractalColor(FractalPaletteBase[palette], 1);
    [self.glows enumerateObjectsUsingBlock:^(CAGradientLayer *layer, NSUInteger index, BOOL *stop) {
        CGFloat opacity = FractalGlows[index].opacity;
        NSUInteger color = FractalPaletteGlows[palette][index];
        NSArray *newColors = @[
            (id)FractalColor(color, opacity).CGColor,
            (id)FractalColor(color, opacity * 0.56).CGColor,
            (id)FractalColor(color, opacity * 0.16).CGColor,
            (id)FractalColor(color, 0).CGColor
        ];
        NSArray *oldColors = ((CAGradientLayer *)layer.presentationLayer).colors ?: layer.colors;
        [layer removeAnimationForKey:@"palette"];
        [CATransaction begin];
        [CATransaction setDisableActions:YES];
        layer.colors = newColors;
        [CATransaction commit];
        if (animated && oldColors) {
            CABasicAnimation *fade = [CABasicAnimation animationWithKeyPath:@"colors"];
            fade.fromValue = oldColors;
            fade.toValue = newColors;
            fade.duration = 0.30;
            [layer addAnimation:fade forKey:@"palette"];
        }
    }];
    if (!animated) {
        [UIView performWithoutAnimation:^{
            self.backgroundColor = base;
        }];
        return;
    }
    [UIView animateWithDuration:0.30 delay:0
                        options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        self.backgroundColor = base;
    } completion:nil];
}

- (void)didMoveToWindow {
    [super didMoveToWindow];
    [self updateMotion:nil];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGSize size = self.bounds.size;
    if (CGSizeEqualToSize(size, self.arrangedSize)) {
        return;
    }
    self.arrangedSize = size;

    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    [self.glows enumerateObjectsUsingBlock:^(CAGradientLayer *layer, NSUInteger index, BOOL *stop) {
        FractalGlow glow = FractalGlows[index];
        layer.bounds = CGRectMake(0, 0, glow.width * size.width, glow.height * size.height);
        layer.position = CGPointMake(glow.x * size.width, glow.y * size.height);
    }];
    [CATransaction commit];
    [self updateMotion:nil];
}

- (void)setMotionPaused:(BOOL)motionPaused {
    if (_motionPaused == motionPaused) return;
    _motionPaused = motionPaused;
    self.layer.shouldRasterize = motionPaused;
    for (CAGradientLayer *layer in self.glows) {
        CAKeyframeAnimation *drift = (CAKeyframeAnimation *)[layer animationForKey:@"drift"];
        if (!drift) continue;
        CFTimeInterval now = [layer convertTime:CACurrentMediaTime() fromLayer:nil];
        CAKeyframeAnimation *updated = [drift copy];
        if (motionPaused) {
            updated.timeOffset = fmod(MAX(0, now - drift.beginTime), drift.duration);
            updated.speed = 0;
        } else {
            updated.beginTime = now - drift.timeOffset;
            updated.timeOffset = 0;
            updated.speed = 1;
        }
        [layer addAnimation:updated forKey:@"drift"];
    }
}

- (void)updateMotion:(NSNotification *)notification {
    CGSize size = self.arrangedSize;
    [self.glows enumerateObjectsUsingBlock:^(CAGradientLayer *layer, NSUInteger index, BOOL *stop) {
        [layer removeAnimationForKey:@"drift"];
        if (!self.window || UIAccessibilityIsReduceMotionEnabled() || size.width == 0) {
            return;
        }
        FractalGlow glow = FractalGlows[index];
        CGPoint center = layer.position;
        CGFloat dx = glow.driftX * size.width;
        CGFloat dy = glow.driftY * size.height;
        CGFloat phase = index * 0.72;
        NSMutableArray<NSValue *> *positions = [NSMutableArray arrayWithCapacity:25];
        for (NSUInteger step = 0; step <= 24; step++) {
            CGFloat angle = phase + 2 * M_PI * step / 24;
            CGPoint point = CGPointMake(center.x + dx * (sin(angle) - sin(phase)),
                                        center.y + dy * (cos(angle) - cos(phase)));
            [positions addObject:[NSValue valueWithCGPoint:point]];
        }
        CAKeyframeAnimation *drift = [CAKeyframeAnimation animationWithKeyPath:@"position"];
        drift.values = positions;
        drift.calculationMode = kCAAnimationCubic;
        drift.duration = glow.duration;
        drift.preferredFrameRateRange = CAFrameRateRangeMake(15, 30, 30);
        drift.beginTime = [layer convertTime:CACurrentMediaTime() fromLayer:nil];
        drift.speed = self.motionPaused ? 0 : 1;
        drift.repeatCount = HUGE_VALF;
        [layer addAnimation:drift forKey:@"drift"];
    }];
}

@end
