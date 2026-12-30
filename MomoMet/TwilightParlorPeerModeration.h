#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightParlorPeerModeration : NSObject

/// Report / block sheet used by chat, feed cards, and signal detail.
/// `afterBlock` runs after a successful block and the confirmation toast dismisses.
+ (void)presentFromViewController:(UIViewController *)host
                       ledgerMark:(NSString *)ledgerMark
                       parlorName:(nullable NSString *)parlorName
                afterBlockHandler:(void (^ _Nullable)(void))afterBlock;

@end

NS_ASSUME_NONNULL_END
