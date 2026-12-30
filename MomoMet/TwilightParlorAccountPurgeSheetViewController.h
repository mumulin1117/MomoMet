#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol TwilightParlorAccountPurgeSheetDelegate <NSObject>
- (void)accountPurgeSheetDidConfirmDelete;
@end

@interface TwilightParlorAccountPurgeSheetViewController : UIViewController

@property (nonatomic, weak, nullable) id<TwilightParlorAccountPurgeSheetDelegate> purgeDelegate;

+ (void)presentOverViewController:(UIViewController *)host delegate:(nullable id<TwilightParlorAccountPurgeSheetDelegate>)delegate;

@end

NS_ASSUME_NONNULL_END
