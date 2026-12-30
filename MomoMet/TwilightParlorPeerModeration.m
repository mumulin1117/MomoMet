#import "TwilightParlorPeerModeration.h"
#import "TwilightChoiceSheetOption.h"
#import "TwilightChoiceSheetViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightUserReportViewController.h"

@implementation TwilightParlorPeerModeration

+ (void)presentFromViewController:(UIViewController *)host
                       ledgerMark:(NSString *)ledgerMark
                       parlorName:(NSString *)parlorName
                afterBlockHandler:(void (^)(void))afterBlock {
    NSString *targetMark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (!host || targetMark.length == 0) {
        return;
    }
    NSString *displayName = parlorName.length > 0 ? parlorName : targetMark;
    __weak UIViewController *weakHost = host;

    TwilightChoiceSheetOption *report = [TwilightChoiceSheetOption optionWithTitle:NSLocalizedString(@"ユーザーを通報", nil)
                                                                         glyphName:@"twilight-choice-sheet-report-glyph"
                                                                           handler:^{
        UIViewController *presenter = weakHost;
        if (!presenter) {
            return;
        }
        TwilightUserReportViewController *reportVC = [[TwilightUserReportViewController alloc] initWithReportedLedgerMark:targetMark
                                                                                                               parlorName:displayName];
        [presenter.navigationController pushViewController:reportVC animated:YES];
    }];
    TwilightChoiceSheetOption *block = [TwilightChoiceSheetOption optionWithTitle:NSLocalizedString(@"ユーザーをブロック", nil)
                                                                        glyphName:@"twilight-choice-sheet-block-glyph"
                                                                          handler:^{
        UIViewController *presenter = weakHost;
        if (!presenter) {
            return;
        }
        [TwilightParlorPeerModeration confirmBlockFromViewController:presenter
                                                          ledgerMark:targetMark
                                                         displayName:displayName
                                                   afterBlockHandler:afterBlock];
    }];
    [TwilightChoiceSheetViewController presentOverViewController:host options:@[report, block]];
}

+ (void)confirmBlockFromViewController:(UIViewController *)host
                            ledgerMark:(NSString *)ledgerMark
                           displayName:(NSString *)displayName
                     afterBlockHandler:(void (^)(void))afterBlock {
    NSString *message = [NSString stringWithFormat:NSLocalizedString(@"%@さんをブロックしますか？\nブロックすると、このユーザーはあなたに表示されなくなります。", nil), displayName];
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"キャンセル", nil) style:UIAlertActionStyleCancel handler:nil]];
    __weak UIViewController *weakHost = host;
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"ブロックする", nil) style:UIAlertActionStyleDestructive handler:^(UIAlertAction *action) {
        UIViewController *presenter = weakHost;
        if (!presenter) {
            return;
        }
        [TwilightParlorPeerModeration submitBlockFromViewController:presenter
                                                         ledgerMark:ledgerMark
                                                  afterBlockHandler:afterBlock];
    }]];
    [host presentViewController:alert animated:YES completion:nil];
}

+ (void)submitBlockFromViewController:(UIViewController *)host
                           ledgerMark:(NSString *)ledgerMark
                    afterBlockHandler:(void (^)(void))afterBlock {
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (viewerMark.length == 0) {
        [self presentAlertFromViewController:host message:NSLocalizedString(@"アカウント情報の取得に失敗しました。", nil)];
        return;
    }
    __weak UIViewController *weakHost = host;
    [[TwilightParlorReach shared] blockParlorUserForViewerMark:viewerMark targetMark:ledgerMark completion:^(NSError *error) {
        UIViewController *presenter = weakHost;
        if (!presenter) {
            return;
        }
        if (error) {
            [TwilightParlorPeerModeration presentAlertFromViewController:presenter message:error.localizedDescription];
            return;
        }
        UIAlertController *toast = [UIAlertController alertControllerWithTitle:nil message:NSLocalizedString(@"ブロックしました", nil) preferredStyle:UIAlertControllerStyleAlert];
        [presenter presentViewController:toast animated:YES completion:^{
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.9 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [toast dismissViewControllerAnimated:YES completion:^{
                    if (afterBlock) {
                        afterBlock();
                    }
                }];
            });
        }];
    }];
}

+ (void)presentAlertFromViewController:(UIViewController *)host message:(NSString *)message {
    NSString *body = message.length > 0 ? message : NSLocalizedString(@"通信に失敗しました。しばらくしてからお試しください。", nil);
    UIAlertController *failure = [UIAlertController alertControllerWithTitle:nil message:body preferredStyle:UIAlertControllerStyleAlert];
    [failure addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [host presentViewController:failure animated:YES completion:nil];
}

@end
