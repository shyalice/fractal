#import <UIKit/UIKit.h>
#import "FractalBackdrop.h"

@interface FractalTabBarController : UITabBarController
@property (nonatomic) FractalPalette homePalette;
- (void)setCardPresented:(BOOL)presented;
- (instancetype)initWithHomeController:(UIViewController *)home;
@end
