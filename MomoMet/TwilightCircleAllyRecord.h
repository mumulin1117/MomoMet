#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightCircleAllyRecord : NSObject

@property (nonatomic, copy) NSString *ledgerMark;
@property (nonatomic, copy, nullable) NSString *parlorName;
@property (nonatomic, copy, nullable) NSString *portrait;
@property (nonatomic, copy, nullable) NSString *kinship;
@property (nonatomic, copy, nullable) NSString *introKind;

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary;
+ (NSString *)introKindLabelForCode:(NSString *)introKind;

@end

NS_ASSUME_NONNULL_END
