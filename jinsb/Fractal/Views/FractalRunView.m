#import "FractalRunView.h"
#import <CoreImage/CoreImage.h>
#include <float.h>

@interface FractalHelixView : UIView
@property (nonatomic, getter=isAnimating) BOOL animating;
@end

@implementation FractalHelixView {
    CAReplicatorLayer *_strands[2];
    CAShapeLayer *_stationaryStrands[2];
}

static const NSInteger HelixColumns = 9;
static const CGFloat HelixAmplitude = 4.5;
static const CGFloat HelixPhaseStep = 0.52;
static const CFTimeInterval HelixPeriod = 2.2;

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.userInteractionEnabled = NO;
        for (NSInteger index = 0; index < 2; index++) {
            UIColor *color = [UIColor.whiteColor colorWithAlphaComponent:index == 0 ? 0.94 : 0.48];
            CALayer *dot = [CALayer layer];
            dot.bounds = CGRectMake(0, 0, 2.35, 2.35);
            dot.cornerRadius = 1.175;
            dot.backgroundColor = color.CGColor;

            CAReplicatorLayer *strand = [CAReplicatorLayer layer];
            strand.hidden = YES;
            strand.instanceCount = HelixColumns;
            strand.instanceDelay = HelixPeriod * HelixPhaseStep / (2 * M_PI);
            [strand addSublayer:dot];
            [self.layer addSublayer:strand];
            _strands[index] = strand;

            CAShapeLayer *stationary = [CAShapeLayer layer];
            stationary.fillColor = color.CGColor;
            [self.layer addSublayer:stationary];
            _stationaryStrands[index] = stationary;
        }
        [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(motionChanged:)
                                                   name:UIAccessibilityReduceMotionStatusDidChangeNotification object:nil];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat spacing = MAX(0, CGRectGetWidth(self.bounds) - 4) / (HelixColumns - 1);
    CGFloat centerY = CGRectGetMidY(self.bounds);
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    for (NSInteger index = 0; index < 2; index++) {
        CAReplicatorLayer *strand = _strands[index];
        strand.frame = self.bounds;
        strand.instanceTransform = CATransform3DMakeTranslation(-spacing, 0, 0);
        strand.sublayers.firstObject.position = CGPointMake(2 + spacing * (HelixColumns - 1), centerY);
        UIBezierPath *path = [UIBezierPath bezierPath];
        for (NSInteger column = 0; column < HelixColumns; column++) {
            CGFloat x = 2 + spacing * column;
            CGFloat y = centerY + HelixAmplitude * sin(column * HelixPhaseStep + index * M_PI);
            [path appendPath:[UIBezierPath bezierPathWithOvalInRect:CGRectMake(x - 1.175, y - 1.175, 2.35, 2.35)]];
        }
        _stationaryStrands[index].frame = self.bounds;
        _stationaryStrands[index].path = path.CGPath;
    }
    [CATransaction commit];
    [self motionChanged:nil];
}

- (void)didMoveToWindow {
    [super didMoveToWindow];
    [self motionChanged:nil];
}

- (void)setAnimating:(BOOL)animating {
    if (_animating == animating) return;
    _animating = animating;
    [self motionChanged:nil];
}

- (void)motionChanged:(NSNotification *)notification {
    BOOL animate = self.window && self.animating && !UIAccessibilityIsReduceMotionEnabled();
    static NSArray<NSNumber *> *positions;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSMutableArray<NSNumber *> *samples = [NSMutableArray arrayWithCapacity:49];
        for (NSInteger step = 0; step <= 48; step++) {
            [samples addObject:@(HelixAmplitude * sin(2 * M_PI * step / 48))];
        }
        positions = [samples copy];
    });
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    for (NSInteger index = 0; index < 2; index++) {
        CAReplicatorLayer *strand = _strands[index];
        CALayer *dot = strand.sublayers.firstObject;
        strand.hidden = !animate;
        _stationaryStrands[index].hidden = animate;
        if (!animate) {
            [dot removeAnimationForKey:@"helix"];
        } else if (![dot animationForKey:@"helix"]) {
            CAKeyframeAnimation *animation = [CAKeyframeAnimation animationWithKeyPath:@"position.y"];
            animation.values = positions;
            animation.additive = YES;
            animation.duration = HelixPeriod;
            animation.repeatCount = FLT_MAX;
            CFTimeInterval time = [dot convertTime:CACurrentMediaTime() fromLayer:nil];
            animation.beginTime = (floor(time / HelixPeriod) - 1) * HelixPeriod - index * HelixPeriod / 2;
            [dot addAnimation:animation forKey:@"helix"];
        }
    }
    [CATransaction commit];
}

@end

@interface FractalLogLine : NSObject
@property (nonatomic, copy) NSString *text;
@property (nonatomic) FractalLogEntry *entry;
@property (nonatomic) FractalLogKind kind;
@property (nonatomic, getter=isContinuation) BOOL continuation;
@property (nonatomic) BOOL introduced;
@property (nonatomic) CGFloat measuredWidth;
@property (nonatomic) CGFloat measuredHeight;
@property (nonatomic) CGFloat measuredPointSize;
@end

@implementation FractalLogLine
@end

static UIFont *FractalLogFont(UITraitCollection *traits) {
    UIFont *font = [UIFont monospacedSystemFontOfSize:11.5 weight:UIFontWeightRegular];
    return [[UIFontMetrics metricsForTextStyle:UIFontTextStyleCaption1] scaledFontForFont:font compatibleWithTraitCollection:traits];
}

static void ConfigureLogLabel(UILabel *label) {
    label.numberOfLines = 0;
    label.lineBreakMode = NSLineBreakByWordWrapping;
    label.lineBreakStrategy = NSLineBreakStrategyNone;
}

static const CGFloat LogTextPadding = 8;

static CGFloat LogTextInset(FractalLogLine *line) {
    return line.kind == FractalLogKindInfo ? LogTextPadding : 30;
}

typedef struct {
    CGFloat width;
    CGFloat strength;
} FractalLogEdge;

static id LogMaskColor(CGFloat alpha) {
    return (__bridge id)[UIColor.blackColor colorWithAlphaComponent:alpha].CGColor;
}

@interface FractalLogCell : UITableViewCell
@property (nonatomic) UILabel *message;
@property (nonatomic) NSLayoutConstraint *textInset;
@property (nonatomic) NSLayoutConstraint *indicatorBaseline;
@property (nonatomic) UIView *indicatorSlot;
@property (nonatomic) UIImageView *checkmark;
@property (nonatomic) FractalHelixView *helix;
@property (nonatomic) UIImageView *softMessage;
@property (nonatomic) UIImageView *blurredMessage;
@property (nonatomic) CAGradientLayer *sharpMask;
@property (nonatomic) CGRect viewport;
@property (nonatomic) FractalLogEdge topBlend;
@property (nonatomic) FractalLogEdge bottomBlend;
@property (nonatomic) CGFloat maskTopRatio;
@property (nonatomic) CGFloat maskBottomRatio;
@property (nonatomic) CGFloat maskTopStrength;
@property (nonatomic) CGFloat maskBottomStrength;
@property (nonatomic) CGSize rasterSize;
@property (nonatomic) UIFont *rasterFont;
@property (nonatomic) NSUInteger rasterRevision;
@property (nonatomic) NSOperation *rasterOperation;
@property (nonatomic) CFTimeInterval rasterReadyTime;
@property (nonatomic, copy) void (^rasterReady)(void);
- (BOOL)isBlendingRaster;
- (void)prepareSoftGlyphs;
- (void)detachBlurredGlyphs;
- (void)showLine:(FractalLogLine *)line pending:(BOOL)pending animating:(BOOL)animating;
- (void)animateArrival;
- (void)cancelPendingBlur;
- (void)updateBlurForViewport:(CGRect)viewport top:(FractalLogEdge)top bottom:(FractalLogEdge)bottom;
@end

