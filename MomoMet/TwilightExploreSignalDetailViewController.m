#import "TwilightExploreSignalDetailViewController.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightParlorReach.h"
#import "TwilightRemotePortrait.h"
#import "TwilightCircleAllyRecord.h"
#import "TwilightChoiceSheetViewController.h"
#import "TwilightChoiceSheetOption.h"
#import "TwilightCircleFindAllyViewController.h"
#import "TwilightParlorPeerModeration.h"
#import "TwilightSignalMotionPlayerViewController.h"
#import "TwilightIntroQuotaSheetViewController.h"
#import "MoeLoadGifVeil.h"

static UIColor *TwilightDetailPinkTone(void) {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

static UIColor *TwilightDetailMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
}

static UIColor *TwilightDetailBodyTone(void) {
    return [UIColor colorWithRed:0x8C / 255.0 green:0x8A / 255.0 blue:0x94 / 255.0 alpha:1.0];
}

static UIColor *TwilightDetailFavorBannerTone(void) {
    return [UIColor colorWithRed:0x52 / 255.0 green:0x1A / 255.0 blue:0x40 / 255.0 alpha:1.0];
}

@interface TwilightExploreSignalDetailViewController ()

@property (nonatomic, strong) TwilightAtriumSignalRecord *record;

@property (nonatomic, strong) UIScrollView *detailScroll;
@property (nonatomic, strong) UIView *detailCanvas;
@property (nonatomic, strong) UIView *detailNavPlate;
@property (nonatomic, strong) UIImageView *navPortraitMark;
@property (nonatomic, strong) UILabel *navNameLabel;
@property (nonatomic, strong) UILabel *navTimeLabel;
@property (nonatomic, strong) UIView *mediaPlate;
@property (nonatomic, strong) UIImageView *coverMark;
@property (nonatomic, strong) UIImageView *playMark;
@property (nonatomic, strong) UIButton *motionPlate;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *bodyLabel;
@property (nonatomic, strong) UIImageView *kindMark;
@property (nonatomic, strong) NSLayoutConstraint *kindTopConstraint;
@property (nonatomic, strong) NSLayoutConstraint *kindWidthConstraint;
@property (nonatomic, strong) NSLayoutConstraint *kindHeightConstraint;
@property (nonatomic, strong) UIView *favorBannerPlate;
@property (nonatomic, strong) UIImageView *favorPortraitMark;
@property (nonatomic, strong) UILabel *favorCaptionLabel;
@property (nonatomic, strong) UIImageView *favorSealMark;
@property (nonatomic, strong) UIButton *introSummonPlate;
@property (nonatomic, strong) NSLayoutConstraint *mediaHeightConstraint;
@property (nonatomic, strong) NSLayoutConstraint *contentTopToMediaConstraint;
@property (nonatomic, strong) NSLayoutConstraint *contentTopToNavConstraint;
@property (nonatomic, strong) NSLayoutConstraint *bodyBottomToCanvasConstraint;
@property (nonatomic, strong) NSLayoutConstraint *favorTopToBodyConstraint;
@property (nonatomic, strong) NSLayoutConstraint *favorBottomToCanvasConstraint;
@property (nonatomic, strong) NSLayoutConstraint *favorBannerWidthConstraint;
@property (nonatomic, copy) NSArray<TwilightCircleAllyRecord *> *circleAllies;
@property (nonatomic, assign) BOOL introSubmitLatch;
@property (nonatomic, assign) BOOL introQuotaLatch;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;
@end

@implementation TwilightExploreSignalDetailViewController

- (instancetype)initWithSignalRecord:(TwilightAtriumSignalRecord *)record {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _record = record;
    }
    return self;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)detailFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)detailFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (UIFont *)detailTitleFace {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:18.0];
    return face ?: [UIFont systemFontOfSize:18.0 weight:UIFontWeightBold];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    self.circleAllies = @[];
    [self stageTwilightSignalDetail];
    [self applySignalRecord:self.record];
    [self refreshSignalFromReach];
    [self refreshCircleAlliesForIntro];
}

