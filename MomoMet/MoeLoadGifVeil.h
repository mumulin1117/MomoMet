#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MoeLoadGifVeil : UIView

- (void)beginMoeLoadCycle;
- (void)endMoeLoadCycle;
- (void)coverHostView:(UIView *)host;
- (void)liftCover;
- (void)performAfterMinimumCoverInterval:(NSTimeInterval)minimum continuation:(void (^ _Nullable)(void))continuation;

@end

NS_ASSUME_NONNULL_END