@implementation FractalLogCell

static const CGFloat LogBlurPadding = 24;

static NSCache<NSArray *, NSArray<UIImage *> *> *LogBlurCache(void) {
    static NSCache<NSArray *, NSArray<UIImage *> *> *cache;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        cache = [[NSCache alloc] init];
        cache.name = @"Fractal log glyphs";
        cache.countLimit = 96;
        cache.totalCostLimit = 12 * 1024 * 1024;
    });
    return cache;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.backgroundColor = UIColor.clearColor;
        self.contentView.backgroundColor = UIColor.clearColor;
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.isAccessibilityElement = YES;

        self.message = [[UILabel alloc] init];
        ConfigureLogLabel(self.message);
        self.message.font = FractalLogFont(self.traitCollection);
        self.message.adjustsFontForContentSizeCategory = YES;
        self.message.translatesAutoresizingMaskIntoConstraints = NO;
        [self.contentView addSubview:self.message];
        self.textInset = [self.message.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor];

        self.softMessage = [[UIImageView alloc] init];
        self.blurredMessage = [[UIImageView alloc] init];
        for (UIImageView *raster in @[self.softMessage, self.blurredMessage]) {
            raster.hidden = YES;
            raster.accessibilityElementsHidden = YES;
            raster.userInteractionEnabled = NO;
        }

        self.indicatorSlot = [[UIView alloc] init];
        self.indicatorSlot.translatesAutoresizingMaskIntoConstraints = NO;
        [self.contentView addSubview:self.indicatorSlot];
        self.indicatorBaseline = [self.indicatorSlot.centerYAnchor constraintEqualToAnchor:self.message.firstBaselineAnchor
                                                                                  constant:-self.message.font.capHeight / 2];
        self.checkmark = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"checkmark"
                                                                    withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:10.5
                                                                                                                               weight:UIImageSymbolWeightMedium]]];
        self.checkmark.tintColor = [UIColor.whiteColor colorWithAlphaComponent:0.72];
        self.checkmark.contentMode = UIViewContentModeCenter;
        self.checkmark.translatesAutoresizingMaskIntoConstraints = NO;
        [self.indicatorSlot addSubview:self.checkmark];

        [NSLayoutConstraint activateConstraints:@[
            self.textInset,
            [self.message.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-LogTextPadding],
            [self.message.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:1],
            [self.message.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-1],
            self.indicatorBaseline,
            [self.indicatorSlot.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:2],
            [self.indicatorSlot.widthAnchor constraintEqualToConstant:22],
            [self.indicatorSlot.heightAnchor constraintEqualToConstant:16],
            [self.checkmark.centerXAnchor constraintEqualToAnchor:self.indicatorSlot.centerXAnchor],
            [self.checkmark.centerYAnchor constraintEqualToAnchor:self.indicatorSlot.centerYAnchor],
            [self.checkmark.widthAnchor constraintEqualToAnchor:self.indicatorSlot.widthAnchor],
            [self.checkmark.heightAnchor constraintEqualToAnchor:self.indicatorSlot.heightAnchor]
        ]];
    }
    return self;
}

- (void)dealloc {
    [_rasterOperation cancel];
}

- (void)prepareForReuse {
    [super prepareForReuse];
    [self.contentView.layer removeAllAnimations];
    self.contentView.alpha = 1;
    [self.rasterOperation cancel];
    self.rasterOperation = nil;
    self.rasterRevision++;
    self.rasterSize = CGSizeZero;
    self.rasterReadyTime = 0;
    self.softMessage.image = nil;
    self.blurredMessage.image = nil;
    [self detachBlurredGlyphs];
    [self updateBlurForViewport:CGRectZero top:(FractalLogEdge){0} bottom:(FractalLogEdge){0}];
    self.helix.animating = NO;
    self.helix.hidden = YES;
}

- (void)addHelixIfNeeded {
    if (self.helix) {
        return;
    }
    self.helix = [[FractalHelixView alloc] initWithFrame:CGRectZero];
    self.helix.transform = CGAffineTransformMakeScale(0.82, 0.82);
    self.helix.translatesAutoresizingMaskIntoConstraints = NO;
    [self.indicatorSlot addSubview:self.helix];
    [NSLayoutConstraint activateConstraints:@[
        [self.helix.centerXAnchor constraintEqualToAnchor:self.indicatorSlot.centerXAnchor],
        [self.helix.centerYAnchor constraintEqualToAnchor:self.indicatorSlot.centerYAnchor],
        [self.helix.widthAnchor constraintEqualToAnchor:self.indicatorSlot.widthAnchor],
        [self.helix.heightAnchor constraintEqualToAnchor:self.indicatorSlot.heightAnchor]
    ]];
}

- (void)showLine:(FractalLogLine *)line pending:(BOOL)pending animating:(BOOL)animating {
    BOOL step = line.kind != FractalLogKindInfo;
    BOOL hasIndicator = step && !line.isContinuation;
    BOOL active = hasIndicator && pending;
    if (active) {
        [self addHelixIfNeeded];
    }
    self.message.text = line.text;
    self.message.textColor = [UIColor.whiteColor colorWithAlphaComponent:step ? 1 : 0.86];
    self.textInset.constant = LogTextInset(line);
    self.checkmark.hidden = !hasIndicator || active;
    self.helix.hidden = !active;
    self.helix.animating = active && animating;
    self.accessibilityLabel = line.text;
    self.accessibilityValue = hasIndicator ? (active ? @"In progress" : @"Complete") : nil;
}

- (void)layoutSubviews {
    self.indicatorBaseline.constant = -self.message.font.capHeight / 2;
    [super layoutSubviews];
}

- (void)updateBlurForViewport:(CGRect)viewport top:(FractalLogEdge)top bottom:(FractalLogEdge)bottom {
    self.viewport = viewport;
    self.topBlend = top;
    self.bottomBlend = bottom;
    if (top.strength > 0 || bottom.strength > 0) {
        [self prepareSoftGlyphs];
    }
    [self positionBlurMasks];
}

