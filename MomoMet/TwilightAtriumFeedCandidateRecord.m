#import "TwilightAtriumFeedCandidateRecord.h"
#import "TwilightAtriumSignalRecord.h"

@implementation TwilightAtriumFeedCandidateRecord

+ (instancetype)recordWithDictionary:(NSDictionary *)dictionary {
    TwilightAtriumFeedCandidateRecord *record = [[TwilightAtriumFeedCandidateRecord alloc] init];
    record.ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : @"";
    record.parlorName = [dictionary[@"parlorName"] isKindOfClass:[NSString class]] ? dictionary[@"parlorName"] : nil;
    record.portrait = [dictionary[@"portrait"] isKindOfClass:[NSString class]] ? dictionary[@"portrait"] : nil;
    record.portraitNext = [dictionary[@"portraitNext"] isKindOfClass:[NSString class]] ? dictionary[@"portraitNext"] : nil;
    record.favorMark = [dictionary[@"favorMark"] isKindOfClass:[NSString class]] ? dictionary[@"favorMark"] : nil;
    record.favorName = [dictionary[@"favorName"] isKindOfClass:[NSString class]] ? dictionary[@"favorName"] : nil;
    record.favorPortrait = [dictionary[@"favorPortrait"] isKindOfClass:[NSString class]] ? dictionary[@"favorPortrait"] : nil;
    record.spotlightCover = [dictionary[@"spotlightCover"] isKindOfClass:[NSString class]] ? dictionary[@"spotlightCover"] : nil;
    return record;
}

- (NSString *)circleSearchSubtitle {
    if (self.favorName.length > 0) {
        return [NSString stringWithFormat:NSLocalizedString(@"%@さんからのおすすめ", nil), self.favorName];
    }
    return @"";
}

+ (TwilightAtriumSignalRecord *)preferredIcebreakSignalFromSignals:(NSArray<TwilightAtriumSignalRecord *> *)signals {
    if (signals.count == 0) {
        return nil;
    }
    for (TwilightAtriumSignalRecord *signal in signals) {
        NSString *cover = signal.signalCover ?: @"";
        if ([cover rangeOfString:@"icebreak" options:NSCaseInsensitiveSearch].length > 0) {
            return signal;
        }
    }
    TwilightAtriumSignalRecord *oldest = nil;
    for (TwilightAtriumSignalRecord *signal in signals) {
        if (signal.signalAt <= 0) {
            continue;
        }
        if (!oldest || signal.signalAt < oldest.signalAt) {
            oldest = signal;
        }
    }
    return oldest ?: signals.firstObject;
}

- (void)applyFeedRecommendationContextToSignal:(TwilightAtriumSignalRecord *)signal {
    if (!signal) {
        return;
    }
    if (self.favorMark.length > 0) {
        signal.favorMark = self.favorMark;
    }
    if (self.favorName.length > 0) {
        signal.favorName = self.favorName;
    }
    if (self.favorPortrait.length > 0) {
        signal.favorPortrait = self.favorPortrait;
    }
}

@end
