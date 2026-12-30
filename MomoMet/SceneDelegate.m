#import "SceneDelegate.h"
#import "TwilightPreludeViewController.h"
#import "TwilightPivotViewController.h"
#import "TwilightParlorReach.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    if (![scene isKindOfClass:[UIWindowScene class]]) {
        return;
    }
    UIWindowScene *windowScene = (UIWindowScene *)scene;
    if (!self.window) {
        self.window = [[UIWindow alloc] initWithWindowScene:windowScene];
    }
    [SceneDelegate applyTwilightRootForCurrentSessionInWindow:self.window];
    [self.window makeKeyAndVisible];
}

+ (void)applyTwilightRootForCurrentSessionInWindow:(UIWindow *)window {
    if (!window) {
        return;
    }
    UIViewController *root = nil;
    if ([[TwilightParlorReach shared] hasActiveLedgerSession]) {
        root = [[TwilightPivotViewController alloc] init];
    } else {
        TwilightPreludeViewController *prelude = [[TwilightPreludeViewController alloc] init];
        UINavigationController *preludeOrbit = [[UINavigationController alloc] initWithRootViewController:prelude];
        preludeOrbit.navigationBarHidden = YES;
        root = preludeOrbit;
    }
    window.rootViewController = root;
}

@end
