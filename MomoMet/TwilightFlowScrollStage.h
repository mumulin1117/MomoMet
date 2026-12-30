#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Full-screen vertical scroll whose canvas is at least as tall as the screen.
/// `safeGuide` matches the host safe area while the canvas fills the screen, and
/// moves with the canvas when the content has to grow.
@interface TwilightFlowScrollStage : NSObject

@property (nonatomic, strong, readonly) UIScrollView *scrollView;
@property (nonatomic, strong, readonly) UIView *canvas;
@property (nonatomic, strong, readonly) UILayoutGuide *safeGuide;

- (void)installInHostView:(UIView *)hostView;

@end

NS_ASSUME_NONNULL_END
