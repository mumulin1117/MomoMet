#import "ReturningMemberViewController.h"
#import "SceneDelegate.h"
#import "ForgeEnrollmentViewController.h"
#import "TwilightCovenantDocumentViewController.h"
#import "TwilightEULASheetViewController.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "TwilightForgeEnrollmentOrbit.h"
#import "TwilightParlorReach.h"
#import "TwilightBlankEditing.h"
#import "TwilightParlorLedgerRecord.h"
#import "MoeLoadGifVeil.h"

@interface ReturningMemberViewController () <UITextViewDelegate>

@property (nonatomic, strong) UIScrollView *circleScroll;
@property (nonatomic, strong) UIView *circleCanvas;
@property (nonatomic, strong) UITextField *relayChannel;
@property (nonatomic, strong) UITextField *innerLatch;
@property (nonatomic, strong) UIButton *latchSight;
@property (nonatomic, strong) UIButton *covenantMark;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;
@property (nonatomic, assign) BOOL latchRevealed;
@property (nonatomic, assign) BOOL covenantSealed;

@end

@implementation ReturningMemberViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    [self stageReturningCanvas];
    [self installTwilightBlankDismissEditing];
    [self installTwilightBlankDismissEditingOnView:self.circleScroll];
}

#pragma mark - Composition

