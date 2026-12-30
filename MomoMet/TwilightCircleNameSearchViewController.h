#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightCircleNameSearchViewController : UIViewController

- (instancetype)initWithInitialQuery:(NSString *)initialQuery sheetTopInset:(CGFloat)sheetTopInset;

+ (void)presentOverViewController:(UIViewController *)host initialQuery:(NSString *)initialQuery;
+ (void)presentOverViewController:(UIViewController *)host
                    initialQuery:(NSString *)initialQuery
                   sheetTopInset:(CGFloat)sheetTopInset;

@end

NS_ASSUME_NONNULL_END
