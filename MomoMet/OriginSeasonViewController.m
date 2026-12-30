#import "OriginSeasonViewController.h"
#import "TwilightFlowScrollStage.h"
#import "TwilightForgeEnrollmentOrbit.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "RealmHavenViewController.h"
#import <QuartzCore/QuartzCore.h>

typedef NS_ENUM(NSInteger, OriginSpanKind) {
    OriginSpanKindDay = 0,
    OriginSpanKindMoon = 1,
    OriginSpanKindYear = 2
};

@interface OriginSeasonViewController () <UIPickerViewDelegate, UIPickerViewDataSource>
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, strong) UIView *daySpan;
@property (nonatomic, strong) UIView *moonSpan;
@property (nonatomic, strong) UIView *yearSpan;
@property (nonatomic, strong) UILabel *dayGlyph;
@property (nonatomic, strong) UILabel *moonGlyph;
@property (nonatomic, strong) UILabel *yearGlyph;
@property (nonatomic, strong) UIView *originPickerVeil;
@property (nonatomic, strong) UIView *originPickerPlate;
@property (nonatomic, strong) UIPickerView *originWheel;
@property (nonatomic, assign) OriginSpanKind litSpan;
@property (nonatomic, assign) NSInteger chosenDay;
@property (nonatomic, assign) NSInteger chosenMoon;
@property (nonatomic, assign) NSInteger chosenYear;
@property (nonatomic, assign) NSInteger eldestYear;
@property (nonatomic, assign) NSInteger youngestYear;

@end

@implementation OriginSeasonViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    self.litSpan = OriginSpanKindMoon;
    self.chosenDay = 15;
    self.chosenMoon = 6;
    self.chosenYear = 2001;
    NSCalendar *orbitCalendar = [NSCalendar currentCalendar];
    NSInteger currentYear = [orbitCalendar component:NSCalendarUnitYear fromDate:[NSDate date]];
    self.youngestYear = currentYear - 18;
    self.eldestYear = currentYear - 100;
    [self stageOriginCanvas];
}

#pragma mark - Composition

