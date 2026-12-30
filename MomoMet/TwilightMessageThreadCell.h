#import <UIKit/UIKit.h>

@class TwilightRelayThreadRecord;

NS_ASSUME_NONNULL_BEGIN

@interface TwilightMessageThreadCell : UITableViewCell

- (void)applyThreadRecord:(TwilightRelayThreadRecord *)record timeCaption:(NSString *)timeCaption;

@end

NS_ASSUME_NONNULL_END