- (void)positionBlurMasks {
    CGFloat height = CGRectGetHeight(self.viewport);
    CGFloat readiness = self.rasterReadyTime > 0 && !UIAccessibilityIsReduceMotionEnabled() ?
        MIN(1, MAX(0, (CACurrentMediaTime() - self.rasterReadyTime) / 0.15)) : 1;
    readiness = readiness * readiness * (3 - 2 * readiness);
    CGFloat topStrength = self.topBlend.strength * readiness;
    CGFloat bottomStrength = self.bottomBlend.strength * readiness;
    if (!self.blurredMessage.image || height <= 0 || (topStrength <= 0 && bottomStrength <= 0)) {
        [CATransaction begin];
        [CATransaction setDisableActions:YES];
        self.message.layer.mask = nil;
        self.softMessage.hidden = YES;
        self.blurredMessage.hidden = YES;
        [CATransaction commit];
        return;
    }

    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    CGFloat topRatio = self.topBlend.width / height;
    CGFloat bottomRatio = self.bottomBlend.width / height;
    if (!self.sharpMask) {
        self.sharpMask = [CAGradientLayer layer];
        self.sharpMask.startPoint = CGPointMake(0.5, 0);
        self.sharpMask.endPoint = CGPointMake(0.5, 1);
    }
    if (!self.sharpMask.locations || self.maskTopRatio != topRatio || self.maskBottomRatio != bottomRatio ||
        self.maskTopStrength != topStrength || self.maskBottomStrength != bottomStrength) {
        self.maskTopRatio = topRatio;
        self.maskBottomRatio = bottomRatio;
        self.maskTopStrength = topStrength;
        self.maskBottomStrength = bottomStrength;
        NSArray<NSNumber *> *stops = @[@0, @(topRatio * 0.14), @(topRatio * 0.48), @(topRatio), @(1 - bottomRatio),
                                       @(1 - bottomRatio * 0.48), @(1 - bottomRatio * 0.14), @1];
        id solid = LogMaskColor(1);
        id topSharp = LogMaskColor(1 - topStrength);
        id bottomSharp = LogMaskColor(1 - bottomStrength);
        self.sharpMask.locations = stops;
        self.sharpMask.colors = @[topSharp, topSharp, topSharp, solid, solid, bottomSharp, bottomSharp, bottomSharp];
    }
    CGFloat y = CGRectGetMinY(self.viewport);
    self.sharpMask.frame = CGRectMake(0, y - CGRectGetMinY(self.message.frame), CGRectGetWidth(self.message.bounds), height);
    self.message.layer.mask = self.sharpMask;
    self.softMessage.alpha = readiness;
    self.blurredMessage.alpha = readiness;
    self.softMessage.hidden = NO;
    self.blurredMessage.hidden = NO;
    [CATransaction commit];
}

- (void)detachBlurredGlyphs {
    [self.softMessage removeFromSuperview];
    [self.blurredMessage removeFromSuperview];
}

- (BOOL)isBlendingRaster {
    return self.blurredMessage.image && self.rasterReadyTime > 0 && !UIAccessibilityIsReduceMotionEnabled() &&
        CACurrentMediaTime() - self.rasterReadyTime < 0.15 && (self.topBlend.strength > 0 || self.bottomBlend.strength > 0);
}

- (void)cancelPendingBlur {
    if (!self.rasterOperation) return;
    [self.rasterOperation cancel];
    self.rasterOperation = nil;
    self.rasterRevision++;
    self.rasterSize = CGSizeZero;
}

- (void)prepareSoftGlyphs {
    CGSize size = self.message.bounds.size;
    UIFont *font = self.message.font;
    if (size.width <= 0 || size.height <= 0 ||
        (CGSizeEqualToSize(size, self.rasterSize) && [font isEqual:self.rasterFont])) {
        return;
    }
    [self.rasterOperation cancel];
    self.rasterSize = size;
    self.rasterReadyTime = 0;
    self.rasterFont = font;
    NSUInteger revision = ++self.rasterRevision;
    self.softMessage.image = nil;
    self.blurredMessage.image = nil;

    NSMutableParagraphStyle *paragraph = [[NSMutableParagraphStyle alloc] init];
    paragraph.alignment = self.message.textAlignment;
    paragraph.lineBreakMode = self.message.lineBreakMode;
    paragraph.lineBreakStrategy = self.message.lineBreakStrategy;
    NSAttributedString *text = [[NSAttributedString alloc] initWithString:self.message.text ?: @""
                                                                attributes:@{
        NSFontAttributeName: font,
        NSForegroundColorAttributeName: self.message.textColor,
        NSParagraphStyleAttributeName: paragraph
    }];
    CGRect textBounds = [self.message textRectForBounds:self.message.bounds limitedToNumberOfLines:0];
    CGSize padded = CGSizeMake(size.width + LogBlurPadding * 2, size.height + LogBlurPadding * 2);

    static NSOperationQueue *queue;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        queue = [[NSOperationQueue alloc] init];
        queue.name = @"io.shyalice.fractal.glyph-blur";
        queue.qualityOfService = NSQualityOfServiceUserInitiated;
        queue.maxConcurrentOperationCount = 1;
    });
    NSCache<NSArray *, NSArray<UIImage *> *> *cache = LogBlurCache();
    NSArray *key = @[text.string, font, self.message.textColor,
                     [NSValue valueWithCGSize:size], [NSValue valueWithCGRect:textBounds]];
    NSArray<UIImage *> *cached = [cache objectForKey:key];
    if (cached) {
        self.rasterOperation = nil;
        self.softMessage.image = cached[0];
        self.blurredMessage.image = cached[1];
        self.rasterReadyTime = CACurrentMediaTime();
        return;
    }
    NSBlockOperation *operation = [[NSBlockOperation alloc] init];
    self.rasterOperation = operation;
    __weak NSBlockOperation *weakOperation = operation;
    __weak FractalLogCell *weakCell = self;
    [operation addExecutionBlock:^{
        if (weakOperation.isCancelled) {
            return;
        }
        UIGraphicsImageRendererFormat *format = [UIGraphicsImageRendererFormat preferredFormat];
        format.scale = size.height > font.lineHeight * 10 ? 1 : 1.5;
        format.opaque = NO;
        format.preferredRange = UIGraphicsImageRendererFormatRangeStandard;
        UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:padded format:format];
        UIImage *glyphs = [renderer imageWithActions:^(UIGraphicsImageRendererContext *context) {
            CGRect box = CGRectMake(LogBlurPadding, LogBlurPadding + CGRectGetMinY(textBounds), size.width, size.height);
            [text drawWithRect:box options:NSStringDrawingUsesLineFragmentOrigin | NSStringDrawingUsesFontLeading context:nil];
        }];
        static CIContext *context;
        if (!context) {
            context = [CIContext contextWithOptions:@{kCIContextCacheIntermediates: @NO,
                                                       kCIContextPriorityRequestLow: @YES}];
        }
        CIImage *input = [[CIImage alloc] initWithCGImage:glyphs.CGImage];
        NSMutableArray<UIImage *> *rasters = [NSMutableArray arrayWithCapacity:2];
        for (NSNumber *radius in @[@2.3, @7.5]) {
            if (weakOperation.isCancelled) {
                return;
            }
            CIImage *blur = [input imageByApplyingGaussianBlurWithSigma:radius.doubleValue * glyphs.scale];
            CGImageRef result = [context createCGImage:blur fromRect:input.extent];
            if (!result) {
                return;
            }
            [rasters addObject:[UIImage imageWithCGImage:result scale:glyphs.scale orientation:UIImageOrientationUp]];
            CGImageRelease(result);
        }
        if (weakOperation.isCancelled) return;
        NSUInteger cost = 0;
        for (UIImage *image in rasters) {
            cost += CGImageGetBytesPerRow(image.CGImage) * CGImageGetHeight(image.CGImage);
        }
        [cache setObject:[rasters copy] forKey:key cost:cost];
        dispatch_async(dispatch_get_main_queue(), ^{
            FractalLogCell *cell = weakCell;
            if (cell && revision == cell.rasterRevision && CGSizeEqualToSize(size, cell.message.bounds.size)) {
                cell.rasterOperation = nil;
                cell.softMessage.image = rasters[0];
                cell.blurredMessage.image = rasters[1];
                cell.rasterReadyTime = CACurrentMediaTime();
                [cell positionBlurMasks];
                if (cell.rasterReady) cell.rasterReady();
            }
        });
    }];
    [queue addOperation:operation];
}

