#import "TwilightPreludeViewController.h"
#import "TwilightFlowScrollStage.h"
#import <QuartzCore/QuartzCore.h>
#import "ForgeEnrollmentViewController.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "TwilightForgeEnrollmentOrbit.h"
#import "ReturningMemberViewController.h"

@interface TwilightPreludeViewController ()
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, strong) UIImageView *twilightBackdrop;
@property (nonatomic, strong) UIImageView *kinshipOrbit;
@property (nonatomic, strong) UILabel *momoMetMark;
@property (nonatomic, strong) UILabel *quietPromise;
@property (nonatomic, strong) UIButton *openCircle;
@property (nonatomic, strong) UIButton *returningMember;

@end

@implementation TwilightPreludeViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    [self stageCirclePrelude];
}

#pragma mark - Composition

- (void)stageCirclePrelude {
    self.flowStage = [[TwilightFlowScrollStage alloc] init];
    [self.flowStage installInHostView:self.view];

    self.twilightBackdrop = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    self.twilightBackdrop.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightBackdrop.contentMode = UIViewContentModeScaleAspectFill;
    self.twilightBackdrop.clipsToBounds = YES;

    self.kinshipOrbit = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"kinship-orbit"]];
    self.kinshipOrbit.translatesAutoresizingMaskIntoConstraints = NO;
    self.kinshipOrbit.contentMode = UIViewContentModeScaleAspectFit;
    self.kinshipOrbit.accessibilityLabel = NSLocalizedString(@"信頼できるつながりを通じた出会い", nil);

    self.momoMetMark = [self inscriptionForMoment:@"MomoMet"
                                     color:UIColor.whiteColor
                                      font:[UIFont systemFontOfSize:30 weight:UIFontWeightHeavy]];
    self.quietPromise = [self inscriptionForMoment:NSLocalizedString(@"友だちを通じて出会う", nil)
                                      color:[UIColor colorWithRed:0.57 green:0.56 blue:0.66 alpha:1.0]
                                       font:[UIFont systemFontOfSize:17 weight:UIFontWeightRegular]];

    self.openCircle = [self orbitInvitationWithTitle:NSLocalizedString(@"はじめる", nil)
                                            titleTint:[UIColor colorWithWhite:0.04 alpha:1.0]
                                             fillTint:UIColor.whiteColor];
    self.returningMember = [self orbitInvitationWithTitle:NSLocalizedString(@"ログイン", nil)
                                                 titleTint:[UIColor colorWithRed:0.57 green:0.56 blue:0.66 alpha:1.0]
                                                  fillTint:UIColor.clearColor];

    [self.openCircle addTarget:self
                        action:@selector(openCircleTouched:)
              forControlEvents:UIControlEventTouchUpInside];
    [self.returningMember addTarget:self
                             action:@selector(returningMemberTouched:)
                   forControlEvents:UIControlEventTouchUpInside];

    [self.flowStage.canvas addSubview:self.twilightBackdrop];
    [self.flowStage.canvas addSubview:self.momoMetMark];
    [self.flowStage.canvas addSubview:self.quietPromise];
    [self.flowStage.canvas addSubview:self.kinshipOrbit];
    [self.flowStage.canvas addSubview:self.openCircle];
    [self.flowStage.canvas addSubview:self.returningMember];

    [self anchorCirclePrelude];
}

