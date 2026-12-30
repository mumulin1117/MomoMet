#import "TwilightRelayCallViewController.h"
#import "TwilightRemotePortrait.h"

static const NSTimeInterval kTwilightRelayCallWaitInterval = 20.0;

@interface TwilightRelayCallViewController ()

@property (nonatomic, copy, nullable) NSString *parlorName;
@property (nonatomic, copy, nullable) NSString *portraitURL;
@property (nonatomic, strong) UIImageView *portraitMark;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UIView *pulseAnchor;
@property (nonatomic, strong) NSTimer *waitTimer;
@property (nonatomic, strong) NSTimer *statusTimer;
@property (nonatomic, strong) NSTimer *pulseTimer;
@property (nonatomic, assign) NSInteger statusPhase;
@property (nonatomic, assign) BOOL callSettled;

@end

@implementation TwilightRelayCallViewController

- (instancetype)initWithParlorName:(NSString *)parlorName portraitURL:(NSString *)portraitURL {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _parlorName = [parlorName copy];
        _portraitURL = [portraitURL copy];
        self.hidesBottomBarWhenPushed = YES;
    }
    return self;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)callFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)callFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.blackColor;
    [self stageWaitingCanvas];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self startWaitTimerIfNeeded];
    [self startCallingMotion];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self invalidateWaitTimer];
    [self stopCallingMotion];
}

