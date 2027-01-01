#import <UIKit/UIKit.h>
#import "FractalBackdrop.h"
#import "../Models/FractalAppModel.h"

@interface FractalAppsViewController : UIViewController
@property (nonatomic, copy) void (^onClose)(void);
- (instancetype)initWithPalette:(FractalPalette)palette catalog:(FractalAppCatalog *)catalog
                       onInject:(void (^)(FractalApp *app, NSArray<NSString *> *enabledTweaks, void (^done)(BOOL success, NSString *message)))onInject;
- (void)setCatalog:(FractalAppCatalog *)catalog animated:(BOOL)animated;
- (void)setIcon:(UIImage *)icon forBundleIdentifier:(NSString *)bundleIdentifier;
@end