- (void)anchorCirclePrelude {
    UILayoutGuide *twilightSafe = self.flowStage.safeGuide;

    [NSLayoutConstraint activateConstraints:@[
        [self.twilightBackdrop.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor],
        [self.twilightBackdrop.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor],
        [self.twilightBackdrop.topAnchor constraintEqualToAnchor:self.flowStage.canvas.topAnchor],
        [self.twilightBackdrop.bottomAnchor constraintEqualToAnchor:self.flowStage.canvas.bottomAnchor],

        [self.momoMetMark.topAnchor constraintEqualToAnchor:twilightSafe.topAnchor constant:82.0],
        [self.momoMetMark.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:28.0],
        [self.momoMetMark.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-28.0],
        [self.momoMetMark.heightAnchor constraintEqualToConstant:36.0],

        [self.quietPromise.topAnchor constraintEqualToAnchor:self.momoMetMark.bottomAnchor constant:2.0],
        [self.quietPromise.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:24.0],
        [self.quietPromise.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-24.0],
        [self.quietPromise.heightAnchor constraintEqualToConstant:24.0],

        [self.kinshipOrbit.topAnchor constraintEqualToAnchor:self.quietPromise.bottomAnchor constant:36.0],
        [self.kinshipOrbit.centerXAnchor constraintEqualToAnchor:self.flowStage.canvas.centerXAnchor],
        [self.kinshipOrbit.widthAnchor constraintEqualToAnchor:self.flowStage.canvas.widthAnchor constant:-48.0],
        [self.kinshipOrbit.heightAnchor constraintEqualToAnchor:self.kinshipOrbit.widthAnchor],

        [self.openCircle.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:23.0],
        [self.openCircle.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-23.0],
        [self.openCircle.topAnchor constraintGreaterThanOrEqualToAnchor:self.kinshipOrbit.bottomAnchor constant:20.0],
        [self.openCircle.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-103.0],
        [self.openCircle.heightAnchor constraintEqualToConstant:52.0],

        [self.returningMember.centerXAnchor constraintEqualToAnchor:self.flowStage.canvas.centerXAnchor],
        [self.returningMember.topAnchor constraintEqualToAnchor:self.openCircle.bottomAnchor constant:12.0],
        [self.returningMember.widthAnchor constraintGreaterThanOrEqualToConstant:130.0],
        [self.returningMember.heightAnchor constraintEqualToConstant:50.0]
    ]];
}

#pragma mark - View Builders

- (UILabel *)inscriptionForMoment:(NSString *)text color:(UIColor *)color font:(UIFont *)font {
    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.text = text;
    label.textColor = color;
    label.font = font;
    label.textAlignment = NSTextAlignmentCenter;
    return label;
}

- (UIButton *)orbitInvitationWithTitle:(NSString *)title
                             titleTint:(UIColor *)titleTint
                              fillTint:(UIColor *)fillTint {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeSystem];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = fillTint;
    [plate setTitle:title forState:UIControlStateNormal];
    [plate setTitleColor:titleTint forState:UIControlStateNormal];
    plate.titleLabel.font = [UIFont systemFontOfSize:18.0 weight:UIFontWeightBold];
    plate.layer.cornerRadius = 8.0;
    return plate;
}

#pragma mark - Interaction

- (void)openCircleTouched:(UIButton *)sender {
    sender.transform = CGAffineTransformMakeScale(0.98, 0.98);
    [UIView animateWithDuration:0.18 animations:^{
        sender.transform = CGAffineTransformIdentity;
    } completion:^(BOOL finished) {
        ForgeEnrollmentViewController *enrollmentGate = [[ForgeEnrollmentViewController alloc] init];
        UINavigationController *enrollmentOrbit = [[UINavigationController alloc] initWithRootViewController:enrollmentGate];
        enrollmentOrbit.forgeEnrollmentDraft = [[TwilightForgeEnrollmentDraft alloc] init];
        enrollmentOrbit.navigationBarHidden = YES;
        enrollmentOrbit.modalPresentationStyle = UIModalPresentationFullScreen;
        [self presentViewController:enrollmentOrbit animated:YES completion:nil];
    }];
}

- (void)returningMemberTouched:(UIButton *)sender {
    sender.transform = CGAffineTransformMakeScale(0.98, 0.98);
    [UIView animateWithDuration:0.18 animations:^{
        sender.transform = CGAffineTransformIdentity;
    } completion:^(BOOL finished) {
        ReturningMemberViewController *returningGate = [[ReturningMemberViewController alloc] init];
        UINavigationController *returningOrbit = [[UINavigationController alloc] initWithRootViewController:returningGate];
        returningOrbit.navigationBarHidden = YES;
        returningOrbit.modalPresentationStyle = UIModalPresentationFullScreen;
        [self presentViewController:returningOrbit animated:YES completion:nil];
    }];
}

@end
