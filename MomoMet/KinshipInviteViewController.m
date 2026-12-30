#import "KinshipInviteViewController.h"
#import "TwilightFlowScrollStage.h"
#import "KinshipInviteCodeSheetViewController.h"
#import "TwilightKinshipInviteSupport.h"
#import "TwilightParlorReach.h"

@interface KinshipInviteViewController ()
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, strong) UIButton *codeRevealPlate;
@property (nonatomic, strong) UIButton *linkSharePlate;

@end

@implementation KinshipInviteViewController

- (UIFont *)inviteFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)inviteFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    [self stageKinshipInviteCanvas];
}

#pragma mark - Composition

- (void)stageKinshipInviteCanvas {
    self.flowStage = [[TwilightFlowScrollStage alloc] init];
    [self.flowStage installInHostView:self.view];

    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    UILabel *inviteBanner = [[UILabel alloc] init];
    inviteBanner.translatesAutoresizingMaskIntoConstraints = NO;
    inviteBanner.text = NSLocalizedString(@"その他", nil);
    inviteBanner.textColor = UIColor.whiteColor;
    inviteBanner.font = [self inviteFaceW7:17.0];
    inviteBanner.textAlignment = NSTextAlignmentCenter;

    UIImageView *inviteSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"kinship-invite-seal"]];
    inviteSeal.translatesAutoresizingMaskIntoConstraints = NO;
    inviteSeal.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *referralHeading = [[UILabel alloc] init];
    referralHeading.translatesAutoresizingMaskIntoConstraints = NO;
    referralHeading.text = NSLocalizedString(@"紹介する", nil);
    referralHeading.textColor = UIColor.whiteColor;
    referralHeading.font = [self inviteFaceW7:24.0];
    referralHeading.textAlignment = NSTextAlignmentCenter;

    UIColor *inviteMutedTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
    UILabel *referralWhisper = [[UILabel alloc] init];
    referralWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    referralWhisper.numberOfLines = 0;
    referralWhisper.textAlignment = NSTextAlignmentCenter;
    NSMutableParagraphStyle *referralParagraph = [[NSMutableParagraphStyle alloc] init];
    referralParagraph.lineSpacing = 5.0;
    referralParagraph.alignment = NSTextAlignmentCenter;
    NSString *referralCopy = NSLocalizedString(@"素敵な人に出会ったら、あなたのコードを見せましょう。\n相手がスキャンしてプロフィールを作成すると、\nすぐにつながることができます。", nil);
    referralWhisper.attributedText = [[NSAttributedString alloc] initWithString:referralCopy attributes:@{
        NSFontAttributeName: [self inviteFaceW5:13.0],
        NSForegroundColorAttributeName: inviteMutedTone,
        NSParagraphStyleAttributeName: referralParagraph
    }];

    self.codeRevealPlate = [self invitePlateWithTitle:NSLocalizedString(@"紹介コードを表示", nil)
                                                image:[UIImage imageNamed:@"kinship-qr-glyphs"]
                                          filledPink:YES];
    [self.codeRevealPlate addTarget:self action:@selector(kinshipCodeRevealTouched) forControlEvents:UIControlEventTouchUpInside];

    self.linkSharePlate = [self invitePlateWithTitle:NSLocalizedString(@"招待リンクを共有", nil)
                                               image:[UIImage imageNamed:@"kinship-link-glyphs"]
                                         filledPink:NO];
    [self.linkSharePlate addTarget:self action:@selector(kinshipLinkShareTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:inviteBanner];
    [self.flowStage.canvas addSubview:inviteSeal];
    [self.flowStage.canvas addSubview:referralHeading];
    [self.flowStage.canvas addSubview:referralWhisper];
    [self.flowStage.canvas addSubview:self.codeRevealPlate];
    [self.flowStage.canvas addSubview:self.linkSharePlate];

    UILayoutGuide *twilightSafe = self.flowStage.safeGuide;
    CGFloat plateInset = 24.0;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.flowStage.canvas.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.flowStage.canvas.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:twilightSafe.topAnchor constant:12.0],
        [preludeRecall.widthAnchor constraintEqualToConstant:28.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:28.0],

        [inviteBanner.centerXAnchor constraintEqualToAnchor:self.flowStage.canvas.centerXAnchor],
        [inviteBanner.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],
        [inviteBanner.leadingAnchor constraintGreaterThanOrEqualToAnchor:preludeRecall.trailingAnchor constant:8.0],
        [inviteBanner.trailingAnchor constraintLessThanOrEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-15.0],

        [inviteSeal.centerXAnchor constraintEqualToAnchor:self.flowStage.canvas.centerXAnchor],
        [inviteSeal.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:72.0],
        [inviteSeal.widthAnchor constraintEqualToConstant:96.0],
        [inviteSeal.heightAnchor constraintEqualToConstant:96.0],

        [referralHeading.centerXAnchor constraintEqualToAnchor:self.flowStage.canvas.centerXAnchor],
        [referralHeading.topAnchor constraintEqualToAnchor:inviteSeal.bottomAnchor constant:28.0],
        [referralHeading.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [referralHeading.trailingAnchor constraintLessThanOrEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],

        [referralWhisper.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [referralWhisper.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [referralWhisper.topAnchor constraintEqualToAnchor:referralHeading.bottomAnchor constant:16.0],

        [self.codeRevealPlate.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [self.codeRevealPlate.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [self.codeRevealPlate.topAnchor constraintEqualToAnchor:referralWhisper.bottomAnchor constant:32.0],
        [self.codeRevealPlate.heightAnchor constraintEqualToConstant:52.0],

        [self.linkSharePlate.leadingAnchor constraintEqualToAnchor:self.codeRevealPlate.leadingAnchor],
        [self.linkSharePlate.trailingAnchor constraintEqualToAnchor:self.codeRevealPlate.trailingAnchor],
        [self.linkSharePlate.topAnchor constraintEqualToAnchor:self.codeRevealPlate.bottomAnchor constant:12.0],
        [self.linkSharePlate.heightAnchor constraintEqualToConstant:52.0],
        [twilightSafe.bottomAnchor constraintGreaterThanOrEqualToAnchor:self.linkSharePlate.bottomAnchor constant:24.0]
    ]];
}

- (UIButton *)invitePlateWithTitle:(NSString *)title image:(UIImage *)image filledPink:(BOOL)filledPink {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.layer.cornerRadius = 12.0;
    UIColor *titleTone = filledPink ? [UIColor colorWithWhite:0.04 alpha:1.0] : UIColor.whiteColor;
    if (filledPink) {
        plate.backgroundColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    } else {
        plate.backgroundColor = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
        plate.layer.borderWidth = 1.5;
        plate.layer.borderColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0].CGColor;
    }

    UIImageView *glyph = [[UIImageView alloc] initWithImage:image];
    glyph.translatesAutoresizingMaskIntoConstraints = NO;
    glyph.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *plateCaption = [[UILabel alloc] init];
    plateCaption.translatesAutoresizingMaskIntoConstraints = NO;
    plateCaption.text = title;
    plateCaption.textColor = titleTone;
    plateCaption.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];

    UIStackView *plateRow = [[UIStackView alloc] initWithArrangedSubviews:@[glyph, plateCaption]];
    plateRow.translatesAutoresizingMaskIntoConstraints = NO;
    plateRow.axis = UILayoutConstraintAxisHorizontal;
    plateRow.spacing = 10.0;
    plateRow.alignment = UIStackViewAlignmentCenter;
    plateRow.userInteractionEnabled = NO;

    [plate addSubview:plateRow];
    [NSLayoutConstraint activateConstraints:@[
        [glyph.widthAnchor constraintEqualToConstant:20.0],
        [glyph.heightAnchor constraintEqualToConstant:20.0],
        [plateRow.centerXAnchor constraintEqualToAnchor:plate.centerXAnchor],
        [plateRow.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor]
    ]];
    return plate;
}