- (void)animateArrival {
    self.contentView.alpha = 0.22;
    [UIView animateWithDuration:0.24 delay:0
                        options:UIViewAnimationOptionCurveEaseOut | UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        self.contentView.alpha = 1;
    } completion:nil];
}

@end

@interface FractalRunView () <UITableViewDataSource, UITableViewDelegate>
@property (nonatomic) CAGradientLayer *shade;
@property (nonatomic) UILabel *status;
@property (nonatomic) UILabel *readyStatus;
@property (nonatomic) BOOL previewComplete;
@property (nonatomic) FractalHelixView *helix;
@property (nonatomic) UIView *logViewport;
@property (nonatomic) CAGradientLayer *logOpacity;
@property (nonatomic) UIView *softGlyphs;
@property (nonatomic) UIView *strongGlyphs;
@property (nonatomic) CAGradientLayer *softGlyphMask;
@property (nonatomic) CAGradientLayer *strongGlyphMask;
@property (nonatomic) UITableView *logTable;
@property (nonatomic) UILabel *measuringLabel;
@property (nonatomic) UIButton *latestButton;
@property (nonatomic) NSMutableArray<FractalLogLine *> *lines;
@property (nonatomic) NSUInteger activeLine;
@property (nonatomic) BOOL followsLatest;
@property (nonatomic) BOOL latestVisible;
@property (nonatomic) BOOL browsingLogs;
@property (nonatomic) BOOL jumpingToLatest;
@property (nonatomic) BOOL logMenuVisible;
@property (nonatomic) NSUInteger firstArrivingLine;
@property (nonatomic) BOOL revealingArrivals;
@property (nonatomic) UIUpdateLink *logUpdateLink;
@property (nonatomic) NSTimeInterval lastUpdateTime;
@property (nonatomic) BOOL liveScrolling;
@property (nonatomic) BOOL advancingLogFrame;
@property (nonatomic) BOOL wantsTopEdge;
@property (nonatomic) BOOL wantsBottomEdge;
@property (nonatomic) CGFloat topProgress;
@property (nonatomic) CGFloat bottomProgress;
@property (nonatomic) CGFloat topFalloff;
@property (nonatomic) CGFloat bottomFalloff;
@property (nonatomic) CGFloat arrangedTopStrength;
@property (nonatomic) CGFloat arrangedBottomStrength;
@property (nonatomic) CGRect arrangedViewport;
@property (nonatomic) BOOL glyphEdgesWereVisible;
@end

@implementation FractalRunView

static NSString *const FractalLogCellIdentifier = @"FractalLogCell";

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.layer.cornerCurve = kCACornerCurveContinuous;
        self.layer.cornerRadius = 35;
        self.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
        self.clipsToBounds = YES;

        self.shade = [CAGradientLayer layer];
        self.shade.colors = @[
            (id)[UIColor.blackColor colorWithAlphaComponent:0.14].CGColor,
            (id)[UIColor.blackColor colorWithAlphaComponent:0.21].CGColor
        ];
        [self.layer addSublayer:self.shade];

        self.status = [[UILabel alloc] init];
        self.status.text = @"Injecting";
        self.status.textColor = UIColor.whiteColor;
        self.status.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
        self.status.accessibilityTraits |= UIAccessibilityTraitHeader;
        [self addSubview:self.status];

        self.readyStatus = [[UILabel alloc] init];
        self.readyStatus.text = @"Keep app open";
        self.readyStatus.textColor = self.status.textColor;
        self.readyStatus.font = self.status.font;
        self.readyStatus.textAlignment = NSTextAlignmentCenter;
        self.readyStatus.accessibilityTraits |= UIAccessibilityTraitHeader;
        self.readyStatus.isAccessibilityElement = NO;
        self.readyStatus.alpha = 0;
        [self addSubview:self.readyStatus];

        self.helix = [[FractalHelixView alloc] initWithFrame:CGRectZero];
        [self addSubview:self.helix];
        __weak typeof(self) weakSelf = self;
        self.logUpdateLink = [UIUpdateLink updateLinkForView:self actionHandler:^(UIUpdateLink *link, UIUpdateInfo *info) {
            [weakSelf advanceLogFrame:info.modelTime];
        }];
        self.logUpdateLink.requiresContinuousUpdates = YES;

        self.lines = [NSMutableArray array];
        self.activeLine = NSNotFound;
        self.followsLatest = YES;
        self.logTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        self.logTable.backgroundColor = UIColor.clearColor;
        self.logTable.separatorStyle = UITableViewCellSeparatorStyleNone;
        self.logTable.allowsSelection = NO;
        self.logTable.alwaysBounceVertical = NO;
        self.logTable.rowHeight = UITableViewAutomaticDimension;
        self.logTable.estimatedRowHeight = 0;
        self.logTable.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        self.logTable.contentInset = UIEdgeInsetsMake(2, 0, 5, 0);
        self.logTable.indicatorStyle = UIScrollViewIndicatorStyleWhite;
        self.logTable.dataSource = self;
        self.logTable.delegate = self;
        self.logTable.accessibilityLabel = @"Session logs";
        self.measuringLabel = [[UILabel alloc] init];
        ConfigureLogLabel(self.measuringLabel);
        [self.logTable registerClass:FractalLogCell.class forCellReuseIdentifier:FractalLogCellIdentifier];
        self.logOpacity = [CAGradientLayer layer];
        self.logViewport = [[UIView alloc] init];
        self.logViewport.layer.mask = self.logOpacity;
        self.logTable.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [self.logViewport addSubview:self.logTable];
        self.softGlyphs = [[UIView alloc] init];
        self.strongGlyphs = [[UIView alloc] init];
        self.softGlyphMask = [CAGradientLayer layer];
        self.strongGlyphMask = [CAGradientLayer layer];
        self.softGlyphs.layer.mask = self.softGlyphMask;
        self.strongGlyphs.layer.mask = self.strongGlyphMask;
        for (UIView *overlay in @[self.softGlyphs, self.strongGlyphs]) {
            overlay.userInteractionEnabled = NO;
            overlay.accessibilityElementsHidden = YES;
            [self.logViewport addSubview:overlay];
        }
        [self addSubview:self.logViewport];

        UIButtonConfiguration *latest = [UIButtonConfiguration plainButtonConfiguration];
        latest.buttonSize = UIButtonConfigurationSizeSmall;
        latest.image = [UIImage systemImageNamed:@"arrow.down"];
        latest.title = @"Latest";
        latest.imagePadding = 4;
        latest.baseForegroundColor = UIColor.whiteColor;
        self.latestButton = [UIButton buttonWithConfiguration:latest primaryAction:nil];
        self.latestButton.accessibilityLabel = @"Jump to latest logs";
        self.latestButton.hidden = YES;
        self.latestButton.alpha = 0;
        [self.latestButton addTarget:self action:@selector(jumpToLatest) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:self.latestButton];
    }
    return self;
}

