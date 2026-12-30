#import "TwilightForgeEnrollmentDraft.h"

@implementation TwilightForgeEnrollmentDraft

- (instancetype)init {
    self = [super init];
    if (self) {
        _relayChannel = @"";
        _innerLatch = @"";
        _covenantSealed = NO;
    }
    return self;
}

- (NSDictionary *)parlorSummonPayload {
    NSMutableDictionary *payload = [NSMutableDictionary dictionary];
    NSString *mail = [self.relayChannel stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]].lowercaseString;
    payload[@"relayChannel"] = mail ?: @"";
    payload[@"innerLatch"] = self.innerLatch ?: @"";
    if (self.originDay.length > 0) {
        payload[@"originDay"] = self.originDay;
    }
    if (self.haven.length > 0) {
        payload[@"haven"] = self.haven;
    }
    // 注册页不再选择匹配年龄，保留接口原有的默认范围。
    payload[@"vintageLower"] = @18;
    payload[@"vintageUpper"] = @99;
    payload[@"echo"] = self.echo ?: @"";
    return payload;
}

- (nullable NSString *)validationMessageForRelayGate {
    NSString *mail = [self.relayChannel stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mail.length == 0) {
        return NSLocalizedString(@"メールアドレスを入力してください。", nil);
    }
    if (self.innerLatch.length == 0) {
        return NSLocalizedString(@"パスワードを入力してください。", nil);
    }
    if (!self.covenantSealed) {
        return NSLocalizedString(@"利用規約への同意が必要です。", nil);
    }
    return nil;
}

- (nullable NSString *)validationMessageBeforeSummon {
    NSString *relayGate = [self validationMessageForRelayGate];
    if (relayGate.length > 0) {
        return relayGate;
    }
    if (self.originDay.length == 0) {
        return NSLocalizedString(@"生年月日を選択してください。", nil);
    }
    return nil;
}

@end
