#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface KinshipInviteCodeSheetViewController : UIViewController

+ (void)presentOverViewController:(UIViewController *)host
                        inviteURL:(NSURL *)inviteURL
                      displayCode:(NSString *)displayCode;

@end

NS_ASSUME_NONNULL_END
