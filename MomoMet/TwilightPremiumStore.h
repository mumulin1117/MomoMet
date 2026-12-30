#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightPremiumStore : NSObject

+ (void)purchaseAnnual:(BOOL)annual
            completion:(void (^)(NSDate * _Nullable expiry, NSString * _Nullable errorCode))completion;

+ (void)restorePurchasesWithCompletion:(void (^)(NSDate * _Nullable expiry, NSString * _Nullable errorCode))completion;

+ (void)currentExpiryWithCompletion:(void (^)(NSDate * _Nullable expiry))completion;

@end

NS_ASSUME_NONNULL_END
