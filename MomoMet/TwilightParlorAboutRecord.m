#import "TwilightParlorAboutRecord.h"

@implementation TwilightParlorAboutRecord

+ (NSInteger)integerValue:(id)value {
    if ([value respondsToSelector:@selector(integerValue)]) {
        return [value integerValue];
    }
    return 0;
}

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary {
    TwilightParlorAboutRecord *record = [[TwilightParlorAboutRecord alloc] init];
    record.ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : @"";
    record.parlorName = [dictionary[@"parlorName"] isKindOfClass:[NSString class]] ? dictionary[@"parlorName"] : nil;
    record.originDay = [dictionary[@"originDay"] isKindOfClass:[NSString class]] ? dictionary[@"originDay"] : nil;
    if (dictionary[@"originYears"] != nil && dictionary[@"originYears"] != [NSNull null]) {
        record.originYears = [self integerValue:dictionary[@"originYears"]];
        record.hasOriginYears = YES;
    } else {
        record.hasOriginYears = NO;
    }
    record.haven = [dictionary[@"haven"] isKindOfClass:[NSString class]] ? dictionary[@"haven"] : nil;
    record.kinship = [dictionary[@"kinship"] isKindOfClass:[NSString class]] ? dictionary[@"kinship"] : nil;
    record.rhythm = [dictionary[@"rhythm"] isKindOfClass:[NSString class]] ? dictionary[@"rhythm"] : nil;
    record.affinity = [dictionary[@"affinity"] isKindOfClass:[NSString class]] ? dictionary[@"affinity"] : nil;
    record.creed = [dictionary[@"creed"] isKindOfClass:[NSString class]] ? dictionary[@"creed"] : nil;
    record.echo = [dictionary[@"echo"] isKindOfClass:[NSString class]] ? dictionary[@"echo"] : nil;
    return record;
}

@end
