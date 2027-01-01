#import <UIKit/UIKit.h>
#import "FractalBackdrop.h"

@interface FractalSettingsViewController : UIViewController
@property (nonatomic, copy) void (^onClose)(void);
- (instancetype)initWithPalette:(FractalPalette)palette
                       onChange:(void (^)(FractalPalette palette))onChange;
@end