- (void)stageReturningCanvas {
    self.circleScroll = [[UIScrollView alloc] init];
    self.circleScroll.translatesAutoresizingMaskIntoConstraints = NO;
    self.circleScroll.alwaysBounceVertical = YES;
    self.circleScroll.showsVerticalScrollIndicator = NO;
    self.circleScroll.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;

    self.circleCanvas = [[UIView alloc] init];
    self.circleCanvas.translatesAutoresizingMaskIntoConstraints = NO;

    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIButton *eulaPlate = [TwilightEULASheetViewController preludeEULAPillWithTarget:self action:@selector(preludeEULATouched:)];

    UIImageView *markGlyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"momomet-prelude-mark"]];
    markGlyph.translatesAutoresizingMaskIntoConstraints = NO;
    markGlyph.contentMode = UIViewContentModeScaleAspectFill;
    markGlyph.layer.cornerRadius = 17.0;
    markGlyph.clipsToBounds = YES;

    UILabel *momoMetTitle = [self inscriptionForMoment:@"MomoMet" color:UIColor.whiteColor font:[UIFont systemFontOfSize:30 weight:UIFontWeightHeavy]];
    UILabel *circleVow = [self inscriptionForMoment:NSLocalizedString(@"今いる友だちを通じて出会う。", nil)
                                               color:[UIColor colorWithRed:0.57 green:0.56 blue:0.66 alpha:1.0]
                                                font:[UIFont systemFontOfSize:17 weight:UIFontWeightRegular]];

    UILabel *mailWhisper = [self whisperCaptionFor:NSLocalizedString(@"メールアドレス", nil)];
    self.relayChannel = [self etchedChannelWithHint:@"you@email.com"];
    self.relayChannel.keyboardType = UIKeyboardTypeEmailAddress;
    self.relayChannel.textContentType = UITextContentTypeEmailAddress;
    self.relayChannel.autocapitalizationType = UITextAutocapitalizationTypeNone;

    UILabel *latchWhisper = [self whisperCaptionFor:NSLocalizedString(@"パスワード", nil)];
    self.innerLatch = [self etchedChannelWithHint:NSLocalizedString(@"パスワードを入力", nil)];
    self.innerLatch.secureTextEntry = YES;
    self.innerLatch.textContentType = UITextContentTypePassword;
    self.latchSight = [UIButton buttonWithType:UIButtonTypeSystem];
    self.latchSight.translatesAutoresizingMaskIntoConstraints = NO;
    [self.latchSight setImage:[UIImage imageNamed:@"latch-sight-veiled"] forState:UIControlStateNormal];
    [self.latchSight addTarget:self action:@selector(toggleLatchSight:) forControlEvents:UIControlEventTouchUpInside];

    UIButton *returningPlate = [self orbitPlateWithTitle:NSLocalizedString(@"ログイン", nil) brightFace:YES];
    [returningPlate addTarget:self action:@selector(returningPlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIView *freshCircleLane = [self freshCircleLane];

    self.covenantMark = [UIButton buttonWithType:UIButtonTypeCustom];
    self.covenantMark.translatesAutoresizingMaskIntoConstraints = NO;
    [self.covenantMark setImage:[UIImage imageNamed:@"covenant-mark-hollow"] forState:UIControlStateNormal];
    [self.covenantMark addTarget:self action:@selector(flipCovenantMark:) forControlEvents:UIControlEventTouchUpInside];
    UITextView *covenantInscription = [self makeCovenantInscription];

    [self.view addSubview:self.circleScroll];
    [self.circleScroll addSubview:self.circleCanvas];
    [self.circleCanvas addSubview:twilightVeil];
    [self.circleCanvas addSubview:preludeRecall];
    [self.circleCanvas addSubview:eulaPlate];
    [self.circleCanvas addSubview:markGlyph];
    [self.circleCanvas addSubview:momoMetTitle];
    [self.circleCanvas addSubview:circleVow];
    [self.circleCanvas addSubview:mailWhisper];
    [self.circleCanvas addSubview:self.relayChannel];
    [self.circleCanvas addSubview:latchWhisper];
    [self.circleCanvas addSubview:self.innerLatch];
    [self.circleCanvas addSubview:self.latchSight];
    [self.circleCanvas addSubview:returningPlate];
    [self.circleCanvas addSubview:freshCircleLane];
    [self.circleCanvas addSubview:self.covenantMark];
    [self.circleCanvas addSubview:covenantInscription];

    UILayoutGuide *twilightSafe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [self.circleScroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.circleScroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.circleScroll.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.circleScroll.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.circleCanvas.leadingAnchor constraintEqualToAnchor:self.circleScroll.contentLayoutGuide.leadingAnchor],
        [self.circleCanvas.trailingAnchor constraintEqualToAnchor:self.circleScroll.contentLayoutGuide.trailingAnchor],
        [self.circleCanvas.topAnchor constraintEqualToAnchor:self.circleScroll.contentLayoutGuide.topAnchor],
        [self.circleCanvas.bottomAnchor constraintEqualToAnchor:self.circleScroll.contentLayoutGuide.bottomAnchor],
        [self.circleCanvas.widthAnchor constraintEqualToAnchor:self.circleScroll.frameLayoutGuide.widthAnchor],
        [self.circleCanvas.heightAnchor constraintGreaterThanOrEqualToAnchor:self.circleScroll.frameLayoutGuide.heightAnchor],

        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.circleCanvas.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.circleCanvas.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.circleCanvas.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:twilightSafe.topAnchor constant:23.0],
        [preludeRecall.widthAnchor constraintEqualToConstant:28.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:28.0],

        [eulaPlate.trailingAnchor constraintEqualToAnchor:self.circleCanvas.trailingAnchor constant:-20.0],
        [eulaPlate.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],
        [eulaPlate.widthAnchor constraintEqualToConstant:64.0],
        [eulaPlate.heightAnchor constraintEqualToConstant:29.0],

        [markGlyph.centerXAnchor constraintEqualToAnchor:self.circleCanvas.centerXAnchor],
        [markGlyph.topAnchor constraintEqualToAnchor:self.circleCanvas.topAnchor constant:96.5],
        [markGlyph.widthAnchor constraintEqualToConstant:54.0],
        [markGlyph.heightAnchor constraintEqualToConstant:54.0],

        [momoMetTitle.topAnchor constraintEqualToAnchor:markGlyph.bottomAnchor constant:20.0],
        [momoMetTitle.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:16.0],
        [momoMetTitle.trailingAnchor constraintEqualToAnchor:self.circleCanvas.trailingAnchor constant:-16.0],

        [circleVow.topAnchor constraintEqualToAnchor:momoMetTitle.bottomAnchor constant:3.0],
        [circleVow.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:12.0],
        [circleVow.trailingAnchor constraintEqualToAnchor:self.circleCanvas.trailingAnchor constant:-12.0],

        [mailWhisper.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:23.5],
        [mailWhisper.topAnchor constraintEqualToAnchor:circleVow.bottomAnchor constant:40.0],

        [self.relayChannel.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:23.5],
        [self.relayChannel.trailingAnchor constraintEqualToAnchor:self.circleCanvas.trailingAnchor constant:-23.5],
        [self.relayChannel.topAnchor constraintEqualToAnchor:mailWhisper.bottomAnchor constant:8.0],
        [self.relayChannel.heightAnchor constraintEqualToConstant:52.0],

        [latchWhisper.leadingAnchor constraintEqualToAnchor:mailWhisper.leadingAnchor],
        [latchWhisper.topAnchor constraintEqualToAnchor:self.relayChannel.bottomAnchor constant:18.0],

        [self.innerLatch.leadingAnchor constraintEqualToAnchor:self.relayChannel.leadingAnchor],
        [self.innerLatch.trailingAnchor constraintEqualToAnchor:self.relayChannel.trailingAnchor],
        [self.innerLatch.topAnchor constraintEqualToAnchor:latchWhisper.bottomAnchor constant:6.0],
        [self.innerLatch.heightAnchor constraintEqualToConstant:52.0],

        [self.latchSight.trailingAnchor constraintEqualToAnchor:self.innerLatch.trailingAnchor constant:-12.0],
        [self.latchSight.centerYAnchor constraintEqualToAnchor:self.innerLatch.centerYAnchor],
        [self.latchSight.widthAnchor constraintEqualToConstant:18.0],
        [self.latchSight.heightAnchor constraintEqualToConstant:18.0],

        [returningPlate.leadingAnchor constraintEqualToAnchor:self.relayChannel.leadingAnchor],
        [returningPlate.trailingAnchor constraintEqualToAnchor:self.relayChannel.trailingAnchor],
        [returningPlate.topAnchor constraintEqualToAnchor:self.innerLatch.bottomAnchor constant:24.0],
        [returningPlate.heightAnchor constraintEqualToConstant:52.0],

        [freshCircleLane.centerXAnchor constraintEqualToAnchor:self.circleCanvas.centerXAnchor],
        [freshCircleLane.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.circleCanvas.leadingAnchor constant:16.0],
        [freshCircleLane.trailingAnchor constraintLessThanOrEqualToAnchor:self.circleCanvas.trailingAnchor constant:-16.0],
        [freshCircleLane.topAnchor constraintEqualToAnchor:returningPlate.bottomAnchor constant:32.0],

        [self.covenantMark.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:23.5],
        [self.covenantMark.topAnchor constraintGreaterThanOrEqualToAnchor:freshCircleLane.bottomAnchor constant:40.0],
        [self.covenantMark.widthAnchor constraintEqualToConstant:14.0],
        [self.covenantMark.heightAnchor constraintEqualToConstant:14.0],

        [covenantInscription.leadingAnchor constraintEqualToAnchor:self.covenantMark.trailingAnchor constant:10.0],
        [covenantInscription.trailingAnchor constraintEqualToAnchor:self.circleCanvas.trailingAnchor constant:-23.5],
        [covenantInscription.topAnchor constraintEqualToAnchor:self.covenantMark.topAnchor constant:-1.0],
        [covenantInscription.bottomAnchor constraintEqualToAnchor:self.circleCanvas.bottomAnchor constant:-46.0]
    ]];
}

