#import "VintageSpanViewController.h"
#import "TwilightFlowScrollStage.h"
#import "TwilightForgeEnrollmentOrbit.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "IntroEchoViewController.h"

@interface VintageBracketLane : UIView

@property (nonatomic, assign) NSInteger minimumBound;
@property (nonatomic, assign) NSInteger maximumBound;
@property (nonatomic, assign) NSInteger lowerBracket;
@property (nonatomic, assign) NSInteger upperBracket;
@property (nonatomic, copy) void (^bracketShifted)(NSInteger lower, NSInteger upper);

@end

@interface VintageBracketLane ()

@property (nonatomic, strong) UIView *dimTrace;
@property (nonatomic, strong) UIView *litTrace;
@property (nonatomic, strong) UIView *lowerThumb;
@property (nonatomic, strong) UIView *upperThumb;
@property (nonatomic, weak) UIView *activeThumb;

@end

static const CGFloat kVintageThumbRadius = 12.0;
static const CGFloat kVintageThumbEdgeInset = 21.0;

@implementation VintageBracketLane

- (CGFloat)thumbCenterMinimumX {
    return kVintageThumbEdgeInset + kVintageThumbRadius;
}

- (CGFloat)thumbTravelWidth {
    return self.bounds.size.width - (kVintageThumbEdgeInset + kVintageThumbRadius) * 2.0;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.minimumBound = 18;
        self.maximumBound = 99;
        self.lowerBracket = 18;
        self.upperBracket = 99;
        [self assembleBracketLane];
    }
    return self;
}

- (void)assembleBracketLane {
    self.dimTrace = [[UIView alloc] init];
    self.dimTrace.backgroundColor = [UIColor colorWithRed:50.0 / 255.0 green:50.0 / 255.0 blue:56.0 / 255.0 alpha:1.0];
    self.dimTrace.layer.cornerRadius = 2.0;

    self.litTrace = [[UIView alloc] init];
    self.litTrace.backgroundColor = [UIColor colorWithRed:244.0 / 255.0 green:79.0 / 255.0 blue:135.0 / 255.0 alpha:1.0];
    self.litTrace.layer.cornerRadius = 2.0;

    self.lowerThumb = [self thumbHalo];
    self.upperThumb = [self thumbHalo];

    [self addSubview:self.dimTrace];
    [self addSubview:self.litTrace];
    [self addSubview:self.lowerThumb];
    [self addSubview:self.upperThumb];

    UIPanGestureRecognizer *lowerPan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(lowerThumbPanned:)];
    [self.lowerThumb addGestureRecognizer:lowerPan];
    UIPanGestureRecognizer *upperPan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(upperThumbPanned:)];
    [self.upperThumb addGestureRecognizer:upperPan];
}

- (UIView *)thumbHalo {
    UIView *thumb = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 24.0, 24.0)];
    thumb.backgroundColor = UIColor.whiteColor;
    thumb.layer.cornerRadius = 12.0;
    thumb.layer.shadowColor = [UIColor colorWithWhite:0.0 alpha:0.25].CGColor;
    thumb.layer.shadowOpacity = 1.0;
    thumb.layer.shadowRadius = 4.0;
    thumb.layer.shadowOffset = CGSizeMake(0, 2.0);
    thumb.userInteractionEnabled = YES;
    return thumb;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat trackY = 10.0;
    CGFloat trackHeight = 4.0;
    CGFloat travelStart = [self thumbCenterMinimumX];
    CGFloat travelWidth = [self thumbTravelWidth];
    self.dimTrace.frame = CGRectMake(travelStart, trackY, travelWidth, trackHeight);

    CGFloat lowerX = [self xForBracket:self.lowerBracket];
    CGFloat upperX = [self xForBracket:self.upperBracket];
    self.lowerThumb.center = CGPointMake(lowerX, trackY + trackHeight / 2.0);
    self.upperThumb.center = CGPointMake(upperX, trackY + trackHeight / 2.0);

    CGFloat litLeft = MIN(lowerX, upperX);
    CGFloat litRight = MAX(lowerX, upperX);
    self.litTrace.frame = CGRectMake(litLeft, trackY, litRight - litLeft, trackHeight);
}