- (void)stageTwilightSignalDetail {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;

    self.detailNavPlate = [[UIView alloc] init];
    self.detailNavPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.detailNavPlate.backgroundColor = UIColor.clearColor;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    self.navPortraitMark = [[UIImageView alloc] init];
    self.navPortraitMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.navPortraitMark.contentMode = UIViewContentModeScaleAspectFill;
    self.navPortraitMark.layer.cornerRadius = 13.0;
    self.navPortraitMark.layer.borderWidth = 1.0;
    self.navPortraitMark.layer.borderColor = UIColor.whiteColor.CGColor;
    self.navPortraitMark.clipsToBounds = YES;
    self.navPortraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];

    self.navNameLabel = [[UILabel alloc] init];
    self.navNameLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.navNameLabel.textColor = UIColor.whiteColor;
    self.navNameLabel.font = [self detailFaceW7:15.0];
    self.navNameLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    [self.navNameLabel setContentCompressionResistancePriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];

    self.navTimeLabel = [[UILabel alloc] init];
    self.navTimeLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.navTimeLabel.textColor = TwilightDetailMutedTone();
    self.navTimeLabel.font = [self detailFaceW5:11.0];
    [self.navTimeLabel setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];

    UIButton *morePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    morePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [morePlate setImage:[UIImage imageNamed:@"twilight-discover-detail-more-glyph"] forState:UIControlStateNormal];
    [morePlate addTarget:self action:@selector(detailMorePlateTouched) forControlEvents:UIControlEventTouchUpInside];

    UIStackView *navCopyColumn = [[UIStackView alloc] initWithArrangedSubviews:@[self.navNameLabel, self.navTimeLabel]];
    navCopyColumn.axis = UILayoutConstraintAxisVertical;
    navCopyColumn.spacing = 1.0;
    navCopyColumn.alignment = UIStackViewAlignmentLeading;

    UIStackView *navIdentityRow = [[UIStackView alloc] initWithArrangedSubviews:@[self.navPortraitMark, navCopyColumn]];
    navIdentityRow.translatesAutoresizingMaskIntoConstraints = NO;
    navIdentityRow.axis = UILayoutConstraintAxisHorizontal;
    navIdentityRow.spacing = 8.0;
    navIdentityRow.alignment = UIStackViewAlignmentCenter;

    self.detailScroll = [[UIScrollView alloc] init];
    self.detailScroll.translatesAutoresizingMaskIntoConstraints = NO;
    self.detailScroll.showsVerticalScrollIndicator = NO;
    self.detailScroll.alwaysBounceVertical = YES;

    self.detailCanvas = [[UIView alloc] init];
    self.detailCanvas.translatesAutoresizingMaskIntoConstraints = NO;

    self.mediaPlate = [[UIView alloc] init];
    self.mediaPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.mediaPlate.clipsToBounds = YES;
    self.mediaPlate.hidden = YES;

    self.coverMark = [[UIImageView alloc] init];
    self.coverMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.coverMark.contentMode = UIViewContentModeScaleAspectFill;
    self.coverMark.clipsToBounds = YES;

    self.playMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-discover-play-glyph"]];
    self.playMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.playMark.contentMode = UIViewContentModeScaleAspectFit;
    self.playMark.hidden = YES;

    self.motionPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.motionPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.motionPlate.hidden = YES;
    [self.motionPlate addTarget:self action:@selector(motionPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleLabel.textColor = UIColor.whiteColor;
    self.titleLabel.font = [self detailTitleFace];
    self.titleLabel.numberOfLines = 0;

    self.bodyLabel = [[UILabel alloc] init];
    self.bodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.bodyLabel.textColor = TwilightDetailBodyTone();
    self.bodyLabel.font = [self detailFaceW5:13.0];
    self.bodyLabel.numberOfLines = 0;

    self.kindMark = [[UIImageView alloc] init];
    self.kindMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.kindMark.contentMode = UIViewContentModeScaleAspectFit;
    self.kindMark.userInteractionEnabled = NO;

    self.favorBannerPlate = [[UIView alloc] init];
    self.favorBannerPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.favorBannerPlate.backgroundColor = TwilightDetailFavorBannerTone();
    self.favorBannerPlate.layer.cornerRadius = 20.0;
    self.favorBannerPlate.clipsToBounds = YES;
    self.favorBannerPlate.hidden = YES;

    self.favorPortraitMark = [[UIImageView alloc] init];
    self.favorPortraitMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.favorPortraitMark.contentMode = UIViewContentModeScaleAspectFill;
    self.favorPortraitMark.layer.cornerRadius = 14.0;
    self.favorPortraitMark.clipsToBounds = YES;
    self.favorPortraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.12];

    self.favorCaptionLabel = [[UILabel alloc] init];
    self.favorCaptionLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.favorCaptionLabel.textColor = UIColor.whiteColor;
    self.favorCaptionLabel.font = [self detailFaceW5:13.0];

    self.favorSealMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-discover-referral-seal"]];
    self.favorSealMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.favorSealMark.contentMode = UIViewContentModeScaleAspectFit;

    [self.favorBannerPlate addSubview:self.favorPortraitMark];
    [self.favorBannerPlate addSubview:self.favorCaptionLabel];
    [self.favorBannerPlate addSubview:self.favorSealMark];

    self.introSummonPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.introSummonPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.introSummonPlate.backgroundColor = TwilightDetailPinkTone();
    self.introSummonPlate.layer.cornerRadius = 8.0;
    [self.introSummonPlate setTitle:NSLocalizedString(@"紹介をお願いする", nil) forState:UIControlStateNormal];
    [self.introSummonPlate setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
    self.introSummonPlate.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [self.introSummonPlate addTarget:self action:@selector(introSummonPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:self.detailScroll];
    [self.view addSubview:self.introSummonPlate];
    [self.view addSubview:self.detailNavPlate];
    [self.detailNavPlate addSubview:preludeRecall];
    [self.detailNavPlate addSubview:navIdentityRow];
    [self.detailNavPlate addSubview:morePlate];

    [self.detailScroll addSubview:self.detailCanvas];
    [self.detailCanvas addSubview:self.mediaPlate];
    [self.mediaPlate addSubview:self.coverMark];
    [self.mediaPlate addSubview:self.playMark];
    [self.mediaPlate addSubview:self.motionPlate];
    [self.detailCanvas addSubview:self.titleLabel];
    [self.detailCanvas addSubview:self.bodyLabel];
    [self.detailCanvas addSubview:self.kindMark];
    [self.detailCanvas addSubview:self.favorBannerPlate];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    CGFloat mediaWidth = UIScreen.mainScreen.bounds.size.width;

    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.detailNavPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.detailNavPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.detailNavPlate.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [self.detailNavPlate.heightAnchor constraintEqualToConstant:50.0],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.detailNavPlate.leadingAnchor constant:15.0],
        [preludeRecall.centerYAnchor constraintEqualToAnchor:self.detailNavPlate.centerYAnchor],

        [navIdentityRow.leadingAnchor constraintEqualToAnchor:preludeRecall.trailingAnchor constant:16.0],
        [navIdentityRow.centerYAnchor constraintEqualToAnchor:self.detailNavPlate.centerYAnchor],
        [navIdentityRow.trailingAnchor constraintLessThanOrEqualToAnchor:morePlate.leadingAnchor constant:-8.0],
        [self.navPortraitMark.widthAnchor constraintEqualToConstant:26.0],
        [self.navPortraitMark.heightAnchor constraintEqualToConstant:26.0],

        [morePlate.trailingAnchor constraintEqualToAnchor:self.detailNavPlate.trailingAnchor constant:-14.0],
        [morePlate.topAnchor constraintEqualToAnchor:self.detailNavPlate.topAnchor constant:15.0],
        [morePlate.widthAnchor constraintEqualToConstant:24.0],
        [morePlate.heightAnchor constraintEqualToConstant:24.0],

        [self.introSummonPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24.0],
        [self.introSummonPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24.0],
        [self.introSummonPlate.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-12.0],
        [self.introSummonPlate.heightAnchor constraintEqualToConstant:50.0],

        [self.detailScroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.detailScroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.detailScroll.topAnchor constraintEqualToAnchor:self.detailNavPlate.bottomAnchor],
        [self.detailScroll.bottomAnchor constraintEqualToAnchor:self.introSummonPlate.topAnchor constant:-12.0],

        [self.detailCanvas.leadingAnchor constraintEqualToAnchor:self.detailScroll.contentLayoutGuide.leadingAnchor],
        [self.detailCanvas.trailingAnchor constraintEqualToAnchor:self.detailScroll.contentLayoutGuide.trailingAnchor],
        [self.detailCanvas.topAnchor constraintEqualToAnchor:self.detailScroll.contentLayoutGuide.topAnchor],
        [self.detailCanvas.bottomAnchor constraintEqualToAnchor:self.detailScroll.contentLayoutGuide.bottomAnchor],
        [self.detailCanvas.widthAnchor constraintEqualToAnchor:self.detailScroll.frameLayoutGuide.widthAnchor],

        [self.mediaPlate.leadingAnchor constraintEqualToAnchor:self.detailCanvas.leadingAnchor],
        [self.mediaPlate.trailingAnchor constraintEqualToAnchor:self.detailCanvas.trailingAnchor],
        [self.mediaPlate.topAnchor constraintEqualToAnchor:self.detailCanvas.topAnchor],

        [self.coverMark.leadingAnchor constraintEqualToAnchor:self.mediaPlate.leadingAnchor],
        [self.coverMark.trailingAnchor constraintEqualToAnchor:self.mediaPlate.trailingAnchor],
        [self.coverMark.topAnchor constraintEqualToAnchor:self.mediaPlate.topAnchor],
        [self.coverMark.bottomAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor],

        [self.playMark.centerXAnchor constraintEqualToAnchor:self.mediaPlate.centerXAnchor],
        [self.playMark.centerYAnchor constraintEqualToAnchor:self.mediaPlate.centerYAnchor],
        [self.playMark.widthAnchor constraintEqualToConstant:56.0],
        [self.playMark.heightAnchor constraintEqualToConstant:56.0],

        [self.motionPlate.leadingAnchor constraintEqualToAnchor:self.mediaPlate.leadingAnchor],
        [self.motionPlate.trailingAnchor constraintEqualToAnchor:self.mediaPlate.trailingAnchor],
        [self.motionPlate.topAnchor constraintEqualToAnchor:self.mediaPlate.topAnchor],
        [self.motionPlate.bottomAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor],

        [self.titleLabel.leadingAnchor constraintEqualToAnchor:self.detailCanvas.leadingAnchor constant:15.0],
        [self.titleLabel.trailingAnchor constraintEqualToAnchor:self.detailCanvas.trailingAnchor constant:-15.0],

        [self.bodyLabel.leadingAnchor constraintEqualToAnchor:self.detailCanvas.leadingAnchor constant:15.0],
        [self.bodyLabel.trailingAnchor constraintEqualToAnchor:self.detailCanvas.trailingAnchor constant:-15.0],
        [self.bodyLabel.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:10.0],

        [self.kindMark.leadingAnchor constraintEqualToAnchor:self.bodyLabel.leadingAnchor],

        [self.favorBannerPlate.leadingAnchor constraintEqualToAnchor:self.detailCanvas.leadingAnchor constant:15.0],
        [self.favorBannerPlate.heightAnchor constraintEqualToConstant:40.0],

        [self.favorPortraitMark.leadingAnchor constraintEqualToAnchor:self.favorBannerPlate.leadingAnchor constant:8.0],
        [self.favorPortraitMark.centerYAnchor constraintEqualToAnchor:self.favorBannerPlate.centerYAnchor],
        [self.favorPortraitMark.widthAnchor constraintEqualToConstant:28.0],
        [self.favorPortraitMark.heightAnchor constraintEqualToConstant:28.0],

        [self.favorCaptionLabel.leadingAnchor constraintEqualToAnchor:self.favorPortraitMark.trailingAnchor constant:8.0],
        [self.favorCaptionLabel.centerYAnchor constraintEqualToAnchor:self.favorBannerPlate.centerYAnchor],
        [self.favorCaptionLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.favorSealMark.leadingAnchor constant:-8.0],

        [self.favorSealMark.trailingAnchor constraintEqualToAnchor:self.favorBannerPlate.trailingAnchor constant:-8.0],
        [self.favorSealMark.centerYAnchor constraintEqualToAnchor:self.favorBannerPlate.centerYAnchor],
        [self.favorSealMark.widthAnchor constraintEqualToConstant:36.0],
        [self.favorSealMark.heightAnchor constraintEqualToConstant:36.0]
    ]];

    self.favorBannerWidthConstraint = [self.favorBannerPlate.widthAnchor constraintEqualToConstant:220.0];
    self.favorBannerWidthConstraint.active = YES;

    self.kindTopConstraint = [self.kindMark.topAnchor constraintEqualToAnchor:self.bodyLabel.bottomAnchor constant:10.0];
    self.kindWidthConstraint = [self.kindMark.widthAnchor constraintEqualToConstant:0.0];
    self.kindHeightConstraint = [self.kindMark.heightAnchor constraintEqualToConstant:0.0];
    self.kindTopConstraint.active = YES;
    self.kindWidthConstraint.active = YES;
    self.kindHeightConstraint.active = YES;

    self.bodyBottomToCanvasConstraint = [self.kindMark.bottomAnchor constraintEqualToAnchor:self.detailCanvas.bottomAnchor constant:-24.0];
    self.favorTopToBodyConstraint = [self.favorBannerPlate.topAnchor constraintEqualToAnchor:self.kindMark.bottomAnchor constant:15.0];
    self.favorBottomToCanvasConstraint = [self.favorBannerPlate.bottomAnchor constraintEqualToAnchor:self.detailCanvas.bottomAnchor constant:-24.0];
    self.bodyBottomToCanvasConstraint.active = YES;

    self.mediaHeightConstraint = [self.mediaPlate.heightAnchor constraintEqualToConstant:mediaWidth - 40.0];
    self.mediaHeightConstraint.active = YES;
    self.contentTopToMediaConstraint = [self.titleLabel.topAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor constant:15.0];
    self.contentTopToNavConstraint = [self.titleLabel.topAnchor constraintEqualToAnchor:self.detailCanvas.topAnchor constant:15.0];
    self.contentTopToNavConstraint.active = YES;
}

