#import <UIKit/UIKit.h>

@class TwilightAtriumMurmurRecord;

NS_ASSUME_NONNULL_BEGIN

@interface TwilightCircleMurmurCell : UITableViewCell

@property (nonatomic, copy, nullable) void (^acclaimPlateTouchedHandler)(void);

- (void)applyMurmurRecord:(TwilightAtriumMurmurRecord *)murmur timeCaption:(NSString *)timeCaption;

@end

NS_ASSUME_NONNULL_END
