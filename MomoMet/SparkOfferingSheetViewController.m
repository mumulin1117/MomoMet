#import "SparkOfferingSheetViewController.h"

@interface SparkOfferingSheetViewController ()

@property (nonatomic, strong) UIView *twilightVeil;
@property (nonatomic, strong) UIView *offeringPanel;

@end

@implementation SparkOfferingSheetViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    [self stageOfferingSheet];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self animateOfferingPresentation];
}

#pragma mark - Composition

- (void)stageOfferingSheet {
    self.twilightVeil = [[UIView alloc] init];
    self.twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
    UITapGestureRecognizer *veilTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(offeringVeilTouched)];
    [self.twilightVeil addGestureRecognizer:veilTap];

    self.offeringPanel = [[UIView alloc] init];
    self.offeringPanel.translatesAutoresizingMaskIntoConstraints = NO;
    self.offeringPanel.backgroundColor = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    self.offeringPanel.layer.cornerRadius = 20.0;
    self.offeringPanel.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    self.offeringPanel.clipsToBounds = YES;

    UIView *offeringTopRim = [[UIView alloc] init];
    offeringTopRim.translatesAutoresizingMaskIntoConstraints = NO;
    offeringTopRim.backgroundColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];

    UIView *offeringLatch = [[UIView alloc] init];
    offeringLatch.translatesAutoresizingMaskIntoConstraints = NO;
    offeringLatch.backgroundColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    offeringLatch.layer.cornerRadius = 2.0;

    UIFont *offeringTitleFont = [UIFont fontWithName:@"HiraginoSans-W7" size:18.0];
    if (!offeringTitleFont) {
        offeringTitleFont = [UIFont systemFontOfSize:18.0 weight:UIFontWeightBold];
    }
    UILabel *offeringQuestion = [self inscriptionForMoment:NSLocalizedString(@"アイスブレイクを追加", nil)
                                                   color:UIColor.whiteColor
                                                    font:offeringTitleFont];
    offeringQuestion.textAlignment = NSTextAlignmentLeft;

    UILabel *offeringWhisper = [self inscriptionForMoment:NSLocalizedString(@"どんな方法で自分を表現するか選んでください。", nil)
                                                  color:[UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0]
                                                   font:[UIFont systemFontOfSize:14 weight:UIFontWeightRegular]];
    offeringWhisper.textAlignment = NSTextAlignmentLeft;
    offeringWhisper.numberOfLines = 0;

    UIButton *promptLane = [self offeringLaneWithTitle:NSLocalizedString(@"プロンプト", nil)
                                              whisper:NSLocalizedString(@"テキスト・写真・音声・動画で回答", nil)
                                                 mark:@"spark-prompt-seal"
                                                   tag:0];
    UIButton *alternateLane = [self offeringLaneWithTitle:NSLocalizedString(@"その他", nil)
                                                 whisper:NSLocalizedString(@"「マイデータ」などの特別形式", nil)
                                                    mark:@"spark-alternate-seal"
                                                      tag:1];

    UIButton *offeringCancel = [UIButton buttonWithType:UIButtonTypeCustom];
    offeringCancel.translatesAutoresizingMaskIntoConstraints = NO;
    offeringCancel.backgroundColor = [UIColor colorWithRed:35.0 / 255.0 green:35.0 / 255.0 blue:48.0 / 255.0 alpha:1.0];
    offeringCancel.layer.cornerRadius = 12.0;
    [offeringCancel setTitle:NSLocalizedString(@"キャンセル", nil) forState:UIControlStateNormal];
    [offeringCancel setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    offeringCancel.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [offeringCancel addTarget:self action:@selector(offeringCancelTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:self.twilightVeil];
    [self.view addSubview:self.offeringPanel];
    [self.offeringPanel addSubview:offeringTopRim];
    [self.offeringPanel addSubview:offeringLatch];
    [self.offeringPanel addSubview:offeringQuestion];
    [self.offeringPanel addSubview:offeringWhisper];
    [self.offeringPanel addSubview:promptLane];
    [self.offeringPanel addSubview:alternateLane];
    [self.offeringPanel addSubview:offeringCancel];

    UILayoutGuide *twilightSafe = self.view.safeAreaLayoutGuide;
    CGFloat plateInset = 23.5;
    [NSLayoutConstraint activateConstraints:@[
        [self.twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.offeringPanel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.offeringPanel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.offeringPanel.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [offeringTopRim.leadingAnchor constraintEqualToAnchor:self.offeringPanel.leadingAnchor],
        [offeringTopRim.trailingAnchor constraintEqualToAnchor:self.offeringPanel.trailingAnchor],
        [offeringTopRim.topAnchor constraintEqualToAnchor:self.offeringPanel.topAnchor],
        [offeringTopRim.heightAnchor constraintEqualToConstant:1.0],

        [offeringLatch.centerXAnchor constraintEqualToAnchor:self.offeringPanel.centerXAnchor],
        [offeringLatch.topAnchor constraintEqualToAnchor:offeringTopRim.bottomAnchor constant:8.0],
        [offeringLatch.widthAnchor constraintEqualToConstant:36.0],
        [offeringLatch.heightAnchor constraintEqualToConstant:4.0],

        [offeringQuestion.leadingAnchor constraintEqualToAnchor:self.offeringPanel.leadingAnchor constant:plateInset],
        [offeringQuestion.trailingAnchor constraintEqualToAnchor:self.offeringPanel.trailingAnchor constant:-plateInset],
        [offeringQuestion.topAnchor constraintEqualToAnchor:self.offeringPanel.topAnchor constant:50.0],

        [offeringWhisper.leadingAnchor constraintEqualToAnchor:offeringQuestion.leadingAnchor],
        [offeringWhisper.trailingAnchor constraintEqualToAnchor:offeringQuestion.trailingAnchor],
        [offeringWhisper.topAnchor constraintEqualToAnchor:offeringQuestion.bottomAnchor constant:8.0],

        [promptLane.leadingAnchor constraintEqualToAnchor:offeringQuestion.leadingAnchor],
        [promptLane.trailingAnchor constraintEqualToAnchor:offeringQuestion.trailingAnchor],
        [promptLane.topAnchor constraintEqualToAnchor:offeringWhisper.bottomAnchor constant:24.0],
        [promptLane.heightAnchor constraintEqualToConstant:75.0],

        [alternateLane.leadingAnchor constraintEqualToAnchor:promptLane.leadingAnchor],
        [alternateLane.trailingAnchor constraintEqualToAnchor:promptLane.trailingAnchor],
        [alternateLane.topAnchor constraintEqualToAnchor:promptLane.bottomAnchor constant:12.0],
        [alternateLane.heightAnchor constraintEqualToConstant:75.0],

        [offeringCancel.leadingAnchor constraintEqualToAnchor:promptLane.leadingAnchor],
        [offeringCancel.trailingAnchor constraintEqualToAnchor:promptLane.trailingAnchor],
        [offeringCancel.topAnchor constraintEqualToAnchor:alternateLane.bottomAnchor constant:20.0],
        [offeringCancel.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-16.0],
        [offeringCancel.heightAnchor constraintEqualToConstant:52.0]
    ]];

    self.offeringPanel.transform = CGAffineTransformMakeTranslation(0, 420.0);
    self.twilightVeil.alpha = 0.0;
}

- (UIButton *)offeringLaneWithTitle:(NSString *)title whisper:(NSString *)whisper mark:(NSString *)markName tag:(NSInteger)tag {
    UIButton *lane = [UIButton buttonWithType:UIButtonTypeCustom];
    lane.translatesAutoresizingMaskIntoConstraints = NO;
    lane.tag = tag;
    lane.backgroundColor = [UIColor colorWithRed:0x0A / 255.0 green:0x0A / 255.0 blue:0x0F / 255.0 alpha:1.0];
    lane.layer.cornerRadius = 12.0;
    lane.layer.borderWidth = 1.5;
    lane.layer.borderColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0].CGColor;
    lane.clipsToBounds = YES;

    UIImageView *mark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:markName]];
    mark.translatesAutoresizingMaskIntoConstraints = NO;
    mark.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *laneTitle = [[UILabel alloc] init];
    laneTitle.translatesAutoresizingMaskIntoConstraints = NO;
    laneTitle.text = title;
    laneTitle.textColor = UIColor.whiteColor;
    laneTitle.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];

    UILabel *laneWhisper = [[UILabel alloc] init];
    laneWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    laneWhisper.text = whisper;
    laneWhisper.textColor = [UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0];
    laneWhisper.font = [UIFont systemFontOfSize:12 weight:UIFontWeightRegular];
    laneWhisper.numberOfLines = 2;

    UIImageView *chevron = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"spark-lane-chevron"]];
    chevron.translatesAutoresizingMaskIntoConstraints = NO;
    chevron.contentMode = UIViewContentModeScaleAspectFit;

    mark.userInteractionEnabled = NO;
    laneTitle.userInteractionEnabled = NO;
    laneWhisper.userInteractionEnabled = NO;
    chevron.userInteractionEnabled = NO;

    [lane addSubview:mark];
    [lane addSubview:laneTitle];
    [lane addSubview:laneWhisper];
    [lane addSubview:chevron];

    [NSLayoutConstraint activateConstraints:@[
        [mark.leadingAnchor constraintEqualToAnchor:lane.leadingAnchor constant:14.0],
        [mark.centerYAnchor constraintEqualToAnchor:lane.centerYAnchor],
        [mark.widthAnchor constraintEqualToConstant:40.0],
        [mark.heightAnchor constraintEqualToConstant:40.0],

        [laneTitle.leadingAnchor constraintEqualToAnchor:mark.trailingAnchor constant:12.0],
        [laneTitle.trailingAnchor constraintLessThanOrEqualToAnchor:chevron.leadingAnchor constant:-8.0],
        [laneTitle.bottomAnchor constraintEqualToAnchor:lane.centerYAnchor constant:-1.0],

        [laneWhisper.leadingAnchor constraintEqualToAnchor:laneTitle.leadingAnchor],
        [laneWhisper.trailingAnchor constraintLessThanOrEqualToAnchor:chevron.leadingAnchor constant:-8.0],
        [laneWhisper.topAnchor constraintEqualToAnchor:lane.centerYAnchor constant:3.0],

        [chevron.trailingAnchor constraintEqualToAnchor:lane.trailingAnchor constant:-14.0],
        [chevron.centerYAnchor constraintEqualToAnchor:lane.centerYAnchor],
        [chevron.widthAnchor constraintEqualToConstant:20.0],
        [chevron.heightAnchor constraintEqualToConstant:20.0]
    ]];

    [lane addTarget:self action:@selector(offeringLaneTouched:) forControlEvents:UIControlEventTouchUpInside];
    return lane;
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

