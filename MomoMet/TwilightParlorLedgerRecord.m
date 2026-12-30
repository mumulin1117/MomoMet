#import "TwilightParlorLedgerRecord.h"

@implementation TwilightParlorLedgerRecord

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary {
    TwilightParlorLedgerRecord *record = [[TwilightParlorLedgerRecord alloc] init];
    record.ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : @"";
    record.parlorName = [dictionary[@"parlorName"] isKindOfClass:[NSString class]] ? dictionary[@"parlorName"] : nil;
    record.echo = [dictionary[@"echo"] isKindOfClass:[NSString class]] ? dictionary[@"echo"] : nil;
    record.portrait = [dictionary[@"portrait"] isKindOfClass:[NSString class]] ? dictionary[@"portrait"] : nil;
    record.callPortrait = [dictionary[@"callPortrait"] isKindOfClass:[NSString class]] ? dictionary[@"callPortrait"] : nil;
    record.sparkReply = [dictionary[@"sparkReply"] isKindOfClass:[NSString class]] ? dictionary[@"sparkReply"] : nil;
    id signalTally = dictionary[@"signalTally"];
    if ([signalTally isKindOfClass:[NSNumber class]]) {
        record.signalTally = [(NSNumber *)signalTally integerValue];
    }
    id acclaimTally = dictionary[@"acclaimTally"];
    if ([acclaimTally isKindOfClass:[NSNumber class]]) {
        record.acclaimTally = [(NSNumber *)acclaimTally integerValue];
    }
    id glimpseTally = dictionary[@"glimpseTally"];
    if ([glimpseTally isKindOfClass:[NSNumber class]]) {
        record.glimpseTally = [(NSNumber *)glimpseTally integerValue];
    }
    return record;
}

@end
