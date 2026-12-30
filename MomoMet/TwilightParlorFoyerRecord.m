#import "TwilightParlorFoyerRecord.h"

@implementation TwilightParlorFoyerRecord

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary {
    TwilightParlorFoyerRecord *record = [[TwilightParlorFoyerRecord alloc] init];
    record.ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : @"";
    id portraits = dictionary[@"portraits"];
    if ([portraits isKindOfClass:[NSArray class]]) {
        NSMutableArray<NSString *> *urls = [NSMutableArray array];
        for (id item in portraits) {
            if ([item isKindOfClass:[NSString class]] && [(NSString *)item length] > 0) {
                [urls addObject:item];
            }
        }
        record.portraits = urls;
    } else {
        record.portraits = @[];
    }
    record.portraitTally = [self integerValue:dictionary[@"portraitTally"]];
    record.publishFloor = [self integerValue:dictionary[@"publishFloor"]];
    record.publishSweetSpot = [self integerValue:dictionary[@"publishSweetSpot"]];
    record.publishReady = [dictionary[@"publishReady"] boolValue];
    record.publishRemaining = [self integerValue:dictionary[@"publishRemaining"]];
    record.matchTally = [self integerValue:dictionary[@"matchTally"]];
    if (dictionary[@"blockTally"] != nil) {
        record.blockTally = [self integerValue:dictionary[@"blockTally"]];
    } else {
        record.blockTally = [self integerValue:dictionary[@"matchTally"]];
    }
    record.allyTally = [self integerValue:dictionary[@"allyTally"]];
    record.reachTally = [self integerValue:dictionary[@"reachTally"]];
    record.premiumHeld = [dictionary[@"premiumHeld"] boolValue];
    record.premiumUntilDay = [dictionary[@"premiumUntilDay"] isKindOfClass:[NSString class]] ? dictionary[@"premiumUntilDay"] : nil;
    return record;
}

+ (NSInteger)integerValue:(id)value {
    if ([value isKindOfClass:[NSNumber class]]) {
        return [value integerValue];
    }
    return 0;
}

@end
