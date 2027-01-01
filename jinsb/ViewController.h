
#import <UIKit/UIKit.h>
@interface ViewController : UIViewController
@end
@interface MainViewController : UIViewController
+ (instancetype)shared;
- (BOOL)busy;
- (void)injectThen:(void (^)(void))done;
- (BOOL)needsRelaunch;
- (void)stopRuntimeWithCompletion:(void (^)(NSString *why))done;
@end
void respring_present(UIViewController *host);

void app_log(const char *line);
NSString *app_log_text(void);
extern NSString *const AppLogDidChange;
void kill_in_background(void (^done)(NSString *why));