#pragma mark - Interaction

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (BOOL)kinshipInviteEnsureActiveSession {
    if ([[TwilightParlorReach shared] hasActiveLedgerSession]) {
        return YES;
    }
    [self presentKinshipInviteAlert:NSLocalizedString(@"ログインしてから招待できます。", nil)];
    return NO;
}

- (nullable NSURL *)kinshipInviteURLForActiveSession {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    return [TwilightKinshipInviteSupport inviteURLForLedgerMark:ledgerMark];
}

- (void)kinshipCodeRevealTouched {
    if (![self kinshipInviteEnsureActiveSession]) {
        return;
    }
    NSURL *inviteURL = [self kinshipInviteURLForActiveSession];
    if (!inviteURL) {
        [self presentKinshipInviteAlert:NSLocalizedString(@"紹介コードを作成できませんでした。", nil)];
        return;
    }
    NSString *displayCode = [TwilightKinshipInviteSupport displayCodeForLedgerMark:[[TwilightParlorReach shared] activeLedgerMark]];
    [KinshipInviteCodeSheetViewController presentOverViewController:self inviteURL:inviteURL displayCode:displayCode];
}

- (void)kinshipLinkShareTouched {
    if (![self kinshipInviteEnsureActiveSession]) {
        return;
    }
    NSURL *inviteURL = [self kinshipInviteURLForActiveSession];
    if (!inviteURL) {
        [self presentKinshipInviteAlert:NSLocalizedString(@"招待リンクを作成できませんでした。", nil)];
        return;
    }
    NSString *message = [TwilightKinshipInviteSupport shareMessageForInviteURL:inviteURL];
    UIActivityViewController *activity = [[UIActivityViewController alloc] initWithActivityItems:@[message, inviteURL]
                                                                             applicationActivities:nil];
    UIPopoverPresentationController *popover = activity.popoverPresentationController;
    if (popover) {
        popover.sourceView = self.linkSharePlate;
        popover.sourceRect = self.linkSharePlate.bounds;
    }
    [self presentViewController:activity animated:YES completion:nil];
}

- (void)presentKinshipInviteAlert:(NSString *)message {
    if (message.length == 0) {
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

@end
