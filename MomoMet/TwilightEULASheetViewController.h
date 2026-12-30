#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightEULASheetViewController : UIViewController

@property (nonatomic, copy, nullable) void (^eulaAgreedHandler)(void);

+ (UIButton *)preludeEULAPillWithTarget:(id)target action:(SEL)action;
+ (void)presentOverViewController:(UIViewController *)host;

@end

NS_ASSUME_NONNULL_END