#pragma mark - Animation

- (void)animateOfferingPresentation {
    [UIView animateWithDuration:0.32 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        self.twilightVeil.alpha = 1.0;
        self.offeringPanel.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)animateOfferingDismissalWithCompletion:(void (^)(void))completion {
    [UIView animateWithDuration:0.26 delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
        self.twilightVeil.alpha = 0.0;
        self.offeringPanel.transform = CGAffineTransformMakeTranslation(0, 420.0);
    } completion:^(BOOL finished) {
        if (completion) {
            completion();
        }
    }];
}

#pragma mark - Interaction

- (void)offeringVeilTouched {
    [self dismissOfferingSheet];
}

- (void)offeringCancelTouched:(UIButton *)sender {
    [self dismissOfferingSheet];
}

- (void)dismissOfferingSheet {
    [self animateOfferingDismissalWithCompletion:^{
        [self dismissViewControllerAnimated:NO completion:nil];
    }];
}

- (void)offeringLaneTouched:(UIButton *)sender {
    id<SparkOfferingSheetDelegate> delegate = self.offeringDelegate;
    BOOL chosePrompt = sender.tag == 0;
    BOOL choseAlternate = sender.tag == 1;
    if (!chosePrompt && !choseAlternate) {
        return;
    }
    [self animateOfferingDismissalWithCompletion:^{
        [self dismissViewControllerAnimated:NO completion:^{
            if (chosePrompt && [delegate respondsToSelector:@selector(sparkOfferingSheetDidChoosePrompt)]) {
                [delegate sparkOfferingSheetDidChoosePrompt];
            } else if (choseAlternate && [delegate respondsToSelector:@selector(sparkOfferingSheetDidChooseAlternate)]) {
                [delegate sparkOfferingSheetDidChooseAlternate];
            }
        }];
    }];
}

@end
