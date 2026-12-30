#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// 画布至少与屏幕等高，内容超出屏幕时安全区随画布滚动。
@interface TwilightFlowScrollStage : NSObject

@property (nonatomic, strong, readonly) UIView *canvas;
@property (nonatomic, strong, readonly) UILayoutGuide *safeGuide;

- (void)installInHostView:(UIView *)hostView;

@end

NS_ASSUME_NONNULL_END