#pragma mark - Controls

- (UITextView *)makeCovenantInscription {
    NSString *text = NSLocalizedString(@"18歳以上の方のみご利用いただけます。チェックしてログインすると、利用規約・プライバシーポリシーに同意したものとみなします。", nil);
    UIFont *font = [UIFont systemFontOfSize:12 weight:UIFontWeightRegular];
    UIColor *mutedTone = [UIColor colorWithRed:0.57 green:0.56 blue:0.66 alpha:1.0];
    UIColor *linkTone = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    NSMutableParagraphStyle *paragraphStyle = [[NSMutableParagraphStyle alloc] init];
    paragraphStyle.alignment = NSTextAlignmentLeft;
    paragraphStyle.lineSpacing = 3.0;

    NSMutableAttributedString *inscription = [[NSMutableAttributedString alloc] initWithString:text attributes:@{
        NSFontAttributeName: font,
        NSForegroundColorAttributeName: mutedTone,
        NSParagraphStyleAttributeName: paragraphStyle
    }];
    NSRange termsRange = [text rangeOfString:NSLocalizedString(@"利用規約", nil)];
    NSRange privacyRange = [text rangeOfString:NSLocalizedString(@"プライバシーポリシー", nil)];
    if (termsRange.location != NSNotFound) {
        [inscription addAttribute:NSLinkAttributeName value:@"momomet-covenant://terms" range:termsRange];
    }
    if (privacyRange.location != NSNotFound) {
        [inscription addAttribute:NSLinkAttributeName value:@"momomet-covenant://privacy" range:privacyRange];
    }

    UITextView *channel = [[UITextView alloc] init];
    channel.translatesAutoresizingMaskIntoConstraints = NO;
    channel.backgroundColor = UIColor.clearColor;
    channel.editable = NO;
    channel.scrollEnabled = NO;
    channel.textContainerInset = UIEdgeInsetsZero;
    channel.textContainer.lineFragmentPadding = 0;
    channel.delegate = self;
    channel.attributedText = inscription;
    channel.linkTextAttributes = @{
        NSForegroundColorAttributeName: linkTone,
        NSUnderlineStyleAttributeName: @(NSUnderlineStyleSingle)
    };
    [channel setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisVertical];
    [channel setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisVertical];
    return channel;
}

