#import "TwilightCircleAllyRecord.h"

@implementation TwilightCircleAllyRecord

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary {
    TwilightCircleAllyRecord *record = [[TwilightCircleAllyRecord alloc] init];
    record.ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : @"";
    record.parlorName = [dictionary[@"parlorName"] isKindOfClass:[NSString class]] ? dictionary[@"parlorName"] : nil;
    record.portrait = [dictionary[@"portrait"] isKindOfClass:[NSString class]] ? dictionary[@"portrait"] : nil;
    record.kinship = [dictionary[@"kinship"] isKindOfClass:[NSString class]] ? dictionary[@"kinship"] : nil;
    record.introKind = [dictionary[@"introKind"] isKindOfClass:[NSString class]] ? dictionary[@"introKind"] : nil;
    return record;
}

+ (NSString *)introKindLabelForCode:(NSString *)introKind {
    if ([introKind isEqualToString:@"priority"]) {
        return NSLocalizedString(@"優先的に紹介する", nil);
    }
    if ([introKind isEqualToString:@"ordinary"]) {
        return NSLocalizedString(@"通常どおり紹介する", nil);
    }
    if ([introKind isEqualToString:@"withhold"]) {
        return NSLocalizedString(@"紹介しない", nil);
    }
    return @"";
}

@end