- (NSAttributedString *)bodyAttributedText:(NSString *)text {
    NSMutableParagraphStyle *paragraph = [[NSMutableParagraphStyle alloc] init];
    paragraph.lineSpacing = 7.0;
    return [[NSAttributedString alloc] initWithString:text ?: @"" attributes:@{
        NSFontAttributeName: [self detailFaceW5:13.0],
        NSForegroundColorAttributeName: TwilightDetailBodyTone(),
        NSParagraphStyleAttributeName: paragraph
    }];
}

- (void)applySignalRecord:(TwilightAtriumSignalRecord *)record {
    self.record = record;
    self.navNameLabel.text = record.parlorName.length > 0 ? record.parlorName : @"—";
    NSString *postedCaption = TwilightSocialTimeCaption(record.signalAt);
    self.navTimeLabel.text = postedCaption;
    self.navTimeLabel.hidden = postedCaption.length == 0;
    [TwilightRemotePortrait applyPortraitURL:record.portrait toImageView:self.navPortraitMark];
    self.titleLabel.text = record.signalTitle;
    self.bodyLabel.attributedText = [self bodyAttributedText:record.signalBody];
    [self applyKindMarkForSignalKind:record.signalKind];

    BOOL isMotion = [record.signalKind isEqualToString:@"motion"];
    BOOL isStill = [record.signalKind isEqualToString:@"still"];
    BOOL showMedia = (isMotion || isStill) && record.signalCover.length > 0;
    CGFloat mediaWidth = UIScreen.mainScreen.bounds.size.width;

    self.mediaPlate.hidden = !showMedia;
    self.playMark.hidden = !isMotion;
    self.motionPlate.hidden = !isMotion || record.signalMotion.length == 0;
    self.contentTopToMediaConstraint.active = showMedia;
    self.contentTopToNavConstraint.active = !showMedia;

    if (showMedia) {
        self.mediaHeightConstraint.constant = mediaWidth - 40.0;
        [TwilightRemotePortrait applyPortraitURL:record.signalCover toImageView:self.coverMark];
    } else {
        self.mediaHeightConstraint.constant = 0.0;
        self.coverMark.image = nil;
    }

    BOOL showFavorBanner = record.favorName.length > 0;
    self.favorBannerPlate.hidden = !showFavorBanner;
    self.bodyBottomToCanvasConstraint.active = !showFavorBanner;
    self.favorTopToBodyConstraint.active = showFavorBanner;
    self.favorBottomToCanvasConstraint.active = showFavorBanner;
    if (showFavorBanner) {
        NSString *favorCaption = [NSString stringWithFormat:NSLocalizedString(@"%@さんからのおすすめ", nil), record.favorName];
        self.favorCaptionLabel.text = favorCaption;
        UIFont *favorFont = [self detailFaceW5:13.0];
        CGFloat favorTextWidth = [favorCaption boundingRectWithSize:CGSizeMake(CGFLOAT_MAX, 40.0)
                                                          options:NSStringDrawingUsesLineFragmentOrigin
                                                       attributes:@{NSFontAttributeName: favorFont}
                                                          context:nil].size.width;
        self.favorBannerWidthConstraint.constant = ceil(favorTextWidth) + 96.0;
        [TwilightRemotePortrait applyPortraitURL:record.favorPortrait toImageView:self.favorPortraitMark];
    } else {
        self.favorCaptionLabel.text = nil;
        self.favorPortraitMark.image = nil;
    }
    [self applyIntroSummonChrome];
}

