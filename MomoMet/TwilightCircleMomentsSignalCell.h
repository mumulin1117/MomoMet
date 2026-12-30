#import <UIKit/UIKit.h>

@class TwilightAtriumSignalRecord;

NS_ASSUME_NONNULL_BEGIN

@interface TwilightCircleMomentsSignalCell : UITableViewCell

@property (nonatomic, copy, nullable) void (^acclaimPlateTouchedHandler)(void);
@property (nonatomic, copy, nullable) void (^morePlateTouchedHandler)(void);
@property (nonatomic, copy, nullable) void (^motionPlateTouchedHandler)(void);

- (void)applySignalRecord:(TwilightAtriumSignalRecord *)record timeCaption:(NSString *)timeCaption;
- (void)applyAcclaimMetricsForRecord:(TwilightAtriumSignalRecord *)record;

@end

NS_ASSUME_NONNULL_END
