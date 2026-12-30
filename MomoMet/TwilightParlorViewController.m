#import "TwilightParlorViewController.h"
#import "TwilightParlorLedgerViewController.h"
#import "TwilightParlorSettingsViewController.h"
#import "TwilightParlorPremiumViewController.h"
#import "TwilightParlorBlocklistViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorFoyerRecord.h"
#import "TwilightRemotePortrait.h"
#import "TwilightCircleMediaSheetViewController.h"
#import <PhotosUI/PhotosUI.h>
#import "MoeLoadGifVeil.h"

@interface TwilightParlorViewController () <PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>

@property (nonatomic, strong) UIScrollView *parlorScroll;
@property (nonatomic, strong) UIView *parlorCanvas;
@property (nonatomic, strong) UIImageView *heroPortraitMark;
@property (nonatomic, strong) UIImageView *heroLensMark;
@property (nonatomic, strong) UIImageView *thumbPortraitMark;
@property (nonatomic, strong) UIView *photoGaugeTrack;
@property (nonatomic, strong) UILabel *photoWhisperLabel;
@property (nonatomic, strong) UIView *photoGaugeFill;
@property (nonatomic, strong) NSLayoutConstraint *photoGaugeFillWidth;
@property (nonatomic, strong) UILabel *blockTallyLabel;
@property (nonatomic, strong) UILabel *allyTallyLabel;
@property (nonatomic, strong) UILabel *reachTallyLabel;
@property (nonatomic, strong) UIButton *premiumPlate;
@property (nonatomic, strong) UILabel *premiumBannerLabel;
@property (nonatomic, strong) TwilightParlorFoyerRecord *activeFoyerRecord;
@property (nonatomic, assign) BOOL portraitSubmitLatch;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;

@end

@implementation TwilightParlorViewController

- (UIFont *)parlorFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)parlorFaceExtraBold:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W8" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightHeavy];
}

- (UIFont *)parlorFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    [self stageTwilightParlorCanvas];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self reloadParlorFoyerFromReach];
}

#pragma mark - Composition

