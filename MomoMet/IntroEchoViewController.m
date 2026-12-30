#import "IntroEchoViewController.h"
#import "TwilightFlowScrollStage.h"
#import "PortraitForgeViewController.h"
#import "TwilightForgeEnrollmentOrbit.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorLedgerRecord.h"
#import "MoeLoadGifVeil.h"
#import "TwilightBlankEditing.h"

@interface IntroEchoViewController () <UITextViewDelegate>
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, strong) UIView *echoCanvas;
@property (nonatomic, strong) UITextView *echoChannel;
@property (nonatomic, strong) UILabel *echoPlaceholder;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;

@end

@implementation IntroEchoViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    [self stageEchoCanvas];
    [self installTwilightBlankDismissEditing];
}

#pragma mark - Composition

- (void)stageEchoCanvas {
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

    UIButton *realmTonguePlate = [self realmTonguePlate];
    UIButton *circleDeparture = [UIButton buttonWithType:UIButtonTypeSystem];
    circleDeparture.translatesAutoresizingMaskIntoConstraints = NO;
    [circleDeparture setTitle:NSLocalizedString(@"ログアウト", nil) forState:UIControlStateNormal];
    [circleDeparture setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    UIFont *departureFont = [UIFont fontWithName:@"HiraginoSans-W7" size:12.0];
    if (!departureFont) {
        departureFont = [UIFont systemFontOfSize:12.0 weight:UIFontWeightBold];
    }
    circleDeparture.titleLabel.font = departureFont;
    [circleDeparture addTarget:self action:@selector(circleDepartureTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIView *orbitProgressLane = [self orbitProgressLaneWithLitCount:3 total:3];

    UILabel *echoQuestion = [self inscriptionForMoment:NSLocalizedString(@"自己紹介", nil)
                                                 color:UIColor.whiteColor
                                                  font:[UIFont systemFontOfSize:24 weight:UIFontWeightHeavy]];
    echoQuestion.textAlignment = NSTextAlignmentLeft;

    UILabel *echoWhisper = [self inscriptionForMoment:NSLocalizedString(@"好きなこと、思わず笑ってしまうこと、\nどんな出会いを求めているかなど、あなたについて少し\n教えてください。", nil)
                                              color:[UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0]
                                               font:[UIFont systemFontOfSize:14 weight:UIFontWeightRegular]];
    echoWhisper.textAlignment = NSTextAlignmentLeft;
    echoWhisper.numberOfLines = 0;

    self.echoCanvas = [[UIView alloc] init];
    self.echoCanvas.translatesAutoresizingMaskIntoConstraints = NO;
    self.echoCanvas.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
    self.echoCanvas.layer.cornerRadius = 12.0;
    self.echoCanvas.layer.borderWidth = 1.0;
    self.echoCanvas.layer.borderColor = [UIColor colorWithRed:107.0 / 255.0 green:79.0 / 255.0 blue:244.0 / 255.0 alpha:1.0].CGColor;
    self.echoCanvas.clipsToBounds = YES;

    self.echoChannel = [[UITextView alloc] init];
    self.echoChannel.translatesAutoresizingMaskIntoConstraints = NO;
    self.echoChannel.backgroundColor = UIColor.clearColor;
    self.echoChannel.textColor = UIColor.whiteColor;
    self.echoChannel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
    self.echoChannel.textContainerInset = UIEdgeInsetsMake(14.0, 11.0, 14.0, 11.0);
    self.echoChannel.delegate = self;

    self.echoPlaceholder = [[UILabel alloc] init];
    self.echoPlaceholder.translatesAutoresizingMaskIntoConstraints = NO;
    self.echoPlaceholder.text = NSLocalizedString(@"任意", nil);
    self.echoPlaceholder.textColor = [UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0];
    self.echoPlaceholder.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];

    UIImageView *echoWhisperCue = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"echo-whisper-cue"]];
    echoWhisperCue.translatesAutoresizingMaskIntoConstraints = NO;
    echoWhisperCue.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *echoDeferral = [self inscriptionForMoment:NSLocalizedString(@"この項目はあとから入力できます。", nil)
                                               color:[UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0]
                                                font:[UIFont systemFontOfSize:12 weight:UIFontWeightRegular]];

    UIButton *onwardPlate = [self onwardOrbitPlate];
    [onwardPlate addTarget:self action:@selector(onwardOrbitTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.echoCanvas addSubview:self.echoChannel];
    [self.echoCanvas addSubview:self.echoPlaceholder];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:realmTonguePlate];
    [self.flowStage.canvas addSubview:circleDeparture];
    [self.flowStage.canvas addSubview:orbitProgressLane];
    [self.flowStage.canvas addSubview:echoQuestion];
    [self.flowStage.canvas addSubview:echoWhisper];
    [self.flowStage.canvas addSubview:self.echoCanvas];
    [self.flowStage.canvas addSubview:echoWhisperCue];
    [self.flowStage.canvas addSubview:echoDeferral];
    [self.flowStage.canvas addSubview:onwardPlate];

    UILayoutGuide *twilightSafe = self.flowStage.safeGuide;
    CGFloat plateInset = 23.5;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.flowStage.canvas.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.flowStage.canvas.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:twilightSafe.topAnchor constant:12.0],
        [preludeRecall.widthAnchor constraintEqualToConstant:28.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:28.0],

        [circleDeparture.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-23.5],
        [circleDeparture.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],

        [realmTonguePlate.trailingAnchor constraintEqualToAnchor:circleDeparture.leadingAnchor constant:-12.0],
        [realmTonguePlate.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],
        [realmTonguePlate.heightAnchor constraintEqualToConstant:29.0],

        [orbitProgressLane.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [orbitProgressLane.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [orbitProgressLane.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:30.0],
        [orbitProgressLane.heightAnchor constraintEqualToConstant:4.0],

        [echoQuestion.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [echoQuestion.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [echoQuestion.topAnchor constraintEqualToAnchor:orbitProgressLane.bottomAnchor constant:24.0],

        [echoWhisper.leadingAnchor constraintEqualToAnchor:echoQuestion.leadingAnchor],
        [echoWhisper.trailingAnchor constraintEqualToAnchor:echoQuestion.trailingAnchor],
        [echoWhisper.topAnchor constraintEqualToAnchor:echoQuestion.bottomAnchor constant:10.0],

        [self.echoCanvas.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [self.echoCanvas.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [self.echoCanvas.topAnchor constraintEqualToAnchor:echoWhisper.bottomAnchor constant:28.0],
        [self.echoCanvas.heightAnchor constraintEqualToConstant:180.0],

        [self.echoChannel.leadingAnchor constraintEqualToAnchor:self.echoCanvas.leadingAnchor],
        [self.echoChannel.trailingAnchor constraintEqualToAnchor:self.echoCanvas.trailingAnchor],
        [self.echoChannel.topAnchor constraintEqualToAnchor:self.echoCanvas.topAnchor],
        [self.echoChannel.bottomAnchor constraintEqualToAnchor:self.echoCanvas.bottomAnchor],

        [self.echoPlaceholder.leadingAnchor constraintEqualToAnchor:self.echoCanvas.leadingAnchor constant:15.0],
        [self.echoPlaceholder.topAnchor constraintEqualToAnchor:self.echoCanvas.topAnchor constant:14.0],

        [echoWhisperCue.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [echoWhisperCue.topAnchor constraintEqualToAnchor:self.echoCanvas.bottomAnchor constant:12.0],
        [echoWhisperCue.widthAnchor constraintEqualToConstant:14.0],
        [echoWhisperCue.heightAnchor constraintEqualToConstant:14.0],

        [echoDeferral.leadingAnchor constraintEqualToAnchor:echoWhisperCue.trailingAnchor constant:6.0],
        [echoDeferral.centerYAnchor constraintEqualToAnchor:echoWhisperCue.centerYAnchor],
        [echoDeferral.trailingAnchor constraintLessThanOrEqualToAnchor:orbitProgressLane.trailingAnchor],

        [onwardPlate.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [onwardPlate.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [onwardPlate.topAnchor constraintGreaterThanOrEqualToAnchor:echoDeferral.bottomAnchor constant:20.0],
        [onwardPlate.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-228.0],
        [onwardPlate.heightAnchor constraintEqualToConstant:52.0]
    ]];
}

#pragma mark - UITextViewDelegate

- (void)textViewDidChange:(UITextView *)textView {
    self.echoPlaceholder.hidden = textView.text.length > 0;
}

#pragma mark - Shared chrome

- (UIButton *)realmTonguePlate {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeSystem];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    UIFont *tongueFont = [UIFont fontWithName:@"HiraginoSans-W7" size:13.0];
    if (!tongueFont) {
        tongueFont = [UIFont systemFontOfSize:13.0 weight:UIFontWeightBold];
    }
    UIColor *tongueFill = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
    UIButtonConfiguration *tongueConfig = [UIButtonConfiguration filledButtonConfiguration];
    tongueConfig.baseBackgroundColor = tongueFill;
    tongueConfig.background.backgroundColor = tongueFill;
    tongueConfig.baseForegroundColor = UIColor.whiteColor;
    tongueConfig.cornerStyle = UIButtonConfigurationCornerStyleFixed;
    tongueConfig.background.cornerRadius = 14.5;
    tongueConfig.background.strokeColor = [UIColor colorWithRed:35.0 / 255.0 green:35.0 / 255.0 blue:48.0 / 255.0 alpha:1.0];
    tongueConfig.background.strokeWidth = 1.0;
    tongueConfig.image = [UIImage imageNamed:@"realm-tongue"];
    tongueConfig.title = NSLocalizedString(@"日本語", nil);
    tongueConfig.imagePadding = 5.0;
    tongueConfig.imagePlacement = NSDirectionalRectEdgeLeading;
    tongueConfig.contentInsets = NSDirectionalEdgeInsetsMake(0, 10, 0, 10);
    tongueConfig.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey,id> * _Nonnull(NSDictionary<NSAttributedStringKey,id> * _Nonnull incoming) {
        NSMutableDictionary *outgoing = [incoming mutableCopy];
        outgoing[NSFontAttributeName] = tongueFont;
        return outgoing;
    };
    tongueConfig.titleLineBreakMode = NSLineBreakByClipping;
    plate.configuration = tongueConfig;
    [plate setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [plate setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    return plate;
}

- (UIView *)orbitProgressLaneWithLitCount:(NSInteger)litCount total:(NSInteger)total {
    UIStackView *lane = [[UIStackView alloc] init];
    lane.translatesAutoresizingMaskIntoConstraints = NO;
    lane.axis = UILayoutConstraintAxisHorizontal;
    lane.spacing = 6.0;
    lane.distribution = UIStackViewDistributionFillEqually;
    UIColor *litTone = [UIColor colorWithRed:244.0 / 255.0 green:79.0 / 255.0 blue:135.0 / 255.0 alpha:1.0];
    UIColor *dimTone = [UIColor colorWithRed:35.0 / 255.0 green:35.0 / 255.0 blue:48.0 / 255.0 alpha:1.0];
    for (NSInteger index = 0; index < total; index++) {
        UIView *segment = [[UIView alloc] init];
        segment.backgroundColor = index < litCount ? litTone : dimTone;
        segment.layer.cornerRadius = 2.0;
        [lane addArrangedSubview:segment];
    }
    return lane;
}

- (UIButton *)onwardOrbitPlate {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeSystem];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    UIButtonConfiguration *orbitConfig = [UIButtonConfiguration filledButtonConfiguration];
    orbitConfig.baseBackgroundColor = UIColor.whiteColor;
    orbitConfig.baseForegroundColor = [UIColor colorWithWhite:0.04 alpha:1.0];
    orbitConfig.cornerStyle = UIButtonConfigurationCornerStyleFixed;
    orbitConfig.background.cornerRadius = 12.0;
    orbitConfig.title = NSLocalizedString(@"次へ", nil);
    orbitConfig.image = [UIImage imageNamed:@"orbit-forward"];
    orbitConfig.imagePlacement = NSDirectionalRectEdgeTrailing;
    orbitConfig.imagePadding = 8.0;
    orbitConfig.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey,id> * _Nonnull(NSDictionary<NSAttributedStringKey,id> * _Nonnull incoming) {
        NSMutableDictionary *outgoing = [incoming mutableCopy];
        outgoing[NSFontAttributeName] = [UIFont systemFontOfSize:18 weight:UIFontWeightBold];
        return outgoing;
    };
    plate.configuration = orbitConfig;
    return plate;
}

- (UILabel *)inscriptionForMoment:(NSString *)text color:(UIColor *)color font:(UIFont *)font {
    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.text = text;
    label.textColor = color;
    label.font = font;
    label.numberOfLines = 0;
    return label;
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

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)circleDepartureTouched:(UIButton *)sender {
    [self.navigationController dismissViewControllerAnimated:YES completion:nil];
}

- (void)onwardOrbitTouched:(UIButton *)sender {
    [self.view endEditing:YES];
    TwilightForgeEnrollmentDraft *draft = self.navigationController.forgeEnrollmentDraft;
    draft.echo = [self.echoChannel.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *validation = [draft validationMessageBeforeSummon];
    if (validation.length > 0) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:validation preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
        return;
    }
    sender.enabled = NO;
    [self presentMoeLoadVeil];
    [[TwilightParlorReach shared] summonForgeEnrollmentWithDraft:draft completion:^(NSString *sessionMark, TwilightParlorLedgerRecord *ledgerRecord, NSError *error) {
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
        PortraitForgeViewController *forge = [[PortraitForgeViewController alloc] init];
        [self.navigationController pushViewController:forge animated:YES];
    }];
}

@end