- (UIView *)freshCircleLane {
    UILabel *prompt = [self inscriptionForMoment:NSLocalizedString(@"アカウントをお持ちでないですか？", nil)
                                           color:[UIColor colorWithRed:0.57 green:0.56 blue:0.66 alpha:1.0]
                                            font:[UIFont systemFontOfSize:13 weight:UIFontWeightBold]];
    prompt.textAlignment = NSTextAlignmentLeft;
    [prompt setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];

    UIButton *signupLink = [UIButton buttonWithType:UIButtonTypeCustom];
    signupLink.translatesAutoresizingMaskIntoConstraints = NO;
    [signupLink setTitle:NSLocalizedString(@"新規登録はこちら", nil) forState:UIControlStateNormal];
    [signupLink setTitleColor:[UIColor colorWithRed:244.0 / 255.0 green:79.0 / 255.0 blue:135.0 / 255.0 alpha:1.0] forState:UIControlStateNormal];
    signupLink.titleLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightBold];
    [signupLink addTarget:self action:@selector(freshCircleTouched:) forControlEvents:UIControlEventTouchUpInside];
    [signupLink setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];

    UIStackView *lane = [[UIStackView alloc] initWithArrangedSubviews:@[prompt, signupLink]];
    lane.translatesAutoresizingMaskIntoConstraints = NO;
    lane.axis = UILayoutConstraintAxisHorizontal;
    lane.alignment = UIStackViewAlignmentCenter;
    lane.spacing = 4.0;
    return lane;
}

- (UILabel *)whisperCaptionFor:(NSString *)title {
    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.text = title;
    label.textColor = [UIColor colorWithRed:0.57 green:0.56 blue:0.66 alpha:1.0];
    UIFont *captionFont = [UIFont fontWithName:@"HiraginoSans-W7" size:12.0];
    if (!captionFont) {
        captionFont = [UIFont systemFontOfSize:12.0 weight:UIFontWeightBold];
    }
    label.font = captionFont;
    label.textAlignment = NSTextAlignmentLeft;
    return label;
}

