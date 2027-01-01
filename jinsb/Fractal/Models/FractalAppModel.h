#import <UIKit/UIKit.h>

@interface FractalApp : NSObject
@property (nonatomic, readonly, copy) NSString *name;
@property (nonatomic, readonly, copy) NSString *bundleIdentifier;
@property (nonatomic, readonly, copy) NSString *symbol;
@property (nonatomic, readonly) NSUInteger iconColor;
@property (nonatomic, readonly, copy) NSArray<NSString *> *tweaks;
@property (nonatomic, strong) UIImage *icon;
- (instancetype)initWithName:(NSString *)name bundle:(NSString *)bundle symbol:(NSString *)symbol
                        color:(NSUInteger)color tweaks:(NSArray<NSString *> *)tweaks;
@end

@interface FractalAppCatalog : NSObject
@property (nonatomic, readonly, copy) NSArray<FractalApp *> *apps;
@property (nonatomic, readonly) NSUInteger withTweaksCount;
- (instancetype)initWithApps:(NSArray<FractalApp *> *)apps fileURL:(NSURL *)fileURL;
- (void)seedEnabledTweaks:(NSArray<NSString *> *)tweaks forApp:(FractalApp *)app;
- (BOOL)isTweakEnabled:(NSString *)tweak forApp:(FractalApp *)app;
- (BOOL)setTweak:(NSString *)tweak enabled:(BOOL)enabled forApp:(FractalApp *)app;
- (NSArray<NSString *> *)enabledTweaksForApp:(FractalApp *)app;
@end