- (void)applyKindMarkForSignalKind:(NSString *)signalKind {
    NSString *markName = TwilightDiscoverKindMarkName(signalKind);
    UIImage *mark = markName.length > 0 ? [UIImage imageNamed:markName] : nil;
    self.kindMark.image = mark;
    self.kindMark.hidden = mark == nil;
    if (mark == nil) {
        self.kindTopConstraint.constant = 0.0;
        self.kindWidthConstraint.constant = 0.0;
        self.kindHeightConstraint.constant = 0.0;
        return;
    }
    self.kindTopConstraint.constant = 10.0;
    self.kindWidthConstraint.constant = mark.size.width;
    self.kindHeightConstraint.constant = mark.size.height;
}

- (void)refreshSignalFromReach {
    if (self.record.signalMark.length == 0) {
        return;
    }
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    [[TwilightParlorReach shared] fetchAtriumSignalWithMark:self.record.signalMark ledgerMark:viewerMark completion:^(TwilightAtriumSignalRecord *signal, NSError *error) {
        if (!error && signal) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [self applySignalRecord:signal];
            });
        }
    }];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self refreshCircleAlliesForIntro];
}

- (BOOL)detailTargetIsSelf {
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    NSString *targetMark = self.record.ledgerMark ?: @"";
    return viewerMark.length > 0 && [viewerMark isEqualToString:targetMark];
}

