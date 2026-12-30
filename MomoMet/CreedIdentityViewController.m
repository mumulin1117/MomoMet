#import "CreedIdentityViewController.h"
#import "TwilightFlowScrollStage.h"
#import "TwilightForgeEnrollmentOrbit.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "VintageSpanViewController.h"

@interface CreedIdentityViewController ()
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, assign) NSInteger chosenCreedIndex;
@property (nonatomic, copy) NSArray<NSString *> *creedLabels;
@property (nonatomic, strong) NSArray<UIButton *> *creedPlates;
@property (nonatomic, strong) NSArray<UILabel *> *creedCaptions;
@property (nonatomic, strong) NSArray<UIImageView *> *creedChoiceMarks;

@end

@implementation CreedIdentityViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    self.creedLabels = @[
        NSLocalizedString(@"ユダヤ教", nil),
        NSLocalizedString(@"イスラム教", nil),
        NSLocalizedString(@"キリスト教", nil),
        NSLocalizedString(@"ドルーズ派", nil),
        NSLocalizedString(@"その他", nil),
        NSLocalizedString(@"回答しない", nil)
    ];
    self.chosenCreedIndex = 0;
    [self stageCreedCanvas];
    [self refreshCreedPresentation];
}

#pragma mark - Composition

- (void)stageCreedCanvas {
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

    UIView *orbitProgressLane = [self orbitProgressLaneWithLitCount:6 total:8];

    UILabel *creedQuestion = [self inscriptionForMoment:NSLocalizedString(@"あなたの宗教的\nアイデンティティは？", nil)
                                                  color:UIColor.whiteColor
                                                   font:[UIFont systemFontOfSize:24 weight:UIFontWeightHeavy]];
    creedQuestion.textAlignment = NSTextAlignmentLeft;
    creedQuestion.numberOfLines = 0;

    UILabel *creedWhisper = [self inscriptionForMoment:NSLocalizedString(@"表示したい相手は、あとで「出会いの設定」から\n変更できます。", nil)
                                                 color:[UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0]
                                                  font:[UIFont systemFontOfSize:14 weight:UIFontWeightRegular]];
    creedWhisper.textAlignment = NSTextAlignmentLeft;
    creedWhisper.numberOfLines = 0;

    NSMutableArray<UIButton *> *plates = [NSMutableArray array];
    NSMutableArray<UILabel *> *captions = [NSMutableArray array];
    NSMutableArray<UIImageView *> *choiceMarks = [NSMutableArray array];

    for (NSInteger index = 0; index < self.creedLabels.count; index++) {
        UIButton *plate = [self creedPlateWithTag:index];
        [plate addTarget:self action:@selector(creedPlateTouched:) forControlEvents:UIControlEventTouchUpInside];
        [plates addObject:plate];

        UILabel *caption = [self creedCaptionForTitle:self.creedLabels[index]];
        [captions addObject:caption];

        UIImageView *choiceMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"affinity-choice-mark"]];
        choiceMark.translatesAutoresizingMaskIntoConstraints = NO;
        choiceMark.contentMode = UIViewContentModeScaleAspectFit;
        [choiceMarks addObject:choiceMark];

        [plate addSubview:caption];
        [plate addSubview:choiceMark];
        BOOL centeredCaption = index >= 4;
        if (centeredCaption) {
            caption.textAlignment = NSTextAlignmentCenter;
            choiceMark.hidden = YES;
        }
        [self pinCreedPlateChrome:plate caption:caption choiceMark:choiceMark centered:centeredCaption];
    }
    self.creedPlates = plates;
    self.creedCaptions = captions;
    self.creedChoiceMarks = choiceMarks;

    UIStackView *creedTallLane = [[UIStackView alloc] initWithArrangedSubviews:@[plates[0], plates[1], plates[2], plates[3]]];
    creedTallLane.translatesAutoresizingMaskIntoConstraints = NO;
    creedTallLane.axis = UILayoutConstraintAxisVertical;
    creedTallLane.spacing = 12.0;
    creedTallLane.alignment = UIStackViewAlignmentFill;

    UIStackView *creedSplitLane = [[UIStackView alloc] initWithArrangedSubviews:@[plates[4], plates[5]]];
    creedSplitLane.translatesAutoresizingMaskIntoConstraints = NO;
    creedSplitLane.axis = UILayoutConstraintAxisHorizontal;
    creedSplitLane.spacing = 12.0;
    creedSplitLane.distribution = UIStackViewDistributionFillEqually;
    creedSplitLane.alignment = UIStackViewAlignmentFill;

    UIStackView *creedLattice = [[UIStackView alloc] initWithArrangedSubviews:@[creedTallLane, creedSplitLane]];
    creedLattice.translatesAutoresizingMaskIntoConstraints = NO;
    creedLattice.axis = UILayoutConstraintAxisVertical;
    creedLattice.spacing = 12.0;
    creedLattice.alignment = UIStackViewAlignmentFill;

    UIButton *onwardPlate = [self onwardOrbitPlate];
    [onwardPlate addTarget:self action:@selector(onwardOrbitTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:realmTonguePlate];
    [self.flowStage.canvas addSubview:circleDeparture];
    [self.flowStage.canvas addSubview:orbitProgressLane];
    [self.flowStage.canvas addSubview:creedQuestion];
    [self.flowStage.canvas addSubview:creedWhisper];
    [self.flowStage.canvas addSubview:creedLattice];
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

        [creedQuestion.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [creedQuestion.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [creedQuestion.topAnchor constraintEqualToAnchor:orbitProgressLane.bottomAnchor constant:24.0],

        [creedWhisper.leadingAnchor constraintEqualToAnchor:creedQuestion.leadingAnchor],
        [creedWhisper.trailingAnchor constraintEqualToAnchor:creedQuestion.trailingAnchor],
        [creedWhisper.topAnchor constraintEqualToAnchor:creedQuestion.bottomAnchor constant:10.0],

        [creedLattice.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [creedLattice.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [creedLattice.topAnchor constraintEqualToAnchor:creedWhisper.bottomAnchor constant:28.0],

        [onwardPlate.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [onwardPlate.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [onwardPlate.topAnchor constraintEqualToAnchor:creedLattice.bottomAnchor constant:82.0],
        [onwardPlate.heightAnchor constraintEqualToConstant:52.0],
        [twilightSafe.bottomAnchor constraintGreaterThanOrEqualToAnchor:onwardPlate.bottomAnchor constant:24.0]
    ]];

    for (UIButton *plate in self.creedPlates) {
        [plate.heightAnchor constraintEqualToConstant:48.0].active = YES;
    }
}

- (UIButton *)creedPlateWithTag:(NSInteger)tag {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.tag = tag;
    plate.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
    plate.layer.cornerRadius = 11.0;
    plate.layer.borderWidth = 1.0;
    plate.clipsToBounds = YES;
    return plate;
}

- (UILabel *)creedCaptionForTitle:(NSString *)title {
    UILabel *caption = [[UILabel alloc] init];
    caption.translatesAutoresizingMaskIntoConstraints = NO;
    caption.text = title;
    caption.font = [UIFont systemFontOfSize:17 weight:UIFontWeightBold];
    return caption;
}

- (void)pinCreedPlateChrome:(UIButton *)plate
                    caption:(UILabel *)caption
                 choiceMark:(UIImageView *)choiceMark
                   centered:(BOOL)centered {
    if (centered) {
        [NSLayoutConstraint activateConstraints:@[
            [caption.centerXAnchor constraintEqualToAnchor:plate.centerXAnchor],
            [caption.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
            [caption.leadingAnchor constraintGreaterThanOrEqualToAnchor:plate.leadingAnchor constant:8.0],
            [caption.trailingAnchor constraintLessThanOrEqualToAnchor:plate.trailingAnchor constant:-8.0]
        ]];
        return;
    }
    [NSLayoutConstraint activateConstraints:@[
        [caption.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor constant:16.0],
        [caption.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [caption.trailingAnchor constraintLessThanOrEqualToAnchor:choiceMark.leadingAnchor constant:-8.0],

        [choiceMark.trailingAnchor constraintEqualToAnchor:plate.trailingAnchor constant:-16.0],
        [choiceMark.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [choiceMark.widthAnchor constraintEqualToConstant:20.0],
        [choiceMark.heightAnchor constraintEqualToConstant:20.0]
    ]];
}

- (void)applyCreedPlateLit:(BOOL)lit toPlate:(UIButton *)plate {
    if (lit) {
        plate.backgroundColor = [UIColor colorWithRed:182.0 / 255.0 green:16.0 / 255.0 blue:185.0 / 255.0 alpha:0.15];
        plate.layer.borderColor = [UIColor colorWithRed:185.0 / 255.0 green:16.0 / 255.0 blue:120.0 / 255.0 alpha:1.0].CGColor;
        plate.layer.borderWidth = 1.5;
    } else {
        plate.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
        plate.layer.borderColor = [UIColor colorWithRed:50.0 / 255.0 green:50.0 / 255.0 blue:56.0 / 255.0 alpha:1.0].CGColor;
        plate.layer.borderWidth = 1.0;
    }
}

- (void)refreshCreedPresentation {
    UIColor *litCaption = UIColor.whiteColor;
    UIColor *dimCaption = [UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0];

    for (NSInteger index = 0; index < self.creedPlates.count; index++) {
        BOOL lit = index == self.chosenCreedIndex;
        UIButton *plate = self.creedPlates[index];
        [self applyCreedPlateLit:lit toPlate:plate];
        self.creedCaptions[index].textColor = lit ? litCaption : dimCaption;
        BOOL splitPlate = index >= 4;
        self.creedChoiceMarks[index].hidden = splitPlate || !lit;
    }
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
    return label;
}

#pragma mark - Interaction

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)circleDepartureTouched:(UIButton *)sender {
    [self.navigationController dismissViewControllerAnimated:YES completion:nil];
}

- (void)creedPlateTouched:(UIButton *)sender {
    self.chosenCreedIndex = sender.tag;
    [self refreshCreedPresentation];
}

- (void)onwardOrbitTouched:(UIButton *)sender {
    TwilightForgeEnrollmentDraft *draft = self.navigationController.forgeEnrollmentDraft;
    NSArray<NSString *> *creedMarks = @[@"judaism", @"islam", @"christianity", @"druze", @"other", @"unspoken"];
    if (self.chosenCreedIndex >= 0 && self.chosenCreedIndex < (NSInteger)creedMarks.count) {
        draft.creed = creedMarks[self.chosenCreedIndex];
    }
    VintageSpanViewController *span = [[VintageSpanViewController alloc] init];
    [self.navigationController pushViewController:span animated:YES];
}

@end
