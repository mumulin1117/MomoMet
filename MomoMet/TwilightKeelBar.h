#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol TwilightKeelBarDelegate <NSObject>
- (void)twilightKeelBar:(UIView *)keelBar didSelectIndex:(NSInteger)index;
@end

@interface TwilightKeelBar : UIView

@property (nonatomic, weak, nullable) id<TwilightKeelBarDelegate> keelDelegate;
@property (nonatomic, assign) NSInteger selectedIndex;

- (CGFloat)twilightKeelOccupiedHeight;

@end

NS_ASSUME_NONNULL_END