- (CGFloat)xForBracket:(NSInteger)bracket {
    CGFloat travelStart = [self thumbCenterMinimumX];
    CGFloat travelWidth = [self thumbTravelWidth];
    CGFloat ratio = (CGFloat)(bracket - self.minimumBound) / (CGFloat)(self.maximumBound - self.minimumBound);
    return travelStart + ratio * travelWidth;
}

- (NSInteger)bracketForX:(CGFloat)x {
    CGFloat travelStart = [self thumbCenterMinimumX];
    CGFloat travelWidth = [self thumbTravelWidth];
    CGFloat clamped = MIN(MAX(x - travelStart, 0.0), travelWidth);
    CGFloat ratio = clamped / travelWidth;
    NSInteger span = self.maximumBound - self.minimumBound;
    NSInteger bracket = self.minimumBound + (NSInteger)round(ratio * span);
    return MIN(MAX(bracket, self.minimumBound), self.maximumBound);
}

- (void)lowerThumbPanned:(UIPanGestureRecognizer *)gesture {
    CGPoint translation = [gesture translationInView:self];
    [gesture setTranslation:CGPointZero inView:self];
    CGFloat nextX = self.lowerThumb.center.x + translation.x;
    NSInteger nextBracket = [self bracketForX:nextX];
    nextBracket = MIN(nextBracket, self.upperBracket);
    self.lowerBracket = nextBracket;
    [self setNeedsLayout];
    [self emitBracketShift];
}

- (void)upperThumbPanned:(UIPanGestureRecognizer *)gesture {
    CGPoint translation = [gesture translationInView:self];
    [gesture setTranslation:CGPointZero inView:self];
    CGFloat nextX = self.upperThumb.center.x + translation.x;
    NSInteger nextBracket = [self bracketForX:nextX];
    nextBracket = MAX(nextBracket, self.lowerBracket);
    self.upperBracket = nextBracket;
    [self setNeedsLayout];
    [self emitBracketShift];
}

- (void)emitBracketShift {
    if (self.bracketShifted) {
        self.bracketShifted(self.lowerBracket, self.upperBracket);
    }
}

@end

@interface VintageSpanViewController ()

@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;
@property (nonatomic, strong) UILabel *spanReadout;
@property (nonatomic, strong) VintageBracketLane *bracketLane;
@property (nonatomic, strong) UILabel *minimumCaption;
@property (nonatomic, strong) UILabel *maximumCaption;

@end

@implementation VintageSpanViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    [self stageSpanCanvas];
    [self refreshSpanReadoutWithLower:18 upper:99];
}

#pragma mark - Composition

