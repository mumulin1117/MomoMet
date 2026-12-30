#import "TwilightParlorLedgerCopy.h"

@implementation TwilightParlorLedgerCopy

+ (NSString *)displayKinship:(NSString *)kinship {
    if ([kinship isEqualToString:@"feminine"]) {
        return NSLocalizedString(@"女性", nil);
    }
    if ([kinship isEqualToString:@"masculine"]) {
        return NSLocalizedString(@"男性", nil);
    }
    if ([kinship isEqualToString:@"unspoken"]) {
        return NSLocalizedString(@"回答しない", nil);
    }
    return kinship ?: @"";
}

+ (NSString *)displayAffinity:(NSString *)affinity {
    if ([affinity isEqualToString:@"feminine"]) {
        return NSLocalizedString(@"女性", nil);
    }
    if ([affinity isEqualToString:@"masculine"]) {
        return NSLocalizedString(@"男性", nil);
    }
    if ([affinity isEqualToString:@"everyone"]) {
        return NSLocalizedString(@"すべて", nil);
    }
    if ([affinity isEqualToString:@"unspoken"]) {
        return NSLocalizedString(@"回答しない", nil);
    }
    return affinity ?: @"";
}

+ (NSString *)displayCreed:(NSString *)creed {
    NSDictionary<NSString *, NSString *> *table = @{
        @"judaism": NSLocalizedString(@"ユダヤ教", nil),
        @"islam": NSLocalizedString(@"イスラム教", nil),
        @"christianity": NSLocalizedString(@"キリスト教", nil),
        @"druze": NSLocalizedString(@"ドルーズ派", nil),
        @"other": NSLocalizedString(@"その他", nil),
        @"unspoken": NSLocalizedString(@"回答しない", nil)
    };
    return table[creed] ?: (creed ?: @"");
}

+ (NSString *)displayAgeFromOriginDay:(NSString *)originDay {
    if (originDay.length < 10) {
        return @"";
    }
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    formatter.dateFormat = @"yyyy-MM-dd";
    NSDate *birth = [formatter dateFromString:originDay];
    if (!birth) {
        return @"";
    }
    NSDateComponents *components = [[NSCalendar currentCalendar] components:NSCalendarUnitYear
                                                                   fromDate:birth
                                                                     toDate:[NSDate date]
                                                                    options:0];
    return [NSString stringWithFormat:@"%ld", (long)MAX(components.year, 0)];
}

+ (NSArray<NSDictionary<NSString *, NSString *> *> *)kinshipChoiceOptions {
    return @[
        @{ @"title": NSLocalizedString(@"女性", nil), @"value": @"feminine" },
        @{ @"title": NSLocalizedString(@"男性", nil), @"value": @"masculine" },
        @{ @"title": NSLocalizedString(@"回答しない", nil), @"value": @"unspoken" }
    ];
}

+ (NSArray<NSDictionary<NSString *, NSString *> *> *)affinityChoiceOptions {
    return @[
        @{ @"title": NSLocalizedString(@"女性", nil), @"value": @"feminine" },
        @{ @"title": NSLocalizedString(@"男性", nil), @"value": @"masculine" },
        @{ @"title": NSLocalizedString(@"すべて", nil), @"value": @"everyone" },
        @{ @"title": NSLocalizedString(@"回答しない", nil), @"value": @"unspoken" }
    ];
}

+ (NSArray<NSDictionary<NSString *, NSString *> *> *)rhythmChoiceOptions {
    return @[
        @{ @"title": NSLocalizedString(@"勉強中", nil), @"value": @"勉強中" },
        @{ @"title": NSLocalizedString(@"学生", nil), @"value": @"学生" },
        @{ @"title": NSLocalizedString(@"仕事", nil), @"value": @"仕事" },
        @{ @"title": NSLocalizedString(@"ギャップイヤー", nil), @"value": @"ギャップイヤー" },
        @{ @"title": NSLocalizedString(@"旅行中", nil), @"value": @"旅行中" },
        @{ @"title": NSLocalizedString(@"回答しない", nil), @"value": @"回答しない" }
    ];
}

+ (NSArray<NSDictionary<NSString *, NSString *> *> *)creedChoiceOptions {
    return @[
        @{ @"title": NSLocalizedString(@"ユダヤ教", nil), @"value": @"judaism" },
        @{ @"title": NSLocalizedString(@"イスラム教", nil), @"value": @"islam" },
        @{ @"title": NSLocalizedString(@"キリスト教", nil), @"value": @"christianity" },
        @{ @"title": NSLocalizedString(@"ドルーズ派", nil), @"value": @"druze" },
        @{ @"title": NSLocalizedString(@"その他", nil), @"value": @"other" },
        @{ @"title": NSLocalizedString(@"回答しない", nil), @"value": @"unspoken" }
    ];
}

+ (NSArray<NSString *> *)majorJapaneseHavenChoices {
    return @[
        @"東京",
        @"横浜",
        @"大阪",
        @"名古屋",
        @"札幌",
        @"福岡",
        @"京都",
        @"神戸",
        @"仙台",
        @"広島",
        @"さいたま",
        @"千葉",
        @"静岡",
        @"那覇",
        @"新潟",
        @"金沢",
        @"岡山",
        @"熊本"
    ];
}

@end