- (void)stageWaitingCanvas {
    self.portraitMark = [[UIImageView alloc] init];
    self.portraitMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.portraitMark.contentMode = UIViewContentModeScaleAspectFill;
    self.portraitMark.clipsToBounds = YES;
    self.portraitMark.backgroundColor = [UIColor colorWithRed:0x1A / 255.0 green:0x18 / 255.0 blue:0x22 / 255.0 alpha:1.0];
    [TwilightRemotePortrait applyPortraitURL:self.portraitURL toImageView:self.portraitMark];

    UIView *dimVeil = [[UIView alloc] init];
    dimVeil.translatesAutoresizingMaskIntoConstraints = NO;
    dimVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.28];

    CAGradientLayer *topShade = [CAGradientLayer layer];
    topShade.colors = @[
        (id)[UIColor colorWithWhite:0.0 alpha:0.55].CGColor,
        (id)[UIColor colorWithWhite:0.0 alpha:0.0].CGColor
    ];
    topShade.startPoint = CGPointMake(0.5, 0.0);
    topShade.endPoint = CGPointMake(0.5, 1.0);
    UIView *topShadePlate = [[UIView alloc] init];
    topShadePlate.translatesAutoresizingMaskIntoConstraints = NO;
    topShadePlate.userInteractionEnabled = NO;
    [topShadePlate.layer addSublayer:topShade];

    CAGradientLayer *bottomShade = [CAGradientLayer layer];
    bottomShade.colors = @[
        (id)[UIColor colorWithWhite:0.0 alpha:0.0].CGColor,
        (id)[UIColor colorWithWhite:0.0 alpha:0.62].CGColor
    ];
    bottomShade.startPoint = CGPointMake(0.5, 0.0);
    bottomShade.endPoint = CGPointMake(0.5, 1.0);
    UIView *bottomShadePlate = [[UIView alloc] init];
    bottomShadePlate.translatesAutoresizingMaskIntoConstraints = NO;
    bottomShadePlate.userInteractionEnabled = NO;
    [bottomShadePlate.layer addSublayer:bottomShade];

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    preludeRecall.tintColor = UIColor.whiteColor;
    [preludeRecall addTarget:self action:@selector(hangupTouched) forControlEvents:UIControlEventTouchUpInside];

    UILabel *nameLabel = [[UILabel alloc] init];
    nameLabel.translatesAutoresizingMaskIntoConstraints = NO;
    nameLabel.textColor = UIColor.whiteColor;
    nameLabel.font = [self callFaceW7:18.0];
    nameLabel.text = self.parlorName.length > 0 ? self.parlorName : @"—";

    self.statusLabel = [[UILabel alloc] init];
    self.statusLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.statusLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.86];
    self.statusLabel.font = [self callFaceW5:13.0];
    self.statusLabel.text = NSLocalizedString(@"呼び出し中", nil);

    self.pulseAnchor = [[UIView alloc] init];
    self.pulseAnchor.translatesAutoresizingMaskIntoConstraints = NO;
    self.pulseAnchor.userInteractionEnabled = NO;
    self.pulseAnchor.backgroundColor = UIColor.clearColor;

    UIButton *hangupPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    hangupPlate.translatesAutoresizingMaskIntoConstraints = NO;
    hangupPlate.backgroundColor = UIColor.clearColor;
    UIImage *hangupImage = [UIImage imageNamed:@"twilight-relay-call-hangup"];
    [hangupPlate setImage:hangupImage forState:UIControlStateNormal];
    hangupPlate.adjustsImageWhenHighlighted = YES;
    [hangupPlate addTarget:self action:@selector(hangupTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:self.portraitMark];
    [self.view addSubview:dimVeil];
    [self.view addSubview:topShadePlate];
    [self.view addSubview:bottomShadePlate];
    [self.view addSubview:self.pulseAnchor];
    [self.view addSubview:preludeRecall];
    [self.view addSubview:nameLabel];
    [self.view addSubview:self.statusLabel];
    [self.view addSubview:hangupPlate];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [self.portraitMark.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.portraitMark.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.portraitMark.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.portraitMark.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [dimVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [dimVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [dimVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [dimVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [topShadePlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [topShadePlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [topShadePlate.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [topShadePlate.heightAnchor constraintEqualToConstant:160.0],

        [bottomShadePlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [bottomShadePlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [bottomShadePlate.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [bottomShadePlate.heightAnchor constraintEqualToConstant:220.0],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:16.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:safe.topAnchor constant:8.0],
        [preludeRecall.widthAnchor constraintEqualToConstant:36.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:36.0],

        [nameLabel.leadingAnchor constraintEqualToAnchor:preludeRecall.trailingAnchor constant:8.0],
        [nameLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.view.trailingAnchor constant:-20.0],
        [nameLabel.topAnchor constraintEqualToAnchor:preludeRecall.topAnchor constant:-2.0],

        [self.statusLabel.leadingAnchor constraintEqualToAnchor:nameLabel.leadingAnchor],
        [self.statusLabel.topAnchor constraintEqualToAnchor:nameLabel.bottomAnchor constant:2.0],

        [self.pulseAnchor.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.pulseAnchor.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor constant:-24.0],
        [self.pulseAnchor.widthAnchor constraintEqualToConstant:140.0],
        [self.pulseAnchor.heightAnchor constraintEqualToConstant:140.0],

        [hangupPlate.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [hangupPlate.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-28.0],
        [hangupPlate.widthAnchor constraintEqualToConstant:54.0],
        [hangupPlate.heightAnchor constraintEqualToConstant:54.0]
    ]];

    dispatch_async(dispatch_get_main_queue(), ^{
        topShade.frame = topShadePlate.bounds;
        bottomShade.frame = bottomShadePlate.bounds;
    });
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    for (UIView *plate in self.view.subviews) {
        for (CALayer *layer in plate.layer.sublayers) {
            if ([layer isKindOfClass:[CAGradientLayer class]]) {
                layer.frame = plate.bounds;
            }
        }
    }
}

- (void)startWaitTimerIfNeeded {
    if (self.callSettled || self.waitTimer) {
        return;
    }
    self.waitTimer = [NSTimer scheduledTimerWithTimeInterval:kTwilightRelayCallWaitInterval
                                                       target:self
                                                     selector:@selector(waitTimedOut)
                                                     userInfo:nil
                                                      repeats:NO];
}

- (void)invalidateWaitTimer {
    [self.waitTimer invalidate];
    self.waitTimer = nil;
}

- (void)startCallingMotion {
    if (self.callSettled) {
        return;
    }
    [self.portraitMark.layer removeAnimationForKey:@"twilight.call.drift"];
    CABasicAnimation *drift = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    drift.fromValue = @1.0;
    drift.toValue = @1.08;
    drift.duration = 6.0;
    drift.autoreverses = YES;
    drift.repeatCount = HUGE_VALF;
    drift.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    [self.portraitMark.layer addAnimation:drift forKey:@"twilight.call.drift"];

    if (!self.statusTimer) {
        self.statusTimer = [NSTimer scheduledTimerWithTimeInterval:0.45
                                                             target:self
                                                           selector:@selector(advanceCallingStatus)
                                                           userInfo:nil
                                                            repeats:YES];
    }
    if (!self.pulseTimer) {
        [self emitPulseRing];
        self.pulseTimer = [NSTimer scheduledTimerWithTimeInterval:0.85
                                                            target:self
                                                          selector:@selector(emitPulseRing)
                                                          userInfo:nil
                                                           repeats:YES];
    }
}

- (void)stopCallingMotion {
    [self.portraitMark.layer removeAnimationForKey:@"twilight.call.drift"];
    [self.statusTimer invalidate];
    self.statusTimer = nil;
    [self.pulseTimer invalidate];
    self.pulseTimer = nil;
}

- (void)advanceCallingStatus {
    if (self.callSettled) {
        return;
    }
    self.statusPhase = (self.statusPhase + 1) % 4;
    NSString *dots = [@"" stringByPaddingToLength:(NSUInteger)self.statusPhase withString:@"." startingAtIndex:0];
    self.statusLabel.text = [NSString stringWithFormat:NSLocalizedString(@"呼び出し中%@", nil), dots];
}

- (void)emitPulseRing {
    if (self.callSettled || self.pulseAnchor.bounds.size.width <= 0) {
        return;
    }
    CGFloat side = 88.0;
    UIView *ring = [[UIView alloc] initWithFrame:CGRectMake(0, 0, side, side)];
    ring.center = CGPointMake(CGRectGetMidX(self.pulseAnchor.bounds), CGRectGetMidY(self.pulseAnchor.bounds));
    ring.backgroundColor = UIColor.clearColor;
    ring.layer.cornerRadius = side * 0.5;
    ring.layer.borderWidth = 1.5;
    ring.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.85].CGColor;
    ring.alpha = 0.9;
    ring.transform = CGAffineTransformMakeScale(0.55, 0.55);
    [self.pulseAnchor addSubview:ring];
    [UIView animateWithDuration:2.1
                          delay:0
                        options:UIViewAnimationOptionCurveEaseOut
                     animations:^{
        ring.transform = CGAffineTransformMakeScale(2.6, 2.6);
        ring.alpha = 0.0;
    } completion:^(BOOL finished) {
        [ring removeFromSuperview];
    }];
}

- (void)hangupTouched {
    if (self.callSettled) {
        return;
    }
    self.callSettled = YES;
    [self invalidateWaitTimer];
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)waitTimedOut {
    if (self.callSettled) {
        return;
    }
    self.callSettled = YES;
    [self invalidateWaitTimer];
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil
                                                                   message:NSLocalizedString(@"相手が応答しませんでした", nil)
                                                            preferredStyle:UIAlertControllerStyleAlert];
    __weak typeof(self) weakSelf = self;
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [weakSelf.navigationController popViewControllerAnimated:YES];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

@end
