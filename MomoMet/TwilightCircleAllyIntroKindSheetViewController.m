#import "TwilightCircleAllyIntroKindSheetViewController.h"
#import "TwilightCircleAllyRecord.h"

static NSArray<NSString *> *TwilightCircleIntroKindCodes(void) {
    return @[ @"priority", @"ordinary", @"withhold" ];
}

static NSString *TwilightCircleIntroGlyphAsset(NSString *introKind) {
    if ([introKind isEqualToString:@"priority"]) {
        return @"twilight-circle-intro-priority-glyph";
    }
    if ([introKind isEqualToString:@"ordinary"]) {
        return @"twilight-circle-intro-ordinary-glyph";
    }
    return @"twilight-circle-intro-withhold-glyph";
}

@interface TwilightCircleAllyIntroKindSheetViewController ()

@property (nonatomic, strong) UIView *twilightVeil;
@property (nonatomic, strong) UIView *choicePanel;
@property (nonatomic, strong) NSMutableArray<UIImageView *> *choiceCheckmarks;

@end

@implementation TwilightCircleAllyIntroKindSheetViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    self.choiceCheckmarks = [NSMutableArray array];
    [self stageIntroKindSheet];
    [self refreshIntroKindChecks];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.choicePanel.transform = CGAffineTransformMakeTranslation(0, self.choicePanel.bounds.size.height + 40.0);
    self.twilightVeil.alpha = 0.0;
    [UIView animateWithDuration:0.28 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        self.twilightVeil.alpha = 1.0;
        self.choicePanel.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (UIFont *)sheetFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (void)stageIntroKindSheet {
    self.twilightVeil = [[UIView alloc] init];
    self.twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
    UITapGestureRecognizer *veilTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(introKindCancelTouched)];
    [self.twilightVeil addGestureRecognizer:veilTap];

    self.choicePanel = [[UIView alloc] init];
    self.choicePanel.translatesAutoresizingMaskIntoConstraints = NO;
    self.choicePanel.backgroundColor = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    self.choicePanel.layer.cornerRadius = 20.0;
    self.choicePanel.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    self.choicePanel.clipsToBounds = YES;

    UIView *topRim = [[UIView alloc] init];
    topRim.translatesAutoresizingMaskIntoConstraints = NO;
    topRim.backgroundColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];

    UIView *latch = [[UIView alloc] init];
    latch.translatesAutoresizingMaskIntoConstraints = NO;
    latch.backgroundColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    latch.layer.cornerRadius = 2.0;

    UIStackView *optionStack = [[UIStackView alloc] init];
    optionStack.translatesAutoresizingMaskIntoConstraints = NO;
    optionStack.axis = UILayoutConstraintAxisVertical;
    optionStack.spacing = 10.0;

    for (NSString *code in TwilightCircleIntroKindCodes()) {
        [optionStack addArrangedSubview:[self introKindOptionPlateForCode:code]];
    }

    UIButton *cancelPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    cancelPlate.translatesAutoresizingMaskIntoConstraints = NO;
    cancelPlate.backgroundColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    cancelPlate.layer.cornerRadius = 12.0;
    [cancelPlate setTitle:NSLocalizedString(@"キャンセル", nil) forState:UIControlStateNormal];
    [cancelPlate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    cancelPlate.titleLabel.font = [self sheetFaceW7:16.0];
    [cancelPlate addTarget:self action:@selector(introKindCancelTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:self.twilightVeil];
    [self.view addSubview:self.choicePanel];
    [self.choicePanel addSubview:topRim];
    [self.choicePanel addSubview:latch];
    [self.choicePanel addSubview:optionStack];
    [self.choicePanel addSubview:cancelPlate];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [self.twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.choicePanel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.choicePanel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.choicePanel.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [topRim.leadingAnchor constraintEqualToAnchor:self.choicePanel.leadingAnchor],
        [topRim.trailingAnchor constraintEqualToAnchor:self.choicePanel.trailingAnchor],
        [topRim.topAnchor constraintEqualToAnchor:self.choicePanel.topAnchor],
        [topRim.heightAnchor constraintEqualToConstant:1.0],

        [latch.centerXAnchor constraintEqualToAnchor:self.choicePanel.centerXAnchor],
        [latch.topAnchor constraintEqualToAnchor:topRim.bottomAnchor constant:8.0],
        [latch.widthAnchor constraintEqualToConstant:36.0],
        [latch.heightAnchor constraintEqualToConstant:4.0],

        [optionStack.leadingAnchor constraintEqualToAnchor:self.choicePanel.leadingAnchor constant:16.0],
        [optionStack.trailingAnchor constraintEqualToAnchor:self.choicePanel.trailingAnchor constant:-16.0],
        [optionStack.topAnchor constraintEqualToAnchor:self.choicePanel.topAnchor constant:28.0],

        [cancelPlate.leadingAnchor constraintEqualToAnchor:optionStack.leadingAnchor],
        [cancelPlate.trailingAnchor constraintEqualToAnchor:optionStack.trailingAnchor],
        [cancelPlate.topAnchor constraintEqualToAnchor:optionStack.bottomAnchor constant:16.0],
        [cancelPlate.heightAnchor constraintEqualToConstant:48.0],
        [cancelPlate.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-12.0]
    ]];
}