- (void)setActionTop:(CGFloat)actionTop {
    if (_actionTop == actionTop) {
        return;
    }
    _actionTop = actionTop;
    [self setNeedsLayout];
}

- (CAFrameRateRange)logAnimationFrameRate {
    return self.behindCard ? CAFrameRateRangeMake(30, 30, 30) : CAFrameRateRangeDefault;
}

- (void)setBehindCard:(BOOL)behindCard {
    if (_behindCard == behindCard) return;
    _behindCard = behindCard;
    self.logUpdateLink.preferredFrameRateRange = [self logAnimationFrameRate];
    if (behindCard) {
        self.revealingArrivals = NO;
        for (FractalLogCell *cell in self.logTable.visibleCells) {
            [cell cancelPendingBlur];
            [cell updateBlurForViewport:CGRectZero top:(FractalLogEdge){0} bottom:(FractalLogEdge){0}];
            [cell detachBlurredGlyphs];
        }
        self.glyphEdgesWereVisible = NO;
    } else {
        self.arrangedViewport = CGRectZero;
        [self updateLogEdges];
    }
}

- (void)setActive:(BOOL)active {
    if (_active == active) return;
    _active = active;
    self.helix.animating = active && !self.previewComplete;
    if (!active) {
        [self stopLiveScroll];
        self.logUpdateLink.enabled = NO;
        self.lastUpdateTime = 0;
        if (self.jumpingToLatest) {
            self.jumpingToLatest = NO;
            [self.logTable stopScrollingAndZooming];
        }
    }
    for (FractalLogCell *cell in self.logTable.visibleCells) {
        NSIndexPath *indexPath = [self.logTable indexPathForCell:cell];
        cell.helix.animating = active && indexPath && (NSUInteger)indexPath.row == self.activeLine;
        if (!active) [cell cancelPendingBlur];
    }
    if (active && self.followsLatest) [self scrollToLatestImmediately];
    [self updateLogEdges];
}

- (void)setKeepsRunning:(BOOL)keepRunning {
    self.readyStatus.text = keepRunning ? @"Injected" : @"Keep app open";
}

- (void)setPreviewComplete:(BOOL)complete animated:(BOOL)animated {
    self.previewComplete = complete;
    if (!complete) self.helix.animating = self.isActive;
    self.status.isAccessibilityElement = !complete;
    self.readyStatus.isAccessibilityElement = complete;
    NSTimeInterval duration = animated && self.isActive && !UIAccessibilityIsReduceMotionEnabled() ? 0.30 : 0;
    [UIView animateWithDuration:duration delay:0
                        options:UIViewAnimationOptionCurveEaseInOut | UIViewAnimationOptionBeginFromCurrentState |
                                UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        self.status.alpha = self.helix.alpha = complete ? 0 : 1;
        self.readyStatus.alpha = complete ? 1 : 0;
    } completion:^(BOOL finished) {
        if (self.previewComplete) self.helix.animating = NO;
    }];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.bounds.size.width;
    CGFloat inset = MAX(10, (width - 660) / 2);
    CGFloat statusY = self.actionTop < 210 ? 11 : 15;
    CGSize titleSize = self.status.intrinsicContentSize;
    CGFloat helixWidth = 26;
    CGFloat statusGap = 9;
    CGFloat statusX = (width - titleSize.width - helixWidth - statusGap) / 2;
    self.helix.frame = CGRectMake(statusX, statusY, helixWidth, 25);
    self.status.frame = CGRectMake(CGRectGetMaxX(self.helix.frame) + statusGap, statusY, titleSize.width, 25);
    self.readyStatus.frame = CGRectMake(inset, statusY, MAX(0, width - inset * 2), 25);
    CGSize latestSize = self.latestButton.intrinsicContentSize;
    self.latestButton.frame = CGRectMake(width - inset - latestSize.width, statusY + (25 - latestSize.height) / 2,
                                          latestSize.width, latestSize.height);

    CGFloat logTop = CGRectGetMaxY(self.status.frame) + 10;
    CGFloat logHeight = MAX(0, self.actionTop - logTop - 8);
    CGSize oldSize = self.logTable.bounds.size;
    self.logViewport.frame = CGRectMake(inset, logTop, MAX(0, width - inset * 2), logHeight);
    self.logTable.frame = self.logViewport.bounds;
    self.softGlyphs.frame = self.logViewport.bounds;
    self.strongGlyphs.frame = self.logViewport.bounds;
    BOOL widthChanged = oldSize.width != self.logTable.bounds.size.width;
    UIFont *font = FractalLogFont(self.traitCollection);
    BOOL fontChanged = ![self.measuringLabel.font isEqual:font];
    if (widthChanged || fontChanged) {
        self.measuringLabel.font = font;
        [self.logTable reloadData];
    }
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    self.shade.frame = self.bounds;
    [CATransaction commit];

    if (self.followsLatest && !self.jumpingToLatest && (fontChanged || !CGSizeEqualToSize(oldSize, self.logTable.bounds.size))) {
        [self scrollToLatestImmediately];
    }
    [self updateLogEdges];
    [self updateLatestButtonAnimated:NO];
}

- (void)resetLogs {
    if (self.jumpingToLatest) {
        self.jumpingToLatest = NO;
        [self.logTable stopScrollingAndZooming];
    }
    [self.lines removeAllObjects];
    self.activeLine = NSNotFound;
    [self stopLiveScroll];
    self.logUpdateLink.enabled = NO;
    self.lastUpdateTime = 0;
    for (FractalLogCell *cell in self.logTable.visibleCells) [cell cancelPendingBlur];
    [LogBlurCache() removeAllObjects];
    self.wantsTopEdge = NO;
    self.wantsBottomEdge = NO;
    self.browsingLogs = NO;
    self.logMenuVisible = NO;
    self.topProgress = 0;
    self.bottomProgress = 0;
    self.revealingArrivals = NO;
    [self setFollowState:YES animated:NO];
    [self.logTable reloadData];
    [self.logTable setContentOffset:CGPointMake(0, -self.logTable.adjustedContentInset.top) animated:NO];
    [self updateLogEdges];
}

