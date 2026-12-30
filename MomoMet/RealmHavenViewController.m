#import "RealmHavenViewController.h"
#import "TwilightFlowScrollStage.h"
#import "TwilightForgeEnrollmentOrbit.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "IntroEchoViewController.h"
#import <QuartzCore/QuartzCore.h>
#import "TwilightBlankEditing.h"

@interface RealmHavenViewController ()
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, strong) UITextField *dwellingChannel;

@end

@implementation RealmHavenViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    [self stageHavenCanvas];
    [self installTwilightBlankDismissEditing];
}

#pragma mark - Composition

- (void)stageHavenCanvas {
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

    UIView *orbitProgressLane = [self orbitProgressLaneWithLitCount:2 total:3];

    UILabel *havenQuestion = [self inscriptionForMoment:NSLocalizedString(@"どこに住んでいますか？", nil)
                                                  color:UIColor.whiteColor
                                                   font:[UIFont systemFontOfSize:24 weight:UIFontWeightHeavy]];
    havenQuestion.textAlignment = NSTextAlignmentLeft;

    UILabel *havenWhisper = [self inscriptionForMoment:NSLocalizedString(@"世界中の都市名を入力できます。正確な住所ではなく、都市名のみ入力してください。", nil)
                                                 color:[UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0]
                                                  font:[UIFont systemFontOfSize:14 weight:UIFontWeightRegular]];
    havenWhisper.textAlignment = NSTextAlignmentLeft;
    havenWhisper.numberOfLines = 0;

    UIImageView *havenAnchor = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"haven-anchor"]];
    havenAnchor.translatesAutoresizingMaskIntoConstraints = NO;
    havenAnchor.contentMode = UIViewContentModeScaleAspectFit;

    self.dwellingChannel = [[UITextField alloc] init];
    self.dwellingChannel.translatesAutoresizingMaskIntoConstraints = NO;
    self.dwellingChannel.textColor = UIColor.whiteColor;
    self.dwellingChannel.font = [UIFont systemFontOfSize:17 weight:UIFontWeightBold];
    self.dwellingChannel.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"お住まいの市区町村", nil) attributes:@{
        NSForegroundColorAttributeName: [UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0],
        NSFontAttributeName: [UIFont systemFontOfSize:17 weight:UIFontWeightBold]
    }];
    self.dwellingChannel.borderStyle = UITextBorderStyleNone;
    self.dwellingChannel.returnKeyType = UIReturnKeyDone;

    UIView *channelTrace = [[UIView alloc] init];
    channelTrace.translatesAutoresizingMaskIntoConstraints = NO;
    channelTrace.backgroundColor = [UIColor colorWithRed:107.0 / 255.0 green:79.0 / 255.0 blue:244.0 / 255.0 alpha:1.0];

    UIButton *onwardPlate = [self onwardOrbitPlate];
    [onwardPlate addTarget:self action:@selector(onwardOrbitTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:realmTonguePlate];
    [self.flowStage.canvas addSubview:circleDeparture];
    [self.flowStage.canvas addSubview:orbitProgressLane];
    [self.flowStage.canvas addSubview:havenQuestion];
    [self.flowStage.canvas addSubview:havenWhisper];
    [self.flowStage.canvas addSubview:havenAnchor];
    [self.flowStage.canvas addSubview:self.dwellingChannel];
    [self.flowStage.canvas addSubview:channelTrace];
    [self.flowStage.canvas addSubview:onwardPlate];

    UILayoutGuide *twilightSafe = self.flowStage.safeGuide;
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

        [orbitProgressLane.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:23.5],
        [orbitProgressLane.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-23.5],
        [orbitProgressLane.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:30.0],
        [orbitProgressLane.heightAnchor constraintEqualToConstant:4.0],

        [havenQuestion.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [havenQuestion.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [havenQuestion.topAnchor constraintEqualToAnchor:orbitProgressLane.bottomAnchor constant:24.0],

        [havenWhisper.leadingAnchor constraintEqualToAnchor:havenQuestion.leadingAnchor],
        [havenWhisper.trailingAnchor constraintEqualToAnchor:havenQuestion.trailingAnchor],
        [havenWhisper.topAnchor constraintEqualToAnchor:havenQuestion.bottomAnchor constant:10.0],

        [havenAnchor.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [havenAnchor.topAnchor constraintEqualToAnchor:havenWhisper.bottomAnchor constant:36.0],
        [havenAnchor.widthAnchor constraintEqualToConstant:18.0],
        [havenAnchor.heightAnchor constraintEqualToConstant:22.0],

        [self.dwellingChannel.leadingAnchor constraintEqualToAnchor:havenAnchor.trailingAnchor constant:10.0],
        [self.dwellingChannel.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [self.dwellingChannel.centerYAnchor constraintEqualToAnchor:havenAnchor.centerYAnchor],
        [self.dwellingChannel.heightAnchor constraintEqualToConstant:44.0],

        [channelTrace.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [channelTrace.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [channelTrace.topAnchor constraintEqualToAnchor:havenAnchor.bottomAnchor constant:12.0],
        [channelTrace.heightAnchor constraintEqualToConstant:2.0],

        [onwardPlate.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [onwardPlate.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [onwardPlate.topAnchor constraintGreaterThanOrEqualToAnchor:channelTrace.bottomAnchor constant:20.0],
        [onwardPlate.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-228.0],
        [onwardPlate.heightAnchor constraintEqualToConstant:52.0]
    ]];
}

#pragma mark - Controls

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
    return label;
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
    draft.haven = [self.dwellingChannel.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    IntroEchoViewController *echo = [[IntroEchoViewController alloc] init];
    [self.navigationController pushViewController:echo animated:YES];
}

@end