- (void)stageTwilightParlorCanvas {
    UIColor *mutedTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
    UIColor *pinkTone = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    UIColor *statPlateTone = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    UIColor *premiumPlateTone = [UIColor colorWithRed:0x1C / 255.0 green:0x16 / 255.0 blue:0x24 / 255.0 alpha:1.0];
    CGFloat plateInset = 15.0;

    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    self.parlorScroll = [[UIScrollView alloc] init];
    self.parlorScroll.translatesAutoresizingMaskIntoConstraints = NO;
    self.parlorScroll.showsVerticalScrollIndicator = NO;
    self.parlorScroll.alwaysBounceVertical = YES;
    self.parlorScroll.backgroundColor = UIColor.clearColor;

    self.parlorCanvas = [[UIView alloc] init];
    self.parlorCanvas.translatesAutoresizingMaskIntoConstraints = NO;
    self.parlorCanvas.backgroundColor = UIColor.clearColor;

    UIImageView *titleSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-parlor-title-seal"]];
    titleSeal.translatesAutoresizingMaskIntoConstraints = NO;
    titleSeal.contentMode = UIViewContentModeScaleAspectFit;

    UIButton *editPlate = [self parlorRoundPlateWithMark:@"twilight-parlor-edit-plate"];
    [editPlate addTarget:self action:@selector(parlorEditPlateTouched:) forControlEvents:UIControlEventTouchUpInside];
    UIButton *settingsPlate = [self parlorRoundPlateWithMark:@"twilight-parlor-settings-plate"];
    [settingsPlate addTarget:self action:@selector(parlorSettingsPlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIView *heroPhotoPlate = [[UIView alloc] init];
    heroPhotoPlate.translatesAutoresizingMaskIntoConstraints = NO;
    heroPhotoPlate.backgroundColor = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    heroPhotoPlate.layer.cornerRadius = 16.0;
    heroPhotoPlate.layer.borderWidth = 1.0;
    heroPhotoPlate.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.08].CGColor;
    heroPhotoPlate.clipsToBounds = YES;

    self.heroPortraitMark = [[UIImageView alloc] init];
    self.heroPortraitMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.heroPortraitMark.contentMode = UIViewContentModeScaleAspectFill;
    self.heroPortraitMark.clipsToBounds = YES;

    self.heroLensMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-parlor-hero-lens"]];
    self.heroLensMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.heroLensMark.contentMode = UIViewContentModeScaleAspectFit;
    [heroPhotoPlate addSubview:self.heroPortraitMark];
    [heroPhotoPlate addSubview:self.heroLensMark];
    [heroPhotoPlate addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(parlorPhotoAddTouched)]];
    heroPhotoPlate.userInteractionEnabled = YES;

    UIImageView *thumbWell = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-parlor-thumb-well"]];
    thumbWell.translatesAutoresizingMaskIntoConstraints = NO;
    thumbWell.contentMode = UIViewContentModeScaleAspectFit;
    thumbWell.clipsToBounds = YES;

    self.thumbPortraitMark = [[UIImageView alloc] init];
    self.thumbPortraitMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.thumbPortraitMark.contentMode = UIViewContentModeScaleAspectFill;
    self.thumbPortraitMark.clipsToBounds = YES;
    self.thumbPortraitMark.layer.cornerRadius = 12.0;
    self.thumbPortraitMark.hidden = YES;
    [thumbWell addSubview:self.thumbPortraitMark];
    [thumbWell addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(parlorPhotoAddTouched)]];
    thumbWell.userInteractionEnabled = YES;

    self.photoGaugeTrack = [[UIView alloc] init];
    self.photoGaugeTrack.translatesAutoresizingMaskIntoConstraints = NO;
    self.photoGaugeTrack.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];
    self.photoGaugeTrack.layer.cornerRadius = 2.0;
    self.photoGaugeTrack.clipsToBounds = YES;

    self.photoGaugeFill = [[UIView alloc] init];
    self.photoGaugeFill.translatesAutoresizingMaskIntoConstraints = NO;
    self.photoGaugeFill.backgroundColor = [UIColor colorWithRed:0xEF / 255.0 green:0x44 / 255.0 blue:0x44 / 255.0 alpha:1.0];
    self.photoGaugeFill.layer.cornerRadius = 2.0;

    self.photoWhisperLabel = [[UILabel alloc] init];
    self.photoWhisperLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.photoWhisperLabel.textColor = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    self.photoWhisperLabel.font = [self parlorFaceW5:12.0];
    self.photoWhisperLabel.numberOfLines = 0;

    UILabel *blockTallyLabel = nil;
    UILabel *allyTallyLabel = nil;
    UILabel *reachTallyLabel = nil;
    UIView *blockStat = [self parlorStatPlateWithGlyph:@"twilight-parlor-stat-blocklist"
                                                 tally:@"0"
                                               caption:NSLocalizedString(@"ブロック", nil)
                                                 tone:statPlateTone
                                           tallyLabel:&blockTallyLabel];
    blockStat.userInteractionEnabled = YES;
    [blockStat addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(parlorBlockStatTouched)]];
    UIView *allyStat = [self parlorStatPlateWithGlyph:@"twilight-parlor-stat-ally"
                                                tally:@"0"
                                              caption:NSLocalizedString(@"友だち", nil)
                                                tone:statPlateTone
                                          tallyLabel:&allyTallyLabel];
    UIView *reachStat = [self parlorStatPlateWithGlyph:@"twilight-parlor-stat-reach"
                                                 tally:@"0"
                                               caption:NSLocalizedString(@"リーチ", nil)
                                                 tone:statPlateTone
                                           tallyLabel:&reachTallyLabel];
    self.blockTallyLabel = blockTallyLabel;
    self.allyTallyLabel = allyTallyLabel;
    self.reachTallyLabel = reachTallyLabel;

    UIStackView *statRow = [[UIStackView alloc] initWithArrangedSubviews:@[blockStat, allyStat, reachStat]];
    statRow.translatesAutoresizingMaskIntoConstraints = NO;
    statRow.axis = UILayoutConstraintAxisHorizontal;
    statRow.spacing = 10.0;
    statRow.distribution = UIStackViewDistributionFillEqually;
    statRow.alignment = UIStackViewAlignmentFill;

    self.premiumPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.premiumPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.premiumPlate.backgroundColor = premiumPlateTone;
    self.premiumPlate.layer.cornerRadius = 16.0;
    self.premiumPlate.layer.borderWidth = 1.5;
    self.premiumPlate.layer.borderColor = pinkTone.CGColor;

    UIImageView *premiumSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-parlor-premium-seal"]];
    premiumSeal.translatesAutoresizingMaskIntoConstraints = NO;
    premiumSeal.contentMode = UIViewContentModeScaleAspectFit;

    self.premiumBannerLabel = [[UILabel alloc] init];
    self.premiumBannerLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.premiumBannerLabel.text = @"Momo Premium";
    self.premiumBannerLabel.textColor = pinkTone;
    self.premiumBannerLabel.font = [self parlorFaceW7:17.0];

    UIImageView *premiumChevron = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-parlor-premium-chevron"]];
    premiumChevron.translatesAutoresizingMaskIntoConstraints = NO;
    premiumChevron.contentMode = UIViewContentModeScaleAspectFit;

    premiumSeal.userInteractionEnabled = NO;
    self.premiumBannerLabel.userInteractionEnabled = NO;
    premiumChevron.userInteractionEnabled = NO;
    [self.premiumPlate addSubview:premiumSeal];
    [self.premiumPlate addSubview:self.premiumBannerLabel];
    [self.premiumPlate addSubview:premiumChevron];
    [self.premiumPlate addTarget:self action:@selector(parlorPremiumPlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIStackView *headerActions = [[UIStackView alloc] initWithArrangedSubviews:@[editPlate, settingsPlate]];
    headerActions.translatesAutoresizingMaskIntoConstraints = NO;
    headerActions.axis = UILayoutConstraintAxisHorizontal;
    headerActions.spacing = 12.0;
    headerActions.alignment = UIStackViewAlignmentCenter;

    [self.photoGaugeTrack addSubview:self.photoGaugeFill];

    [self.parlorScroll addSubview:self.parlorCanvas];
    [self.view addSubview:twilightVeil];
    [self.view addSubview:self.parlorScroll];

    [self.parlorCanvas addSubview:titleSeal];
    [self.parlorCanvas addSubview:headerActions];
    [self.parlorCanvas addSubview:heroPhotoPlate];
    [self.parlorCanvas addSubview:thumbWell];
    [self.parlorCanvas addSubview:self.photoGaugeTrack];
    [self.parlorCanvas addSubview:self.photoWhisperLabel];
    [self.parlorCanvas addSubview:statRow];
    [self.parlorCanvas addSubview:self.premiumPlate];

    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.parlorScroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.parlorScroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.parlorScroll.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
        [self.parlorScroll.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.parlorCanvas.leadingAnchor constraintEqualToAnchor:self.parlorScroll.contentLayoutGuide.leadingAnchor],
        [self.parlorCanvas.trailingAnchor constraintEqualToAnchor:self.parlorScroll.contentLayoutGuide.trailingAnchor],
        [self.parlorCanvas.topAnchor constraintEqualToAnchor:self.parlorScroll.contentLayoutGuide.topAnchor],
        [self.parlorCanvas.bottomAnchor constraintEqualToAnchor:self.parlorScroll.contentLayoutGuide.bottomAnchor],
        [self.parlorCanvas.widthAnchor constraintEqualToAnchor:self.parlorScroll.frameLayoutGuide.widthAnchor],

        [titleSeal.leadingAnchor constraintEqualToAnchor:self.parlorCanvas.leadingAnchor constant:plateInset],
        [titleSeal.topAnchor constraintEqualToAnchor:self.parlorCanvas.topAnchor],
        [titleSeal.widthAnchor constraintEqualToConstant:167.0],
        [titleSeal.heightAnchor constraintEqualToConstant:71.0],

        [headerActions.trailingAnchor constraintEqualToAnchor:self.parlorCanvas.trailingAnchor constant:-plateInset],
        [headerActions.centerYAnchor constraintEqualToAnchor:titleSeal.centerYAnchor],
        [editPlate.widthAnchor constraintEqualToConstant:32.0],
        [editPlate.heightAnchor constraintEqualToConstant:32.0],
        [settingsPlate.widthAnchor constraintEqualToConstant:32.0],
        [settingsPlate.heightAnchor constraintEqualToConstant:32.0],

        [heroPhotoPlate.leadingAnchor constraintEqualToAnchor:self.parlorCanvas.leadingAnchor constant:plateInset],
        [heroPhotoPlate.trailingAnchor constraintEqualToAnchor:self.parlorCanvas.trailingAnchor constant:-plateInset],
        [heroPhotoPlate.topAnchor constraintEqualToAnchor:titleSeal.bottomAnchor constant:14.0],
        [heroPhotoPlate.heightAnchor constraintEqualToConstant:271.0],

        [self.heroPortraitMark.leadingAnchor constraintEqualToAnchor:heroPhotoPlate.leadingAnchor],
        [self.heroPortraitMark.trailingAnchor constraintEqualToAnchor:heroPhotoPlate.trailingAnchor],
        [self.heroPortraitMark.topAnchor constraintEqualToAnchor:heroPhotoPlate.topAnchor],
        [self.heroPortraitMark.bottomAnchor constraintEqualToAnchor:heroPhotoPlate.bottomAnchor],

        [self.heroLensMark.centerXAnchor constraintEqualToAnchor:heroPhotoPlate.centerXAnchor],
        [self.heroLensMark.centerYAnchor constraintEqualToAnchor:heroPhotoPlate.centerYAnchor],
        [self.heroLensMark.widthAnchor constraintEqualToConstant:44.0],
        [self.heroLensMark.heightAnchor constraintEqualToConstant:44.0],

        [thumbWell.leadingAnchor constraintEqualToAnchor:self.parlorCanvas.leadingAnchor constant:plateInset],
        [thumbWell.topAnchor constraintEqualToAnchor:heroPhotoPlate.bottomAnchor constant:16.0],
        [thumbWell.widthAnchor constraintEqualToConstant:106.0],
        [thumbWell.heightAnchor constraintEqualToConstant:106.0],

        [self.thumbPortraitMark.leadingAnchor constraintEqualToAnchor:thumbWell.leadingAnchor constant:8.0],
        [self.thumbPortraitMark.trailingAnchor constraintEqualToAnchor:thumbWell.trailingAnchor constant:-8.0],
        [self.thumbPortraitMark.topAnchor constraintEqualToAnchor:thumbWell.topAnchor constant:8.0],
        [self.thumbPortraitMark.bottomAnchor constraintEqualToAnchor:thumbWell.bottomAnchor constant:-8.0],

        [self.photoGaugeTrack.leadingAnchor constraintEqualToAnchor:self.parlorCanvas.leadingAnchor constant:plateInset],
        [self.photoGaugeTrack.trailingAnchor constraintEqualToAnchor:self.parlorCanvas.trailingAnchor constant:-plateInset],
        [self.photoGaugeTrack.topAnchor constraintEqualToAnchor:thumbWell.bottomAnchor constant:20.0],
        [self.photoGaugeTrack.heightAnchor constraintEqualToConstant:4.0],

        [self.photoGaugeFill.leadingAnchor constraintEqualToAnchor:self.photoGaugeTrack.leadingAnchor],
        [self.photoGaugeFill.topAnchor constraintEqualToAnchor:self.photoGaugeTrack.topAnchor],
        [self.photoGaugeFill.bottomAnchor constraintEqualToAnchor:self.photoGaugeTrack.bottomAnchor],

        [self.photoWhisperLabel.leadingAnchor constraintEqualToAnchor:self.parlorCanvas.leadingAnchor constant:plateInset],
        [self.photoWhisperLabel.trailingAnchor constraintEqualToAnchor:self.parlorCanvas.trailingAnchor constant:-plateInset],
        [self.photoWhisperLabel.topAnchor constraintEqualToAnchor:self.photoGaugeTrack.bottomAnchor constant:10.0],

        [statRow.leadingAnchor constraintEqualToAnchor:self.parlorCanvas.leadingAnchor constant:plateInset],
        [statRow.trailingAnchor constraintEqualToAnchor:self.parlorCanvas.trailingAnchor constant:-plateInset],
        [statRow.topAnchor constraintEqualToAnchor:self.photoWhisperLabel.bottomAnchor constant:20.0],
        [blockStat.heightAnchor constraintEqualToConstant:122.0],

        [self.premiumPlate.leadingAnchor constraintEqualToAnchor:self.parlorCanvas.leadingAnchor constant:plateInset],
        [self.premiumPlate.trailingAnchor constraintEqualToAnchor:self.parlorCanvas.trailingAnchor constant:-plateInset],
        [self.premiumPlate.topAnchor constraintEqualToAnchor:statRow.bottomAnchor constant:16.0],
        [self.premiumPlate.heightAnchor constraintEqualToConstant:62.0],
        [self.premiumPlate.bottomAnchor constraintEqualToAnchor:self.parlorCanvas.bottomAnchor constant:-24.0],

        [premiumSeal.leadingAnchor constraintEqualToAnchor:self.premiumPlate.leadingAnchor constant:14.0],
        [premiumSeal.centerYAnchor constraintEqualToAnchor:self.premiumPlate.centerYAnchor],
        [premiumSeal.widthAnchor constraintEqualToConstant:45.0],
        [premiumSeal.heightAnchor constraintEqualToConstant:45.0],

        [self.premiumBannerLabel.leadingAnchor constraintEqualToAnchor:premiumSeal.trailingAnchor constant:12.0],
        [self.premiumBannerLabel.centerYAnchor constraintEqualToAnchor:self.premiumPlate.centerYAnchor],

        [premiumChevron.trailingAnchor constraintEqualToAnchor:self.premiumPlate.trailingAnchor constant:-16.0],
        [premiumChevron.centerYAnchor constraintEqualToAnchor:self.premiumPlate.centerYAnchor],
        [premiumChevron.widthAnchor constraintEqualToConstant:20.0],
        [premiumChevron.heightAnchor constraintEqualToConstant:19.0]
    ]];

    self.photoGaugeFillWidth = [self.photoGaugeFill.widthAnchor constraintEqualToAnchor:self.photoGaugeTrack.widthAnchor multiplier:0.0];
    self.photoGaugeFillWidth.active = YES;
}