- (void)appendLogEntries:(NSArray<FractalLogEntry *> *)entries {
    if (entries.count == 0) {
        return;
    }
    NSUInteger previousActive = self.activeLine;
    self.firstArrivingLine = self.lines.count;
    BOOL animateScroll = self.followsLatest && !self.jumpingToLatest && self.isActive &&
                         !UIAccessibilityIsReduceMotionEnabled();
    self.revealingArrivals = animateScroll && !self.behindCard;
    NSMutableArray<NSIndexPath *> *inserted = [NSMutableArray array];
    for (FractalLogEntry *entry in entries) {
        if (entry.kind != FractalLogKindInfo) {
            self.activeLine = entry.kind == FractalLogKindStep ? self.lines.count : NSNotFound;
        }
        NSArray<NSString *> *fragments = [entry displayFragments];
        [fragments enumerateObjectsUsingBlock:^(NSString *text, NSUInteger index, BOOL *stop) {
            FractalLogLine *line = [[FractalLogLine alloc] init];
            line.text = text;
            line.entry = entry;
            line.kind = entry.kind;
            line.continuation = index > 0;
            [inserted addObject:[NSIndexPath indexPathForRow:(NSInteger)self.lines.count inSection:0]];
            [self.lines addObject:line];
        }];
    }

    CGPoint previousOffset = self.logTable.contentOffset;
    [UIView performWithoutAnimation:^{
        [self.logTable insertRowsAtIndexPaths:inserted withRowAnimation:UITableViewRowAnimationNone];
        [self.logTable layoutIfNeeded];
        if (animateScroll && !CGPointEqualToPoint(previousOffset, self.logTable.contentOffset)) {
            [self.logTable setContentOffset:previousOffset animated:NO];
        }
    }];

    if (previousActive != NSNotFound && self.activeLine != previousActive) {
        NSIndexPath *indexPath = [NSIndexPath indexPathForRow:(NSInteger)previousActive inSection:0];
        FractalLogCell *previous = [self.logTable cellForRowAtIndexPath:indexPath];
        [previous showLine:self.lines[previousActive] pending:NO animating:NO];
    }
    if (self.followsLatest && !self.jumpingToLatest) {
        if (animateScroll) {
            if (self.revealingArrivals) {
                for (FractalLogCell *cell in self.logTable.visibleCells) {
                    [self introduceCell:cell atIndexPath:[self.logTable indexPathForCell:cell]];
                }
            }
            [self stopLiveScroll];
            [self followLatestAfterLayout];
        } else {
            [self scrollToLatestImmediately];
        }
    }
    [self updateLogEdges];
    [self updateLatestButtonAnimated:!UIAccessibilityIsReduceMotionEnabled()];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.lines.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    FractalLogLine *line = self.lines[(NSUInteger)indexPath.row];
    CGFloat width = CGRectGetWidth(tableView.bounds) - LogTextInset(line) - LogTextPadding;
    UIFont *font = self.measuringLabel.font;
    if (width <= 0) {
        return ceil(font.lineHeight) + 2;
    }
    if (line.measuredWidth != width || line.measuredPointSize != font.pointSize) {
        self.measuringLabel.text = line.text;
        CGSize size = [self.measuringLabel sizeThatFits:CGSizeMake(width, CGFLOAT_MAX)];
        line.measuredWidth = width;
        line.measuredPointSize = font.pointSize;
        line.measuredHeight = ceil(MAX(size.height, font.lineHeight)) + 2;
    }
    return line.measuredHeight;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    FractalLogCell *cell = [tableView dequeueReusableCellWithIdentifier:FractalLogCellIdentifier forIndexPath:indexPath];
    __weak typeof(self) weakSelf = self;
    cell.rasterReady = ^{ [weakSelf updateLogEdges]; };
    NSUInteger index = (NSUInteger)indexPath.row;
    [cell showLine:self.lines[index] pending:index == self.activeLine animating:self.isActive];
    return cell;
}

- (UIContextMenuConfiguration *)tableView:(UITableView *)tableView
    contextMenuConfigurationForRowAtIndexPath:(NSIndexPath *)indexPath point:(CGPoint)point {
    if ((NSUInteger)indexPath.row >= self.lines.count) {
        return nil;
    }
    FractalLogEntry *entry = self.lines[(NSUInteger)indexPath.row].entry;
    __weak typeof(self) weakSelf = self;
    return [UIContextMenuConfiguration configurationWithIdentifier:nil previewProvider:nil
                                                   actionProvider:^UIMenu *(NSArray<UIMenuElement *> *suggestedActions) {
        UIAction *copy = [UIAction actionWithTitle:@"Copy Entry" image:[UIImage systemImageNamed:@"doc.on.doc"]
                                       identifier:nil handler:^(__kindof UIAction *action) {
            UIPasteboard.generalPasteboard.string = entry.message;
            UIAccessibilityPostNotification(UIAccessibilityAnnouncementNotification, @"Log entry copied");
        }];
        UIAction *select = [UIAction actionWithTitle:@"Select Text" image:[UIImage systemImageNamed:@"text.cursor"]
                                         identifier:nil handler:^(__kindof UIAction *action) {
            void (^callback)(FractalLogEntry *) = weakSelf.selectLogEntry;
            if (callback) {
                callback(entry);
            }
        }];
        UIAction *all = [UIAction actionWithTitle:@"Select from All Logs" image:[UIImage systemImageNamed:@"text.alignleft"]
                                      identifier:nil handler:^(__kindof UIAction *action) {
            void (^callback)(FractalLogEntry *) = weakSelf.selectLogEntry;
            if (callback) {
                callback(nil);
            }
        }];
        return [UIMenu menuWithTitle:@"" children:@[copy, select, all]];
    }];
}

- (void)tableView:(UITableView *)tableView willDisplayContextMenuWithConfiguration:(UIContextMenuConfiguration *)configuration
         animator:(id<UIContextMenuInteractionAnimating>)animator {
    self.logMenuVisible = YES;
    self.jumpingToLatest = NO;
    self.browsingLogs = NO;
    [tableView stopScrollingAndZooming];
    [self setFollowState:NO];
    [self updateLogEdges];
}

- (void)tableView:(UITableView *)tableView willEndContextMenuInteractionWithConfiguration:(UIContextMenuConfiguration *)configuration
         animator:(id<UIContextMenuInteractionAnimating>)animator {
    self.logMenuVisible = NO;
}

- (void)tableView:(UITableView *)tableView didEndDisplayingCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    FractalLogCell *logCell = (FractalLogCell *)cell;
    logCell.helix.animating = NO;
    [logCell cancelPendingBlur];
    [logCell detachBlurredGlyphs];
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    [self introduceCell:(FractalLogCell *)cell atIndexPath:indexPath];
}

- (void)introduceCell:(FractalLogCell *)cell atIndexPath:(NSIndexPath *)indexPath {
    if (!indexPath || !self.revealingArrivals || !self.followsLatest || !self.isActive || UIAccessibilityIsReduceMotionEnabled()) {
        return;
    }
    NSUInteger index = (NSUInteger)indexPath.row;
    if (index >= self.firstArrivingLine && index < self.lines.count && !self.lines[index].introduced) {
        FractalLogLine *line = self.lines[index];
        line.introduced = YES;
        if (line.measuredHeight <= cell.message.font.lineHeight * 3 + 2) [cell animateArrival];
    }
}

- (void)setFollowState:(BOOL)following {
    [self setFollowState:following animated:!UIAccessibilityIsReduceMotionEnabled()];
}

- (void)setFollowState:(BOOL)following animated:(BOOL)animated {
    self.followsLatest = following;
    if (!following) {
        [self stopLiveScroll];
        self.revealingArrivals = NO;
    }
    [self updateLatestButtonAnimated:animated];
}