- (UIButton *)introKindOptionPlateForCode:(NSString *)code {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = [UIColor colorWithRed:0x1C / 255.0 green:0x1C / 255.0 blue:0x26 / 255.0 alpha:1.0];
    plate.layer.cornerRadius = 12.0;
    plate.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
    plate.tag = (NSInteger)[TwilightCircleIntroKindCodes() indexOfObject:code];
    [plate addTarget:self action:@selector(introKindOptionTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIImageView *glyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:TwilightCircleIntroGlyphAsset(code)]];
    glyph.translatesAutoresizingMaskIntoConstraints = NO;
    glyph.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *title = [[UILabel alloc] init];
    title.translatesAutoresizingMaskIntoConstraints = NO;
    title.text = [TwilightCircleAllyRecord introKindLabelForCode:code];
    title.textColor = UIColor.whiteColor;
    title.font = [UIFont fontWithName:@"HiraginoSans-W5" size:15.0] ?: [UIFont systemFontOfSize:15 weight:UIFontWeightMedium];

    UIImageView *check = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"checkmark"]];
    check.translatesAutoresizingMaskIntoConstraints = NO;
    check.tintColor = UIColor.whiteColor;
    check.hidden = YES;
    [self.choiceCheckmarks addObject:check];

    [plate addSubview:glyph];
    [plate addSubview:title];
    [plate addSubview:check];

    [NSLayoutConstraint activateConstraints:@[
        [plate.heightAnchor constraintEqualToConstant:52.0],
        [glyph.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor constant:14.0],
        [glyph.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [glyph.widthAnchor constraintEqualToConstant:22.0],
        [glyph.heightAnchor constraintEqualToConstant:22.0],
        [title.leadingAnchor constraintEqualToAnchor:glyph.trailingAnchor constant:10.0],
        [title.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [title.trailingAnchor constraintLessThanOrEqualToAnchor:check.leadingAnchor constant:-8.0],
        [check.trailingAnchor constraintEqualToAnchor:plate.trailingAnchor constant:-16.0],
        [check.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [check.widthAnchor constraintEqualToConstant:18.0],
        [check.heightAnchor constraintEqualToConstant:18.0]
    ]];
    return plate;
}

- (void)refreshIntroKindChecks {
    NSString *current = self.ally.introKind ?: @"";
    NSArray<NSString *> *codes = TwilightCircleIntroKindCodes();
    for (NSUInteger i = 0; i < self.choiceCheckmarks.count && i < codes.count; i++) {
        self.choiceCheckmarks[i].hidden = ![codes[i] isEqualToString:current];
    }
}

- (void)introKindOptionTouched:(UIButton *)sender {
    NSArray<NSString *> *codes = TwilightCircleIntroKindCodes();
    if (sender.tag < 0 || (NSUInteger)sender.tag >= codes.count) {
        return;
    }
    NSString *chosen = codes[(NSUInteger)sender.tag];
    if ([chosen isEqualToString:self.ally.introKind]) {
        [self dismissIntroKindSheet];
        return;
    }
    void (^handler)(NSString *) = self.introKindChosenHandler;
    [self dismissIntroKindSheetWithCompletion:^{
        if (handler) {
            handler(chosen);
        }
    }];
}

- (void)introKindCancelTouched {
    [self dismissIntroKindSheet];
}

- (void)dismissIntroKindSheet {
    [self dismissIntroKindSheetWithCompletion:nil];
}

- (void)dismissIntroKindSheetWithCompletion:(void (^)(void))completion {
    [UIView animateWithDuration:0.22 animations:^{
        self.twilightVeil.alpha = 0.0;
        self.choicePanel.transform = CGAffineTransformMakeTranslation(0, self.choicePanel.bounds.size.height + 40.0);
    } completion:^(BOOL finished) {
        [self dismissViewControllerAnimated:NO completion:completion];
    }];
}

@end
