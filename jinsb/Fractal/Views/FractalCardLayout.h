#import <UIKit/UIKit.h>

@interface FractalCardPanel : UIView
@property (nonatomic, readonly) UIVisualEffectView *glass;
- (void)installInView:(UIView *)root;
@end

@interface FractalCardPage : UIView
@property (nonatomic, readonly) UIView *body;
@property (nonatomic, readonly) UILabel *heading;
- (instancetype)initWithTitle:(NSString *)title target:(id)target
                   backAction:(SEL)backAction closeAction:(SEL)closeAction;
- (void)installInView:(UIView *)root;
@end

UIScrollView *FractalCardScrollPage(UIStackView *contents, UIView *host);
NSLayoutConstraint *FractalCardPageFit(UIView *host, UIStackView *contents);
void FractalCardChangePage(UIView *root, FractalCardPanel *panel,
                           FractalCardPage *outgoing, FractalCardPage *incoming,
                           void (^completion)(void));