- (UILabel *)inscriptionForMoment:(NSString *)text color:(UIColor *)color font:(UIFont *)font {
    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.text = text;
    label.textColor = color;
    label.font = font;
    label.textAlignment = NSTextAlignmentCenter;
    label.numberOfLines = 0;
    return label;
}

- (UITextField *)etchedChannelWithHint:(NSString *)hint {
    UITextField *channel = [[UITextField alloc] init];
    channel.translatesAutoresizingMaskIntoConstraints = NO;
    channel.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
    channel.layer.cornerRadius = 12.0;
    channel.layer.borderWidth = 1.0;
    channel.layer.borderColor = [UIColor colorWithRed:35.0 / 255.0 green:35.0 / 255.0 blue:48.0 / 255.0 alpha:1.0].CGColor;
    channel.textColor = UIColor.whiteColor;
    UIFont *etchedFont = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
    channel.font = etchedFont;
    channel.attributedPlaceholder = [[NSAttributedString alloc] initWithString:hint attributes:@{
        NSForegroundColorAttributeName: [UIColor colorWithRed:0.57 green:0.56 blue:0.66 alpha:1.0],
        NSFontAttributeName: etchedFont
    }];
    channel.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 15, 1)];
    channel.leftViewMode = UITextFieldViewModeAlways;
    return channel;
}

- (UIButton *)orbitPlateWithTitle:(NSString *)title brightFace:(BOOL)brightFace {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeSystem];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = brightFace ? UIColor.whiteColor : [UIColor colorWithRed:0.07 green:0.06 blue:0.11 alpha:1.0];
    [plate setTitle:title forState:UIControlStateNormal];
    [plate setTitleColor:brightFace ? [UIColor colorWithWhite:0.04 alpha:1.0] : UIColor.whiteColor forState:UIControlStateNormal];
    plate.titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightBold];
    plate.layer.cornerRadius = 12.0;
    plate.layer.borderWidth = brightFace ? 0 : 1.0;
    plate.layer.borderColor = [UIColor colorWithRed:0.14 green:0.13 blue:0.21 alpha:1.0].CGColor;
    return plate;
}

#pragma mark - Loading

