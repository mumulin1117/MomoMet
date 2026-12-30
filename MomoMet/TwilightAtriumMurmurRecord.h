#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightAtriumMurmurRecord : NSObject

@property (nonatomic, copy) NSString *murmurMark;
@property (nonatomic, copy, nullable) NSString *ledgerMark;
@property (nonatomic, copy, nullable) NSString *parlorName;
@property (nonatomic, copy, nullable) NSString *portrait;
@property (nonatomic, copy, nullable) NSString *kinship;
@property (nonatomic, copy, nullable) NSString *murmurBody;
@property (nonatomic, assign) long long murmurAt;
@property (nonatomic, assign) NSInteger acclaimCount;
@property (nonatomic, assign) BOOL acclaimHeld;

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary;

@end

NS_ASSUME_NONNULL_END