- (BOOL)detailTargetIsAlly {
    if (self.record.targetIsAlly) {
        return YES;
    }
    NSString *targetMark = self.record.ledgerMark ?: @"";
    if (targetMark.length == 0) {
        return NO;
    }
    for (TwilightCircleAllyRecord *ally in self.circleAllies) {
        if ([ally.ledgerMark isEqualToString:targetMark]) {
            return YES;
        }
    }
    return NO;
}

- (void)applyIntroSummonChrome {
    BOOL hidePlate = [self detailTargetIsSelf] || [self detailTargetIsAlly];
    self.introSummonPlate.hidden = hidePlate;
    if (hidePlate) {
        return;
    }
    if (self.record.introRequestPending) {
        self.introSummonPlate.enabled = NO;
        self.introSummonPlate.backgroundColor = [UIColor colorWithWhite:0.22 alpha:1.0];
        [self.introSummonPlate setTitle:NSLocalizedString(@"お願い済み", nil) forState:UIControlStateNormal];
        [self.introSummonPlate setTitleColor:[UIColor colorWithWhite:0.55 alpha:1.0] forState:UIControlStateNormal];
        return;
    }
    self.introSummonPlate.enabled = !self.introSubmitLatch;
    self.introSummonPlate.backgroundColor = TwilightDetailPinkTone();
    [self.introSummonPlate setTitle:NSLocalizedString(@"紹介をお願いする", nil) forState:UIControlStateNormal];
    [self.introSummonPlate setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
}

- (void)refreshCircleAlliesForIntro {
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        self.circleAllies = @[];
        [self applyIntroSummonChrome];
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    [[TwilightParlorReach shared] fetchCircleAlliesForLedgerMark:ledgerMark completion:^(NSDictionary *payload, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (error || ![payload isKindOfClass:[NSDictionary class]]) {
                [self applyIntroSummonChrome];
                return;
            }
            NSArray *raw = payload[@"allies"];
            if (![raw isKindOfClass:[NSArray class]]) {
                self.circleAllies = @[];
                [self applyIntroSummonChrome];
                return;
            }
            NSMutableArray<TwilightCircleAllyRecord *> *parsed = [NSMutableArray array];
            for (id item in raw) {
                if ([item isKindOfClass:[NSDictionary class]]) {
                    [parsed addObject:[TwilightCircleAllyRecord recordWithDictionary:item]];
                }
            }
            self.circleAllies = parsed;
            [self applyIntroSummonChrome];
        });
    }];
}

