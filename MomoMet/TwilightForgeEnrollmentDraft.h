#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightForgeEnrollmentDraft : NSObject

@property (nonatomic, copy) NSString *relayChannel;
@property (nonatomic, copy) NSString *innerLatch;
@property (nonatomic, assign) BOOL covenantSealed;
@property (nonatomic, copy, nullable) NSString *originDay;
@property (nonatomic, copy, nullable) NSString *haven;
@property (nonatomic, copy, nullable) NSString *kinship;
@property (nonatomic, copy, nullable) NSString *rhythm;
@property (nonatomic, copy, nullable) NSString *affinity;
@property (nonatomic, copy, nullable) NSString *creed;
@property (nonatomic, assign) NSInteger vintageLower;
@property (nonatomic, assign) NSInteger vintageUpper;
@property (nonatomic, copy, nullable) NSString *echo;

- (NSDictionary *)parlorSummonPayload;
- (nullable NSString *)validationMessageForRelayGate;
- (nullable NSString *)validationMessageBeforeSummon;

@end

NS_ASSUME_NONNULL_END