- (void)stageOriginCanvas {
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

    UIView *orbitProgressLane = [self orbitProgressLaneWithLitCount:1 total:3];

    UILabel *originQuestion = [self inscriptionForMoment:NSLocalizedString(@"生年月日はいつですか？", nil)
                                                   color:UIColor.whiteColor
                                                    font:[UIFont systemFontOfSize:24 weight:UIFontWeightHeavy]];
    originQuestion.textAlignment = NSTextAlignmentLeft;

    UILabel *ageCovenantWhisper = [self inscriptionForMoment:NSLocalizedString(@"は18歳以上の方のみご利用いただけます。", nil)
                                                       color:[UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0]
                                                        font:[UIFont systemFontOfSize:14 weight:UIFontWeightRegular]];
    ageCovenantWhisper.textAlignment = NSTextAlignmentLeft;
    ageCovenantWhisper.numberOfLines = 0;

    self.daySpan = [self etchedOriginSpan];
    self.moonSpan = [self etchedOriginSpan];
    self.yearSpan = [self etchedOriginSpan];
    self.dayGlyph = [self spanGlyphWithText:@"15"];
    self.moonGlyph = [self spanGlyphWithText:@"06"];
    self.yearGlyph = [self spanGlyphWithText:@"2001"];
    [self.daySpan addSubview:self.dayGlyph];
    [self.moonSpan addSubview:self.moonGlyph];
    [self.yearSpan addSubview:self.yearGlyph];

    [self attachSpanTap:self.daySpan kind:OriginSpanKindDay];
    [self attachSpanTap:self.moonSpan kind:OriginSpanKindMoon];
    [self attachSpanTap:self.yearSpan kind:OriginSpanKindYear];

    UIButton *onwardPlate = [self onwardOrbitPlate];
    [onwardPlate addTarget:self action:@selector(onwardOrbitTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:realmTonguePlate];
    [self.flowStage.canvas addSubview:circleDeparture];
    [self.flowStage.canvas addSubview:orbitProgressLane];
    [self.flowStage.canvas addSubview:originQuestion];
    [self.flowStage.canvas addSubview:ageCovenantWhisper];
    [self.flowStage.canvas addSubview:self.daySpan];
    [self.flowStage.canvas addSubview:self.moonSpan];
    [self.flowStage.canvas addSubview:self.yearSpan];
    [self.flowStage.canvas addSubview:onwardPlate];

    [self stageOriginPicker];

    [self anchorOriginCanvas:twilightVeil
                 preludeRecall:preludeRecall
              realmTonguePlate:realmTonguePlate
               circleDeparture:circleDeparture
              orbitProgressLane:orbitProgressLane
                originQuestion:originQuestion
            ageCovenantWhisper:ageCovenantWhisper
                   onwardPlate:onwardPlate];
    [self refreshOriginGlyphs];
    [self refreshLitSpan];
}

- (void)stageOriginPicker {
    self.originPickerVeil = [[UIView alloc] init];
    self.originPickerVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.originPickerVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.45];
    self.originPickerVeil.alpha = 0.0;
    self.originPickerVeil.hidden = YES;
    UITapGestureRecognizer *veilTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(concealOriginPicker)];
    [self.originPickerVeil addGestureRecognizer:veilTap];

    self.originPickerPlate = [[UIView alloc] init];
    self.originPickerPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.originPickerPlate.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
    self.originPickerPlate.layer.cornerRadius = 16.0;
    self.originPickerPlate.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    self.originPickerPlate.hidden = YES;
    self.originPickerPlate.alpha = 0.0;

    UIButton *wheelSeal = [UIButton buttonWithType:UIButtonTypeSystem];
    wheelSeal.translatesAutoresizingMaskIntoConstraints = NO;
    [wheelSeal setTitle:NSLocalizedString(@"完了", nil) forState:UIControlStateNormal];
    [wheelSeal setTitleColor:[UIColor colorWithRed:244.0 / 255.0 green:79.0 / 255.0 blue:135.0 / 255.0 alpha:1.0] forState:UIControlStateNormal];
    wheelSeal.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [wheelSeal addTarget:self action:@selector(concealOriginPicker) forControlEvents:UIControlEventTouchUpInside];

    self.originWheel = [[UIPickerView alloc] init];
    self.originWheel.translatesAutoresizingMaskIntoConstraints = NO;
    self.originWheel.delegate = self;
    self.originWheel.dataSource = self;

    [self.originPickerPlate addSubview:wheelSeal];
    [self.originPickerPlate addSubview:self.originWheel];
    [self.view addSubview:self.originPickerVeil];
    [self.view addSubview:self.originPickerPlate];

    UILayoutGuide *twilightSafe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [self.originPickerVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.originPickerVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.originPickerVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.originPickerVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [self.originPickerPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.originPickerPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.originPickerPlate.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [wheelSeal.topAnchor constraintEqualToAnchor:self.originPickerPlate.topAnchor constant:8.0],
        [wheelSeal.trailingAnchor constraintEqualToAnchor:self.originPickerPlate.trailingAnchor constant:-20.0],
        [wheelSeal.heightAnchor constraintEqualToConstant:36.0],
        [self.originWheel.leadingAnchor constraintEqualToAnchor:self.originPickerPlate.leadingAnchor],
        [self.originWheel.trailingAnchor constraintEqualToAnchor:self.originPickerPlate.trailingAnchor],
        [self.originWheel.topAnchor constraintEqualToAnchor:wheelSeal.bottomAnchor constant:4.0],
        [self.originWheel.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-8.0]
    ]];
}

