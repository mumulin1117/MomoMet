#import <UIKit/UIKit.h>

@class TwilightRelayLineRecord;

NS_ASSUME_NONNULL_BEGIN

@interface TwilightRelayChatMessageCell : UITableViewCell

- (void)applyLineRecord:(TwilightRelayLineRecord *)record
             viewerMark:(NSString *)viewerMark
            timeCaption:(NSString *)timeCaption
          viewerPortrait:(nullable NSString *)viewerPortraitURL
             peerPortrait:(nullable NSString *)peerPortraitURL;

@end

NS_ASSUME_NONNULL_END
