#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightRelayLineRecord : NSObject

@property (nonatomic, copy) NSString *lineMark;
@property (nonatomic, copy) NSString *ledgerMark;
@property (nonatomic, copy, nullable) NSString *parlorName;
@property (nonatomic, copy, nullable) NSString *portrait;
@property (nonatomic, copy) NSString *lineKind;
@property (nonatomic, copy, nullable) NSString *lineBody;
@property (nonatomic, copy, nullable) NSString *frameURL;
@property (nonatomic, assign) long long lineAt;

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary;

@end

NS_ASSUME_NONNULL_END
