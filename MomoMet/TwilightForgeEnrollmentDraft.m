#import "TwilightForgeEnrollmentDraft.h"

@implementation TwilightForgeEnrollmentDraft

- (instancetype)init {
    self = [super init];
    if (self) {
        _relayChannel = @"";
        _innerLatch = @"";
        _covenantSealed = NO;
        _vintageLower = 18;
        _vintageUpper = 99;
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
    if (self.kinship.length > 0) {
        payload[@"kinship"] = self.kinship;
    }
    if (self.rhythm.length > 0) {
        payload[@"rhythm"] = self.rhythm;
    }
    if (self.affinity.length > 0) {
        payload[@"affinity"] = self.affinity;
    }
    if (self.creed.length > 0) {
        payload[@"creed"] = self.creed;
    }
    payload[@"vintageLower"] = @(self.vintageLower);
    payload[@"vintageUpper"] = @(self.vintageUpper);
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
