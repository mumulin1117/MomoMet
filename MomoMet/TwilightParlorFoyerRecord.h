#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightParlorFoyerRecord : NSObject

@property (nonatomic, copy) NSString *ledgerMark;
@property (nonatomic, copy) NSArray<NSString *> *portraits;
@property (nonatomic, assign) NSInteger portraitTally;
@property (nonatomic, assign) NSInteger publishFloor;
@property (nonatomic, assign) NSInteger publishSweetSpot;
@property (nonatomic, assign) BOOL publishReady;
@property (nonatomic, assign) NSInteger publishRemaining;
@property (nonatomic, assign) NSInteger matchTally;
@property (nonatomic, assign) NSInteger blockTally;
@property (nonatomic, assign) NSInteger allyTally;
@property (nonatomic, assign) NSInteger reachTally;
@property (nonatomic, assign) BOOL premiumHeld;
@property (nonatomic, copy, nullable) NSString *premiumUntilDay;

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary;

@end

NS_ASSUME_NONNULL_END
