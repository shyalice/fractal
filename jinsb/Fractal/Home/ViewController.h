
#import <UIKit/UIKit.h>
@interface ViewController : UIViewController
@end
@interface MainViewController : UIViewController
+ (instancetype)shared;
- (BOOL)busy;
- (void)injectThen:(void (^)(void))done;
- (void)runtimeWasKilled;
@end
void respring_present(UIViewController *host);

void app_log(const char *line);
NSString *app_log_text(void);
extern NSString *const AppLogDidChange;
void kill_in_background(void (^done)(NSString *why));
