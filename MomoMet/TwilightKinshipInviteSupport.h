#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT NSString * const TwilightKinshipInviteURLScheme;
FOUNDATION_EXPORT NSString * const TwilightKinshipInviteURLHost;
FOUNDATION_EXPORT NSString * const TwilightKinshipInviteQueryInviter;

@interface TwilightKinshipInviteSupport : NSObject

+ (nullable NSURL *)inviteURLForLedgerMark:(NSString *)ledgerMark;
+ (NSString *)displayCodeForLedgerMark:(NSString *)ledgerMark;
+ (nullable UIImage *)qrImageForPayload:(NSString *)payload sideLength:(CGFloat)sideLength;
+ (NSString *)shareMessageForInviteURL:(NSURL *)inviteURL;
+ (NSString *)shareMessageForInviteURL:(NSURL *)inviteURL contactDisplayName:(NSString *)contactDisplayName;

@end

NS_ASSUME_NONNULL_END