- (nullable TwilightCircleAllyRecord *)allyRecordForMark:(NSString *)mark {
    NSString *trimmed = [mark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0) {
        return nil;
    }
    for (TwilightCircleAllyRecord *ally in self.circleAllies) {
        if ([ally.ledgerMark isEqualToString:trimmed]) {
            return ally;
        }
    }
    return nil;
}

- (NSArray<TwilightCircleAllyRecord *> *)eligibleMediatorAllies {
    NSMutableArray<TwilightCircleAllyRecord *> *eligible = [NSMutableArray array];
    for (TwilightCircleAllyRecord *ally in self.circleAllies) {
        if ([ally.introKind isEqualToString:@"withhold"]) {
            continue;
        }
        if (ally.ledgerMark.length == 0) {
            continue;
        }
        [eligible addObject:ally];
    }
    return eligible;
}

- (nullable NSString *)resolvedDefaultMediatorMark {
    NSString *favorMark = [self.record.favorMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (favorMark.length == 0) {
        return nil;
    }
    TwilightCircleAllyRecord *favorAlly = [self allyRecordForMark:favorMark];
    if (!favorAlly || [favorAlly.introKind isEqualToString:@"withhold"]) {
        return nil;
    }
    return favorMark;
}

- (NSString *)displayNameForMediatorMark:(NSString *)mediatorMark {
    TwilightCircleAllyRecord *ally = [self allyRecordForMark:mediatorMark];
    if (ally.parlorName.length > 0) {
        return ally.parlorName;
    }
    if ([mediatorMark isEqualToString:self.record.favorMark] && self.record.favorName.length > 0) {
        return self.record.favorName;
    }
    return mediatorMark;
}

- (NSString *)displayNameForTarget {
    if (self.record.parlorName.length > 0) {
        return self.record.parlorName;
    }
    return NSLocalizedString(@"相手", nil);
}

#pragma mark - Actions

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)detailMorePlateTouched {
    __weak typeof(self) weakSelf = self;
    [TwilightParlorPeerModeration presentFromViewController:self
                                                 ledgerMark:self.record.ledgerMark
                                                 parlorName:self.record.parlorName
                                          afterBlockHandler:^{
        [weakSelf.navigationController popViewControllerAnimated:YES];
    }];
}

