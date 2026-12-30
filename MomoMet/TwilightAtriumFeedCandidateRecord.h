#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class TwilightAtriumSignalRecord;

@interface TwilightAtriumFeedCandidateRecord : NSObject

@property (nonatomic, copy) NSString *ledgerMark;
@property (nonatomic, copy, nullable) NSString *parlorName;
@property (nonatomic, copy, nullable) NSString *portrait;
@property (nonatomic, copy, nullable) NSString *portraitNext;
@property (nonatomic, copy, nullable) NSString *favorMark;
@property (nonatomic, copy, nullable) NSString *favorName;
@property (nonatomic, copy, nullable) NSString *favorPortrait;
@property (nonatomic, copy, nullable) NSString *spotlightCover;

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary;

- (NSString *)circleSearchSubtitle;

/// 优先选取破冰动态，缺少时选取最早发布的动态。
+ (TwilightAtriumSignalRecord *)preferredIcebreakSignalFromSignals:(NSArray<TwilightAtriumSignalRecord *> *)signals;

/// 将推荐卡片中的推荐人信息补充到已加载的动态。
- (void)applyFeedRecommendationContextToSignal:(TwilightAtriumSignalRecord *)signal;

@end

NS_ASSUME_NONNULL_END