- (void)stageSpanCanvas {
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

    UIView *orbitProgressLane = [self orbitProgressLaneWithLitCount:7 total:8];

    UILabel *spanQuestion = [self inscriptionForMoment:NSLocalizedString(@"希望する年齢", nil)
                                               color:UIColor.whiteColor
                                                font:[UIFont systemFontOfSize:24 weight:UIFontWeightHeavy]];
    spanQuestion.textAlignment = NSTextAlignmentLeft;

    UILabel *spanWhisper = [self inscriptionForMoment:NSLocalizedString(@"フィードに表示する年齢範囲です。\n両端をドラッグして設定してください。", nil)
                                              color:[UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0]
                                               font:[UIFont systemFontOfSize:14 weight:UIFontWeightRegular]];
    spanWhisper.textAlignment = NSTextAlignmentLeft;
    spanWhisper.numberOfLines = 0;

    self.spanReadout = [[UILabel alloc] init];
    self.spanReadout.translatesAutoresizingMaskIntoConstraints = NO;
    self.spanReadout.textAlignment = NSTextAlignmentCenter;
    self.spanReadout.textColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    UIFont *spanReadoutFont = [UIFont fontWithName:@"HiraginoSans-W7" size:45.0];
    if (!spanReadoutFont) {
        spanReadoutFont = [UIFont systemFontOfSize:45.0 weight:UIFontWeightBold];
    }
    self.spanReadout.font = spanReadoutFont;

    self.bracketLane = [[VintageBracketLane alloc] init];
    self.bracketLane.translatesAutoresizingMaskIntoConstraints = NO;
    __weak typeof(self) weakSelf = self;
    self.bracketLane.bracketShifted = ^(NSInteger lower, NSInteger upper) {
        [weakSelf refreshSpanReadoutWithLower:lower upper:upper];
    };

    self.minimumCaption = [self bracketCaptionForText:@"18"];
    self.maximumCaption = [self bracketCaptionForText:@"99+"];

    UIButton *onwardPlate = [self onwardOrbitPlate];
    [onwardPlate addTarget:self action:@selector(onwardOrbitTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:realmTonguePlate];
    [self.flowStage.canvas addSubview:circleDeparture];
    [self.flowStage.canvas addSubview:orbitProgressLane];
    [self.flowStage.canvas addSubview:spanQuestion];
    [self.flowStage.canvas addSubview:spanWhisper];
    [self.flowStage.canvas addSubview:self.spanReadout];
    [self.flowStage.canvas addSubview:self.bracketLane];
    [self.flowStage.canvas addSubview:self.minimumCaption];
    [self.flowStage.canvas addSubview:self.maximumCaption];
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

        [spanQuestion.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [spanQuestion.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [spanQuestion.topAnchor constraintEqualToAnchor:orbitProgressLane.bottomAnchor constant:24.0],

        [spanWhisper.leadingAnchor constraintEqualToAnchor:spanQuestion.leadingAnchor],
        [spanWhisper.trailingAnchor constraintEqualToAnchor:spanQuestion.trailingAnchor],
        [spanWhisper.topAnchor constraintEqualToAnchor:spanQuestion.bottomAnchor constant:10.0],

        [self.spanReadout.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [self.spanReadout.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [self.spanReadout.topAnchor constraintEqualToAnchor:spanWhisper.bottomAnchor constant:74.0],

        [self.bracketLane.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor],
        [self.bracketLane.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor],
        [self.bracketLane.topAnchor constraintEqualToAnchor:self.spanReadout.bottomAnchor constant:55.0],
        [self.bracketLane.heightAnchor constraintEqualToConstant:48.0],

        [self.minimumCaption.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:21.0],
        [self.minimumCaption.topAnchor constraintEqualToAnchor:self.bracketLane.topAnchor constant:47.0],

        [self.maximumCaption.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-21.0],
        [self.maximumCaption.topAnchor constraintEqualToAnchor:self.bracketLane.topAnchor constant:47.0],

        [onwardPlate.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [onwardPlate.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [onwardPlate.topAnchor constraintGreaterThanOrEqualToAnchor:self.minimumCaption.bottomAnchor constant:20.0],
        [onwardPlate.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-228.0],
        [onwardPlate.heightAnchor constraintEqualToConstant:52.0]
    ]];
}

- (UILabel *)bracketCaptionForText:(NSString *)text {
    UILabel *caption = [[UILabel alloc] init];
    caption.translatesAutoresizingMaskIntoConstraints = NO;
    caption.text = text;
    caption.textColor = [UIColor colorWithRed:0x8C / 255.0 green:0x89 / 255.0 blue:0x9A / 255.0 alpha:1.0];
    UIFont *captionFont = [UIFont fontWithName:@"HiraginoSans-W6" size:13.0];
    if (!captionFont) {
        captionFont = [UIFont systemFontOfSize:13.0 weight:UIFontWeightSemibold];
    }
    caption.font = captionFont;
    return caption;
}

- (void)refreshSpanReadoutWithLower:(NSInteger)lower upper:(NSInteger)upper {
    self.spanReadout.text = [NSString stringWithFormat:@"%ld - %ld", (long)lower, (long)upper];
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

- (void)onwardOrbitTouched:(UIButton *)sender {
    TwilightForgeEnrollmentDraft *draft = self.navigationController.forgeEnrollmentDraft;
    draft.vintageLower = self.bracketLane.lowerBracket;
    draft.vintageUpper = self.bracketLane.upperBracket;
    IntroEchoViewController *echo = [[IntroEchoViewController alloc] init];
    [self.navigationController pushViewController:echo animated:YES];
}

@end
