#import "TwilightParlorAccountPurgeSheetViewController.h"

@interface TwilightParlorAccountPurgeSheetViewController ()

@property (nonatomic, strong) UIView *twilightVeil;
@property (nonatomic, strong) UIView *purgePanel;

@end

@implementation TwilightParlorAccountPurgeSheetViewController

+ (void)presentOverViewController:(UIViewController *)host delegate:(id<TwilightParlorAccountPurgeSheetDelegate>)delegate {
    if (!host) {
        return;
    }
    TwilightParlorAccountPurgeSheetViewController *sheet = [[TwilightParlorAccountPurgeSheetViewController alloc] init];
    sheet.purgeDelegate = delegate;
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    [host presentViewController:sheet animated:NO completion:nil];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)purgeFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)purgeFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    [self stageAccountPurgeSheet];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    self.purgePanel.transform = CGAffineTransformMakeScale(0.94, 0.94);
    self.purgePanel.alpha = 0.0;
    self.twilightVeil.alpha = 0.0;
    [UIView animateWithDuration:0.24 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        self.twilightVeil.alpha = 1.0;
        self.purgePanel.alpha = 1.0;
        self.purgePanel.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)stageAccountPurgeSheet {
    UIColor *dangerTone = [UIColor colorWithRed:0xEF / 255.0 green:0x44 / 255.0 blue:0x44 / 255.0 alpha:1.0];
    UIColor *panelTone = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];

    self.twilightVeil = [[UIView alloc] init];
    self.twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.62];
    UITapGestureRecognizer *veilTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(purgeCancelTouched)];
    [self.twilightVeil addGestureRecognizer:veilTap];

    self.purgePanel = [[UIView alloc] init];
    self.purgePanel.translatesAutoresizingMaskIntoConstraints = NO;
    self.purgePanel.backgroundColor = panelTone;
    self.purgePanel.layer.cornerRadius = 16.0;
    self.purgePanel.layer.borderWidth = 1.0;
    self.purgePanel.layer.borderColor = [dangerTone colorWithAlphaComponent:0.45].CGColor;
    self.purgePanel.clipsToBounds = YES;

    UILabel *dangerHeading = [[UILabel alloc] init];
    dangerHeading.translatesAutoresizingMaskIntoConstraints = NO;
    dangerHeading.text = NSLocalizedString(@"危険な操作", nil);
    dangerHeading.textColor = dangerTone;
    dangerHeading.font = [self purgeFaceW7:18.0];
    dangerHeading.textAlignment = NSTextAlignmentCenter;

    UILabel *dangerWhisper = [[UILabel alloc] init];
    dangerWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    dangerWhisper.text = NSLocalizedString(@"アカウントを削除すると元に戻せません。プロフィール、写真、メッセージはすべて削除され、復元できません。", nil);
    dangerWhisper.textColor = UIColor.whiteColor;
    dangerWhisper.font = [self purgeFaceW5:14.0];
    dangerWhisper.textAlignment = NSTextAlignmentCenter;
    dangerWhisper.numberOfLines = 0;

    UIButton *confirmPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    confirmPlate.translatesAutoresizingMaskIntoConstraints = NO;
    confirmPlate.backgroundColor = [UIColor colorWithRed:0x0D / 255.0 green:0x0C / 255.0 blue:0x13 / 255.0 alpha:1.0];
    confirmPlate.layer.cornerRadius = 25.0;
    confirmPlate.layer.borderWidth = 1.5;
    confirmPlate.layer.borderColor = dangerTone.CGColor;
    [confirmPlate setTitle:NSLocalizedString(@" アカウントを削除", nil) forState:UIControlStateNormal];
    [confirmPlate setTitleColor:dangerTone forState:UIControlStateNormal];
    confirmPlate.titleLabel.font = [self purgeFaceW7:16.0];
    UIImage *deleteGlyph = [[UIImage imageNamed:@"twilight-parlor-delete-glyph"] imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
    [confirmPlate setImage:deleteGlyph forState:UIControlStateNormal];
    confirmPlate.tintColor = dangerTone;
    confirmPlate.semanticContentAttribute = UISemanticContentAttributeForceLeftToRight;
    confirmPlate.imageEdgeInsets = UIEdgeInsetsMake(0, -2, 0, 2);
    [confirmPlate addTarget:self action:@selector(purgeConfirmTouched) forControlEvents:UIControlEventTouchUpInside];

    UIButton *cancelPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    cancelPlate.translatesAutoresizingMaskIntoConstraints = NO;
    cancelPlate.backgroundColor = [UIColor colorWithRed:0x0D / 255.0 green:0x0C / 255.0 blue:0x13 / 255.0 alpha:1.0];
    cancelPlate.layer.cornerRadius = 25.0;
    cancelPlate.layer.borderWidth = 1.5;
    cancelPlate.layer.borderColor = UIColor.whiteColor.CGColor;
    [cancelPlate setTitle:NSLocalizedString(@"キャンセル", nil) forState:UIControlStateNormal];
    [cancelPlate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    cancelPlate.titleLabel.font = [self purgeFaceW7:16.0];
    [cancelPlate addTarget:self action:@selector(purgeCancelTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:self.twilightVeil];
    [self.view addSubview:self.purgePanel];
    [self.purgePanel addSubview:dangerHeading];
    [self.purgePanel addSubview:dangerWhisper];
    [self.purgePanel addSubview:confirmPlate];
    [self.purgePanel addSubview:cancelPlate];

    CGFloat panelInset = 24.0;
    [NSLayoutConstraint activateConstraints:@[
        [self.twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.purgePanel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:28.0],
        [self.purgePanel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-28.0],
        [self.purgePanel.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],

        [dangerHeading.leadingAnchor constraintEqualToAnchor:self.purgePanel.leadingAnchor constant:panelInset],
        [dangerHeading.trailingAnchor constraintEqualToAnchor:self.purgePanel.trailingAnchor constant:-panelInset],
        [dangerHeading.topAnchor constraintEqualToAnchor:self.purgePanel.topAnchor constant:28.0],

        [dangerWhisper.leadingAnchor constraintEqualToAnchor:self.purgePanel.leadingAnchor constant:panelInset],
        [dangerWhisper.trailingAnchor constraintEqualToAnchor:self.purgePanel.trailingAnchor constant:-panelInset],
        [dangerWhisper.topAnchor constraintEqualToAnchor:dangerHeading.bottomAnchor constant:16.0],

        [confirmPlate.leadingAnchor constraintEqualToAnchor:self.purgePanel.leadingAnchor constant:panelInset],
        [confirmPlate.trailingAnchor constraintEqualToAnchor:self.purgePanel.trailingAnchor constant:-panelInset],
        [confirmPlate.topAnchor constraintEqualToAnchor:dangerWhisper.bottomAnchor constant:28.0],
        [confirmPlate.heightAnchor constraintEqualToConstant:50.0],

        [cancelPlate.leadingAnchor constraintEqualToAnchor:self.purgePanel.leadingAnchor constant:panelInset],
        [cancelPlate.trailingAnchor constraintEqualToAnchor:self.purgePanel.trailingAnchor constant:-panelInset],
        [cancelPlate.topAnchor constraintEqualToAnchor:confirmPlate.bottomAnchor constant:12.0],
        [cancelPlate.heightAnchor constraintEqualToConstant:50.0],
        [cancelPlate.bottomAnchor constraintEqualToAnchor:self.purgePanel.bottomAnchor constant:-28.0]
    ]];
}

- (void)dismissPurgeSheetAnimated:(void (^)(void))completion {
    [UIView animateWithDuration:0.2 delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
        self.twilightVeil.alpha = 0.0;
        self.purgePanel.alpha = 0.0;
        self.purgePanel.transform = CGAffineTransformMakeScale(0.94, 0.94);
    } completion:^(BOOL finished) {
        [self dismissViewControllerAnimated:NO completion:completion];
    }];
}

- (void)purgeConfirmTouched {
    [self dismissPurgeSheetAnimated:^{
        if ([self.purgeDelegate respondsToSelector:@selector(accountPurgeSheetDidConfirmDelete)]) {
            [self.purgeDelegate accountPurgeSheetDidConfirmDelete];
        }
    }];
}

- (void)purgeCancelTouched {
    [self dismissPurgeSheetAnimated:nil];
}

@end
