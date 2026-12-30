#import "OrdinaryRhythmViewController.h"
#import "TwilightFlowScrollStage.h"
#import "TwilightForgeEnrollmentOrbit.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "AffinityScopeViewController.h"
#import <QuartzCore/QuartzCore.h>
#import "TwilightBlankEditing.h"

static const CGFloat kOrdinaryWhisperPlateHeight = 40.0;
static const CGFloat kOrdinaryWhisperPlateSpacing = 8.0;

@interface OrdinaryRhythmWhisperWrap : UIView
- (instancetype)initWithPlates:(NSArray<UIButton *> *)plates;
@end

@implementation OrdinaryRhythmWhisperWrap {
    NSArray<UIButton *> *_plates;
    CGFloat _laidWidth;
}

- (instancetype)initWithPlates:(NSArray<UIButton *> *)plates {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _plates = [plates copy];
        self.translatesAutoresizingMaskIntoConstraints = NO;
        for (UIButton *plate in _plates) {
            plate.translatesAutoresizingMaskIntoConstraints = YES;
            [self addSubview:plate];
        }
    }
    return self;
}

- (CGFloat)placePlates:(BOOL)place width:(CGFloat)width {
    CGFloat x = 0.0;
    CGFloat y = 0.0;
    for (UIButton *plate in _plates) {
        CGSize fit = [plate sizeThatFits:CGSizeMake(CGFLOAT_MAX, kOrdinaryWhisperPlateHeight)];
        CGFloat plateWidth = ceil(fit.width);
        if (width > 0.0 && plateWidth > width) {
            plateWidth = width;
        }
        if (x > 0.0 && width > 0.0 && x + plateWidth > width) {
            x = 0.0;
            y += kOrdinaryWhisperPlateHeight + kOrdinaryWhisperPlateSpacing;
        }
        if (place) {
            plate.frame = CGRectMake(x, y, plateWidth, kOrdinaryWhisperPlateHeight);
        }
        x += plateWidth + kOrdinaryWhisperPlateSpacing;
    }
    if (_plates.count == 0) {
        return 0.0;
    }
    return y + kOrdinaryWhisperPlateHeight;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat width = self.bounds.size.width;
    [self placePlates:YES width:width];
    if (fabs(width - _laidWidth) > 0.5) {
        _laidWidth = width;
        [self invalidateIntrinsicContentSize];
    }
}

- (CGSize)intrinsicContentSize {
    CGFloat width = self.bounds.size.width;
    if (width < 1.0) {
        return CGSizeMake(UIViewNoIntrinsicMetric, kOrdinaryWhisperPlateHeight);
    }
    return CGSizeMake(UIViewNoIntrinsicMetric, [self placePlates:NO width:width]);
}

@end

@interface OrdinaryRhythmViewController () <UITextFieldDelegate>
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, strong) UITextField *pursuitChannel;
@property (nonatomic, strong) UIView *channelTrace;
@property (nonatomic, strong) CAGradientLayer *channelTraceGradient;
@property (nonatomic, copy) NSArray<NSString *> *whisperLabels;
@property (nonatomic, strong) NSArray<UIButton *> *whisperPlates;
@property (nonatomic, copy) NSString *chosenWhisper;

@end

@implementation OrdinaryRhythmViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    self.whisperLabels = @[@"勉強中", @"学生", @"仕事", @"ギャップイヤー", @"旅行中"];
    self.chosenWhisper = NSLocalizedString(@"仕事", nil);
    [self stageRhythmCanvas];
    [self refreshWhisperPresentation];
    [self installTwilightBlankDismissEditing];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.channelTraceGradient.frame = self.channelTrace.bounds;
}

#pragma mark - Composition