- (void)anchorOriginCanvas:(UIImageView *)twilightVeil
             preludeRecall:(UIButton *)preludeRecall
          realmTonguePlate:(UIButton *)realmTonguePlate
           circleDeparture:(UIButton *)circleDeparture
          orbitProgressLane:(UIView *)orbitProgressLane
            originQuestion:(UILabel *)originQuestion
        ageCovenantWhisper:(UILabel *)ageCovenantWhisper
               onwardPlate:(UIButton *)onwardPlate {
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

        [originQuestion.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [originQuestion.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [originQuestion.topAnchor constraintEqualToAnchor:orbitProgressLane.bottomAnchor constant:24.0],

        [ageCovenantWhisper.leadingAnchor constraintEqualToAnchor:originQuestion.leadingAnchor],
        [ageCovenantWhisper.trailingAnchor constraintEqualToAnchor:originQuestion.trailingAnchor],
        [ageCovenantWhisper.topAnchor constraintEqualToAnchor:originQuestion.bottomAnchor constant:6.0],

        [self.daySpan.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [self.daySpan.topAnchor constraintEqualToAnchor:ageCovenantWhisper.bottomAnchor constant:28.0],
        [self.daySpan.heightAnchor constraintEqualToConstant:52.0],
        [self.moonSpan.leadingAnchor constraintEqualToAnchor:self.daySpan.trailingAnchor constant:10.0],
        [self.moonSpan.centerYAnchor constraintEqualToAnchor:self.daySpan.centerYAnchor],
        [self.moonSpan.heightAnchor constraintEqualToConstant:52.0],
        [self.moonSpan.widthAnchor constraintEqualToAnchor:self.daySpan.widthAnchor],
        [self.yearSpan.leadingAnchor constraintEqualToAnchor:self.moonSpan.trailingAnchor constant:10.0],
        [self.yearSpan.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [self.yearSpan.centerYAnchor constraintEqualToAnchor:self.daySpan.centerYAnchor],
        [self.yearSpan.heightAnchor constraintEqualToConstant:52.0],
        [self.yearSpan.widthAnchor constraintEqualToAnchor:self.daySpan.widthAnchor],

        [self.dayGlyph.centerXAnchor constraintEqualToAnchor:self.daySpan.centerXAnchor],
        [self.dayGlyph.centerYAnchor constraintEqualToAnchor:self.daySpan.centerYAnchor],
        [self.moonGlyph.centerXAnchor constraintEqualToAnchor:self.moonSpan.centerXAnchor],
        [self.moonGlyph.centerYAnchor constraintEqualToAnchor:self.moonSpan.centerYAnchor],
        [self.yearGlyph.centerXAnchor constraintEqualToAnchor:self.yearSpan.centerXAnchor],
        [self.yearGlyph.centerYAnchor constraintEqualToAnchor:self.yearSpan.centerYAnchor],

        [onwardPlate.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [onwardPlate.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [onwardPlate.topAnchor constraintGreaterThanOrEqualToAnchor:self.daySpan.bottomAnchor constant:20.0],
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

- (UIView *)etchedOriginSpan {
    UIView *span = [[UIView alloc] init];
    span.translatesAutoresizingMaskIntoConstraints = NO;
    span.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
    span.layer.cornerRadius = 12.0;
    span.layer.borderWidth = 1.0;
    span.layer.borderColor = [UIColor colorWithRed:50.0 / 255.0 green:50.0 / 255.0 blue:56.0 / 255.0 alpha:1.0].CGColor;
    return span;
}

- (UILabel *)spanGlyphWithText:(NSString *)text {
    UILabel *glyph = [[UILabel alloc] init];
    glyph.translatesAutoresizingMaskIntoConstraints = NO;
    glyph.text = text;
    glyph.font = [UIFont systemFontOfSize:17 weight:UIFontWeightBold];
    glyph.textColor = UIColor.whiteColor;
    glyph.textAlignment = NSTextAlignmentCenter;
    return glyph;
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

- (void)attachSpanTap:(UIView *)span kind:(OriginSpanKind)kind {
    span.tag = kind;
    span.userInteractionEnabled = YES;
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(originSpanTouched:)];
    [span addGestureRecognizer:tap];
}

- (void)refreshLitSpan {
    UIColor *litTone = [UIColor colorWithRed:244.0 / 255.0 green:79.0 / 255.0 blue:135.0 / 255.0 alpha:1.0];
    UIColor *dimBorder = [UIColor colorWithRed:50.0 / 255.0 green:50.0 / 255.0 blue:56.0 / 255.0 alpha:1.0];
    NSArray<UIView *> *spans = @[self.daySpan, self.moonSpan, self.yearSpan];
    NSArray<UILabel *> *glyphs = @[self.dayGlyph, self.moonGlyph, self.yearGlyph];
    for (NSInteger index = 0; index < spans.count; index++) {
        BOOL lit = index == self.litSpan;
        spans[index].layer.borderColor = (lit ? litTone : dimBorder).CGColor;
        spans[index].layer.borderWidth = 1.0;
        glyphs[index].textColor = lit ? litTone : UIColor.whiteColor;
    }
}

#pragma mark - Interaction

- (void)originSpanTouched:(UITapGestureRecognizer *)gesture {
    self.litSpan = (OriginSpanKind)gesture.view.tag;
    [self refreshLitSpan];
    [self revealOriginPickerForSpan:self.litSpan];
}

- (NSInteger)daysInChosenMoon {
    NSDateComponents *moonAnchor = [[NSDateComponents alloc] init];
    moonAnchor.year = self.chosenYear;
    moonAnchor.month = self.chosenMoon;
    moonAnchor.day = 1;
    NSCalendar *orbitCalendar = [NSCalendar currentCalendar];
    NSDate *anchorDate = [orbitCalendar dateFromComponents:moonAnchor];
    if (!anchorDate) {
        return 31;
    }
    return [orbitCalendar rangeOfUnit:NSCalendarUnitDay inUnit:NSCalendarUnitMonth forDate:anchorDate].length;
}

- (void)clampChosenDay {
    NSInteger maxDay = [self daysInChosenMoon];
    if (self.chosenDay > maxDay) {
        self.chosenDay = maxDay;
    }
    if (self.chosenDay < 1) {
        self.chosenDay = 1;
    }
}

- (void)refreshOriginGlyphs {
    [self clampChosenDay];
    self.dayGlyph.text = [NSString stringWithFormat:@"%02ld", (long)self.chosenDay];
    self.moonGlyph.text = [NSString stringWithFormat:@"%02ld", (long)self.chosenMoon];
    self.yearGlyph.text = [NSString stringWithFormat:@"%ld", (long)self.chosenYear];
}

- (void)revealOriginPickerForSpan:(OriginSpanKind)span {
    [self.originWheel reloadAllComponents];
    NSInteger row = 0;
    switch (span) {
        case OriginSpanKindDay:
            row = self.chosenDay - 1;
            break;
        case OriginSpanKindMoon:
            row = self.chosenMoon - 1;
            break;
        case OriginSpanKindYear:
            row = self.chosenYear - self.eldestYear;
            break;
    }
    if (row >= 0 && row < [self.originWheel numberOfRowsInComponent:0]) {
        [self.originWheel selectRow:row inComponent:0 animated:NO];
    }
    self.originPickerVeil.hidden = NO;
    self.originPickerPlate.hidden = NO;
    self.originPickerVeil.alpha = 0.0;
    self.originPickerPlate.alpha = 0.0;
    [self.view bringSubviewToFront:self.originPickerVeil];
    [self.view bringSubviewToFront:self.originPickerPlate];
    [UIView animateWithDuration:0.22 animations:^{
        self.originPickerVeil.alpha = 1.0;
        self.originPickerPlate.alpha = 1.0;
    }];
}

- (void)concealOriginPicker {
    [UIView animateWithDuration:0.22 animations:^{
        self.originPickerVeil.alpha = 0.0;
        self.originPickerPlate.alpha = 0.0;
    } completion:^(BOOL finished) {
        self.originPickerVeil.hidden = YES;
        self.originPickerPlate.hidden = YES;
    }];
}

#pragma mark - UIPickerView

- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView {
    return 1;
}

- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component {
    switch (self.litSpan) {
        case OriginSpanKindDay:
            return [self daysInChosenMoon];
        case OriginSpanKindMoon:
            return 12;
        case OriginSpanKindYear:
            return self.youngestYear - self.eldestYear + 1;
    }
    return 0;
}

- (NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component {
    switch (self.litSpan) {
        case OriginSpanKindDay:
            return [NSString stringWithFormat:@"%02ld", (long)(row + 1)];
        case OriginSpanKindMoon:
            return [NSString stringWithFormat:@"%02ld", (long)(row + 1)];
        case OriginSpanKindYear:
            return [NSString stringWithFormat:@"%ld", (long)(self.eldestYear + row)];
    }
    return @"";
}

- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component {
    switch (self.litSpan) {
        case OriginSpanKindDay:
            self.chosenDay = row + 1;
            break;
        case OriginSpanKindMoon:
            self.chosenMoon = row + 1;
            [self clampChosenDay];
            break;
        case OriginSpanKindYear:
            self.chosenYear = self.eldestYear + row;
            [self clampChosenDay];
            break;
    }
    [self refreshOriginGlyphs];
}

- (UIView *)pickerView:(UIPickerView *)pickerView viewForRow:(NSInteger)row forComponent:(NSInteger)component reusingView:(UIView *)view {
    UILabel *glyph = (UILabel *)view;
    if (![glyph isKindOfClass:[UILabel class]]) {
        glyph = [[UILabel alloc] init];
        glyph.textAlignment = NSTextAlignmentCenter;
        glyph.font = [UIFont systemFontOfSize:20 weight:UIFontWeightBold];
    }
    glyph.text = [self pickerView:pickerView titleForRow:row forComponent:component];
    glyph.textColor = UIColor.whiteColor;
    return glyph;
}

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)circleDepartureTouched:(UIButton *)sender {
    [self.navigationController dismissViewControllerAnimated:YES completion:nil];
}

- (void)onwardOrbitTouched:(UIButton *)sender {
    [self.view endEditing:YES];
    [self concealOriginPicker];
    TwilightForgeEnrollmentDraft *draft = self.navigationController.forgeEnrollmentDraft;
    draft.originDay = [NSString stringWithFormat:@"%04ld-%02ld-%02ld", (long)self.chosenYear, (long)self.chosenMoon, (long)self.chosenDay];
    RealmHavenViewController *havenGate = [[RealmHavenViewController alloc] init];
    [self.navigationController pushViewController:havenGate animated:YES];
}

@end
