#import "TwilightRelayLineRecord.h"

@implementation TwilightRelayLineRecord

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary {
    TwilightRelayLineRecord *record = [[TwilightRelayLineRecord alloc] init];
    record.lineMark = [dictionary[@"lineMark"] isKindOfClass:[NSString class]] ? dictionary[@"lineMark"] : @"";
    record.ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : @"";
    record.parlorName = [dictionary[@"parlorName"] isKindOfClass:[NSString class]] ? dictionary[@"parlorName"] : nil;
    record.portrait = [dictionary[@"portrait"] isKindOfClass:[NSString class]] ? dictionary[@"portrait"] : nil;
    record.lineKind = [dictionary[@"lineKind"] isKindOfClass:[NSString class]] ? dictionary[@"lineKind"] : @"whisper";
    record.lineBody = [dictionary[@"lineBody"] isKindOfClass:[NSString class]] ? dictionary[@"lineBody"] : nil;
    record.frameURL = [dictionary[@"frameURL"] isKindOfClass:[NSString class]] ? dictionary[@"frameURL"] : nil;
    id lineAt = dictionary[@"lineAt"];
    if ([lineAt isKindOfClass:[NSNumber class]]) {
        record.lineAt = [lineAt longLongValue];
    } else {
        record.lineAt = 0;
    }
    return record;
}

@end
