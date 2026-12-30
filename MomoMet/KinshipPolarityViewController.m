#import "KinshipPolarityViewController.h"
#import "TwilightFlowScrollStage.h"
#import "TwilightForgeEnrollmentOrbit.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "OrdinaryRhythmViewController.h"
#import <QuartzCore/QuartzCore.h>

typedef NS_ENUM(NSInteger, KinshipPolarityChoice) {
    KinshipPolarityChoiceFeminine = 0,
    KinshipPolarityChoiceMasculine = 1
};

@interface KinshipPolarityViewController ()
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, assign) KinshipPolarityChoice chosenPolarity;
@property (nonatomic, strong) UIButton *femininePlate;
@property (nonatomic, strong) UIButton *masculinePlate;
@property (nonatomic, strong) UIImageView *feminineMarkLit;
@property (nonatomic, strong) UIImageView *masculineMarkLit;
@property (nonatomic, strong) UIView *feminineMarkDim;
@property (nonatomic, strong) UIView *masculineMarkDim;
@property (nonatomic, strong) UILabel *feminineCaption;
@property (nonatomic, strong) UILabel *masculineCaption;

@end

@implementation KinshipPolarityViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    self.chosenPolarity = KinshipPolarityChoiceFeminine;
    [self stagePolarityCanvas];
    [self refreshPolarityPresentation];
}

#pragma mark - Composition

- (void)stagePolarityCanvas {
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

    UIView *orbitProgressLane = [self orbitProgressLaneWithLitCount:3 total:8];

    self.femininePlate = [self kinshipPlateWithTag:KinshipPolarityChoiceFeminine];
    self.masculinePlate = [self kinshipPlateWithTag:KinshipPolarityChoiceMasculine];
    [self.femininePlate addTarget:self action:@selector(kinshipPlateTouched:) forControlEvents:UIControlEventTouchUpInside];
    [self.masculinePlate addTarget:self action:@selector(kinshipPlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    self.feminineMarkLit = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"kinship-feminine-mark"]];
    self.feminineMarkLit.translatesAutoresizingMaskIntoConstraints = NO;
    self.feminineMarkLit.contentMode = UIViewContentModeScaleAspectFit;
    self.masculineMarkLit = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"kinship-masculine-mark"]];
    self.masculineMarkLit.translatesAutoresizingMaskIntoConstraints = NO;
    self.masculineMarkLit.contentMode = UIViewContentModeScaleAspectFit;

    self.feminineMarkDim = [self dimKinshipHaloForGlyph:@"♀"];
    self.masculineMarkDim = [self dimKinshipHaloForGlyph:@"♂"];

    self.feminineCaption = [self kinshipCaptionForTitle:NSLocalizedString(@"女性", nil)];
    self.masculineCaption = [self kinshipCaptionForTitle:NSLocalizedString(@"男性", nil)];

    [self.femininePlate addSubview:self.feminineMarkLit];
    [self.femininePlate addSubview:self.feminineMarkDim];
    [self.femininePlate addSubview:self.feminineCaption];
    [self.masculinePlate addSubview:self.masculineMarkLit];
    [self.masculinePlate addSubview:self.masculineMarkDim];
    [self.masculinePlate addSubview:self.masculineCaption];

    UIButton *onwardPlate = [self onwardOrbitPlate];
    [onwardPlate addTarget:self action:@selector(onwardOrbitTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:realmTonguePlate];
    [self.flowStage.canvas addSubview:circleDeparture];
    [self.flowStage.canvas addSubview:orbitProgressLane];
    [self.flowStage.canvas addSubview:self.femininePlate];
    [self.flowStage.canvas addSubview:self.masculinePlate];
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

        [self.femininePlate.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [self.femininePlate.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [self.femininePlate.topAnchor constraintEqualToAnchor:orbitProgressLane.bottomAnchor constant:60.0],
        [self.femininePlate.heightAnchor constraintEqualToConstant:70.0],

        [self.masculinePlate.leadingAnchor constraintEqualToAnchor:self.femininePlate.leadingAnchor],
        [self.masculinePlate.trailingAnchor constraintEqualToAnchor:self.femininePlate.trailingAnchor],
        [self.masculinePlate.topAnchor constraintEqualToAnchor:self.femininePlate.bottomAnchor constant:12.0],
        [self.masculinePlate.heightAnchor constraintEqualToConstant:70.0],

        [onwardPlate.leadingAnchor constraintEqualToAnchor:orbitProgressLane.leadingAnchor],
        [onwardPlate.trailingAnchor constraintEqualToAnchor:orbitProgressLane.trailingAnchor],
        [onwardPlate.topAnchor constraintGreaterThanOrEqualToAnchor:self.masculinePlate.bottomAnchor constant:20.0],
        [onwardPlate.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-228.0],
        [onwardPlate.heightAnchor constraintEqualToConstant:52.0]
    ]];

    [self pinKinshipPlateChrome:self.femininePlate markLit:self.feminineMarkLit markDim:self.feminineMarkDim caption:self.feminineCaption];
    [self pinKinshipPlateChrome:self.masculinePlate markLit:self.masculineMarkLit markDim:self.masculineMarkDim caption:self.masculineCaption];
}

