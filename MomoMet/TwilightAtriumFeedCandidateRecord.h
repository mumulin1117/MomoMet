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

/// Picks the user's icebreak post when present; otherwise the oldest atrium signal.
+ (TwilightAtriumSignalRecord *)preferredIcebreakSignalFromSignals:(NSArray<TwilightAtriumSignalRecord *> *)signals;

/// Applies おすすめ lane recommender fields from the feed card onto a fetched signal.
- (void)applyFeedRecommendationContextToSignal:(TwilightAtriumSignalRecord *)signal;

@end

NS_ASSUME_NONNULL_END
