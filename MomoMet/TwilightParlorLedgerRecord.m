#import "TwilightParlorLedgerRecord.h"

@implementation TwilightParlorLedgerRecord

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary {
    TwilightParlorLedgerRecord *record = [[TwilightParlorLedgerRecord alloc] init];
    record.ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : @"";
    record.parlorName = [dictionary[@"parlorName"] isKindOfClass:[NSString class]] ? dictionary[@"parlorName"] : nil;
    record.relayChannel = [dictionary[@"relayChannel"] isKindOfClass:[NSString class]] ? dictionary[@"relayChannel"] : nil;
    record.originDay = [dictionary[@"originDay"] isKindOfClass:[NSString class]] ? dictionary[@"originDay"] : nil;
    record.haven = [dictionary[@"haven"] isKindOfClass:[NSString class]] ? dictionary[@"haven"] : nil;
    record.kinship = [dictionary[@"kinship"] isKindOfClass:[NSString class]] ? dictionary[@"kinship"] : nil;
    record.rhythm = [dictionary[@"rhythm"] isKindOfClass:[NSString class]] ? dictionary[@"rhythm"] : nil;
    record.affinity = [dictionary[@"affinity"] isKindOfClass:[NSString class]] ? dictionary[@"affinity"] : nil;
    record.creed = [dictionary[@"creed"] isKindOfClass:[NSString class]] ? dictionary[@"creed"] : nil;
    if ([dictionary[@"vintageLower"] respondsToSelector:@selector(integerValue)]) {
        record.vintageLower = [dictionary[@"vintageLower"] integerValue];
    }
    if ([dictionary[@"vintageUpper"] respondsToSelector:@selector(integerValue)]) {
        record.vintageUpper = [dictionary[@"vintageUpper"] integerValue];
    }
    record.echo = [dictionary[@"echo"] isKindOfClass:[NSString class]] ? dictionary[@"echo"] : nil;
    record.portrait = [dictionary[@"portrait"] isKindOfClass:[NSString class]] ? dictionary[@"portrait"] : nil;
    record.callPortrait = [dictionary[@"callPortrait"] isKindOfClass:[NSString class]] ? dictionary[@"callPortrait"] : nil;
    record.sparkPrompt = [dictionary[@"sparkPrompt"] isKindOfClass:[NSString class]] ? dictionary[@"sparkPrompt"] : nil;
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
