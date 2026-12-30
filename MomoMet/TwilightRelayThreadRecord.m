#import "TwilightRelayThreadRecord.h"

@implementation TwilightRelayThreadRecord

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary {
    TwilightRelayThreadRecord *record = [[TwilightRelayThreadRecord alloc] init];
    record.threadMark = [dictionary[@"threadMark"] isKindOfClass:[NSString class]] ? dictionary[@"threadMark"] : @"";
    record.ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : @"";
    record.parlorName = [dictionary[@"parlorName"] isKindOfClass:[NSString class]] ? dictionary[@"parlorName"] : nil;
    record.portrait = [dictionary[@"portrait"] isKindOfClass:[NSString class]] ? dictionary[@"portrait"] : nil;
    record.callPortrait = [dictionary[@"callPortrait"] isKindOfClass:[NSString class]] ? dictionary[@"callPortrait"] : nil;
    record.kinship = [dictionary[@"kinship"] isKindOfClass:[NSString class]] ? dictionary[@"kinship"] : nil;
    record.relayLineKind = [dictionary[@"relayLineKind"] isKindOfClass:[NSString class]] ? dictionary[@"relayLineKind"] : @"whisper";
    record.relayBody = [dictionary[@"relayBody"] isKindOfClass:[NSString class]] ? dictionary[@"relayBody"] : nil;
    record.relayFrameURL = [dictionary[@"relayFrameURL"] isKindOfClass:[NSString class]] ? dictionary[@"relayFrameURL"] : nil;
    id relayAt = dictionary[@"relayAt"];
    if ([relayAt isKindOfClass:[NSNumber class]]) {
        record.relayAt = [relayAt longLongValue];
    } else {
        record.relayAt = 0;
    }
    return record;
}

@end