- (void)reloadParlorFoyerFromReach {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    [[TwilightParlorReach shared] fetchParlorFoyerForLedgerMark:ledgerMark completion:^(TwilightParlorFoyerRecord *foyer, NSError *error) {
        if (error || !foyer) {
            NSLog(@"[ParlorFoyer] load error: %@", error.localizedDescription);
            return;
        }
        [self applyParlorFoyerRecord:foyer];
    }];
}

- (NSString *)publishWhisperForFoyer:(TwilightParlorFoyerRecord *)foyer {
    NSInteger sweetSpot = foyer.publishSweetSpot > 0 ? foyer.publishSweetSpot : 4;
    NSMutableString *text = [NSMutableString string];
    if (foyer.publishRemaining > 0) {
        [text appendFormat:NSLocalizedString(@"あと%ld枚追加すると公開できます", nil), (long)foyer.publishRemaining];
    } else if (foyer.publishReady) {
        [text appendString:NSLocalizedString(@"公開できます", nil)];
    }
    if (foyer.portraitTally < sweetSpot) {
        if (text.length > 0) {
            [text appendString:NSLocalizedString(@"・", nil)];
        }
        [text appendFormat:NSLocalizedString(@"%ld枚以上がおすすめ", nil), (long)sweetSpot];
    }
    return text.length > 0 ? text : @"";
}

