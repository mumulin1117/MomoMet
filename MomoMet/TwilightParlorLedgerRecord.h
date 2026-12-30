#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightParlorLedgerRecord : NSObject

@property (nonatomic, copy) NSString *ledgerMark;
@property (nonatomic, copy, nullable) NSString *parlorName;
@property (nonatomic, copy, nullable) NSString *relayChannel;
@property (nonatomic, copy, nullable) NSString *originDay;
@property (nonatomic, copy, nullable) NSString *haven;
@property (nonatomic, copy, nullable) NSString *kinship;
@property (nonatomic, copy, nullable) NSString *rhythm;
@property (nonatomic, copy, nullable) NSString *affinity;
@property (nonatomic, copy, nullable) NSString *creed;
@property (nonatomic, assign) NSInteger vintageLower;
@property (nonatomic, assign) NSInteger vintageUpper;
@property (nonatomic, copy, nullable) NSString *echo;
@property (nonatomic, copy, nullable) NSString *portrait;
@property (nonatomic, copy, nullable) NSString *callPortrait;
@property (nonatomic, copy, nullable) NSString *sparkPrompt;
@property (nonatomic, copy, nullable) NSString *sparkReply;
@property (nonatomic, assign) NSInteger signalTally;
@property (nonatomic, assign) NSInteger acclaimTally;
@property (nonatomic, assign) NSInteger glimpseTally;

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary;

@end

NS_ASSUME_NONNULL_END