- (void)updateLatestButtonAnimated:(BOOL)animated {
    CGFloat distance = [self latestOffset] - self.logTable.contentOffset.y;
    CGFloat threshold = self.latestVisible ? 16 : 38;
    BOOL visible = !self.followsLatest && distance > threshold;
    if (visible == self.latestVisible) {
        return;
    }
    self.latestVisible = visible;
    if (visible) {
        self.latestButton.hidden = NO;
    }
    self.latestButton.userInteractionEnabled = visible;
    [UIView animateWithDuration:animated ? 0.24 : 0 delay:0
                        options:UIViewAnimationOptionCurveEaseInOut | UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        self.latestButton.alpha = visible ? 1 : 0;
    } completion:^(BOOL finished) {
        if (!self.latestVisible) {
            self.latestButton.hidden = YES;
        }
    }];
}

- (void)updateLogEdges {
    if (!self.isActive || !self.window) return;
    CGFloat offset = self.logTable.contentOffset.y;
    CGFloat distanceFromTop = offset + self.logTable.adjustedContentInset.top;
    CGFloat distanceToBottom = [self latestOffset] - offset;
    self.wantsTopEdge = distanceFromTop > (self.wantsTopEdge ? 0.5 : 4);
    self.wantsBottomEdge = !self.followsLatest && distanceToBottom > (self.wantsBottomEdge ? 0.5 : 4);

    if (UIAccessibilityIsReduceMotionEnabled()) {
        self.topProgress = self.wantsTopEdge ? 1 : 0;
        self.bottomProgress = self.wantsBottomEdge ? 1 : 0;
    }
    [self applyLogEdges];
    [self updateLogAnimationLink];
}

- (BOOL)edgeAnimationIsNeeded {
    if (self.topProgress != (self.wantsTopEdge ? 1 : 0) || self.bottomProgress != (self.wantsBottomEdge ? 1 : 0)) return YES;
    if (self.behindCard) return NO;
    for (FractalLogCell *cell in self.logTable.visibleCells) {
        if ([cell isBlendingRaster]) return YES;
    }
    return NO;
}

- (void)updateLogAnimationLink {
    BOOL needsUpdates = self.isActive && self.window && (self.liveScrolling || [self edgeAnimationIsNeeded]);
    if (self.logUpdateLink.isEnabled != needsUpdates) self.logUpdateLink.enabled = needsUpdates;
    if (!needsUpdates) self.lastUpdateTime = 0;
}

- (void)advanceLogFrame:(NSTimeInterval)modelTime {
    NSTimeInterval elapsed = self.lastUpdateTime > 0 ? modelTime - self.lastUpdateTime : 1.0 / 60.0;
    self.lastUpdateTime = modelTime;
    NSTimeInterval interval = MIN(1.0 / 30.0, MAX(0, elapsed));
    CGFloat step = interval / 0.22;
    self.topProgress = self.wantsTopEdge ? MIN(1, self.topProgress + step) : MAX(0, self.topProgress - step);
    self.bottomProgress = self.wantsBottomEdge ? MIN(1, self.bottomProgress + step) : MAX(0, self.bottomProgress - step);

    if (self.liveScrolling) {
        self.advancingLogFrame = YES;
        [self advanceLiveScroll:interval];
        self.advancingLogFrame = NO;
    }
    [self updateLogEdges];
}

- (void)applyLogEdges {
    CGRect viewport = self.logViewport.frame;
    if (CGRectIsEmpty(viewport)) {
        self.arrangedViewport = CGRectZero;
        return;
    }
    CGFloat edgeLimit = CGRectGetHeight(viewport) * 0.34;
    CGFloat topProgress = self.topProgress;
    CGFloat bottomProgress = self.bottomProgress;
    FractalLogEdge top = { MIN(62, edgeLimit), topProgress * topProgress * (3 - 2 * topProgress) };
    FractalLogEdge bottom = { MIN(54, edgeLimit), bottomProgress * bottomProgress * (3 - 2 * bottomProgress) };
    if (top.width != self.topFalloff || bottom.width != self.bottomFalloff ||
        top.strength != self.arrangedTopStrength || bottom.strength != self.arrangedBottomStrength ||
        !CGRectEqualToRect(viewport, self.arrangedViewport)) {
        [self updateLogOpacityAtTop:top bottom:bottom viewport:viewport];
    }
    if (self.behindCard) return;
    BOOL hasGlyphEdges = top.strength > 0 || bottom.strength > 0;
    if (!hasGlyphEdges && !self.glyphEdgesWereVisible) {
        return;
    }
    self.glyphEdgesWereVisible = hasGlyphEdges;

    CGRect tableBounds = self.logTable.bounds;
    top.width *= 1.12;
    bottom.width *= 1.12;
    for (FractalLogCell *cell in self.logTable.visibleCells) {
        FractalLogEdge topForCell = CGRectGetMinY(cell.frame) - LogBlurPadding < CGRectGetMinY(tableBounds) + top.width ? top : (FractalLogEdge){0};
        FractalLogEdge bottomForCell = CGRectGetMaxY(cell.frame) + LogBlurPadding > CGRectGetMaxY(tableBounds) - bottom.width ? bottom : (FractalLogEdge){0};
        BOOL nearTop = top.strength > 0 && CGRectGetMinY(cell.frame) < CGRectGetMinY(tableBounds) + top.width + 70;
        BOOL nearBottom = bottom.strength > 0 && CGRectGetMaxY(cell.frame) > CGRectGetMaxY(tableBounds) - bottom.width - 70;
        BOOL needsBlur = topForCell.strength > 0 || bottomForCell.strength > 0;
        if (!needsBlur) {
            if (cell.topBlend.strength > 0 || cell.bottomBlend.strength > 0) {
                [cell updateBlurForViewport:CGRectZero top:(FractalLogEdge){0} bottom:(FractalLogEdge){0}];
                [cell detachBlurredGlyphs];
            }
            if (nearTop || nearBottom) [cell prepareSoftGlyphs];
            continue;
        }
        CGRect relativeViewport = [self.logTable convertRect:tableBounds toView:cell.contentView];
        [cell updateBlurForViewport:relativeViewport top:topForCell bottom:bottomForCell];
        if (cell.blurredMessage.image) {
            if (cell.softMessage.superview != self.softGlyphs) [self.softGlyphs addSubview:cell.softMessage];
            if (cell.blurredMessage.superview != self.strongGlyphs) [self.strongGlyphs addSubview:cell.blurredMessage];
            CGRect glyphFrame = [cell.message convertRect:cell.message.bounds toView:self.logViewport];
            CGRect padded = CGRectInset(glyphFrame, -LogBlurPadding, -LogBlurPadding);
            [CATransaction begin];
            [CATransaction setDisableActions:YES];
            cell.softMessage.frame = padded;
            cell.blurredMessage.frame = padded;
            [CATransaction commit];
        } else {
            [cell detachBlurredGlyphs];
        }
    }
}

