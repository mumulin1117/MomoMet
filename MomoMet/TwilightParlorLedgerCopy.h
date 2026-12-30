#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightParlorLedgerCopy : NSObject

+ (NSString *)displayKinship:(NSString *)kinship;
+ (NSString *)displayAffinity:(NSString *)affinity;
+ (NSString *)displayCreed:(NSString *)creed;
+ (NSString *)displayAgeFromOriginDay:(NSString *)originDay;

+ (NSArray<NSString *> *)majorJapaneseHavenChoices;

/// 每个选项的 title 用于展示，value 用于提交和保存。
+ (NSArray<NSDictionary<NSString *, NSString *> *> *)kinshipChoiceOptions;
+ (NSArray<NSDictionary<NSString *, NSString *> *> *)affinityChoiceOptions;
+ (NSArray<NSDictionary<NSString *, NSString *> *> *)rhythmChoiceOptions;
+ (NSArray<NSDictionary<NSString *, NSString *> *> *)creedChoiceOptions;

@end

NS_ASSUME_NONNULL_END
