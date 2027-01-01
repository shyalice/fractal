#import "FractalWindow.h"

@implementation FractalWindow

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    UIView *modal = self.modalTouchView;
    if (!modal) return [super hitTest:point withEvent:event];
    if (modal.window != self) return self;
    CGPoint local = [modal convertPoint:point fromView:self];
    return [modal hitTest:local withEvent:event] ?: modal;
}

@end
