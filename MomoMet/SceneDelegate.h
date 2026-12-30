#import <UIKit/UIKit.h>

@interface SceneDelegate : UIResponder <UIWindowSceneDelegate>

@property (strong, nonatomic, nullable) UIWindow *window;

/// 按当前登录状态切换到首页或欢迎页。
+ (void)applyTwilightRootForCurrentSessionInWindow:(nullable UIWindow *)window;

@end

