#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightParlorLedgerCopy : NSObject

+ (NSString *)displayKinship:(NSString *)kinship;
+ (NSString *)displayAffinity:(NSString *)affinity;
+ (NSString *)displayCreed:(NSString *)creed;
+ (NSString *)displayAgeFromOriginDay:(NSString *)originDay;

+ (NSArray<NSString *> *)majorJapaneseHavenChoices;

/// Each option: `title` (display), `value` (API / stored string).
+ (NSArray<NSDictionary<NSString *, NSString *> *> *)kinshipChoiceOptions;
+ (NSArray<NSDictionary<NSString *, NSString *> *> *)affinityChoiceOptions;
+ (NSArray<NSDictionary<NSString *, NSString *> *> *)rhythmChoiceOptions;
+ (NSArray<NSDictionary<NSString *, NSString *> *> *)creedChoiceOptions;

@end

NS_ASSUME_NONNULL_END
