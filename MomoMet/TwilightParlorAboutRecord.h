#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightParlorAboutRecord : NSObject

@property (nonatomic, copy) NSString *ledgerMark;
@property (nonatomic, copy, nullable) NSString *parlorName;
@property (nonatomic, copy, nullable) NSString *originDay;
@property (nonatomic, assign) NSInteger originYears;
@property (nonatomic, assign) BOOL hasOriginYears;
@property (nonatomic, copy, nullable) NSString *haven;
@property (nonatomic, copy, nullable) NSString *kinship;
@property (nonatomic, copy, nullable) NSString *rhythm;
@property (nonatomic, copy, nullable) NSString *affinity;
@property (nonatomic, copy, nullable) NSString *creed;
@property (nonatomic, copy, nullable) NSString *echo;

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary;

@end

NS_ASSUME_NONNULL_END
