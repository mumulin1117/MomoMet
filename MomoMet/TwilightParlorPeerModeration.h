#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightParlorPeerModeration : NSObject

/// 聊天、动态卡片和详情页共用的举报与屏蔽菜单。
/// 屏蔽成功并关闭提示后调用 afterBlock。
+ (void)presentFromViewController:(UIViewController *)host
                       ledgerMark:(NSString *)ledgerMark
                       parlorName:(nullable NSString *)parlorName
                afterBlockHandler:(void (^ _Nullable)(void))afterBlock;

@end

NS_ASSUME_NONNULL_END
