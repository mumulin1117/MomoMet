#import "TwilightAtriumSignalRecord.h"

@implementation TwilightAtriumSignalRecord

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary {
    TwilightAtriumSignalRecord *record = [[TwilightAtriumSignalRecord alloc] init];
    record.signalMark = [dictionary[@"signalMark"] isKindOfClass:[NSString class]] ? dictionary[@"signalMark"] : @"";
    record.ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : nil;
    record.parlorName = [dictionary[@"parlorName"] isKindOfClass:[NSString class]] ? dictionary[@"parlorName"] : nil;
    record.portrait = [dictionary[@"portrait"] isKindOfClass:[NSString class]] ? dictionary[@"portrait"] : nil;
    record.favorMark = [dictionary[@"favorMark"] isKindOfClass:[NSString class]] ? dictionary[@"favorMark"] : nil;
    record.favorName = [dictionary[@"favorName"] isKindOfClass:[NSString class]] ? dictionary[@"favorName"] : nil;
    record.favorPortrait = [dictionary[@"favorPortrait"] isKindOfClass:[NSString class]] ? dictionary[@"favorPortrait"] : nil;
    record.signalKind = [dictionary[@"signalKind"] isKindOfClass:[NSString class]] ? dictionary[@"signalKind"] : nil;
    record.signalTitle = [dictionary[@"signalTitle"] isKindOfClass:[NSString class]] ? dictionary[@"signalTitle"] : nil;
    record.signalBody = [dictionary[@"signalBody"] isKindOfClass:[NSString class]] ? dictionary[@"signalBody"] : nil;
    id signalAt = dictionary[@"signalAt"];
    if ([signalAt isKindOfClass:[NSNumber class]]) {
        record.signalAt = [signalAt longLongValue];
    } else {
        record.signalAt = 0;
    }
    record.signalCover = [dictionary[@"signalCover"] isKindOfClass:[NSString class]] ? dictionary[@"signalCover"] : nil;
    record.signalMotion = [dictionary[@"signalMotion"] isKindOfClass:[NSString class]] ? dictionary[@"signalMotion"] : nil;
    id acclaimCount = dictionary[@"acclaimCount"];
    if ([acclaimCount isKindOfClass:[NSNumber class]]) {
        record.acclaimCount = [(NSNumber *)acclaimCount integerValue];
    }
    id murmurCount = dictionary[@"murmurCount"];
    if ([murmurCount isKindOfClass:[NSNumber class]]) {
        record.murmurCount = [(NSNumber *)murmurCount integerValue];
    }
    id acclaimHeld = dictionary[@"acclaimHeld"];
    if ([acclaimHeld isKindOfClass:[NSNumber class]]) {
        record.acclaimHeld = [(NSNumber *)acclaimHeld boolValue];
    }
    id targetIsAlly = dictionary[@"targetIsAlly"];
    if ([targetIsAlly isKindOfClass:[NSNumber class]]) {
        record.targetIsAlly = [(NSNumber *)targetIsAlly boolValue];
    }
    id introRequestPending = dictionary[@"introRequestPending"];
    if ([introRequestPending isKindOfClass:[NSNumber class]]) {
        record.introRequestPending = [(NSNumber *)introRequestPending boolValue];
    }
    return record;
}

@end

NSString *TwilightDiscoverKindMarkName(NSString *signalKind) {
    if (signalKind.length == 0) {
        return nil;
    }
    NSString *language = NSLocale.preferredLanguages.firstObject ?: @"";
    BOOL english = [language hasPrefix:@"en"];
    if ([signalKind isEqualToString:@"motion"]) {
        return english ? @"twilight-discover-kind-motion-en" : @"twilight-discover-kind-motion-ja";
    }
    if ([signalKind isEqualToString:@"still"]) {
        return english ? @"twilight-discover-kind-still-en" : @"twilight-discover-kind-still-ja";
    }
    if ([signalKind isEqualToString:@"whisper"]) {
        return english ? @"twilight-discover-kind-whisper-en" : @"twilight-discover-kind-whisper-ja";
    }
    return nil;
}

NSString *TwilightSocialTimeCaption(long long epochMilliseconds) {
    if (epochMilliseconds <= 0) {
        return @"";
    }
    NSDate *moment = [NSDate dateWithTimeIntervalSince1970:((NSTimeInterval)epochMilliseconds) / 1000.0];
    NSDate *now = [NSDate date];
    NSTimeInterval delta = [now timeIntervalSinceDate:moment];
    if (delta > -60.0 && delta < 60.0) {
        return NSLocalizedString(@"たった今", nil);
    }
    if (delta >= 60.0 && delta < 3600.0) {
        return [NSString stringWithFormat:NSLocalizedString(@"%ld分前", nil), (long)(delta / 60.0)];
    }

    static NSCalendar *calendar;
    static NSDateFormatter *clockFormatter;
    static NSDateFormatter *monthDayFormatter;
    static NSDateFormatter *yearFormatter;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        calendar = [NSCalendar calendarWithIdentifier:NSCalendarIdentifierGregorian];
        calendar.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
        NSLocale *locale = calendar.locale;
        clockFormatter = [[NSDateFormatter alloc] init];
        monthDayFormatter = [[NSDateFormatter alloc] init];
        yearFormatter = [[NSDateFormatter alloc] init];
        for (NSDateFormatter *formatter in @[clockFormatter, monthDayFormatter, yearFormatter]) {
            formatter.locale = locale;
            formatter.calendar = calendar;
            formatter.timeZone = calendar.timeZone;
        }
        clockFormatter.dateFormat = @"HH:mm";
        monthDayFormatter.dateFormat = NSLocalizedString(@"M月d日", nil);
        yearFormatter.dateFormat = NSLocalizedString(@"yyyy年M月d日", nil);
    });

    if ([calendar isDate:moment inSameDayAsDate:now]) {
        return [clockFormatter stringFromDate:moment];
    }
    NSDate *yesterday = [calendar dateByAddingUnit:NSCalendarUnitDay value:-1 toDate:now options:0];
    if (yesterday && [calendar isDate:moment inSameDayAsDate:yesterday]) {
        return [NSString stringWithFormat:NSLocalizedString(@"昨日 %@", nil), [clockFormatter stringFromDate:moment]];
    }
    NSInteger momentYear = [calendar component:NSCalendarUnitYear fromDate:moment];
    NSInteger nowYear = [calendar component:NSCalendarUnitYear fromDate:now];
    if (momentYear == nowYear) {
        return [monthDayFormatter stringFromDate:moment];
    }
    return [yearFormatter stringFromDate:moment];
}