- (UIButton *)kinshipPlateWithTag:(KinshipPolarityChoice)tag {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.tag = tag;
    plate.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
    plate.layer.cornerRadius = 19.0;
    plate.layer.borderWidth = 1.0;
    plate.clipsToBounds = YES;
    return plate;
}

- (UIView *)dimKinshipHaloForGlyph:(NSString *)glyph {
    UIView *halo = [[UIView alloc] init];
    halo.translatesAutoresizingMaskIntoConstraints = NO;
    halo.backgroundColor = [UIColor colorWithRed:35.0 / 255.0 green:35.0 / 255.0 blue:48.0 / 255.0 alpha:1.0];
    halo.layer.cornerRadius = 17.5;
    UILabel *glyphLabel = [[UILabel alloc] init];
    glyphLabel.translatesAutoresizingMaskIntoConstraints = NO;
    glyphLabel.text = glyph;
    glyphLabel.textColor = [UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0];
    glyphLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    glyphLabel.textAlignment = NSTextAlignmentCenter;
    [halo addSubview:glyphLabel];
    [NSLayoutConstraint activateConstraints:@[
        [glyphLabel.centerXAnchor constraintEqualToAnchor:halo.centerXAnchor],
        [glyphLabel.centerYAnchor constraintEqualToAnchor:halo.centerYAnchor]
    ]];
    return halo;
}

- (UILabel *)kinshipCaptionForTitle:(NSString *)title {
    UILabel *caption = [[UILabel alloc] init];
    caption.translatesAutoresizingMaskIntoConstraints = NO;
    caption.text = title;
    caption.font = [UIFont systemFontOfSize:17 weight:UIFontWeightBold];
    return caption;
}

- (void)pinKinshipPlateChrome:(UIButton *)plate
                      markLit:(UIImageView *)markLit
                      markDim:(UIView *)markDim
                      caption:(UILabel *)caption {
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
        [caption.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor]
    ]];
}

- (void)applyKinshipPlateLit:(BOOL)lit toPlate:(UIButton *)plate {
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

- (void)refreshPolarityPresentation {
    UIColor *litCaption = UIColor.whiteColor;
    UIColor *dimCaption = [UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0];

    BOOL feminineLit = self.chosenPolarity == KinshipPolarityChoiceFeminine;
    [self applyKinshipPlateLit:feminineLit toPlate:self.femininePlate];
    self.feminineCaption.textColor = feminineLit ? litCaption : dimCaption;
    self.feminineMarkLit.hidden = !feminineLit;
    self.feminineMarkDim.hidden = feminineLit;

    BOOL masculineLit = self.chosenPolarity == KinshipPolarityChoiceMasculine;
    [self applyKinshipPlateLit:masculineLit toPlate:self.masculinePlate];
    self.masculineCaption.textColor = masculineLit ? litCaption : dimCaption;
    self.masculineMarkLit.hidden = !masculineLit;
    self.masculineMarkDim.hidden = masculineLit;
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

#pragma mark - Interaction

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)circleDepartureTouched:(UIButton *)sender {
    [self.navigationController dismissViewControllerAnimated:YES completion:nil];
}

- (void)kinshipPlateTouched:(UIButton *)sender {
    self.chosenPolarity = (KinshipPolarityChoice)sender.tag;
    [self refreshPolarityPresentation];
}

- (void)onwardOrbitTouched:(UIButton *)sender {
    TwilightForgeEnrollmentDraft *draft = self.navigationController.forgeEnrollmentDraft;
    draft.kinship = self.chosenPolarity == KinshipPolarityChoiceMasculine ? @"masculine" : @"feminine";
    OrdinaryRhythmViewController *rhythm = [[OrdinaryRhythmViewController alloc] init];
    [self.navigationController pushViewController:rhythm animated:YES];
}

@end
