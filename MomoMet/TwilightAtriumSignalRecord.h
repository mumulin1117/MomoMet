#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightAtriumSignalRecord : NSObject

@property (nonatomic, copy) NSString *signalMark;
@property (nonatomic, copy, nullable) NSString *ledgerMark;
@property (nonatomic, copy, nullable) NSString *parlorName;
@property (nonatomic, copy, nullable) NSString *portrait;
@property (nonatomic, copy, nullable) NSString *favorMark;
@property (nonatomic, copy, nullable) NSString *favorName;
@property (nonatomic, copy, nullable) NSString *favorPortrait;
@property (nonatomic, copy, nullable) NSString *signalKind;
@property (nonatomic, copy, nullable) NSString *signalTitle;
@property (nonatomic, copy, nullable) NSString *signalBody;
@property (nonatomic, assign) long long signalAt;
@property (nonatomic, copy, nullable) NSString *signalCover;
@property (nonatomic, copy, nullable) NSString *signalMotion;
@property (nonatomic, assign) NSInteger acclaimCount;
@property (nonatomic, assign) NSInteger murmurCount;
@property (nonatomic, assign) BOOL acclaimHeld;
@property (nonatomic, assign) BOOL targetIsAlly;
@property (nonatomic, assign) BOOL introRequestPending;

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary;

@end

FOUNDATION_EXPORT NSString *TwilightSocialTimeCaption(long long epochMilliseconds);
FOUNDATION_EXPORT NSString * _Nullable TwilightDiscoverKindMarkName(NSString * _Nullable signalKind);

NS_ASSUME_NONNULL_END
