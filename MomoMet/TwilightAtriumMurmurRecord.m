#import "TwilightAtriumMurmurRecord.h"

@implementation TwilightAtriumMurmurRecord

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary {
    TwilightAtriumMurmurRecord *record = [[TwilightAtriumMurmurRecord alloc] init];
    record.murmurMark = [dictionary[@"murmurMark"] isKindOfClass:[NSString class]] ? dictionary[@"murmurMark"] : @"";
    record.ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : nil;
    record.parlorName = [dictionary[@"parlorName"] isKindOfClass:[NSString class]] ? dictionary[@"parlorName"] : nil;
    record.portrait = [dictionary[@"portrait"] isKindOfClass:[NSString class]] ? dictionary[@"portrait"] : nil;
    record.kinship = [dictionary[@"kinship"] isKindOfClass:[NSString class]] ? dictionary[@"kinship"] : nil;
    record.murmurBody = [dictionary[@"murmurBody"] isKindOfClass:[NSString class]] ? dictionary[@"murmurBody"] : nil;
    id murmurAt = dictionary[@"murmurAt"];
    if ([murmurAt isKindOfClass:[NSNumber class]]) {
        record.murmurAt = [(NSNumber *)murmurAt longLongValue];
    }
    id acclaimCount = dictionary[@"acclaimCount"];
    if ([acclaimCount isKindOfClass:[NSNumber class]]) {
        record.acclaimCount = [(NSNumber *)acclaimCount integerValue];
    }
    record.acclaimHeld = [dictionary[@"acclaimHeld"] boolValue];
    return record;
}

@end
