#import "TwilightChoiceSheetViewController.h"
#import "TwilightChoiceSheetOption.h"

@interface TwilightChoiceSheetViewController ()

@property (nonatomic, copy) NSArray<TwilightChoiceSheetOption *> *options;
@property (nonatomic, strong) UIView *twilightVeil;
@property (nonatomic, strong) UIView *choicePanel;

@end

@implementation TwilightChoiceSheetViewController

+ (void)presentOverViewController:(UIViewController *)host
                          options:(NSArray<TwilightChoiceSheetOption *> *)options {
    if (!host || options.count == 0) {
        return;
    }
    TwilightChoiceSheetViewController *sheet = [[TwilightChoiceSheetViewController alloc] init];
    sheet.options = options;
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    [host presentViewController:sheet animated:NO completion:nil];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    [self stageChoiceSheet];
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

- (UIFont *)sheetFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)stageChoiceSheet {
    self.twilightVeil = [[UIView alloc] init];
    self.twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
    UITapGestureRecognizer *veilTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(choiceSheetCancelTouched)];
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
    optionStack.alignment = UIStackViewAlignmentFill;

    for (NSInteger index = 0; index < (NSInteger)self.options.count; index++) {
        TwilightChoiceSheetOption *option = self.options[(NSUInteger)index];
        UIButton *plate = [self optionPlateWithOption:option tag:index];
        [optionStack addArrangedSubview:plate];
        [plate.heightAnchor constraintEqualToConstant:50.0].active = YES;
    }

    UIButton *cancelPlate = [UIButton buttonWithType:UIButtonTypeSystem];
    cancelPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [cancelPlate setTitle:NSLocalizedString(@"キャンセル", nil) forState:UIControlStateNormal];
    [cancelPlate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    cancelPlate.titleLabel.font = [self sheetFaceW5:16.0];
    [cancelPlate addTarget:self action:@selector(choiceSheetCancelTouched) forControlEvents:UIControlEventTouchUpInside];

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

        [cancelPlate.centerXAnchor constraintEqualToAnchor:self.choicePanel.centerXAnchor],
        [cancelPlate.topAnchor constraintEqualToAnchor:optionStack.bottomAnchor constant:20.0],
        [cancelPlate.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-16.0]
    ]];
}

- (UIButton *)optionPlateWithOption:(TwilightChoiceSheetOption *)option tag:(NSInteger)tag {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:0.62];
    plate.layer.cornerRadius = 25.0;
    plate.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
    plate.tag = tag;
    [plate addTarget:self action:@selector(optionPlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIImageView *glyph = [[UIImageView alloc] init];
    glyph.translatesAutoresizingMaskIntoConstraints = NO;
    glyph.contentMode = UIViewContentModeScaleAspectFit;
    if (option.glyphName.length > 0) {
        glyph.image = [UIImage imageNamed:option.glyphName];
    }

    UILabel *caption = [[UILabel alloc] init];
    caption.translatesAutoresizingMaskIntoConstraints = NO;
    caption.text = option.title;
    caption.textColor = UIColor.whiteColor;
    caption.font = [self sheetFaceW5:15.0];

    [plate addSubview:glyph];
    [plate addSubview:caption];
    [NSLayoutConstraint activateConstraints:@[
        [glyph.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor constant:18.0],
        [glyph.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [glyph.widthAnchor constraintEqualToConstant:22.0],
        [glyph.heightAnchor constraintEqualToConstant:22.0],
        [caption.leadingAnchor constraintEqualToAnchor:glyph.trailingAnchor constant:12.0],
        [caption.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [caption.trailingAnchor constraintLessThanOrEqualToAnchor:plate.trailingAnchor constant:-16.0]
    ]];
    return plate;
}

- (void)optionPlateTouched:(UIButton *)sender {
    NSInteger index = sender.tag;
    if (index < 0 || index >= (NSInteger)self.options.count) {
        [self dismissChoiceSheetWithCompletion:nil];
        return;
    }
    void (^handler)(void) = self.options[(NSUInteger)index].handler;
    [self dismissChoiceSheetWithCompletion:^{
        if (handler) {
            handler();
        }
    }];
}

- (void)choiceSheetCancelTouched {
    [self dismissChoiceSheetWithCompletion:nil];
}

- (void)dismissChoiceSheetWithCompletion:(void (^)(void))completion {
    [UIView animateWithDuration:0.22 animations:^{
        self.twilightVeil.alpha = 0.0;
        self.choicePanel.transform = CGAffineTransformMakeTranslation(0, self.choicePanel.bounds.size.height + 40.0);
    } completion:^(BOOL finished) {
        [self dismissViewControllerAnimated:NO completion:completion];
    }];
}

@end
