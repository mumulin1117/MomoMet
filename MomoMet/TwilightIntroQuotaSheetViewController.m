#import "TwilightIntroQuotaSheetViewController.h"
#import "TwilightParlorPremiumViewController.h"

@interface TwilightIntroQuotaSheetViewController ()

@property (nonatomic, strong) UIView *twilightVeil;
@property (nonatomic, strong) UIView *cardPlate;

@end

@implementation TwilightIntroQuotaSheetViewController

+ (void)presentOverViewController:(UIViewController *)host {
    if (!host) {
        return;
    }
    TwilightIntroQuotaSheetViewController *sheet = [[TwilightIntroQuotaSheetViewController alloc] init];
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    sheet.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [host presentViewController:sheet animated:YES completion:nil];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;

    self.twilightVeil = [[UIView alloc] init];
    self.twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.62];
    UITapGestureRecognizer *veilTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(closePlateTouched)];
    [self.twilightVeil addGestureRecognizer:veilTap];

    self.cardPlate = [[UIView alloc] init];
    self.cardPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.cardPlate.backgroundColor = UIColor.clearColor;

    UIImageView *cardMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-intro-quota-card"]];
    cardMark.translatesAutoresizingMaskIntoConstraints = NO;
    cardMark.contentMode = UIViewContentModeScaleAspectFit;
    cardMark.userInteractionEnabled = YES;

    UIButton *upgradePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    upgradePlate.translatesAutoresizingMaskIntoConstraints = NO;
    upgradePlate.accessibilityLabel = NSLocalizedString(@"今すぐVIPになる", nil);
    [upgradePlate addTarget:self action:@selector(upgradePlateTouched) forControlEvents:UIControlEventTouchUpInside];

    UIButton *closePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    closePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [closePlate setImage:[UIImage imageNamed:@"twilight-intro-quota-close"] forState:UIControlStateNormal];
    closePlate.accessibilityLabel = NSLocalizedString(@"閉じる", nil);
    [closePlate addTarget:self action:@selector(closePlateTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:self.twilightVeil];
    [self.view addSubview:self.cardPlate];
    [self.cardPlate addSubview:cardMark];
    [cardMark addSubview:upgradePlate];
    [self.cardPlate addSubview:closePlate];

    [NSLayoutConstraint activateConstraints:@[
        [self.twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.cardPlate.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.cardPlate.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor constant:-24.0],

        [cardMark.leadingAnchor constraintEqualToAnchor:self.cardPlate.leadingAnchor],
        [cardMark.trailingAnchor constraintEqualToAnchor:self.cardPlate.trailingAnchor],
        [cardMark.topAnchor constraintEqualToAnchor:self.cardPlate.topAnchor],
        [cardMark.widthAnchor constraintEqualToConstant:273.0],
        [cardMark.heightAnchor constraintEqualToConstant:357.0],

        [upgradePlate.leadingAnchor constraintEqualToAnchor:cardMark.leadingAnchor constant:37.0],
        [upgradePlate.trailingAnchor constraintEqualToAnchor:cardMark.trailingAnchor constant:-38.0],
        [upgradePlate.bottomAnchor constraintEqualToAnchor:cardMark.bottomAnchor constant:-29.0],
        [upgradePlate.heightAnchor constraintEqualToConstant:42.0],

        [closePlate.topAnchor constraintEqualToAnchor:cardMark.bottomAnchor constant:22.0],
        [closePlate.centerXAnchor constraintEqualToAnchor:self.cardPlate.centerXAnchor],
        [closePlate.bottomAnchor constraintEqualToAnchor:self.cardPlate.bottomAnchor],
        [closePlate.widthAnchor constraintEqualToConstant:30.0],
        [closePlate.heightAnchor constraintEqualToConstant:30.0]
    ]];
}

- (void)closePlateTouched {
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)upgradePlateTouched {
    UIViewController *host = self.presentingViewController;
    [self dismissViewControllerAnimated:NO completion:^{
        TwilightParlorPremiumViewController *premium = [[TwilightParlorPremiumViewController alloc] init];
        if (host.navigationController) {
            [host.navigationController pushViewController:premium animated:YES];
            return;
        }
        premium.modalPresentationStyle = UIModalPresentationFullScreen;
        [host presentViewController:premium animated:YES completion:nil];
    }];
}

@end
