#import "TwilightEULASheetViewController.h"
#import "TwilightCovenantCorpus.h"

@interface TwilightEULASheetViewController ()

@property (nonatomic, strong) UIView *twilightVeil;
@property (nonatomic, strong) UIView *eulaPanel;

@end

@implementation TwilightEULASheetViewController

+ (UIButton *)preludeEULAPillWithTarget:(id)target action:(SEL)action {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = [UIColor colorWithRed:0x0A / 255.0 green:0x0A / 255.0 blue:0x0F / 255.0 alpha:1.0];
    plate.layer.cornerRadius = 14.5;
    plate.layer.borderWidth = 1.0;
    plate.layer.borderColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0].CGColor;
    [plate setTitle:@"EULA" forState:UIControlStateNormal];
    [plate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    UIFont *eulaFace = [UIFont fontWithName:@"HiraginoSans-W7" size:13.0];
    plate.titleLabel.font = eulaFace ?: [UIFont systemFontOfSize:13.0 weight:UIFontWeightBold];
    [plate addTarget:target action:action forControlEvents:UIControlEventTouchUpInside];
    return plate;
}

+ (void)presentOverViewController:(UIViewController *)host {
    if (!host) {
        return;
    }
    TwilightEULASheetViewController *sheet = [[TwilightEULASheetViewController alloc] init];
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    [host presentViewController:sheet animated:NO completion:nil];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)eulaFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)eulaTitleFace {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W8" size:24.0];
    if (!face) {
        face = [UIFont fontWithName:@"HiraginoSans-W7" size:24.0];
    }
    return face ?: [UIFont systemFontOfSize:24.0 weight:UIFontWeightHeavy];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    [self stageEULASheet];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.eulaPanel.transform = CGAffineTransformMakeTranslation(0, self.eulaPanel.bounds.size.height + 40.0);
    self.twilightVeil.alpha = 0.0;
    [UIView animateWithDuration:0.28 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        self.twilightVeil.alpha = 1.0;
        self.eulaPanel.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)stageEULASheet {
    self.twilightVeil = [[UIView alloc] init];
    self.twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
    UITapGestureRecognizer *veilTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(eulaCancelTouched)];
    [self.twilightVeil addGestureRecognizer:veilTap];

    self.eulaPanel = [[UIView alloc] init];
    self.eulaPanel.translatesAutoresizingMaskIntoConstraints = NO;
    self.eulaPanel.backgroundColor = UIColor.whiteColor;
    self.eulaPanel.layer.cornerRadius = 24.0;
    self.eulaPanel.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    self.eulaPanel.clipsToBounds = YES;

    UILabel *banner = [[UILabel alloc] init];
    banner.translatesAutoresizingMaskIntoConstraints = NO;
    banner.text = @"EULA";
    banner.textColor = UIColor.blackColor;
    banner.font = [self eulaTitleFace];
    banner.textAlignment = NSTextAlignmentCenter;

    UIButton *dismissPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    dismissPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [dismissPlate setImage:[UIImage imageNamed:@"twilight-eula-dismiss"] forState:UIControlStateNormal];
    [dismissPlate addTarget:self action:@selector(eulaCancelTouched) forControlEvents:UIControlEventTouchUpInside];

    UIScrollView *bodyScroll = [[UIScrollView alloc] init];
    bodyScroll.translatesAutoresizingMaskIntoConstraints = NO;
    bodyScroll.alwaysBounceVertical = YES;
    bodyScroll.showsVerticalScrollIndicator = YES;

    UILabel *bodyLabel = [[UILabel alloc] init];
    bodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
    NSString *bodyCopy = [TwilightCovenantCorpus twilightEULABody];
    UIFont *bodyFace = [UIFont fontWithName:@"HiraginoSans-W5" size:13.0];
    if (!bodyFace) {
        bodyFace = [UIFont systemFontOfSize:13.0 weight:UIFontWeightRegular];
    }
    NSMutableParagraphStyle *bodyParagraph = [[NSMutableParagraphStyle alloc] init];
    bodyParagraph.lineSpacing = 5.0;
    bodyLabel.attributedText = [[NSAttributedString alloc] initWithString:bodyCopy attributes:@{
        NSFontAttributeName: bodyFace,
        NSForegroundColorAttributeName: [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.7],
        NSParagraphStyleAttributeName: bodyParagraph
    }];
    bodyLabel.numberOfLines = 0;

    UIButton *cancelPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    cancelPlate.translatesAutoresizingMaskIntoConstraints = NO;
    cancelPlate.backgroundColor = [UIColor colorWithRed:0xF2 / 255.0 green:0xF2 / 255.0 blue:0xF2 / 255.0 alpha:1.0];
    cancelPlate.layer.cornerRadius = 12.0;
    [cancelPlate setTitle:NSLocalizedString(@"キャンセル", nil) forState:UIControlStateNormal];
    [cancelPlate setTitleColor:UIColor.blackColor forState:UIControlStateNormal];
    cancelPlate.titleLabel.font = [self eulaFaceW7:16.0];
    [cancelPlate addTarget:self action:@selector(eulaCancelTouched) forControlEvents:UIControlEventTouchUpInside];

    UIButton *agreePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    agreePlate.translatesAutoresizingMaskIntoConstraints = NO;
    agreePlate.backgroundColor = UIColor.blackColor;
    agreePlate.layer.cornerRadius = 12.0;
    [agreePlate setTitle:NSLocalizedString(@"同意する", nil) forState:UIControlStateNormal];
    [agreePlate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    agreePlate.titleLabel.font = [self eulaFaceW7:16.0];
    [agreePlate addTarget:self action:@selector(eulaAgreeTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:self.twilightVeil];
    [self.view addSubview:self.eulaPanel];
    [self.eulaPanel addSubview:banner];
    [self.eulaPanel addSubview:dismissPlate];
    [self.eulaPanel addSubview:bodyScroll];
    [bodyScroll addSubview:bodyLabel];
    [self.eulaPanel addSubview:cancelPlate];
    [self.eulaPanel addSubview:agreePlate];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    CGFloat inset = 20.0;
    [NSLayoutConstraint activateConstraints:@[
        [self.twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.eulaPanel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.eulaPanel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.eulaPanel.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [self.eulaPanel.heightAnchor constraintEqualToAnchor:self.view.heightAnchor multiplier:0.72],

        [banner.topAnchor constraintEqualToAnchor:self.eulaPanel.topAnchor constant:23.0],
        [banner.centerXAnchor constraintEqualToAnchor:self.eulaPanel.centerXAnchor],
        [banner.heightAnchor constraintEqualToConstant:36.0],

        [dismissPlate.trailingAnchor constraintEqualToAnchor:self.eulaPanel.trailingAnchor constant:-inset],
        [dismissPlate.centerYAnchor constraintEqualToAnchor:banner.centerYAnchor],
        [dismissPlate.widthAnchor constraintEqualToConstant:32.0],
        [dismissPlate.heightAnchor constraintEqualToConstant:32.0],

        [bodyScroll.leadingAnchor constraintEqualToAnchor:self.eulaPanel.leadingAnchor constant:inset],
        [bodyScroll.trailingAnchor constraintEqualToAnchor:self.eulaPanel.trailingAnchor constant:-inset],
        [bodyScroll.topAnchor constraintEqualToAnchor:banner.bottomAnchor constant:18.0],
        [bodyScroll.bottomAnchor constraintEqualToAnchor:cancelPlate.topAnchor constant:-20.0],

        [bodyLabel.leadingAnchor constraintEqualToAnchor:bodyScroll.contentLayoutGuide.leadingAnchor],
        [bodyLabel.trailingAnchor constraintEqualToAnchor:bodyScroll.contentLayoutGuide.trailingAnchor],
        [bodyLabel.topAnchor constraintEqualToAnchor:bodyScroll.contentLayoutGuide.topAnchor],
        [bodyLabel.bottomAnchor constraintEqualToAnchor:bodyScroll.contentLayoutGuide.bottomAnchor],
        [bodyLabel.widthAnchor constraintEqualToAnchor:bodyScroll.frameLayoutGuide.widthAnchor],

        [cancelPlate.leadingAnchor constraintEqualToAnchor:self.eulaPanel.leadingAnchor constant:inset],
        [cancelPlate.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-16.0],
        [cancelPlate.heightAnchor constraintEqualToConstant:52.0],

        [agreePlate.leadingAnchor constraintEqualToAnchor:cancelPlate.trailingAnchor constant:12.0],
        [agreePlate.trailingAnchor constraintEqualToAnchor:self.eulaPanel.trailingAnchor constant:-inset],
        [agreePlate.centerYAnchor constraintEqualToAnchor:cancelPlate.centerYAnchor],
        [agreePlate.heightAnchor constraintEqualToAnchor:cancelPlate.heightAnchor],
        [cancelPlate.widthAnchor constraintEqualToAnchor:agreePlate.widthAnchor]
    ]];
}

- (void)dismissEULASheetAnimated:(void (^)(void))completion {
    [UIView animateWithDuration:0.22 delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
        self.twilightVeil.alpha = 0.0;
        self.eulaPanel.transform = CGAffineTransformMakeTranslation(0, self.eulaPanel.bounds.size.height + 40.0);
    } completion:^(BOOL finished) {
        [self dismissViewControllerAnimated:NO completion:completion];
    }];
}

- (void)eulaCancelTouched {
    [self dismissEULASheetAnimated:nil];
}

- (void)eulaAgreeTouched {
    [self dismissEULASheetAnimated:^{
        if (self.eulaAgreedHandler) {
            self.eulaAgreedHandler();
        }
    }];
}

@end