- (void)applyParlorFoyerRecord:(TwilightParlorFoyerRecord *)foyer {
    self.activeFoyerRecord = foyer;
    NSString *heroURL = foyer.portraits.count > 0 ? foyer.portraits[0] : nil;
    self.heroPortraitMark.image = nil;
    self.heroLensMark.hidden = heroURL.length > 0;
    if (heroURL.length > 0) {
        [TwilightRemotePortrait applyPortraitURL:heroURL toImageView:self.heroPortraitMark];
    }

    NSString *thumbURL = foyer.portraits.count > 1 ? foyer.portraits[1] : nil;
    self.thumbPortraitMark.hidden = thumbURL.length == 0;
    self.thumbPortraitMark.image = nil;
    if (thumbURL.length > 0) {
        [TwilightRemotePortrait applyPortraitURL:thumbURL toImageView:self.thumbPortraitMark];
    }

    NSInteger sweetSpot = foyer.publishSweetSpot > 0 ? foyer.publishSweetSpot : 4;
    CGFloat gaugeRatio = sweetSpot > 0 ? MIN(1.0, (CGFloat)foyer.portraitTally / (CGFloat)sweetSpot) : 0.0;
    self.photoGaugeFillWidth.active = NO;
    self.photoGaugeFillWidth = [self.photoGaugeFill.widthAnchor constraintEqualToAnchor:self.photoGaugeTrack.widthAnchor multiplier:gaugeRatio];
    self.photoGaugeFillWidth.active = YES;

    self.photoWhisperLabel.text = [self publishWhisperForFoyer:foyer];
    self.blockTallyLabel.text = [NSString stringWithFormat:@"%ld", (long)foyer.blockTally];
    self.allyTallyLabel.text = [NSString stringWithFormat:@"%ld", (long)foyer.allyTally];
    self.reachTallyLabel.text = [NSString stringWithFormat:@"%ld", (long)foyer.reachTally];
    self.premiumPlate.alpha = 1.0;
}

