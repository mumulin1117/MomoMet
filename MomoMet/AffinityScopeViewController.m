#import "AffinityScopeViewController.h"
#import "TwilightFlowScrollStage.h"
#import "TwilightForgeEnrollmentOrbit.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "CreedIdentityViewController.h"

typedef NS_ENUM(NSInteger, AffinityScopeChoice) {
    AffinityScopeChoiceFeminine = 0,
    AffinityScopeChoiceMasculine = 1,
    AffinityScopeChoiceEveryone = 2
};

@interface AffinityScopeViewController ()
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, assign) AffinityScopeChoice chosenScope;
@property (nonatomic, strong) NSArray<UIButton *> *scopePlates;
@property (nonatomic, strong) NSArray<UIImageView *> *scopeMarksLit;
@property (nonatomic, strong) NSArray<UIImageView *> *scopeMarksDim;
@property (nonatomic, strong) NSArray<UILabel *> *scopeCaptions;
@property (nonatomic, strong) NSArray<UIImageView *> *scopeChoiceMarks;

@end

@implementation AffinityScopeViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    self.chosenScope = AffinityScopeChoiceEveryone;
    [self stageScopeCanvas];
    [self refreshScopePresentation];
}

#pragma mark - Composition

- (void)stageScopeCanvas {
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

    UIView *orbitProgressLane = [self orbitProgressLaneWithLitCount:5 total:8];

    UILabel *scopeQuestion = [self inscriptionForMoment:NSLocalizedString(@"どんな人と\n出会いたいですか？", nil)
                                                color:UIColor.whiteColor
                                                 font:[UIFont systemFontOfSize:24 weight:UIFontWeightHeavy]];
    scopeQuestion.textAlignment = NSTextAlignmentLeft;
    scopeQuestion.numberOfLines = 0;

    NSArray<NSString *> *titles = @[NSLocalizedString(@"女性", nil), NSLocalizedString(@"男性", nil), NSLocalizedString(@"すべて", nil)];
    NSArray<NSString *> *dimMarks = @[@"affinity-solo-veil", @"affinity-solo-veil", @"affinity-crowd-veil"];
    NSArray<NSString *> *litMarks = @[@"affinity-solo-sealed", @"affinity-solo-sealed", @"affinity-crowd-sealed"];

    NSMutableArray<UIButton *> *plates = [NSMutableArray array];
    NSMutableArray<UIImageView *> *marksLit = [NSMutableArray array];
    NSMutableArray<UIImageView *> *marksDim = [NSMutableArray array];
    NSMutableArray<UILabel *> *captions = [NSMutableArray array];
    NSMutableArray<UIImageView *> *choiceMarks = [NSMutableArray array];

    for (NSInteger index = 0; index < titles.count; index++) {
        UIButton *plate = [self scopePlateWithTag:index];
        [plate addTarget:self action:@selector(scopePlateTouched:) forControlEvents:UIControlEventTouchUpInside];
        [plates addObject:plate];

        UIImageView *markLit = [[UIImageView alloc] initWithImage:[UIImage imageNamed:litMarks[index]]];
        markLit.translatesAutoresizingMaskIntoConstraints = NO;
        markLit.contentMode = UIViewContentModeScaleAspectFit;
        [marksLit addObject:markLit];

        UIImageView *markDim = [[UIImageView alloc] initWithImage:[UIImage imageNamed:dimMarks[index]]];
        markDim.translatesAutoresizingMaskIntoConstraints = NO;
        markDim.contentMode = UIViewContentModeScaleAspectFit;
        [marksDim addObject:markDim];

        UILabel *caption = [self scopeCaptionForTitle:titles[index]];
        [captions addObject:caption];

        UIImageView *choiceMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"affinity-choice-mark"]];
        choiceMark.translatesAutoresizingMaskIntoConstraints = NO;
        choiceMark.contentMode = UIViewContentModeScaleAspectFit;
        [choiceMarks addObject:choiceMark];

        [plate addSubview:markLit];
        [plate addSubview:markDim];
        [plate addSubview:caption];
        [plate addSubview:choiceMark];
        [self pinScopePlateChrome:plate markLit:markLit markDim:markDim caption:caption choiceMark:choiceMark];
    }

    self.scopePlates = plates;
    self.scopeMarksLit = marksLit;
    self.scopeMarksDim = marksDim;
    self.scopeCaptions = captions;
    self.scopeChoiceMarks = choiceMarks;

    UIButton *onwardPlate = [self onwardOrbitPlate];
    [onwardPlate addTarget:self action:@selector(onwardOrbitTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:realmTonguePlate];
    [self.flowStage.canvas addSubview:circleDeparture];
    [self.flowStage.canvas addSubview:orbitProgressLane];
    [self.flowStage.canvas addSubview:scopeQuestion];
    for (UIButton *plate in self.scopePlates) {
        [self.flowStage.canvas addSubview:plate];
    }
    [self.flowStage.canvas addSubview:onwardPlate];

    UILayoutGuide *twilightSafe = self.flowStage.safeGuide;
    CGFloat plateInset = 23.5;
    UIButton *femininePlate = self.scopePlates[0];
    UIButton *masculinePlate = self.scopePlates[1];
    UIButton *everyonePlate = self.scopePlates[2];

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

        [scopeQuestion.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [scopeQuestion.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [scopeQuestion.topAnchor constraintEqualToAnchor:orbitProgressLane.bottomAnchor constant:24.0],

        [femininePlate.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [femininePlate.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [femininePlate.topAnchor constraintEqualToAnchor:scopeQuestion.bottomAnchor constant:28.0],
        [femininePlate.heightAnchor constraintEqualToConstant:70.0],

        [masculinePlate.leadingAnchor constraintEqualToAnchor:femininePlate.leadingAnchor],
        [masculinePlate.trailingAnchor constraintEqualToAnchor:femininePlate.trailingAnchor],
        [masculinePlate.topAnchor constraintEqualToAnchor:femininePlate.bottomAnchor constant:12.0],
        [masculinePlate.heightAnchor constraintEqualToConstant:70.0],

        [everyonePlate.leadingAnchor constraintEqualToAnchor:femininePlate.leadingAnchor],
        [everyonePlate.trailingAnchor constraintEqualToAnchor:femininePlate.trailingAnchor],
        [everyonePlate.topAnchor constraintEqualToAnchor:masculinePlate.bottomAnchor constant:12.0],
        [everyonePlate.heightAnchor constraintEqualToConstant:70.0],

        [onwardPlate.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [onwardPlate.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [onwardPlate.topAnchor constraintGreaterThanOrEqualToAnchor:everyonePlate.bottomAnchor constant:20.0],
        [onwardPlate.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-228.0],
        [onwardPlate.heightAnchor constraintEqualToConstant:52.0]
    ]];
}

- (UIButton *)scopePlateWithTag:(NSInteger)tag {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.tag = tag;
    plate.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
    plate.layer.cornerRadius = 19.0;
    plate.layer.borderWidth = 1.0;
    plate.clipsToBounds = YES;
    return plate;
}

- (UILabel *)scopeCaptionForTitle:(NSString *)title {
    UILabel *caption = [[UILabel alloc] init];
    caption.translatesAutoresizingMaskIntoConstraints = NO;
    caption.text = title;
    caption.font = [UIFont systemFontOfSize:17 weight:UIFontWeightBold];
    return caption;
}

- (void)pinScopePlateChrome:(UIButton *)plate
                    markLit:(UIImageView *)markLit
                    markDim:(UIImageView *)markDim
                    caption:(UILabel *)caption
                 choiceMark:(UIImageView *)choiceMark {
    [NSLayoutConstraint activateConstraints:@[
        [markLit.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor constant:16.0],
        [markLit.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [markLit.widthAnchor constraintEqualToConstant:35.0],
        [markLit.heightAnchor constraintEqualToConstant:35.0],

        [markDim.leadingAnchor constraintEqualToAnchor:markLit.leadingAnchor],
        [markDim.centerYAnchor constraintEqualToAnchor:markLit.centerYAnchor],
        [markDim.widthAnchor constraintEqualToAnchor:markLit.widthAnchor],
        [markDim.heightAnchor constraintEqualToAnchor:markLit.heightAnchor],

        [caption.leadingAnchor constraintEqualToAnchor:markLit.trailingAnchor constant:14.0],
        [caption.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],

        [choiceMark.trailingAnchor constraintEqualToAnchor:plate.trailingAnchor constant:-16.0],
        [choiceMark.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [choiceMark.widthAnchor constraintEqualToConstant:20.0],
        [choiceMark.heightAnchor constraintEqualToConstant:20.0]
    ]];
}

- (void)applyScopePlateLit:(BOOL)lit toPlate:(UIButton *)plate {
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

- (void)refreshScopePresentation {
    UIColor *litCaption = UIColor.whiteColor;
    UIColor *dimCaption = [UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0];

    for (NSInteger index = 0; index < self.scopePlates.count; index++) {
        BOOL lit = (NSInteger)self.chosenScope == index;
        UIButton *plate = self.scopePlates[index];
        [self applyScopePlateLit:lit toPlate:plate];
        self.scopeCaptions[index].textColor = lit ? litCaption : dimCaption;
        self.scopeMarksLit[index].hidden = !lit;
        self.scopeMarksDim[index].hidden = lit;
        self.scopeChoiceMarks[index].hidden = !lit;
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

- (void)scopePlateTouched:(UIButton *)sender {
    self.chosenScope = (AffinityScopeChoice)sender.tag;
    [self refreshScopePresentation];
}

- (void)onwardOrbitTouched:(UIButton *)sender {
    TwilightForgeEnrollmentDraft *draft = self.navigationController.forgeEnrollmentDraft;
    NSArray<NSString *> *affinityMarks = @[@"feminine", @"masculine", @"everyone"];
    NSInteger index = (NSInteger)self.chosenScope;
    if (index >= 0 && index < (NSInteger)affinityMarks.count) {
        draft.affinity = affinityMarks[index];
    }
    CreedIdentityViewController *creed = [[CreedIdentityViewController alloc] init];
    [self.navigationController pushViewController:creed animated:YES];
}

@end