- (void)presentMoeLoadVeil {
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
        self.moeLoadVeil.translatesAutoresizingMaskIntoConstraints = NO;
    }
    if (self.moeLoadVeil.superview != self.view) {
        [self.view addSubview:self.moeLoadVeil];
        [NSLayoutConstraint activateConstraints:@[
            [self.moeLoadVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
            [self.moeLoadVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
            [self.moeLoadVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
            [self.moeLoadVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
        ]];
    }
    [self.moeLoadVeil beginMoeLoadCycle];
}

- (void)dismissMoeLoadVeil {
    if (!self.moeLoadVeil.superview) {
        return;
    }
    [self.moeLoadVeil endMoeLoadCycle];
    [self.moeLoadVeil removeFromSuperview];
}

#pragma mark - Interaction

- (void)presentTwilightCovenantDocument:(TwilightCovenantDocumentKind)kind {
    TwilightCovenantDocumentViewController *document = [[TwilightCovenantDocumentViewController alloc] initWithCovenantKind:kind];
    [self.navigationController pushViewController:document animated:YES];
}

- (BOOL)textView:(UITextView *)textView shouldInteractWithURL:(NSURL *)URL inRange:(NSRange)characterRange interaction:(UITextItemInteraction)interaction {
    NSString *host = URL.host ?: @"";
    if ([host isEqualToString:@"terms"]) {
        [self presentTwilightCovenantDocument:TwilightCovenantDocumentKindTerms];
        return NO;
    }
    if ([host isEqualToString:@"privacy"]) {
        [self presentTwilightCovenantDocument:TwilightCovenantDocumentKindPrivacy];
        return NO;
    }
    return YES;
}

- (void)toggleLatchSight:(UIButton *)sender {
    self.latchRevealed = !self.latchRevealed;
    self.innerLatch.secureTextEntry = !self.latchRevealed;
    NSString *sightAsset = self.latchRevealed ? @"latch-sight-revealed" : @"latch-sight-veiled";
    [sender setImage:[UIImage imageNamed:sightAsset] forState:UIControlStateNormal];
}

- (void)flipCovenantMark:(UIButton *)sender {
    self.covenantSealed = !self.covenantSealed;
    NSString *choiceAsset = self.covenantSealed ? @"covenant-mark-sealed" : @"covenant-mark-hollow";
    [sender setImage:[UIImage imageNamed:choiceAsset] forState:UIControlStateNormal];
}

- (void)preludeRecallTouched:(UIButton *)sender {
    if (self.navigationController.viewControllers.count > 1) {
        [self.navigationController popViewControllerAnimated:YES];
        return;
    }
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)preludeEULATouched:(UIButton *)sender {
    [TwilightEULASheetViewController presentOverViewController:self];
}

- (nullable NSString *)validationMessageBeforeReturn {
    NSString *mail = [self.relayChannel.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mail.length == 0) {
        return NSLocalizedString(@"メールアドレスを入力してください。", nil);
    }
    if (self.innerLatch.text.length == 0) {
        return NSLocalizedString(@"パスワードを入力してください。", nil);
    }
    if (!self.covenantSealed) {
        return NSLocalizedString(@"利用規約への同意が必要です。", nil);
    }
    return nil;
}

- (void)returningPlateTouched:(UIButton *)sender {
    [self.view endEditing:YES];
    NSString *validation = [self validationMessageBeforeReturn];
    if (validation.length > 0) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:validation preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
        return;
    }
    NSString *mail = [self.relayChannel.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]].lowercaseString;
    NSString *latch = self.innerLatch.text ?: @"";
    sender.enabled = NO;
    [self presentMoeLoadVeil];
    [[TwilightParlorReach shared] returnPreludeWithRelayChannel:mail innerLatch:latch completion:^(TwilightParlorLedgerRecord *ledgerRecord, NSError *error) {
        [self dismissMoeLoadVeil];
        sender.enabled = YES;
        if (error) {
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:error.localizedDescription preferredStyle:UIAlertControllerStyleAlert];
            [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
            [self presentViewController:alert animated:YES completion:nil];
            return;
        }
        if (ledgerRecord.ledgerMark.length > 0) {
            [[TwilightParlorReach shared] persistActiveLedgerMark:ledgerRecord.ledgerMark];
        }
        [self ascendToTwilightPivot];
    }];
}

- (void)ascendToTwilightPivot {
    [SceneDelegate applyTwilightRootForCurrentSessionInWindow:self.view.window];
    [self.view.window makeKeyAndVisible];
}

- (void)freshCircleTouched:(UIButton *)sender {
    UINavigationController *orbit = self.navigationController;
    if ([orbit.viewControllers.firstObject isKindOfClass:[ForgeEnrollmentViewController class]]) {
        [orbit popToRootViewControllerAnimated:YES];
        return;
    }
    ForgeEnrollmentViewController *enrollmentGate = [[ForgeEnrollmentViewController alloc] init];
    UINavigationController *enrollmentOrbit = [[UINavigationController alloc] initWithRootViewController:enrollmentGate];
    enrollmentOrbit.forgeEnrollmentDraft = [[TwilightForgeEnrollmentDraft alloc] init];
    enrollmentOrbit.navigationBarHidden = YES;
    enrollmentOrbit.modalPresentationStyle = UIModalPresentationFullScreen;
    UIWindow *hostWindow = self.view.window;
    [self dismissViewControllerAnimated:YES completion:^{
        if (!hostWindow) {
            return;
        }
        UIViewController *presenter = hostWindow.rootViewController;
        while (presenter.presentedViewController) {
            presenter = presenter.presentedViewController;
        }
        [presenter presentViewController:enrollmentOrbit animated:YES completion:nil];
    }];
}

@end