#pragma mark - Foyer portraits

- (void)parlorPhotoAddTouched {
    if (self.portraitSubmitLatch) {
        return;
    }
    NSInteger tally = self.activeFoyerRecord ? self.activeFoyerRecord.portraitTally : 0;
    if (tally >= 9) {
        [self presentParlorPortraitAlertWithMessage:TwilightParlorReachLocalizedError(@"portrait_limit")];
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    __weak typeof(self) weakSelf = self;
    [TwilightCircleMediaSheetViewController presentOverViewController:self cameraChosen:^{
        [weakSelf presentParlorPortraitCameraPicker];
    } albumChosen:^{
        [weakSelf presentParlorPortraitAlbumPicker];
    }];
}

- (void)presentParlorPortraitAlertWithMessage:(NSString *)message {
    if (message.length == 0) {
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)presentParlorPortraitAlbumPicker {
    if (@available(iOS 14.0, *)) {
        PHPickerConfiguration *config = [[PHPickerConfiguration alloc] init];
        config.filter = [PHPickerFilter imagesFilter];
        config.selectionLimit = 1;
        PHPickerViewController *picker = [[PHPickerViewController alloc] initWithConfiguration:config];
        picker.delegate = self;
        [self presentViewController:picker animated:YES completion:nil];
        return;
    }
    UIImagePickerController *picker = [[UIImagePickerController alloc] init];
    picker.sourceType = UIImagePickerControllerSourceTypePhotoLibrary;
    picker.mediaTypes = @[@"public.image"];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)presentParlorPortraitCameraPicker {
    if (![UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
        return;
    }
    UIImagePickerController *picker = [[UIImagePickerController alloc] init];
    picker.sourceType = UIImagePickerControllerSourceTypeCamera;
    picker.mediaTypes = @[@"public.image"];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (NSData *)parlorPortraitJPEGDataForUploadFromImage:(UIImage *)image {
    if (!image) {
        return nil;
    }
    return UIImageJPEGRepresentation(image, 0.88);
}

- (void)presentParlorPortraitLoadVeil {
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
    }
    [self.moeLoadVeil coverHostView:self.view];
}

- (void)finishParlorPortraitSubmit {
    self.portraitSubmitLatch = NO;
    [self.moeLoadVeil liftCover];
}

- (void)submitParlorPortraitImage:(UIImage *)image {
    if (!image || self.portraitSubmitLatch) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    NSData *frameData = [self parlorPortraitJPEGDataForUploadFromImage:image];
    if (!frameData) {
        return;
    }
    if ((NSInteger)frameData.length > 8 * 1024 * 1024) {
        [self presentParlorPortraitAlertWithMessage:NSLocalizedString(@"画像は 8MB 以下にしてください。", nil)];
        return;
    }
    self.portraitSubmitLatch = YES;
    [self presentParlorPortraitLoadVeil];
    __weak typeof(self) weakSelf = self;
    [[TwilightParlorReach shared] uploadVintageFrameWithLane:@"portrait"
                                                    fileData:frameData
                                                    fileName:@"portrait-frame.jpg"
                                                    mimeType:@"image/jpeg"
                                                  completion:^(NSString *frameURL, NSString *framePath, NSError *error) {
        __strong typeof(weakSelf) self = weakSelf;
        if (!self) {
            return;
        }
        if (error) {
            [self finishParlorPortraitSubmit];
            [self presentParlorPortraitAlertWithMessage:error.localizedDescription];
            return;
        }
        NSString *uploadedURL = frameURL.length > 0 ? frameURL : framePath;
        [[TwilightParlorReach shared] addParlorFoyerPortraitForLedgerMark:ledgerMark
                                                                 frameURL:uploadedURL
                                                               completion:^(TwilightParlorFoyerRecord *foyer, NSError *postError) {
            [self finishParlorPortraitSubmit];
            if (postError) {
                [self presentParlorPortraitAlertWithMessage:postError.localizedDescription];
                return;
            }
            if (foyer) {
                [self applyParlorFoyerRecord:foyer];
            } else {
                [self reloadParlorFoyerFromReach];
            }
        }];
    }];
}

- (void)picker:(PHPickerViewController *)picker didFinishPicking:(NSArray<PHPickerResult *> *)results API_AVAILABLE(ios(14.0)) {
    [picker dismissViewControllerAnimated:YES completion:nil];
    PHPickerResult *result = results.firstObject;
    if (!result) {
        return;
    }
    NSItemProvider *provider = result.itemProvider;
    if (![provider canLoadObjectOfClass:[UIImage class]]) {
        return;
    }
    [provider loadObjectOfClass:[UIImage class] completionHandler:^(UIImage *image, NSError *error) {
        if (!image || error) {
            return;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            [self submitParlorPortraitImage:image];
        });
    }];
}

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey,id> *)info {
    [picker dismissViewControllerAnimated:YES completion:nil];
    UIImage *image = info[UIImagePickerControllerOriginalImage];
    if (![image isKindOfClass:[UIImage class]]) {
        return;
    }
    [self submitParlorPortraitImage:image];
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:nil];
}

