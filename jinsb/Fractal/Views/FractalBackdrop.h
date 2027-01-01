#import <UIKit/UIKit.h>
#import "../Models/FractalPaletteStore.h"

UIColor *FractalPaletteAccentColor(FractalPalette palette);
UIGlassEffect *FractalPaletteGlassEffect(FractalPalette palette);

@interface FractalBackdrop : UIView
@property (nonatomic) FractalPalette palette;
@property (nonatomic) BOOL motionPaused;
- (instancetype)initWithFrame:(CGRect)frame palette:(FractalPalette)palette;
- (void)setPalette:(FractalPalette)palette animated:(BOOL)animated;
@end
