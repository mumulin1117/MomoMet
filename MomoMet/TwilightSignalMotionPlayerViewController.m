#import "TwilightSignalMotionPlayerViewController.h"
#import <AVFoundation/AVFoundation.h>

@interface TwilightSignalMotionPlayerViewController ()

@property (nonatomic, copy) NSString *motionURL;
@property (nonatomic, strong) AVPlayer *player;
@property (nonatomic, strong) AVPlayerLayer *playerLayer;
@property (nonatomic, strong) UIImageView *pausedMark;
@property (nonatomic, assign) BOOL playbackReleased;

@end

@implementation TwilightSignalMotionPlayerViewController

- (instancetype)initWithMotionURL:(NSString *)motionURL {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _motionURL = [motionURL copy];
        self.hidesBottomBarWhenPushed = YES;
    }
    return self;
}

+ (void)presentFromViewController:(UIViewController *)host motionURL:(NSString *)motionURL {
    NSString *trimmed = [motionURL stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (!host || trimmed.length == 0 || ![NSURL URLWithString:trimmed]) {
        return;
    }
    TwilightSignalMotionPlayerViewController *player = [[TwilightSignalMotionPlayerViewController alloc] initWithMotionURL:trimmed];
    if (host.navigationController) {
        [host.navigationController pushViewController:player animated:YES];
        return;
    }
    player.modalPresentationStyle = UIModalPresentationFullScreen;
    [host presentViewController:player animated:YES completion:nil];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.blackColor;

    NSURL *url = [NSURL URLWithString:self.motionURL];
    self.player = [AVPlayer playerWithURL:url];
    self.playerLayer = [AVPlayerLayer playerLayerWithPlayer:self.player];
    self.playerLayer.videoGravity = AVLayerVideoGravityResizeAspect;
    [self.view.layer addSublayer:self.playerLayer];

    UIButton *closePlate = [UIButton buttonWithType:UIButtonTypeSystem];
    closePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [closePlate setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    closePlate.tintColor = UIColor.whiteColor;
    [closePlate addTarget:self action:@selector(closePlateTouched) forControlEvents:UIControlEventTouchUpInside];

    self.pausedMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-discover-play-glyph"]];
    self.pausedMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.pausedMark.contentMode = UIViewContentModeScaleAspectFit;
    self.pausedMark.hidden = YES;
    self.pausedMark.userInteractionEnabled = NO;

    UIButton *togglePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    togglePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [togglePlate addTarget:self action:@selector(togglePlaybackTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:togglePlate];
    [self.view addSubview:self.pausedMark];
    [self.view addSubview:closePlate];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [togglePlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [togglePlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [togglePlate.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [togglePlate.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.pausedMark.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [self.pausedMark.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [self.pausedMark.widthAnchor constraintEqualToConstant:56.0],
        [self.pausedMark.heightAnchor constraintEqualToConstant:56.0],

        [closePlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:16.0],
        [closePlate.topAnchor constraintEqualToAnchor:safe.topAnchor constant:8.0],
        [closePlate.widthAnchor constraintEqualToConstant:36.0],
        [closePlate.heightAnchor constraintEqualToConstant:36.0]
    ]];

    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(motionDidPlayToEnd:)
                                                 name:AVPlayerItemDidPlayToEndTimeNotification
                                               object:self.player.currentItem];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.playerLayer.frame = self.view.bounds;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    NSError *sessionError = nil;
    [[AVAudioSession sharedInstance] setCategory:AVAudioSessionCategoryPlayback error:&sessionError];
    [[AVAudioSession sharedInstance] setActive:YES error:&sessionError];
    if (!self.playbackReleased && self.player.rate == 0.0 && self.pausedMark.hidden) {
        [self.player play];
    }
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.player pause];
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    if (self.isMovingFromParentViewController || self.isBeingDismissed) {
        [self releasePlayback];
    }
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)togglePlaybackTouched {
    if (self.playbackReleased) {
        return;
    }
    if (self.player.rate > 0.0) {
        [self.player pause];
        self.pausedMark.hidden = NO;
        return;
    }
    AVPlayerItem *item = self.player.currentItem;
    if (item && CMTIME_IS_VALID(item.duration) && CMTimeCompare(self.player.currentTime, item.duration) >= 0) {
        [self.player seekToTime:kCMTimeZero];
    }
    [self.player play];
    self.pausedMark.hidden = YES;
}

- (void)motionDidPlayToEnd:(NSNotification *)notification {
    self.pausedMark.hidden = NO;
}

- (void)closePlateTouched {
    if (self.navigationController.viewControllers.count > 1) {
        [self.navigationController popViewControllerAnimated:YES];
        return;
    }
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)releasePlayback {
    self.playbackReleased = YES;
    [self.player pause];
    self.playerLayer.player = nil;
    self.player = nil;
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [[AVAudioSession sharedInstance] setActive:NO withOptions:AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation error:nil];
}

@end
