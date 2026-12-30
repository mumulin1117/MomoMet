#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightCircleMediaSheetViewController : NSObject

+ (void)presentOverViewController:(UIViewController *)host
                     cameraChosen:(nullable void (^)(void))cameraChosen
                      albumChosen:(nullable void (^)(void))albumChosen;

@end

NS_ASSUME_NONNULL_END