- (void)updateLogOpacityAtTop:(FractalLogEdge)top bottom:(FractalLogEdge)bottom viewport:(CGRect)viewport {
    CGFloat height = CGRectGetHeight(viewport);
    self.topFalloff = top.width;
    self.bottomFalloff = bottom.width;
    self.arrangedTopStrength = top.strength;
    self.arrangedBottomStrength = bottom.strength;
    self.arrangedViewport = viewport;

    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    self.logOpacity.frame = self.logViewport.bounds;
    self.logOpacity.startPoint = CGPointMake(0.5, 0);
    self.logOpacity.endPoint = CGPointMake(0.5, 1);
    self.logOpacity.colors = @[
        LogMaskColor(1 - top.strength), LogMaskColor(1 - 0.84 * top.strength),
        LogMaskColor(1 - 0.48 * top.strength), LogMaskColor(1 - 0.14 * top.strength), LogMaskColor(1),
        LogMaskColor(1), LogMaskColor(1 - 0.14 * bottom.strength), LogMaskColor(1 - 0.48 * bottom.strength),
        LogMaskColor(1 - 0.84 * bottom.strength), LogMaskColor(1 - bottom.strength)
    ];
    self.logOpacity.locations = @[@0, @(top.width * 0.23 / height), @(top.width * 0.52 / height), @(top.width * 0.8 / height), @(top.width / height),
                                 @(1 - bottom.width / height), @(1 - bottom.width * 0.8 / height), @(1 - bottom.width * 0.52 / height),
                                 @(1 - bottom.width * 0.23 / height), @1];
    if (self.behindCard) {
        [CATransaction commit];
        return;
    }
    CGFloat topRatio = top.width * 1.12 / height;
    CGFloat bottomRatio = bottom.width * 1.12 / height;
    NSArray<NSNumber *> *stops = @[@0, @(topRatio * 0.14), @(topRatio * 0.48), @(topRatio), @(1 - bottomRatio),
                                   @(1 - bottomRatio * 0.48), @(1 - bottomRatio * 0.14), @1];
    id clear = LogMaskColor(0);
    id topBlur = LogMaskColor(top.strength);
    id bottomBlur = LogMaskColor(bottom.strength);
    for (CAGradientLayer *mask in @[self.softGlyphMask, self.strongGlyphMask]) {
        mask.frame = self.logViewport.bounds;
        mask.startPoint = CGPointMake(0.5, 0);
        mask.endPoint = CGPointMake(0.5, 1);
        mask.locations = stops;
    }
    self.softGlyphMask.colors = @[clear, clear, topBlur, clear, clear, bottomBlur, clear, clear];
    self.strongGlyphMask.colors = @[topBlur, topBlur, clear, clear, clear, clear, bottomBlur, bottomBlur];
    [CATransaction commit];
}

- (CGFloat)latestOffset {
    UITableView *table = self.logTable;
    return MAX(-table.adjustedContentInset.top,
               table.contentSize.height + table.adjustedContentInset.bottom - CGRectGetHeight(table.bounds));
}

- (void)startLiveScroll {
    if (!self.jumpingToLatest && !CGRectIsEmpty(self.logTable.bounds)) {
        self.liveScrolling = YES;
        [self updateLogAnimationLink];
    }
}

- (void)followLatestAfterLayout {
    __weak typeof(self) weakSelf = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        FractalRunView *strongSelf = weakSelf;
        if (!strongSelf || !strongSelf.followsLatest || strongSelf.jumpingToLatest || strongSelf.browsingLogs) return;
        [strongSelf.logTable layoutIfNeeded];
        [strongSelf scrollToLatestImmediately];
        [strongSelf updateLogEdges];
        [strongSelf updateLatestButtonAnimated:NO];
    });
}

- (void)stopLiveScroll {
    self.liveScrolling = NO;
    self.revealingArrivals = NO;
}

- (void)advanceLiveScroll:(NSTimeInterval)interval {
    if (!self.isActive || !self.window || !self.followsLatest) {
        [self stopLiveScroll];
        return;
    }

    CGFloat current = self.logTable.contentOffset.y;
    CGFloat target = [self latestOffset];
    CGFloat distance = target - current;
    if (fabs(distance) <= 0.5) {
        [self stopLiveScroll];
        [self.logTable setContentOffset:CGPointMake(0, target) animated:NO];
        self.revealingArrivals = NO;
        return;
    }

    CGFloat advance = distance * (1 - exp(-17 * interval));
    CGFloat speed = MAX(720, MIN(2500, fabs(distance) * 2.8));
    CGFloat maximumAdvance = speed * interval;
    advance = MAX(-maximumAdvance, MIN(maximumAdvance, advance));
    [self.logTable setContentOffset:CGPointMake(0, current + advance) animated:NO];
}

- (void)scrollToLatestImmediately {
    if (self.lines.count == 0 || CGRectIsEmpty(self.logTable.bounds)) {
        return;
    }
    [self.logTable layoutIfNeeded];
    [self.logTable setContentOffset:CGPointMake(0, [self latestOffset]) animated:NO];
}

- (void)jumpToLatest {
    if (self.jumpingToLatest || self.lines.count == 0) {
        return;
    }
    [self stopLiveScroll];
    self.jumpingToLatest = YES;
    self.browsingLogs = NO;
    [self.logTable stopScrollingAndZooming];
    [self setFollowState:YES];
    [self.logTable layoutIfNeeded];
    CGFloat distance = [self latestOffset] - self.logTable.contentOffset.y;
    if (UIAccessibilityIsReduceMotionEnabled() || distance <= 1) {
        if (UIAccessibilityIsReduceMotionEnabled()) [self clearBottomEdge];
        [self finishJumpToLatest];
    } else {
        [self updateLogEdges];
        [self.logTable setContentOffset:CGPointMake(0, [self latestOffset]) animated:YES];
    }
}

- (void)clearBottomEdge {
    self.wantsBottomEdge = NO;
    self.bottomProgress = 0;
    [self applyLogEdges];
}

- (void)finishJumpToLatest {
    [self scrollToLatestImmediately];
    self.jumpingToLatest = NO;
    [self updateLogEdges];
}

- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
    self.jumpingToLatest = NO;
    self.browsingLogs = YES;
    [self setFollowState:NO];
    [self updateLogEdges];
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
    if (!decelerate) {
        [self finishBrowsingLogs];
    }
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    [self finishBrowsingLogs];
}

- (BOOL)scrollViewShouldScrollToTop:(UIScrollView *)scrollView {
    self.jumpingToLatest = NO;
    self.browsingLogs = YES;
    [self setFollowState:NO];
    [self updateLogEdges];
    return YES;
}

- (void)scrollViewDidScrollToTop:(UIScrollView *)scrollView {
    [self finishBrowsingLogs];
}

- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView {
    if (self.jumpingToLatest) {
        [self finishJumpToLatest];
    }
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.advancingLogFrame) return;
    [self updateLogEdges];
    [self updateLatestButtonAnimated:!UIAccessibilityIsReduceMotionEnabled()];
}

- (void)finishBrowsingLogs {
    if (self.jumpingToLatest || self.logMenuVisible || !self.browsingLogs) {
        return;
    }
    self.browsingLogs = NO;
    [self setFollowState:[self latestOffset] - self.logTable.contentOffset.y <= 1];
    [self updateLogEdges];
    if (self.scrollingEnded) self.scrollingEnded();
}

- (BOOL)isUserScrolling {
    return self.logTable.isTracking || self.logTable.isDragging || self.logTable.isDecelerating;
}

@end
