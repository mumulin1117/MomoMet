#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightUserReportViewController : UIViewController

- (instancetype)initWithReportedLedgerMark:(NSString *)ledgerMark
                                parlorName:(nullable NSString *)parlorName;

@end

NS_ASSUME_NONNULL_END
