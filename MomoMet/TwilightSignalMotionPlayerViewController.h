#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightSignalMotionPlayerViewController : UIViewController

- (instancetype)initWithMotionURL:(NSString *)motionURL;

+ (void)presentFromViewController:(UIViewController *)host motionURL:(nullable NSString *)motionURL;

@end

NS_ASSUME_NONNULL_END
