#import "KinshipInviteCodeSheetViewController.h"
#import "TwilightKinshipInviteSupport.h"

@interface KinshipInviteCodeSheetViewController ()

@property (nonatomic, copy) NSURL *inviteURL;
@property (nonatomic, copy) NSString *displayCode;
@property (nonatomic, strong) UIView *twilightVeil;
@property (nonatomic, strong) UIView *codePanel;

@end

@implementation KinshipInviteCodeSheetViewController

+ (void)presentOverViewController:(UIViewController *)host
                        inviteURL:(NSURL *)inviteURL
                      displayCode:(NSString *)displayCode {
    if (!host || !inviteURL) {
        return;
    }
    KinshipInviteCodeSheetViewController *sheet = [[KinshipInviteCodeSheetViewController alloc] init];
    sheet.inviteURL = inviteURL;
    sheet.displayCode = displayCode ?: @"";
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    sheet.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [host presentViewController:sheet animated:NO completion:nil];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    [self stageInviteCodeSheet];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self animateInviteCodePresentation];
}

#pragma mark - Composition

- (UIFont *)inviteCodeFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (void)stageInviteCodeSheet {
    UIColor *pinkTone = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    UIColor *panelTone = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    UIColor *hintTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];

    self.twilightVeil = [[UIView alloc] init];
    self.twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
    self.twilightVeil.alpha = 0.0;
    UITapGestureRecognizer *veilTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(inviteCodeVeilTouched)];
    [self.twilightVeil addGestureRecognizer:veilTap];

    self.codePanel = [[UIView alloc] init];
    self.codePanel.translatesAutoresizingMaskIntoConstraints = NO;
    self.codePanel.backgroundColor = panelTone;
    self.codePanel.layer.cornerRadius = 20.0;
    self.codePanel.layer.borderWidth = 1.5;
    self.codePanel.layer.borderColor = pinkTone.CGColor;
    self.codePanel.clipsToBounds = YES;
    self.codePanel.transform = CGAffineTransformMakeScale(0.92, 0.92);
    self.codePanel.alpha = 0.0;

    UILabel *heading = [[UILabel alloc] init];
    heading.translatesAutoresizingMaskIntoConstraints = NO;
    heading.text = NSLocalizedString(@"紹介コード", nil);
    heading.textColor = UIColor.whiteColor;
    heading.font = [self inviteCodeFaceW7:18.0];
    heading.textAlignment = NSTextAlignmentCenter;

    UIView *qrFrame = [[UIView alloc] init];
    qrFrame.translatesAutoresizingMaskIntoConstraints = NO;
    qrFrame.backgroundColor = UIColor.whiteColor;
    qrFrame.layer.cornerRadius = 12.0;
    qrFrame.clipsToBounds = YES;

    UIImageView *qrLens = [[UIImageView alloc] init];
    qrLens.translatesAutoresizingMaskIntoConstraints = NO;
    qrLens.contentMode = UIViewContentModeScaleAspectFit;
    qrLens.image = [TwilightKinshipInviteSupport qrImageForPayload:self.inviteURL.absoluteString sideLength:512.0];

    UILabel *codeLabel = [[UILabel alloc] init];
    codeLabel.translatesAutoresizingMaskIntoConstraints = NO;
    codeLabel.text = self.displayCode;
    codeLabel.textColor = UIColor.whiteColor;
    codeLabel.font = [UIFont monospacedSystemFontOfSize:22 weight:UIFontWeightBold];
    codeLabel.textAlignment = NSTextAlignmentCenter;
    codeLabel.adjustsFontSizeToFitWidth = YES;
    codeLabel.minimumScaleFactor = 0.7;

    UILabel *hint = [[UILabel alloc] init];
    hint.translatesAutoresizingMaskIntoConstraints = NO;
    hint.text = NSLocalizedString(@"相手にスキャンしてもらうか、\nコードを伝えてください。", nil);
    hint.textColor = hintTone;
    hint.font = [UIFont systemFontOfSize:13 weight:UIFontWeightRegular];
    hint.textAlignment = NSTextAlignmentCenter;
    hint.numberOfLines = 0;

    UIButton *copyPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    copyPlate.translatesAutoresizingMaskIntoConstraints = NO;
    copyPlate.backgroundColor = pinkTone;
    copyPlate.layer.cornerRadius = 10.0;
    [copyPlate setTitle:NSLocalizedString(@"リンクをコピー", nil) forState:UIControlStateNormal];
    [copyPlate setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
    copyPlate.titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightBold];
    [copyPlate addTarget:self action:@selector(inviteCodeCopyTouched) forControlEvents:UIControlEventTouchUpInside];

    UIButton *closePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    closePlate.translatesAutoresizingMaskIntoConstraints = NO;
    closePlate.backgroundColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    closePlate.layer.cornerRadius = 10.0;
    [closePlate setTitle:NSLocalizedString(@"閉じる", nil) forState:UIControlStateNormal];
    [closePlate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    closePlate.titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
    [closePlate addTarget:self action:@selector(inviteCodeCloseTouched) forControlEvents:UIControlEventTouchUpInside];

    [qrFrame addSubview:qrLens];
    [self.codePanel addSubview:heading];
    [self.codePanel addSubview:qrFrame];
    [self.codePanel addSubview:codeLabel];
    [self.codePanel addSubview:hint];
    [self.codePanel addSubview:copyPlate];
    [self.codePanel addSubview:closePlate];
    [self.view addSubview:self.twilightVeil];
    [self.view addSubview:self.codePanel];

    CGFloat panelInset = 20.0;
    [NSLayoutConstraint activateConstraints:@[
        [self.twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.codePanel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:28.0],
        [self.codePanel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-28.0],
        [self.codePanel.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],

        [heading.topAnchor constraintEqualToAnchor:self.codePanel.topAnchor constant:panelInset],
        [heading.leadingAnchor constraintEqualToAnchor:self.codePanel.leadingAnchor constant:panelInset],
        [heading.trailingAnchor constraintEqualToAnchor:self.codePanel.trailingAnchor constant:-panelInset],

        [qrFrame.topAnchor constraintEqualToAnchor:heading.bottomAnchor constant:18.0],
        [qrFrame.centerXAnchor constraintEqualToAnchor:self.codePanel.centerXAnchor],
        [qrFrame.widthAnchor constraintEqualToConstant:200.0],
        [qrFrame.heightAnchor constraintEqualToConstant:200.0],

        [qrLens.leadingAnchor constraintEqualToAnchor:qrFrame.leadingAnchor constant:10.0],
        [qrLens.trailingAnchor constraintEqualToAnchor:qrFrame.trailingAnchor constant:-10.0],
        [qrLens.topAnchor constraintEqualToAnchor:qrFrame.topAnchor constant:10.0],
        [qrLens.bottomAnchor constraintEqualToAnchor:qrFrame.bottomAnchor constant:-10.0],

        [codeLabel.topAnchor constraintEqualToAnchor:qrFrame.bottomAnchor constant:16.0],
        [codeLabel.leadingAnchor constraintEqualToAnchor:self.codePanel.leadingAnchor constant:panelInset],
        [codeLabel.trailingAnchor constraintEqualToAnchor:self.codePanel.trailingAnchor constant:-panelInset],

        [hint.topAnchor constraintEqualToAnchor:codeLabel.bottomAnchor constant:10.0],
        [hint.leadingAnchor constraintEqualToAnchor:self.codePanel.leadingAnchor constant:panelInset],
        [hint.trailingAnchor constraintEqualToAnchor:self.codePanel.trailingAnchor constant:-panelInset],

        [copyPlate.topAnchor constraintEqualToAnchor:hint.bottomAnchor constant:20.0],
        [copyPlate.leadingAnchor constraintEqualToAnchor:self.codePanel.leadingAnchor constant:panelInset],
        [copyPlate.trailingAnchor constraintEqualToAnchor:self.codePanel.trailingAnchor constant:-panelInset],
        [copyPlate.heightAnchor constraintEqualToConstant:46.0],

        [closePlate.topAnchor constraintEqualToAnchor:copyPlate.bottomAnchor constant:10.0],
        [closePlate.leadingAnchor constraintEqualToAnchor:copyPlate.leadingAnchor],
        [closePlate.trailingAnchor constraintEqualToAnchor:copyPlate.trailingAnchor],
        [closePlate.heightAnchor constraintEqualToConstant:44.0],
        [closePlate.bottomAnchor constraintEqualToAnchor:self.codePanel.bottomAnchor constant:-panelInset]
    ]];
}