- (void)stageRhythmCanvas {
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

    UIView *orbitProgressLane = [self orbitProgressLaneWithLitCount:4 total:8];

    UILabel *rhythmQuestion = [self inscriptionForMoment:NSLocalizedString(@"普段は何をしていますか？", nil)
                                                   color:UIColor.whiteColor
                                                    font:[UIFont systemFontOfSize:24 weight:UIFontWeightHeavy]];
    rhythmQuestion.textAlignment = NSTextAlignmentLeft;

    UILabel *rhythmWhisper = [self inscriptionForMoment:NSLocalizedString(@"学生、仕事、ギャップイヤーなど、あなたらしい言葉で入力してください。候補をタップするか、自由に入力できます。", nil)
                                                  color:[UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0]
                                                   font:[UIFont systemFontOfSize:14 weight:UIFontWeightRegular]];
    rhythmWhisper.textAlignment = NSTextAlignmentLeft;
    rhythmWhisper.numberOfLines = 0;

    self.pursuitChannel = [[UITextField alloc] init];
    self.pursuitChannel.translatesAutoresizingMaskIntoConstraints = NO;
    self.pursuitChannel.text = self.chosenWhisper;
    self.pursuitChannel.textColor = UIColor.whiteColor;
    self.pursuitChannel.font = [UIFont systemFontOfSize:19 weight:UIFontWeightHeavy];
    self.pursuitChannel.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"仕事", nil) attributes:@{
        NSForegroundColorAttributeName: [UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0],
        NSFontAttributeName: [UIFont systemFontOfSize:19 weight:UIFontWeightHeavy]
    }];
    self.pursuitChannel.borderStyle = UITextBorderStyleNone;
    self.pursuitChannel.returnKeyType = UIReturnKeyDone;
    self.pursuitChannel.delegate = self;
    [self.pursuitChannel addTarget:self action:@selector(pursuitChannelEdited:) forControlEvents:UIControlEventEditingChanged];

    self.channelTrace = [[UIView alloc] init];
    self.channelTrace.translatesAutoresizingMaskIntoConstraints = NO;
    self.channelTraceGradient = [CAGradientLayer layer];
    self.channelTraceGradient.startPoint = CGPointMake(0.0, 0.5);
    self.channelTraceGradient.endPoint = CGPointMake(1.0, 0.5);
    self.channelTraceGradient.colors = @[
        (id)[UIColor colorWithRed:185.0 / 255.0 green:16.0 / 255.0 blue:120.0 / 255.0 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:107.0 / 255.0 green:79.0 / 255.0 blue:244.0 / 255.0 alpha:1.0].CGColor
    ];
    [self.channelTrace.layer addSublayer:self.channelTraceGradient];

    NSMutableArray<UIButton *> *plates = [NSMutableArray array];
    for (NSInteger index = 0; index < self.whisperLabels.count; index++) {
        UIButton *plate = [self whisperPlateWithTitle:NSLocalizedString(self.whisperLabels[index], nil) tag:index];
        [plate addTarget:self action:@selector(whisperPlateTouched:) forControlEvents:UIControlEventTouchUpInside];
        [plates addObject:plate];
    }
    self.whisperPlates = plates;

    OrdinaryRhythmWhisperWrap *whisperLattice = [[OrdinaryRhythmWhisperWrap alloc] initWithPlates:plates];
    [whisperLattice setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisVertical];
    [whisperLattice setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisVertical];

    UIButton *onwardPlate = [self onwardOrbitPlate];
    [onwardPlate addTarget:self action:@selector(onwardOrbitTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:realmTonguePlate];
    [self.flowStage.canvas addSubview:circleDeparture];
    [self.flowStage.canvas addSubview:orbitProgressLane];
    [self.flowStage.canvas addSubview:rhythmQuestion];
    [self.flowStage.canvas addSubview:rhythmWhisper];
    [self.flowStage.canvas addSubview:self.pursuitChannel];
    [self.flowStage.canvas addSubview:self.channelTrace];
    [self.flowStage.canvas addSubview:whisperLattice];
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

        [rhythmQuestion.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [rhythmQuestion.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [rhythmQuestion.topAnchor constraintEqualToAnchor:orbitProgressLane.bottomAnchor constant:24.0],

        [rhythmWhisper.leadingAnchor constraintEqualToAnchor:rhythmQuestion.leadingAnchor],
        [rhythmWhisper.trailingAnchor constraintEqualToAnchor:rhythmQuestion.trailingAnchor],
        [rhythmWhisper.topAnchor constraintEqualToAnchor:rhythmQuestion.bottomAnchor constant:10.0],

        [self.pursuitChannel.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [self.pursuitChannel.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [self.pursuitChannel.topAnchor constraintEqualToAnchor:rhythmWhisper.bottomAnchor constant:36.0],
        [self.pursuitChannel.heightAnchor constraintEqualToConstant:44.0],

        [self.channelTrace.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [self.channelTrace.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [self.channelTrace.topAnchor constraintEqualToAnchor:self.pursuitChannel.bottomAnchor constant:4.0],
        [self.channelTrace.heightAnchor constraintEqualToConstant:2.0],

        [whisperLattice.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [whisperLattice.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [whisperLattice.topAnchor constraintEqualToAnchor:self.channelTrace.bottomAnchor constant:20.0],

        [onwardPlate.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [onwardPlate.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [onwardPlate.topAnchor constraintGreaterThanOrEqualToAnchor:whisperLattice.bottomAnchor constant:20.0],
        [onwardPlate.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-228.0],
        [onwardPlate.heightAnchor constraintEqualToConstant:52.0]
    ]];
}

- (UIButton *)whisperPlateWithTitle:(NSString *)title tag:(NSInteger)tag {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.tag = tag;
    plate.layer.cornerRadius = 19.0;
    plate.clipsToBounds = YES;
    plate.contentEdgeInsets = UIEdgeInsetsMake(0, 16.0, 0, 16.0);
    plate.titleLabel.numberOfLines = 1;
    plate.titleLabel.lineBreakMode = NSLineBreakByClipping;
    [plate setTitle:title forState:UIControlStateNormal];
    UIFont *whisperFont = [UIFont fontWithName:@"HiraginoSans-W7" size:12.0];
    if (!whisperFont) {
        whisperFont = [UIFont systemFontOfSize:12.0 weight:UIFontWeightBold];
    }
    plate.titleLabel.font = whisperFont;
    return plate;
}

- (void)applyWhisperPlateLit:(BOOL)lit toPlate:(UIButton *)plate {
    if (lit) {
        plate.backgroundColor = [UIColor colorWithRed:182.0 / 255.0 green:16.0 / 255.0 blue:185.0 / 255.0 alpha:0.15];
        plate.layer.borderColor = [UIColor colorWithRed:185.0 / 255.0 green:16.0 / 255.0 blue:120.0 / 255.0 alpha:1.0].CGColor;
        plate.layer.borderWidth = 1.5;
        [plate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    } else {
        plate.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
        plate.layer.borderColor = [UIColor colorWithRed:50.0 / 255.0 green:50.0 / 255.0 blue:56.0 / 255.0 alpha:1.0].CGColor;
        plate.layer.borderWidth = 1.0;
        [plate setTitleColor:[UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0] forState:UIControlStateNormal];
    }
}

- (void)refreshWhisperPresentation {
    NSString *channelText = self.pursuitChannel.text ?: @"";
    for (UIButton *plate in self.whisperPlates) {
        NSString *label = self.whisperLabels[plate.tag];
        BOOL lit = [channelText isEqualToString:label] || [channelText isEqualToString:NSLocalizedString(label, nil)];
        [self applyWhisperPlateLit:lit toPlate:plate];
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

- (void)whisperPlateTouched:(UIButton *)sender {
    NSString *label = self.whisperLabels[sender.tag];
    self.pursuitChannel.text = NSLocalizedString(label, nil);
    self.chosenWhisper = label;
    [self refreshWhisperPresentation];
}

- (void)pursuitChannelEdited:(UITextField *)sender {
    [self refreshWhisperPresentation];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [textField resignFirstResponder];
    return YES;
}

- (void)onwardOrbitTouched:(UIButton *)sender {
    [self.view endEditing:YES];
    TwilightForgeEnrollmentDraft *draft = self.navigationController.forgeEnrollmentDraft;
    draft.rhythm = self.chosenWhisper ?: @"";
    AffinityScopeViewController *scope = [[AffinityScopeViewController alloc] init];
    [self.navigationController pushViewController:scope animated:YES];
}

@end
