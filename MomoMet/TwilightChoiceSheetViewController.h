#import <UIKit/UIKit.h>

@class TwilightChoiceSheetOption;

NS_ASSUME_NONNULL_BEGIN

@interface TwilightChoiceSheetViewController : UIViewController

+ (void)presentOverViewController:(UIViewController *)host
                          options:(NSArray<TwilightChoiceSheetOption *> *)options;

@end

NS_ASSUME_NONNULL_END
