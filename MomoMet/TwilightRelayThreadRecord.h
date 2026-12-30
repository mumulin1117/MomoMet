#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightRelayThreadRecord : NSObject

@property (nonatomic, copy) NSString *threadMark;
@property (nonatomic, copy) NSString *ledgerMark;
@property (nonatomic, copy, nullable) NSString *parlorName;
@property (nonatomic, copy, nullable) NSString *portrait;
@property (nonatomic, copy, nullable) NSString *callPortrait;
@property (nonatomic, copy, nullable) NSString *kinship;
@property (nonatomic, copy) NSString *relayLineKind;
@property (nonatomic, copy, nullable) NSString *relayBody;
@property (nonatomic, copy, nullable) NSString *relayFrameURL;
@property (nonatomic, assign) long long relayAt;

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary;

@end

NS_ASSUME_NONNULL_END