- (void)parlorBlockStatTouched {
    TwilightParlorBlocklistViewController *blocklist = [[TwilightParlorBlocklistViewController alloc] init];
    [self.navigationController pushViewController:blocklist animated:YES];
}

- (void)parlorPremiumPlateTouched:(UIButton *)sender {
    TwilightParlorPremiumViewController *premium = [[TwilightParlorPremiumViewController alloc] init];
    [self.navigationController pushViewController:premium animated:YES];
}

- (void)parlorEditPlateTouched:(UIButton *)sender {
    TwilightParlorLedgerViewController *ledger = [[TwilightParlorLedgerViewController alloc] init];
    [self.navigationController pushViewController:ledger animated:YES];
}

- (void)parlorSettingsPlateTouched:(UIButton *)sender {
    TwilightParlorSettingsViewController *settings = [[TwilightParlorSettingsViewController alloc] init];
    [self.navigationController pushViewController:settings animated:YES];
}

- (UIButton *)parlorRoundPlateWithMark:(NSString *)markName {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    [plate setImage:[UIImage imageNamed:markName] forState:UIControlStateNormal];
    plate.imageView.contentMode = UIViewContentModeScaleAspectFit;
    return plate;
}

- (UIView *)parlorStatPlateWithGlyph:(NSString *)glyphName
                               tally:(NSString *)tally
                             caption:(NSString *)caption
                               tone:(UIColor *)tone
                         tallyLabel:(UILabel * _Nullable * _Nullable)tallyLabelOut {
    UIView *plate = [[UIView alloc] init];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = tone;
    plate.layer.cornerRadius = 16.0;
    plate.layer.borderWidth = 1.0;
    plate.layer.borderColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0].CGColor;

    UIImageView *glyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:glyphName]];
    glyph.translatesAutoresizingMaskIntoConstraints = NO;
    glyph.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *tallyLabel = [[UILabel alloc] init];
    tallyLabel.translatesAutoresizingMaskIntoConstraints = NO;
    tallyLabel.text = tally;
    tallyLabel.textColor = UIColor.whiteColor;
    tallyLabel.font = [self parlorFaceExtraBold:28.0];
    tallyLabel.textAlignment = NSTextAlignmentCenter;

    UILabel *captionLabel = [[UILabel alloc] init];
    captionLabel.translatesAutoresizingMaskIntoConstraints = NO;
    captionLabel.text = caption;
    captionLabel.textColor = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    captionLabel.font = [self parlorFaceW7:12.0];
    captionLabel.textAlignment = NSTextAlignmentCenter;

    [plate addSubview:glyph];
    [plate addSubview:tallyLabel];
    [plate addSubview:captionLabel];
    if (tallyLabelOut) {
        *tallyLabelOut = tallyLabel;
    }

    [NSLayoutConstraint activateConstraints:@[
        [glyph.topAnchor constraintEqualToAnchor:plate.topAnchor constant:16.0],
        [glyph.centerXAnchor constraintEqualToAnchor:plate.centerXAnchor],
        [glyph.widthAnchor constraintEqualToConstant:20.0],
        [glyph.heightAnchor constraintEqualToConstant:20.0],

        [tallyLabel.topAnchor constraintEqualToAnchor:glyph.bottomAnchor constant:8.0],
        [tallyLabel.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor constant:4.0],
        [tallyLabel.trailingAnchor constraintEqualToAnchor:plate.trailingAnchor constant:-4.0],

        [captionLabel.topAnchor constraintEqualToAnchor:tallyLabel.bottomAnchor constant:4.0],
        [captionLabel.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor constant:4.0],
        [captionLabel.trailingAnchor constraintEqualToAnchor:plate.trailingAnchor constant:-4.0],
        [captionLabel.bottomAnchor constraintEqualToAnchor:plate.bottomAnchor constant:-16.0]
    ]];

    return plate;
}

@end
