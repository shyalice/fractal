

#import "SceneDelegate.h"
#import "Fractal/Home/ViewController.h"
#import "Prefs.h"
#import "Sources.h"
#import "AppInject.h"
#import "Fractal/Views/FractalTabBarController.h"
#import "Fractal/Views/FractalWindow.h"

@interface SceneDelegate ()

@end

static void ConfigureNavigationBar(UINavigationController *navigation) {
    UINavigationBarAppearance *appearance = [UINavigationBarAppearance new];
    [appearance configureWithDefaultBackground];
    appearance.shadowColor = UIColor.clearColor;
    navigation.navigationBar.standardAppearance = appearance;
    navigation.navigationBar.scrollEdgeAppearance = appearance;
    navigation.navigationBar.compactAppearance = appearance;
    if (@available(iOS 15.0, *)) navigation.navigationBar.compactScrollEdgeAppearance = appearance;
}

@implementation SceneDelegate


- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {




    prefs_keep_copy();
    UINavigationController *log = [[UINavigationController alloc] initWithRootViewController:[MainViewController shared]];
    log.navigationBarHidden = YES;
    log.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"fractal" image:[UIImage imageNamed:@"DiamondTab"] tag:0];
    UINavigationController *tweaks = [[UINavigationController alloc] initWithRootViewController:[TweaksViewController new]];
    tweaks.tabBarItem = [[UITabBarItem alloc] initWithTitle:T(@"Tweaks") image:[UIImage systemImageNamed:@"slider.horizontal.3"] tag:1];
    ConfigureNavigationBar(tweaks);
    UINavigationController *sources = [[UINavigationController alloc] initWithRootViewController:[SourcesViewController new]];
    sources.tabBarItem = [[UITabBarItem alloc] initWithTitle:T(@"Sources") image:[UIImage systemImageNamed:@"shippingbox"] tag:2];
    ConfigureNavigationBar(sources);
    FractalTabBarController *tabs = [[FractalTabBarController alloc] initWithHomeController:log];
    tabs.viewControllers = @[log, tweaks, sources];
    UIWindow *storyboardWindow = self.window;
    FractalWindow *window = [[FractalWindow alloc] initWithWindowScene:(UIWindowScene *)scene];
    window.rootViewController = tabs;
    self.window = window;
    if (storyboardWindow && storyboardWindow != window) {
        storyboardWindow.hidden = YES;
        storyboardWindow.rootViewController = nil;
    }
    [window makeKeyAndVisible];
    if ([NSProcessInfo.processInfo.arguments containsObject:@"tab=tweaks"]) tabs.selectedIndex = 1;
    if ([NSProcessInfo.processInfo.arguments containsObject:@"tab=sources"]) tabs.selectedIndex = 2;
    [log.viewControllers.firstObject loadViewIfNeeded];
}


- (void)sceneDidDisconnect:(UIScene *)scene {




}


- (void)sceneDidBecomeActive:(UIScene *)scene {


}


- (void)sceneWillResignActive:(UIScene *)scene {


}


- (void)sceneWillEnterForeground:(UIScene *)scene {


}


- (void)sceneDidEnterBackground:(UIScene *)scene {



}


@end