- (void)motionPlateTouched {
    [TwilightSignalMotionPlayerViewController presentFromViewController:self motionURL:self.record.signalMotion];
}

- (void)introSummonPlateTouched {
    if (self.introSubmitLatch || self.introQuotaLatch || self.record.introRequestPending) {
        if (self.record.introRequestPending) {
            [self presentDetailAlert:NSLocalizedString(@"すでにお願い済みです。", nil)];
        }
        return;
    }
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        [self presentDetailAlert:NSLocalizedString(@"ログインしてからお願いできます。", nil)];
        return;
    }
    if ([self detailTargetIsSelf] || [self detailTargetIsAlly]) {
        return;
    }
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    self.introQuotaLatch = YES;
    __weak typeof(self) weakSelf = self;
    [[TwilightParlorReach shared] fetchIntroQuotaForLedgerMark:viewerMark completion:^(BOOL premiumHeld, NSInteger remaining, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            weakSelf.introQuotaLatch = NO;
            if (!error && !premiumHeld && remaining <= 0) {
                [TwilightIntroQuotaSheetViewController presentOverViewController:weakSelf];
                return;
            }
            [weakSelf continueIntroSummon];
        });
    }];
}

- (void)continueIntroSummon {
    NSArray<TwilightCircleAllyRecord *> *eligible = [self eligibleMediatorAllies];
    if (eligible.count == 0) {
        [self presentAlliesEmptyPrompt];
        return;
    }
    NSString *defaultMediator = [self resolvedDefaultMediatorMark];
    if (defaultMediator.length > 0) {
        [self presentIntroConfirmForMediatorMark:defaultMediator];
        return;
    }
    [self presentMediatorPickerSheet];
}