#pragma mark - Animation

- (void)animateInviteCodePresentation {
    [UIView animateWithDuration:0.28 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        self.twilightVeil.alpha = 1.0;
        self.codePanel.alpha = 1.0;
        self.codePanel.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)animateInviteCodeDismissalWithCompletion:(void (^)(void))completion {
    [UIView animateWithDuration:0.22 delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
        self.twilightVeil.alpha = 0.0;
        self.codePanel.alpha = 0.0;
        self.codePanel.transform = CGAffineTransformMakeScale(0.92, 0.92);
    } completion:^(BOOL finished) {
        if (completion) {
            completion();
        }
    }];
}

#pragma mark - Interaction

- (void)inviteCodeVeilTouched {
    [self dismissInviteCodeSheet];
}

- (void)inviteCodeCloseTouched {
    [self dismissInviteCodeSheet];
}

- (void)dismissInviteCodeSheet {
    [self animateInviteCodeDismissalWithCompletion:^{
        [self dismissViewControllerAnimated:NO completion:nil];
    }];
}

- (void)inviteCodeCopyTouched {
    NSString *link = self.inviteURL.absoluteString;
    if (link.length == 0) {
        return;
    }
    [UIPasteboard generalPasteboard].string = link;
    UIAlertController *toast = [UIAlertController alertControllerWithTitle:nil message:NSLocalizedString(@"リンクをコピーしました。", nil) preferredStyle:UIAlertControllerStyleAlert];
    [self presentViewController:toast animated:YES completion:^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.9 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [toast dismissViewControllerAnimated:YES completion:nil];
        });
    }];
}

@end