- (void)presentAlliesEmptyPrompt {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:NSLocalizedString(@"先に友だちを追加してください。", nil) preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"キャンセル", nil) style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"友だちを追加", nil) style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        TwilightCircleFindAllyViewController *findAlly = [[TwilightCircleFindAllyViewController alloc] init];
        [self.navigationController pushViewController:findAlly animated:YES];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)presentMediatorPickerSheet {
    NSArray<TwilightCircleAllyRecord *> *eligible = [self eligibleMediatorAllies];
    if (eligible.count == 0) {
        [self presentAlliesEmptyPrompt];
        return;
    }
    NSMutableArray<TwilightChoiceSheetOption *> *options = [NSMutableArray array];
    for (TwilightCircleAllyRecord *ally in eligible) {
        NSString *title = ally.parlorName.length > 0 ? ally.parlorName : ally.ledgerMark;
        NSString *mark = ally.ledgerMark ?: @"";
        TwilightChoiceSheetOption *option = [TwilightChoiceSheetOption optionWithTitle:title glyphName:nil handler:^{
            [self presentIntroConfirmForMediatorMark:mark];
        }];
        [options addObject:option];
    }
    [TwilightChoiceSheetViewController presentOverViewController:self options:options];
}

- (void)presentIntroConfirmForMediatorMark:(NSString *)mediatorMark {
    NSString *trimmedMediator = [mediatorMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmedMediator.length == 0) {
        [self presentMediatorPickerSheet];
        return;
    }
    NSString *mediatorName = [self displayNameForMediatorMark:trimmedMediator];
    NSString *targetName = [self displayNameForTarget];
    NSString *message = [NSString stringWithFormat:NSLocalizedString(@"%@さん経由で、%@さんにつながりをお願いします。\n\n紹介は共通の友だちが承認した後、相手に届きます。", nil), mediatorName, targetName];
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:NSLocalizedString(@"紹介をお願いしますか？", nil) message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"キャンセル", nil) style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"送信する", nil) style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        [self submitIntroWithMediatorMark:trimmedMediator];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)submitIntroWithMediatorMark:(NSString *)mediatorMark {
    if (self.introSubmitLatch) {
        return;
    }
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    NSString *targetMark = self.record.ledgerMark ?: @"";
    if (viewerMark.length == 0 || targetMark.length == 0 || mediatorMark.length == 0) {
        return;
    }
    self.introSubmitLatch = YES;
    [self applyIntroSummonChrome];
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
    }
    [self.moeLoadVeil coverHostView:self.view];
    [[TwilightParlorReach shared] submitIntroRequestForRequesterMark:viewerMark
                                                        targetMark:targetMark
                                                      mediatorMark:mediatorMark
                                                        signalMark:self.record.signalMark
                                                        completion:^(NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.introSubmitLatch = NO;
            [self.moeLoadVeil liftCover];
            if (error) {
                [self applyIntroSummonChrome];
                NSString *code = error.userInfo[@"TwilightParlorErrorCode"];
                if ([code isKindOfClass:[NSString class]] && [code isEqualToString:@"mediator_withhold"]) {
                    [self presentDetailAlert:error.localizedDescription];
                    [self presentMediatorPickerSheet];
                    return;
                }
                if ([code isKindOfClass:[NSString class]] && [code isEqualToString:@"intro_request_duplicate"]) {
                    self.record.introRequestPending = YES;
                    [self applyIntroSummonChrome];
                }
                if ([code isKindOfClass:[NSString class]] && [code isEqualToString:@"intro_daily_limit"]) {
                    [TwilightIntroQuotaSheetViewController presentOverViewController:self];
                    return;
                }
                [self presentDetailAlert:error.localizedDescription ?: TwilightParlorReachLocalizedError(@"request_failed")];
                return;
            }
            self.record.introRequestPending = YES;
            [self applyIntroSummonChrome];
            UIImpactFeedbackGenerator *feedback = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight];
            [feedback impactOccurred];
            [self presentIntroSentToast];
        });
    }];
}

- (void)presentDetailAlert:(NSString *)message {
    if (message.length == 0) {
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)presentIntroSentToast {
    UIAlertController *toast = [UIAlertController alertControllerWithTitle:nil message:NSLocalizedString(@"送信済み", nil) preferredStyle:UIAlertControllerStyleAlert];
    [self presentViewController:toast animated:YES completion:^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.85 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [toast dismissViewControllerAnimated:YES completion:nil];
        });
    }];
}

@end
