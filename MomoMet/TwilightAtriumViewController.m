#import "TwilightAtriumViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightAtriumFeedCandidateRecord.h"
#import "TwilightRemotePortrait.h"
#import "TwilightExploreSignalDetailViewController.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightWorldLaneViewController.h"
#import "TwilightSystemNoticeViewController.h"
#import "TwilightAllyRequestLaneViewController.h"
#import "TwilightCircleFindAllyViewController.h"
#import "MoeLoadGifVeil.h"

typedef NS_ENUM(NSInteger, TwilightAtriumFeedLane) {
    TwilightAtriumFeedLaneDiscover = 0,
    TwilightAtriumFeedLaneFavor = 1
};

static UIColor *TwilightAtriumDiscoverTone(void) {
    return [UIColor colorWithRed:0xCB / 255.0 green:0x36 / 255.0 blue:0x62 / 255.0 alpha:1.0];
}

static UIColor *TwilightAtriumFavorTone(void) {
    return [UIColor colorWithRed:0x52 / 255.0 green:0x1A / 255.0 blue:0x40 / 255.0 alpha:1.0];
}

static const CGFloat kAtriumFeedPlateInset = 15.0;
static const CGFloat kAtriumFeedColumnGap = 10.0;
static const CGFloat kAtriumFeedRowGap = 10.0;
static const CGFloat kAtriumFeedCardAspect = 1.32;
static const CGFloat kAtriumCanvasTailPad = 40.0;
static const CGFloat kAtriumEmptyPlateBottomInset = 44.0;
static const CGFloat kAtriumEmptyCanvasTailPad = 68.0;
static const CGFloat kAtriumFeedCardCorner = 12.0;
static const CGFloat kAtriumFeedCaptionInset = 8.0;
static const CGFloat kAtriumFeedFavorOverhang = 8.0;

@interface TwilightAtriumLaneChip : UIButton
@property (nonatomic, assign) BOOL laneLit;
@property (nonatomic, assign) BOOL laneIsDiscover;
@property (nonatomic, strong) UIStackView *lanePlateRow;
@end

@implementation TwilightAtriumLaneChip

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.layer.cornerRadius = 18.0;
        self.clipsToBounds = YES;
    }
    return self;
}

- (CGSize)intrinsicContentSize {
    if (!self.lanePlateRow) {
        return CGSizeMake(UIViewNoIntrinsicMetric, 36.0);
    }
    CGSize rowFit = [self.lanePlateRow systemLayoutSizeFittingSize:CGSizeMake(UIViewNoIntrinsicMetric, 36.0)];
    return CGSizeMake(12.0 + rowFit.width + 14.0, 36.0);
}

- (void)setLaneLit:(BOOL)laneLit {
    _laneLit = laneLit;
    [self refreshLanePlateTone];
}

- (void)setLaneIsDiscover:(BOOL)laneIsDiscover {
    _laneIsDiscover = laneIsDiscover;
    [self refreshLanePlateTone];
}

- (void)refreshLanePlateTone {
    self.layer.borderWidth = 0.0;
    self.backgroundColor = self.laneLit ? TwilightAtriumDiscoverTone() : TwilightAtriumFavorTone();
}

@end

@interface TwilightAtriumFeedCandidateCell : UICollectionViewCell

@property (nonatomic, strong) UIImageView *coverMark;
@property (nonatomic, strong) UIView *captionPlate;
@property (nonatomic, strong) UIImageView *infoPortraitMark;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UIImageView *favorThumb;
@property (nonatomic, strong) UIView *favorBadge;
@property (nonatomic, strong) CAGradientLayer *favorWash;
@property (nonatomic, strong) UILabel *favorCaption;

@end

@implementation TwilightAtriumFeedCandidateCell

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.clipsToBounds = NO;
        self.contentView.layer.cornerRadius = kAtriumFeedCardCorner;
        self.contentView.clipsToBounds = YES;

        self.coverMark = [[UIImageView alloc] init];
        self.coverMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.coverMark.contentMode = UIViewContentModeScaleAspectFill;
        self.coverMark.clipsToBounds = YES;
        self.coverMark.backgroundColor = [UIColor colorWithRed:0x1A / 255.0 green:0x18 / 255.0 blue:0x22 / 255.0 alpha:1.0];

        self.captionPlate = [[UIView alloc] init];
        self.captionPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.captionPlate.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
        self.captionPlate.layer.cornerRadius = 18.0;
        self.captionPlate.clipsToBounds = YES;

        self.infoPortraitMark = [[UIImageView alloc] init];
        self.infoPortraitMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.infoPortraitMark.layer.cornerRadius = 13.0;
        self.infoPortraitMark.clipsToBounds = YES;
        self.infoPortraitMark.contentMode = UIViewContentModeScaleAspectFill;
        self.infoPortraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.12];

        self.nameLabel = [[UILabel alloc] init];
        self.nameLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.nameLabel.textColor = UIColor.whiteColor;
        self.nameLabel.font = [UIFont fontWithName:@"HiraginoSans-W6" size:13.0] ?: [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
        self.nameLabel.lineBreakMode = NSLineBreakByTruncatingTail;

        self.favorThumb = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-atrium-favor-thumb"]];
        self.favorThumb.translatesAutoresizingMaskIntoConstraints = NO;
        self.favorThumb.contentMode = UIViewContentModeScaleAspectFit;

        self.favorBadge = [[UIView alloc] init];
        self.favorBadge.translatesAutoresizingMaskIntoConstraints = NO;
        self.favorBadge.backgroundColor = UIColor.clearColor;
        self.favorBadge.layer.cornerRadius = 12.0;
        self.favorBadge.clipsToBounds = YES;
        self.favorWash = [CAGradientLayer layer];
        self.favorWash.colors = @[
            (id)[UIColor colorWithRed:0xFF / 255.0 green:0xA3 / 255.0 blue:0xA8 / 255.0 alpha:1.0].CGColor,
            (id)[UIColor colorWithRed:0xFF / 255.0 green:0x4E / 255.0 blue:0x72 / 255.0 alpha:1.0].CGColor
        ];
        self.favorWash.startPoint = CGPointMake(0.0, 0.5);
        self.favorWash.endPoint = CGPointMake(1.0, 0.5);
        [self.favorBadge.layer insertSublayer:self.favorWash atIndex:0];

        self.favorCaption = [[UILabel alloc] init];
        self.favorCaption.translatesAutoresizingMaskIntoConstraints = NO;
        self.favorCaption.textColor = UIColor.whiteColor;
        self.favorCaption.font = [UIFont fontWithName:@"HiraginoSans-W6" size:12.0] ?: [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
        self.favorCaption.lineBreakMode = NSLineBreakByTruncatingTail;
        [self.favorCaption setContentCompressionResistancePriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];

        [self.contentView addSubview:self.coverMark];
        [self.contentView addSubview:self.captionPlate];
        [self.captionPlate addSubview:self.infoPortraitMark];
        [self.captionPlate addSubview:self.nameLabel];
        [self addSubview:self.favorBadge];
        [self.favorBadge addSubview:self.favorCaption];
        [self addSubview:self.favorThumb];

        [NSLayoutConstraint activateConstraints:@[
            [self.coverMark.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor],
            [self.coverMark.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor],
            [self.coverMark.topAnchor constraintEqualToAnchor:self.contentView.topAnchor],
            [self.coverMark.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor],

            [self.captionPlate.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:kAtriumFeedCaptionInset],
            [self.captionPlate.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-kAtriumFeedCaptionInset],
            [self.captionPlate.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-kAtriumFeedCaptionInset],
            [self.captionPlate.heightAnchor constraintEqualToConstant:36.0],

            [self.infoPortraitMark.leadingAnchor constraintEqualToAnchor:self.captionPlate.leadingAnchor constant:6.0],
            [self.infoPortraitMark.centerYAnchor constraintEqualToAnchor:self.captionPlate.centerYAnchor],
            [self.infoPortraitMark.widthAnchor constraintEqualToConstant:26.0],
            [self.infoPortraitMark.heightAnchor constraintEqualToConstant:26.0],

            [self.nameLabel.leadingAnchor constraintEqualToAnchor:self.infoPortraitMark.trailingAnchor constant:8.0],
            [self.nameLabel.trailingAnchor constraintEqualToAnchor:self.captionPlate.trailingAnchor constant:-10.0],
            [self.nameLabel.centerYAnchor constraintEqualToAnchor:self.captionPlate.centerYAnchor],

            [self.favorThumb.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:-10.0],
            [self.favorThumb.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:-kAtriumFeedFavorOverhang],
            [self.favorThumb.widthAnchor constraintEqualToConstant:46.0],
            [self.favorThumb.heightAnchor constraintEqualToConstant:41.0],

            [self.favorBadge.leadingAnchor constraintEqualToAnchor:self.favorThumb.trailingAnchor constant:-16.0],
            [self.favorBadge.centerYAnchor constraintEqualToAnchor:self.favorThumb.centerYAnchor constant:6.0],
            [self.favorBadge.trailingAnchor constraintLessThanOrEqualToAnchor:self.contentView.trailingAnchor constant:-8.0],
            [self.favorBadge.heightAnchor constraintEqualToConstant:24.0],

            [self.favorCaption.leadingAnchor constraintEqualToAnchor:self.favorBadge.leadingAnchor constant:18.0],
            [self.favorCaption.trailingAnchor constraintEqualToAnchor:self.favorBadge.trailingAnchor constant:-10.0],
            [self.favorCaption.centerYAnchor constraintEqualToAnchor:self.favorBadge.centerYAnchor]
        ]];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.favorWash.frame = self.favorBadge.bounds;
    self.favorWash.cornerRadius = self.favorBadge.bounds.size.height * 0.5;
}

- (void)applyCandidate:(TwilightAtriumFeedCandidateRecord *)candidate lane:(NSString *)lane {
    (void)lane;
    self.nameLabel.text = candidate.parlorName.length > 0 ? candidate.parlorName : @"";
    NSString *favorName = candidate.favorName.length > 0 ? candidate.favorName : @"";
    self.favorCaption.text = favorName.length > 0 ? [NSString stringWithFormat:NSLocalizedString(@"%@のおすすめ", nil), favorName] : @"";
    BOOL showFavor = self.favorCaption.text.length > 0;
    self.favorBadge.hidden = !showFavor;
    self.favorThumb.hidden = !showFavor;
    [TwilightRemotePortrait applyPortraitURL:candidate.portrait toImageView:self.coverMark];
    NSString *infoPortrait = candidate.portraitNext.length > 0 ? candidate.portraitNext : candidate.portrait;
    [TwilightRemotePortrait applyPortraitURL:infoPortrait toImageView:self.infoPortraitMark];
}

- (void)prepareForReuse {
    [super prepareForReuse];
    self.coverMark.image = nil;
    self.infoPortraitMark.image = nil;
    self.nameLabel.text = @"";
    self.favorCaption.text = @"";
}

@end

@interface TwilightAtriumViewController () <UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UIGestureRecognizerDelegate>

@property (nonatomic, strong) UIScrollView *atriumScroll;
@property (nonatomic, strong) UIView *atriumCanvas;
@property (nonatomic, strong) TwilightAtriumLaneChip *discoverChip;
@property (nonatomic, strong) TwilightAtriumLaneChip *favorChip;
@property (nonatomic, strong) UILabel *discoverChipCaption;
@property (nonatomic, strong) UILabel *favorChipCaption;
@property (nonatomic, assign) TwilightAtriumFeedLane activeLane;

@property (nonatomic, strong) UIView *feedViewport;
@property (nonatomic, strong) NSLayoutConstraint *feedViewportHeightConstraint;
@property (nonatomic, strong) UICollectionView *feedGrid;
@property (nonatomic, strong) NSLayoutConstraint *feedGridHeightConstraint;
@property (nonatomic, strong) NSLayoutConstraint *canvasBottomToFeedConstraint;
@property (nonatomic, strong) NSLayoutConstraint *canvasBottomToEmptyConstraint;
@property (nonatomic, copy) NSArray<TwilightAtriumFeedCandidateRecord *> *discoverFeedCandidates;
@property (nonatomic, copy) NSArray<TwilightAtriumFeedCandidateRecord *> *favorFeedCandidates;
@property (nonatomic, assign) BOOL discoverFeedReady;
@property (nonatomic, assign) BOOL favorFeedReady;
@property (nonatomic, copy, nullable) NSString *inFlightFeedLane;
@property (nonatomic, strong, nullable) UIView *laneSlideSnapshot;
@property (nonatomic, assign) TwilightAtriumFeedLane laneSlideOrigin;
@property (nonatomic, assign) TwilightAtriumFeedLane laneSlideTarget;
@property (nonatomic, assign) CGFloat laneSlideWidth;

@property (nonatomic, strong) UIPanGestureRecognizer *feedLanePan;
@property (nonatomic, strong) UIView *atriumEmptyPlate;
@property (nonatomic, strong) UIImageView *emptyMark;
@property (nonatomic, strong) UILabel *emptyHeading;
@property (nonatomic, strong) UILabel *emptyWhisper;
@property (nonatomic, strong) UIButton *allySummonPlate;
@property (nonatomic, strong) UIStackView *allyRequestLane;
@property (nonatomic, strong) UIView *allyRequestHeading;
@property (nonatomic, strong) UIView *allyRequestCard;
@property (nonatomic, strong) UIStackView *allyRequestRows;
@property (nonatomic, strong) NSLayoutConstraint *allyRequestLaneTopConstraint;

@property (nonatomic, copy) NSArray<TwilightAtriumFeedCandidateRecord *> *feedCandidates;
@property (nonatomic, copy) NSString *activeFeedLaneKey;
@property (nonatomic, assign) NSUInteger feedLoadGeneration;
@property (nonatomic, assign) BOOL atriumAllyCountKnown;
@property (nonatomic, assign) NSInteger atriumAllyCount;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;

@end

@implementation TwilightAtriumViewController

- (UIFont *)atriumFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)atriumFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    self.activeLane = TwilightAtriumFeedLaneDiscover;
    self.feedCandidates = @[];
    self.activeFeedLaneKey = @"discover";
    [self stageTwilightAtriumCanvas];
    [self applyAtriumLaneChrome];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self reloadAtriumAllyRequests];
    [self reloadAtriumFeed];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    [self refreshFeedGridHeight];
}

- (NSString *)atriumLaneAPIKey {
    return self.activeLane == TwilightAtriumFeedLaneFavor ? @"favor" : @"discover";
}

#pragma mark - Composition

- (void)stageTwilightAtriumCanvas {
    UIColor *mutedTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
    UIColor *pinkTone = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    CGFloat plateInset = kAtriumFeedPlateInset;

    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    self.atriumScroll = [[UIScrollView alloc] init];
    self.atriumScroll.translatesAutoresizingMaskIntoConstraints = NO;
    self.atriumScroll.showsVerticalScrollIndicator = NO;
    self.atriumScroll.alwaysBounceVertical = YES;
    self.atriumScroll.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentAutomatic;
    self.atriumScroll.backgroundColor = UIColor.clearColor;

    self.atriumCanvas = [[UIView alloc] init];
    self.atriumCanvas.translatesAutoresizingMaskIntoConstraints = NO;
    self.atriumCanvas.backgroundColor = UIColor.clearColor;

    UIImageView *momolinkSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-atrium-momolink-seal"]];
    momolinkSeal.translatesAutoresizingMaskIntoConstraints = NO;
    momolinkSeal.contentMode = UIViewContentModeScaleAspectFit;

    UIButton *signalPlate = [self atriumRoundPlateWithMark:@"twilight-atrium-signal-plate"];
    [signalPlate addTarget:self action:@selector(atriumWorldLaneTouched) forControlEvents:UIControlEventTouchUpInside];
    UIButton *noticePlate = [self atriumRoundPlateWithMark:@"twilight-atrium-notice-plate"];
    [noticePlate addTarget:self action:@selector(atriumSystemNoticeTouched) forControlEvents:UIControlEventTouchUpInside];

    UIButton *referralRibbon = [UIButton buttonWithType:UIButtonTypeCustom];
    referralRibbon.translatesAutoresizingMaskIntoConstraints = NO;
    referralRibbon.adjustsImageWhenHighlighted = NO;
    [referralRibbon setBackgroundImage:[UIImage imageNamed:@"twilight-atrium-referral-ribbon"] forState:UIControlStateNormal];
    [referralRibbon addTarget:self action:@selector(atriumReferralRibbonTouchDown:) forControlEvents:UIControlEventTouchDown];
    [referralRibbon addTarget:self action:@selector(atriumReferralRibbonTouchUp:) forControlEvents:UIControlEventTouchUpInside | UIControlEventTouchUpOutside | UIControlEventTouchCancel];
    [referralRibbon addTarget:self action:@selector(atriumReferralRibbonTouched) forControlEvents:UIControlEventTouchUpInside];

    self.discoverChip = [self atriumLaneChipWithTitle:NSLocalizedString(@"みつける", nil)
                                               glyph:@"twilight-atrium-chip-discover-glyph"
                                                 tag:TwilightAtriumFeedLaneDiscover
                                     laneIsDiscover:YES
                                             caption:&_discoverChipCaption];
    self.favorChip = [self atriumLaneChipWithTitle:NSLocalizedString(@"おすすめ", nil)
                                             glyph:@"twilight-atrium-chip-favor-glyph"
                                               tag:TwilightAtriumFeedLaneFavor
                                   laneIsDiscover:NO
                                           caption:&_favorChipCaption];

    UICollectionViewFlowLayout *feedLayout = [[UICollectionViewFlowLayout alloc] init];
    feedLayout.minimumInteritemSpacing = kAtriumFeedColumnGap;
    feedLayout.minimumLineSpacing = kAtriumFeedRowGap;
    feedLayout.sectionInset = UIEdgeInsetsZero;

    self.feedGrid = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:feedLayout];
    self.feedGrid.translatesAutoresizingMaskIntoConstraints = NO;
    self.feedGrid.backgroundColor = UIColor.clearColor;
    self.feedGrid.scrollEnabled = NO;
    self.feedGrid.clipsToBounds = NO;
    self.feedGrid.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    self.feedGrid.delegate = self;
    self.feedGrid.dataSource = self;
    [self.feedGrid registerClass:[TwilightAtriumFeedCandidateCell class] forCellWithReuseIdentifier:@"TwilightAtriumFeedCandidateCell"];

    self.feedViewport = [[UIView alloc] init];
    self.feedViewport.translatesAutoresizingMaskIntoConstraints = NO;
    self.feedViewport.backgroundColor = UIColor.clearColor;
    self.feedViewport.clipsToBounds = YES;

    self.atriumEmptyPlate = [[UIView alloc] init];
    self.atriumEmptyPlate.translatesAutoresizingMaskIntoConstraints = NO;

    UIImage *emptyVeil = [UIImage imageNamed:@"twilight-atrium-empty-veil"];
    self.emptyMark = [[UIImageView alloc] initWithImage:emptyVeil];
    self.emptyMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyMark.contentMode = UIViewContentModeScaleAspectFit;

    self.emptyHeading = [[UILabel alloc] init];
    self.emptyHeading.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyHeading.text = NSLocalizedString(@"まず友だちを追加してください", nil);
    self.emptyHeading.textColor = UIColor.whiteColor;
    self.emptyHeading.font = [self atriumFaceW7:16.0];
    self.emptyHeading.textAlignment = NSTextAlignmentCenter;
    self.emptyHeading.numberOfLines = 0;

    self.emptyWhisper = [[UILabel alloc] init];
    self.emptyWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyWhisper.numberOfLines = 0;
    self.emptyWhisper.textAlignment = NSTextAlignmentCenter;

    self.allySummonPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.allySummonPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.allySummonPlate.backgroundColor = pinkTone;
    self.allySummonPlate.layer.cornerRadius = 12.0;
    [self.allySummonPlate setTitle:NSLocalizedString(@"＋  友だちを追加", nil) forState:UIControlStateNormal];
    [self.allySummonPlate setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
    self.allySummonPlate.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [self.allySummonPlate addTarget:self action:@selector(atriumFindAllySummonTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.atriumEmptyPlate addSubview:self.emptyMark];
    [self.atriumEmptyPlate addSubview:self.emptyHeading];
    [self.atriumEmptyPlate addSubview:self.emptyWhisper];
    [self.atriumEmptyPlate addSubview:self.allySummonPlate];

    UIStackView *headerRow = [[UIStackView alloc] initWithArrangedSubviews:@[signalPlate, noticePlate]];
    headerRow.translatesAutoresizingMaskIntoConstraints = NO;
    headerRow.axis = UILayoutConstraintAxisHorizontal;
    headerRow.spacing = 20.0;
    headerRow.alignment = UIStackViewAlignmentCenter;

    [self.atriumScroll addSubview:self.atriumCanvas];
    [self.view addSubview:twilightVeil];
    [self.view addSubview:self.atriumScroll];

    [self.atriumCanvas addSubview:momolinkSeal];
    [self.atriumCanvas addSubview:headerRow];
    [self stageAtriumAllyRequestLaneBelow:referralRibbon];

    [self.atriumCanvas addSubview:referralRibbon];
    [self.atriumCanvas addSubview:self.allyRequestLane];
    [self.atriumCanvas addSubview:self.discoverChip];
    [self.atriumCanvas addSubview:self.favorChip];
    [self.atriumCanvas addSubview:self.feedViewport];
    [self.feedViewport addSubview:self.feedGrid];
    [self.feedViewport addSubview:self.atriumEmptyPlate];

    self.feedGridHeightConstraint = [self.feedGrid.heightAnchor constraintEqualToConstant:0.0];
    self.feedViewportHeightConstraint = [self.feedViewport.heightAnchor constraintEqualToConstant:0.0];
    self.canvasBottomToFeedConstraint = [self.atriumCanvas.bottomAnchor constraintEqualToAnchor:self.feedViewport.bottomAnchor constant:kAtriumCanvasTailPad];
    self.canvasBottomToEmptyConstraint = [self.atriumCanvas.bottomAnchor constraintEqualToAnchor:self.feedViewport.bottomAnchor constant:kAtriumEmptyCanvasTailPad];
    self.canvasBottomToFeedConstraint.active = NO;

    UILayoutGuide *twilightSafe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.atriumScroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.atriumScroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.atriumScroll.topAnchor constraintEqualToAnchor:twilightSafe.topAnchor],
        [self.atriumScroll.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor],

        [self.atriumCanvas.leadingAnchor constraintEqualToAnchor:self.atriumScroll.contentLayoutGuide.leadingAnchor],
        [self.atriumCanvas.trailingAnchor constraintEqualToAnchor:self.atriumScroll.contentLayoutGuide.trailingAnchor],
        [self.atriumCanvas.topAnchor constraintEqualToAnchor:self.atriumScroll.contentLayoutGuide.topAnchor],
        [self.atriumCanvas.bottomAnchor constraintEqualToAnchor:self.atriumScroll.contentLayoutGuide.bottomAnchor],
        [self.atriumCanvas.widthAnchor constraintEqualToAnchor:self.atriumScroll.frameLayoutGuide.widthAnchor],
        self.canvasBottomToEmptyConstraint,

        [momolinkSeal.leadingAnchor constraintEqualToAnchor:self.atriumCanvas.leadingAnchor constant:plateInset],
        [momolinkSeal.topAnchor constraintEqualToAnchor:self.atriumCanvas.topAnchor],
        [momolinkSeal.widthAnchor constraintEqualToConstant:158.0],
        [momolinkSeal.heightAnchor constraintEqualToConstant:71.0],

        [headerRow.trailingAnchor constraintEqualToAnchor:self.atriumCanvas.trailingAnchor constant:-plateInset],
        [headerRow.centerYAnchor constraintEqualToAnchor:momolinkSeal.centerYAnchor],

        [signalPlate.widthAnchor constraintEqualToConstant:32.0],
        [signalPlate.heightAnchor constraintEqualToConstant:32.0],
        [noticePlate.widthAnchor constraintEqualToConstant:32.0],
        [noticePlate.heightAnchor constraintEqualToConstant:32.0],

        [referralRibbon.leadingAnchor constraintEqualToAnchor:self.atriumCanvas.leadingAnchor constant:plateInset],
        [referralRibbon.trailingAnchor constraintEqualToAnchor:self.atriumCanvas.trailingAnchor constant:-plateInset],
        [referralRibbon.topAnchor constraintEqualToAnchor:momolinkSeal.bottomAnchor constant:14.0],
        [referralRibbon.heightAnchor constraintEqualToAnchor:referralRibbon.widthAnchor multiplier:460.0 / 706.0],

        self.allyRequestLaneTopConstraint,
        [self.allyRequestLane.leadingAnchor constraintEqualToAnchor:self.atriumCanvas.leadingAnchor constant:plateInset],
        [self.allyRequestLane.trailingAnchor constraintEqualToAnchor:self.atriumCanvas.trailingAnchor constant:-plateInset],

        [self.discoverChip.leadingAnchor constraintEqualToAnchor:self.atriumCanvas.leadingAnchor constant:plateInset],
        [self.discoverChip.topAnchor constraintEqualToAnchor:self.allyRequestLane.bottomAnchor constant:14.0],
        [self.discoverChip.heightAnchor constraintEqualToConstant:36.0],

        [self.favorChip.leadingAnchor constraintEqualToAnchor:self.discoverChip.trailingAnchor constant:10.0],
        [self.favorChip.centerYAnchor constraintEqualToAnchor:self.discoverChip.centerYAnchor],
        [self.favorChip.heightAnchor constraintEqualToConstant:36.0],

        [self.feedViewport.leadingAnchor constraintEqualToAnchor:self.atriumCanvas.leadingAnchor],
        [self.feedViewport.trailingAnchor constraintEqualToAnchor:self.atriumCanvas.trailingAnchor],
        [self.feedViewport.topAnchor constraintEqualToAnchor:self.discoverChip.bottomAnchor constant:14.0],
        self.feedViewportHeightConstraint,

        [self.feedGrid.leadingAnchor constraintEqualToAnchor:self.feedViewport.leadingAnchor constant:plateInset],
        [self.feedGrid.trailingAnchor constraintEqualToAnchor:self.feedViewport.trailingAnchor constant:-plateInset],
        [self.feedGrid.topAnchor constraintEqualToAnchor:self.feedViewport.topAnchor constant:kAtriumFeedFavorOverhang],
        self.feedGridHeightConstraint,

        [self.atriumEmptyPlate.leadingAnchor constraintEqualToAnchor:self.feedViewport.leadingAnchor],
        [self.atriumEmptyPlate.trailingAnchor constraintEqualToAnchor:self.feedViewport.trailingAnchor],
        [self.atriumEmptyPlate.topAnchor constraintEqualToAnchor:self.feedViewport.topAnchor],

        [self.emptyMark.centerXAnchor constraintEqualToAnchor:self.atriumEmptyPlate.centerXAnchor],
        [self.emptyMark.topAnchor constraintEqualToAnchor:self.atriumEmptyPlate.topAnchor constant:62.0],
        [self.emptyMark.widthAnchor constraintEqualToConstant:emptyVeil ? 162.0 : 0.0],
        [self.emptyMark.heightAnchor constraintEqualToConstant:emptyVeil ? 109.0 : 0.0],

        [self.emptyHeading.leadingAnchor constraintEqualToAnchor:self.atriumEmptyPlate.leadingAnchor constant:plateInset],
        [self.emptyHeading.trailingAnchor constraintEqualToAnchor:self.atriumEmptyPlate.trailingAnchor constant:-plateInset],
        [self.emptyHeading.topAnchor constraintEqualToAnchor:self.emptyMark.bottomAnchor constant:14.0],

        [self.emptyWhisper.leadingAnchor constraintEqualToAnchor:self.atriumEmptyPlate.leadingAnchor constant:plateInset],
        [self.emptyWhisper.trailingAnchor constraintEqualToAnchor:self.atriumEmptyPlate.trailingAnchor constant:-plateInset],
        [self.emptyWhisper.topAnchor constraintEqualToAnchor:self.emptyHeading.bottomAnchor constant:13.0],

        [self.allySummonPlate.centerXAnchor constraintEqualToAnchor:self.atriumEmptyPlate.centerXAnchor],
        [self.allySummonPlate.widthAnchor constraintEqualToConstant:169.0],
        [self.allySummonPlate.topAnchor constraintEqualToAnchor:self.emptyWhisper.bottomAnchor constant:29.0],
        [self.allySummonPlate.heightAnchor constraintEqualToConstant:42.0],
        [self.allySummonPlate.bottomAnchor constraintEqualToAnchor:self.atriumEmptyPlate.bottomAnchor constant:-kAtriumEmptyPlateBottomInset]
    ]];

    [self applyAtriumLaneChrome];
    [self applyAtriumEmptyCopy];
    [self applyAtriumFeedPresentation];
    self.feedGrid.hidden = YES;
    self.atriumEmptyPlate.hidden = YES;
    [self installAtriumFeedLanePan];
}

- (void)stageAtriumAllyRequestLaneBelow:(UIView *)anchor {
    UIImageView *requestMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-atrium-ally-request-mark"]];
    requestMark.translatesAutoresizingMaskIntoConstraints = NO;
    requestMark.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *requestTitle = [[UILabel alloc] init];
    requestTitle.translatesAutoresizingMaskIntoConstraints = NO;
    requestTitle.text = NSLocalizedString(@"友達リクエスト", nil);
    requestTitle.textColor = UIColor.whiteColor;
    requestTitle.font = [self atriumFaceW7:16.0];

    UIImageView *requestArrow = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-atrium-ally-request-arrow"]];
    requestArrow.translatesAutoresizingMaskIntoConstraints = NO;
    requestArrow.contentMode = UIViewContentModeScaleAspectFit;

    UIView *headingSpacer = [[UIView alloc] init];
    headingSpacer.translatesAutoresizingMaskIntoConstraints = NO;
    [headingSpacer setContentHuggingPriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];

    UIStackView *headingRow = [[UIStackView alloc] initWithArrangedSubviews:@[requestMark, requestTitle, headingSpacer, requestArrow]];
    headingRow.translatesAutoresizingMaskIntoConstraints = NO;
    headingRow.axis = UILayoutConstraintAxisHorizontal;
    headingRow.alignment = UIStackViewAlignmentCenter;
    headingRow.spacing = 8.0;
    headingRow.userInteractionEnabled = YES;
    UITapGestureRecognizer *headingTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(allyRequestLaneTouched)];
    [headingRow addGestureRecognizer:headingTap];
    self.allyRequestHeading = headingRow;

    UIImage *veilImage = [UIImage imageNamed:@"twilight-atrium-ally-request-veil"];
    if (veilImage) {
        veilImage = [veilImage resizableImageWithCapInsets:UIEdgeInsetsMake(16.0, 16.0, 96.0, 100.0) resizingMode:UIImageResizingModeStretch];
    }
    UIImageView *veil = [[UIImageView alloc] initWithImage:veilImage];
    veil.translatesAutoresizingMaskIntoConstraints = NO;
    veil.contentMode = UIViewContentModeScaleToFill;

    self.allyRequestRows = [[UIStackView alloc] init];
    self.allyRequestRows.translatesAutoresizingMaskIntoConstraints = NO;
    self.allyRequestRows.axis = UILayoutConstraintAxisVertical;
    self.allyRequestRows.spacing = 10.0;

    UIView *card = [[UIView alloc] init];
    card.translatesAutoresizingMaskIntoConstraints = NO;
    card.clipsToBounds = YES;
    card.layer.cornerRadius = 22.0;
    [card addSubview:veil];
    [card addSubview:self.allyRequestRows];
    self.allyRequestCard = card;

    [NSLayoutConstraint activateConstraints:@[
        [requestMark.widthAnchor constraintEqualToConstant:24.0],
        [requestMark.heightAnchor constraintEqualToConstant:24.0],
        [requestArrow.widthAnchor constraintEqualToConstant:13.5],
        [requestArrow.heightAnchor constraintEqualToConstant:13.0],
        [veil.leadingAnchor constraintEqualToAnchor:card.leadingAnchor],
        [veil.trailingAnchor constraintEqualToAnchor:card.trailingAnchor],
        [veil.topAnchor constraintEqualToAnchor:card.topAnchor],
        [veil.bottomAnchor constraintEqualToAnchor:card.bottomAnchor],
        [self.allyRequestRows.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:13.0],
        [self.allyRequestRows.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-12.0],
        [self.allyRequestRows.topAnchor constraintEqualToAnchor:card.topAnchor constant:13.0],
        [self.allyRequestRows.bottomAnchor constraintEqualToAnchor:card.bottomAnchor constant:-14.0]
    ]];

    self.allyRequestLane = [[UIStackView alloc] initWithArrangedSubviews:@[headingRow, card]];
    self.allyRequestLane.translatesAutoresizingMaskIntoConstraints = NO;
    self.allyRequestLane.axis = UILayoutConstraintAxisVertical;
    self.allyRequestLane.spacing = 10.0;
    headingRow.hidden = YES;
    card.hidden = YES;
    self.allyRequestLaneTopConstraint = [self.allyRequestLane.topAnchor constraintEqualToAnchor:anchor.bottomAnchor];
}

- (UIView *)allyRequestRowWithWhisper:(NSString *)whisper portrait:(NSString *)portrait {
    UIView *bubble = [[UIView alloc] init];
    bubble.translatesAutoresizingMaskIntoConstraints = NO;
    bubble.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.10];
    bubble.layer.cornerRadius = 13.0;
    bubble.clipsToBounds = YES;
    [bubble setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];

    UIImageView *portraitMark = [[UIImageView alloc] init];
    portraitMark.translatesAutoresizingMaskIntoConstraints = NO;
    portraitMark.contentMode = UIViewContentModeScaleAspectFill;
    portraitMark.clipsToBounds = YES;
    portraitMark.layer.cornerRadius = 13.0;
    portraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];
    [TwilightRemotePortrait applyPortraitURL:portrait toImageView:portraitMark];

    UILabel *whisperLabel = [[UILabel alloc] init];
    whisperLabel.translatesAutoresizingMaskIntoConstraints = NO;
    whisperLabel.text = whisper;
    whisperLabel.textColor = UIColor.whiteColor;
    whisperLabel.font = [self atriumFaceW5:12.0];
    whisperLabel.numberOfLines = 1;
    whisperLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    [whisperLabel setContentCompressionResistancePriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];

    [bubble addSubview:portraitMark];
    [bubble addSubview:whisperLabel];

    [NSLayoutConstraint activateConstraints:@[
        [bubble.heightAnchor constraintEqualToConstant:26.0],

        [portraitMark.leadingAnchor constraintEqualToAnchor:bubble.leadingAnchor],
        [portraitMark.centerYAnchor constraintEqualToAnchor:bubble.centerYAnchor],
        [portraitMark.widthAnchor constraintEqualToConstant:26.0],
        [portraitMark.heightAnchor constraintEqualToConstant:26.0],

        [whisperLabel.leadingAnchor constraintEqualToAnchor:portraitMark.trailingAnchor constant:8.0],
        [whisperLabel.trailingAnchor constraintEqualToAnchor:bubble.trailingAnchor constant:-12.0],
        [whisperLabel.centerYAnchor constraintEqualToAnchor:bubble.centerYAnchor]
    ]];
    return bubble;
}

- (UIView *)allyRequestApprovedNote {
    UILabel *note = [[UILabel alloc] init];
    note.translatesAutoresizingMaskIntoConstraints = NO;
    note.text = NSLocalizedString(@"リクエストを承認しました", nil);
    note.textColor = UIColor.whiteColor;
    note.font = [self atriumFaceW5:13.0];
    note.numberOfLines = 1;
    note.textAlignment = NSTextAlignmentCenter;
    return note;
}

- (void)applyAtriumAllyRequests:(NSArray<NSDictionary *> *)requests approved:(BOOL)approved {
    for (UIView *row in self.allyRequestRows.arrangedSubviews) {
        [self.allyRequestRows removeArrangedSubview:row];
        [row removeFromSuperview];
    }
    if (requests.count == 0) {
        self.allyRequestHeading.hidden = YES;
        self.allyRequestCard.hidden = YES;
        self.allyRequestLaneTopConstraint.constant = 0.0;
        return;
    }
    self.allyRequestRows.alignment = approved ? UIStackViewAlignmentFill : UIStackViewAlignmentLeading;
    if (approved) {
        [self.allyRequestRows addArrangedSubview:[self allyRequestApprovedNote]];
    } else {
        NSUInteger shown = 0;
        for (NSDictionary *item in requests) {
            if (shown >= 3) {
                break;
            }
            NSString *whisper = [item[@"whisper"] isKindOfClass:[NSString class]] ? item[@"whisper"] : @"";
            NSString *portrait = [item[@"portrait"] isKindOfClass:[NSString class]] ? item[@"portrait"] : @"";
            if (whisper.length == 0) {
                continue;
            }
            UIView *row = [self allyRequestRowWithWhisper:whisper portrait:portrait];
            [self.allyRequestRows addArrangedSubview:row];
            [row.widthAnchor constraintLessThanOrEqualToAnchor:self.allyRequestRows.widthAnchor].active = YES;
            shown += 1;
        }
    }
    BOOL visible = self.allyRequestRows.arrangedSubviews.count > 0;
    self.allyRequestHeading.hidden = !visible;
    self.allyRequestCard.hidden = !visible;
    self.allyRequestLaneTopConstraint.constant = visible ? 14.0 : 0.0;
}

- (void)allyRequestLaneTouched {
    if (self.allyRequestHeading.hidden) {
        return;
    }
    TwilightAllyRequestLaneViewController *lane = [[TwilightAllyRequestLaneViewController alloc] init];
    [self.navigationController pushViewController:lane animated:YES];
}

- (void)reloadAtriumAllyRequests {
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        [self applyAtriumAllyRequests:@[] approved:NO];
        return;
    }
    [[TwilightParlorReach shared] fetchAtriumAllyRequestsWithCompletion:^(NSArray<NSDictionary *> *requests, BOOL approved, NSError *error) {
        if (error) {
            [self applyAtriumAllyRequests:@[] approved:NO];
            return;
        }
        [self applyAtriumAllyRequests:requests ?: @[] approved:approved];
    }];
}

- (void)installAtriumFeedLanePan {
    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(atriumFeedLanePanned:)];
    pan.delegate = self;
    pan.cancelsTouchesInView = NO;
    [self.atriumCanvas addGestureRecognizer:pan];
    self.feedLanePan = pan;
}

- (UIButton *)atriumRoundPlateWithMark:(NSString *)markName {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    [plate setImage:[UIImage imageNamed:markName] forState:UIControlStateNormal];
    plate.imageView.contentMode = UIViewContentModeScaleAspectFit;
    return plate;
}

- (TwilightAtriumLaneChip *)atriumLaneChipWithTitle:(NSString *)title
                                              glyph:(NSString *)glyphName
                                                tag:(NSInteger)tag
                                    laneIsDiscover:(BOOL)laneIsDiscover
                                            caption:(UILabel * __strong *)captionOut {
    TwilightAtriumLaneChip *chip = [[TwilightAtriumLaneChip alloc] init];
    chip.laneIsDiscover = laneIsDiscover;
    chip.translatesAutoresizingMaskIntoConstraints = NO;
    chip.tag = tag;
    [chip setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [chip setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [chip addTarget:self action:@selector(atriumLaneChipTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIImageView *glyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:glyphName]];
    glyph.translatesAutoresizingMaskIntoConstraints = NO;
    glyph.contentMode = UIViewContentModeScaleAspectFit;
    glyph.userInteractionEnabled = NO;

    UILabel *caption = [[UILabel alloc] init];
    caption.translatesAutoresizingMaskIntoConstraints = NO;
    caption.text = title;
    caption.font = [self atriumFaceW7:13.0];
    caption.numberOfLines = 1;
    caption.userInteractionEnabled = NO;
    if (captionOut) {
        *captionOut = caption;
    }

    UIStackView *lanePlateRow = [[UIStackView alloc] initWithArrangedSubviews:@[glyph, caption]];
    lanePlateRow.translatesAutoresizingMaskIntoConstraints = NO;
    lanePlateRow.axis = UILayoutConstraintAxisHorizontal;
    lanePlateRow.spacing = 6.0;
    lanePlateRow.alignment = UIStackViewAlignmentCenter;
    lanePlateRow.userInteractionEnabled = NO;
    chip.lanePlateRow = lanePlateRow;

    [chip addSubview:lanePlateRow];
    [NSLayoutConstraint activateConstraints:@[
        [lanePlateRow.leadingAnchor constraintEqualToAnchor:chip.leadingAnchor constant:12.0],
        [lanePlateRow.trailingAnchor constraintEqualToAnchor:chip.trailingAnchor constant:-14.0],
        [lanePlateRow.centerYAnchor constraintEqualToAnchor:chip.centerYAnchor],

        [glyph.widthAnchor constraintEqualToConstant:21.0],
        [glyph.heightAnchor constraintEqualToConstant:21.0]
    ]];
    return chip;
}

- (void)applyAtriumLaneChrome {
    BOOL discoverLit = self.activeLane == TwilightAtriumFeedLaneDiscover;
    self.discoverChip.laneLit = discoverLit;
    self.favorChip.laneLit = !discoverLit;
    self.discoverChipCaption.textColor = UIColor.whiteColor;
    self.favorChipCaption.textColor = UIColor.whiteColor;
}

- (void)applyAtriumEmptyCopy {
    UIColor *mutedTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
    NSMutableParagraphStyle *emptyParagraph = [[NSMutableParagraphStyle alloc] init];
    emptyParagraph.lineSpacing = 6.0;
    emptyParagraph.alignment = NSTextAlignmentCenter;

    if (self.activeLane == TwilightAtriumFeedLaneFavor) {
        self.emptyHeading.text = NSLocalizedString(@"まだおすすめはありません", nil);
        self.emptyWhisper.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"友だちからのおすすめが届くと、ここに表示されます。", nil) attributes:@{
            NSFontAttributeName: [self atriumFaceW5:12.0],
            NSForegroundColorAttributeName: mutedTone,
            NSParagraphStyleAttributeName: emptyParagraph
        }];
        self.allySummonPlate.hidden = YES;
    } else {
        self.emptyHeading.text = NSLocalizedString(@"まず友だちを追加してください", nil);
        self.emptyWhisper.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"紹介するには、縁評価の友だちが\n少なくとも2人必要です。", nil) attributes:@{
            NSFontAttributeName: [self atriumFaceW5:12.0],
            NSForegroundColorAttributeName: mutedTone,
            NSParagraphStyleAttributeName: emptyParagraph
        }];
        self.allySummonPlate.hidden = NO;
    }
}

- (CGFloat)atriumFeedCardWidth {
    CGFloat canvasWidth = self.view.bounds.size.width;
    if (canvasWidth < 1.0) {
        canvasWidth = UIScreen.mainScreen.bounds.size.width;
    }
    return floor((canvasWidth - kAtriumFeedPlateInset * 2.0 - kAtriumFeedColumnGap) / 2.0);
}

- (CGFloat)atriumFeedCardHeight {
    return floor([self atriumFeedCardWidth] * kAtriumFeedCardAspect);
}

- (CGFloat)atriumFeedHeightForCandidateCount:(NSInteger)count {
    if (count <= 0) {
        return 0.0;
    }
    NSInteger rows = (count + 1) / 2;
    return (CGFloat)rows * [self atriumFeedCardHeight] + (CGFloat)(rows - 1) * kAtriumFeedRowGap;
}

- (CGFloat)atriumEmptyPlateHeight {
    CGFloat width = self.feedViewport.bounds.size.width;
    if (width < 1.0) {
        width = self.view.bounds.size.width;
    }
    if (width < 1.0) {
        width = UIScreen.mainScreen.bounds.size.width;
    }
    CGSize fit = [self.atriumEmptyPlate systemLayoutSizeFittingSize:CGSizeMake(width, UILayoutFittingCompressedSize.height)
                                      withHorizontalFittingPriority:UILayoutPriorityRequired
                                            verticalFittingPriority:UILayoutPriorityFittingSizeLevel];
    return ceil(fit.height);
}

- (void)refreshFeedGridHeight {
    if (self.laneSlideSnapshot) {
        return;
    }
    NSInteger count = self.feedCandidates.count;
    if (count == 0) {
        self.feedGridHeightConstraint.constant = 0.0;
        self.feedViewportHeightConstraint.constant = [self atriumEmptyPlateHeight];
        return;
    }
    CGFloat layoutHeight = [self atriumFeedHeightForCandidateCount:count];
    self.feedGridHeightConstraint.constant = layoutHeight;
    self.feedViewportHeightConstraint.constant = layoutHeight + kAtriumFeedFavorOverhang;
}

- (NSArray<TwilightAtriumFeedCandidateRecord *> *)cachedCandidatesForLane:(TwilightAtriumFeedLane)lane {
    return lane == TwilightAtriumFeedLaneFavor ? (self.favorFeedCandidates ?: @[]) : (self.discoverFeedCandidates ?: @[]);
}

- (BOOL)feedReadyForLane:(TwilightAtriumFeedLane)lane {
    return lane == TwilightAtriumFeedLaneFavor ? self.favorFeedReady : self.discoverFeedReady;
}

- (void)storeFeedCandidates:(NSArray<TwilightAtriumFeedCandidateRecord *> *)candidates forLaneKey:(NSString *)laneKey {
    if ([laneKey isEqualToString:@"favor"]) {
        self.favorFeedCandidates = candidates;
        self.favorFeedReady = YES;
        return;
    }
    self.discoverFeedCandidates = candidates;
    self.discoverFeedReady = YES;
}

- (void)applyAtriumFeedPresentation {
    BOOL hasCandidates = self.feedCandidates.count > 0;
    self.feedGrid.hidden = !hasCandidates;
    self.atriumEmptyPlate.hidden = hasCandidates;
    self.canvasBottomToFeedConstraint.active = hasCandidates;
    self.canvasBottomToEmptyConstraint.active = !hasCandidates;
    [self.feedGrid reloadData];
    [self.feedGrid layoutIfNeeded];
    if (!self.laneSlideSnapshot) {
        [self refreshFeedGridHeight];
    }
    [self.view setNeedsLayout];
    [self.view layoutIfNeeded];
}

#pragma mark - Feed

- (void)presentAtriumFeedLoadVeil {
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
    }
    [self.moeLoadVeil coverHostView:self.view];
}

- (void)liftAtriumFeedLoadVeil {
    [self.moeLoadVeil liftCover];
}

- (void)requestAtriumFeedForViewerMark:(NSString *)viewerMark
                                   lane:(NSString *)lane
                             generation:(NSUInteger)generation {
    [[TwilightParlorReach shared] fetchAtriumFeedForViewerMark:viewerMark lane:lane completion:^(NSString *responseLane, NSArray<TwilightAtriumFeedCandidateRecord *> *candidates, NSError *error) {
        if (generation != self.feedLoadGeneration) {
            return;
        }
        NSString *laneKey = responseLane.length > 0 ? responseLane : lane;
        NSArray<TwilightAtriumFeedCandidateRecord *> *parsed = @[];
        if (error) {
            NSLog(@"[AtriumFeed] load error: %@", error.localizedDescription);
        } else {
            parsed = candidates ?: @[];
        }
        void (^reveal)(void) = ^{
            if (generation != self.feedLoadGeneration) {
                return;
            }
            [self liftAtriumFeedLoadVeil];
            self.inFlightFeedLane = nil;
            BOOL showingLane = [laneKey isEqualToString:[self atriumLaneAPIKey]];
            if (!error) {
                if (showingLane) {
                    self.activeFeedLaneKey = laneKey;
                }
                [self storeFeedCandidates:parsed forLaneKey:laneKey];
            }
            if (showingLane) {
                self.feedCandidates = [self cachedCandidatesForLane:self.activeLane];
                if (!error && self.feedCandidates.count == 0) {
                    self.feedCandidates = parsed;
                }
                [self applyAtriumFeedPresentation];
            }
            if (!self.laneSlideSnapshot) {
                [self prefetchInactiveAtriumLane];
            }
        };
        if (!self.moeLoadVeil.superview) {
            reveal();
            return;
        }
        [self.moeLoadVeil performAfterMinimumCoverInterval:1.0 continuation:reveal];
    }];
}

- (void)reloadAtriumFeed {
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (viewerMark.length == 0) {
        [self liftAtriumFeedLoadVeil];
        self.feedCandidates = @[];
        [self applyAtriumFeedPresentation];
        return;
    }
    NSString *lane = [self atriumLaneAPIKey];
    self.inFlightFeedLane = lane;
    NSUInteger generation = ++self.feedLoadGeneration;
    if (self.feedCandidates.count > 0) {
        [self requestAtriumFeedForViewerMark:viewerMark lane:lane generation:generation];
        return;
    }
    BOOL keepEmptyPlate = self.atriumAllyCountKnown && self.atriumAllyCount < 2;
    if (!keepEmptyPlate) {
        self.feedGrid.hidden = YES;
        self.atriumEmptyPlate.hidden = YES;
    }
    [[TwilightParlorReach shared] fetchCircleAlliesForLedgerMark:viewerMark completion:^(NSDictionary *payload, NSError *error) {
        if (generation != self.feedLoadGeneration) {
            return;
        }
        NSArray *rawAllies = [payload[@"allies"] isKindOfClass:[NSArray class]] ? payload[@"allies"] : nil;
        BOOL counted = !error && rawAllies != nil;
        if (counted) {
            self.atriumAllyCountKnown = YES;
            self.atriumAllyCount = (NSInteger)rawAllies.count;
        }
        if (counted && rawAllies.count < 2) {
            [self liftAtriumFeedLoadVeil];
            self.inFlightFeedLane = nil;
            self.discoverFeedCandidates = @[];
            self.favorFeedCandidates = @[];
            self.discoverFeedReady = YES;
            self.favorFeedReady = YES;
            self.feedCandidates = @[];
            [self applyAtriumFeedPresentation];
            return;
        }
        [self presentAtriumFeedLoadVeil];
        [self requestAtriumFeedForViewerMark:viewerMark lane:lane generation:generation];
    }];
}

#pragma mark - Interaction

- (void)atriumReferralRibbonTouchDown:(UIButton *)sender {
    [UIView animateWithDuration:0.12 animations:^{
        sender.alpha = 0.72;
        sender.transform = CGAffineTransformMakeScale(0.98, 0.98);
    }];
}

- (void)atriumReferralRibbonTouchUp:(UIButton *)sender {
    [UIView animateWithDuration:0.12 animations:^{
        sender.alpha = 1.0;
        sender.transform = CGAffineTransformIdentity;
    }];
}

- (void)atriumReferralRibbonTouched {
    NSURL *siteURL = [NSURL URLWithString:@"https://www.momometglow.store/"];
    if (!siteURL) {
        return;
    }
    [UIApplication.sharedApplication openURL:siteURL options:@{} completionHandler:nil];
}

- (void)atriumWorldLaneTouched {
    TwilightWorldLaneViewController *worldLane = [[TwilightWorldLaneViewController alloc] init];
    [self.navigationController pushViewController:worldLane animated:YES];
}

- (void)atriumSystemNoticeTouched {
    TwilightSystemNoticeViewController *noticeLane = [[TwilightSystemNoticeViewController alloc] init];
    [self.navigationController pushViewController:noticeLane animated:YES];
}

- (void)atriumFindAllySummonTouched {
    TwilightCircleFindAllyViewController *findAlly = [[TwilightCircleFindAllyViewController alloc] init];
    [self.navigationController pushViewController:findAlly animated:YES];
}

- (void)setLiveFeedTranslation:(CGFloat)translation {
    CGAffineTransform shift = CGAffineTransformMakeTranslation(translation, 0.0);
    self.feedGrid.transform = shift;
    self.atriumEmptyPlate.transform = shift;
}

- (CGFloat)feedPageWidth {
    CGFloat width = self.feedViewport.bounds.size.width;
    if (width < 1.0) {
        width = self.view.bounds.size.width;
    }
    return width;
}

- (void)prefetchInactiveAtriumLane {
    if (self.laneSlideSnapshot || self.inFlightFeedLane.length > 0) {
        return;
    }
    if (self.atriumAllyCountKnown && self.atriumAllyCount < 2) {
        return;
    }
    TwilightAtriumFeedLane other = self.activeLane == TwilightAtriumFeedLaneDiscover ? TwilightAtriumFeedLaneFavor : TwilightAtriumFeedLaneDiscover;
    if ([self feedReadyForLane:other]) {
        return;
    }
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (viewerMark.length == 0) {
        return;
    }
    NSString *lane = other == TwilightAtriumFeedLaneFavor ? @"favor" : @"discover";
    self.inFlightFeedLane = lane;
    NSUInteger generation = ++self.feedLoadGeneration;
    [self requestAtriumFeedForViewerMark:viewerMark lane:lane generation:generation];
}

- (BOOL)beginLaneSlideToward:(TwilightAtriumFeedLane)lane {
    if (lane == self.activeLane || self.laneSlideSnapshot) {
        return NO;
    }
    [self.view layoutIfNeeded];
    CGFloat width = [self feedPageWidth];
    if (width < 1.0) {
        return NO;
    }
    UIView *snapshot = [self.feedViewport snapshotViewAfterScreenUpdates:NO];
    if (!snapshot) {
        return NO;
    }
    CGFloat outgoingHeight = self.feedViewportHeightConstraint.constant;
    snapshot.frame = CGRectMake(0.0, 0.0, width, MAX(outgoingHeight, 1.0));
    [self.feedViewport addSubview:snapshot];
    self.laneSlideSnapshot = snapshot;
    self.laneSlideOrigin = self.activeLane;
    self.laneSlideTarget = lane;
    self.laneSlideWidth = width;
    self.activeLane = lane;
    [self applyAtriumLaneChrome];
    [self applyAtriumEmptyCopy];
    self.feedCandidates = [self cachedCandidatesForLane:lane];
    [self applyAtriumFeedPresentation];
    if (self.feedCandidates.count == 0) {
        self.feedGridHeightConstraint.constant = 0.0;
    } else {
        self.feedGridHeightConstraint.constant = [self atriumFeedHeightForCandidateCount:self.feedCandidates.count];
    }
    CGFloat incomingHeight = self.feedCandidates.count > 0 ? self.feedGridHeightConstraint.constant + kAtriumFeedFavorOverhang : [self atriumEmptyPlateHeight];
    self.feedViewportHeightConstraint.constant = MAX(outgoingHeight, incomingHeight);
    [self.feedViewport layoutIfNeeded];
    CGFloat incomingOrigin = lane == TwilightAtriumFeedLaneFavor ? width : -width;
    [self setLiveFeedTranslation:incomingOrigin];
    return YES;
}

- (void)applyLaneSlideProgress:(CGFloat)translation {
    CGFloat width = self.laneSlideWidth;
    CGFloat dx = translation;
    if (self.laneSlideTarget == TwilightAtriumFeedLaneFavor) {
        dx = MIN(0.0, MAX(-width, translation));
    } else {
        dx = MAX(0.0, MIN(width, translation));
    }
    self.laneSlideSnapshot.transform = CGAffineTransformMakeTranslation(dx, 0.0);
    CGFloat incomingOrigin = self.laneSlideTarget == TwilightAtriumFeedLaneFavor ? width : -width;
    [self setLiveFeedTranslation:incomingOrigin + dx];
}

- (void)finishLaneSlideCommitted:(BOOL)committed {
    [self.laneSlideSnapshot removeFromSuperview];
    self.laneSlideSnapshot = nil;
    [self setLiveFeedTranslation:0.0];
    if (!committed) {
        self.activeLane = self.laneSlideOrigin;
        self.feedCandidates = [self cachedCandidatesForLane:self.activeLane];
        [self applyAtriumLaneChrome];
        [self applyAtriumEmptyCopy];
        [self applyAtriumFeedPresentation];
        return;
    }
    [self refreshFeedGridHeight];
    NSString *laneKey = [self atriumLaneAPIKey];
    if ([self feedReadyForLane:self.activeLane]) {
        [self prefetchInactiveAtriumLane];
        return;
    }
    if ([self.inFlightFeedLane isEqualToString:laneKey]) {
        return;
    }
    [self reloadAtriumFeed];
}

- (void)selectAtriumLane:(TwilightAtriumFeedLane)lane {
    if (lane == self.activeLane || self.laneSlideSnapshot) {
        return;
    }
    if (![self beginLaneSlideToward:lane]) {
        return;
    }
    [self.feedViewport layoutIfNeeded];
    CGFloat endX = lane == TwilightAtriumFeedLaneFavor ? -self.laneSlideWidth : self.laneSlideWidth;
    [UIView animateWithDuration:0.34 delay:0.0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        [self applyLaneSlideProgress:endX];
    } completion:^(BOOL finished) {
        [self finishLaneSlideCommitted:YES];
    }];
}

- (void)atriumLaneChipTouched:(TwilightAtriumLaneChip *)sender {
    [self selectAtriumLane:(TwilightAtriumFeedLane)sender.tag];
}

- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer {
    if (gestureRecognizer != self.feedLanePan) {
        return YES;
    }
    if (self.laneSlideSnapshot) {
        return NO;
    }
    UIPanGestureRecognizer *pan = self.feedLanePan;
    CGPoint location = [pan locationInView:self.atriumCanvas];
    if (location.y < CGRectGetMinY(self.feedViewport.frame)) {
        return NO;
    }
    CGPoint velocity = [pan velocityInView:self.atriumCanvas];
    return fabs(velocity.x) > fabs(velocity.y) * 1.2 && fabs(velocity.x) > 40.0;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer {
    return gestureRecognizer == self.feedLanePan && otherGestureRecognizer == self.atriumScroll.panGestureRecognizer;
}

- (void)atriumFeedLanePanned:(UIPanGestureRecognizer *)pan {
    CGPoint translation = [pan translationInView:self.feedViewport];
    if (pan.state == UIGestureRecognizerStateChanged) {
        if (!self.laneSlideSnapshot) {
            if (fabs(translation.x) < 8.0) {
                return;
            }
            TwilightAtriumFeedLane target = translation.x < 0.0 ? TwilightAtriumFeedLaneFavor : TwilightAtriumFeedLaneDiscover;
            if (target == self.activeLane || ![self beginLaneSlideToward:target]) {
                return;
            }
        }
        [self applyLaneSlideProgress:translation.x];
        return;
    }
    if (pan.state != UIGestureRecognizerStateEnded && pan.state != UIGestureRecognizerStateCancelled && pan.state != UIGestureRecognizerStateFailed) {
        return;
    }
    if (!self.laneSlideSnapshot) {
        return;
    }
    CGFloat width = self.laneSlideWidth;
    CGPoint velocity = [pan velocityInView:self.feedViewport];
    BOOL commit = NO;
    if (self.laneSlideTarget == TwilightAtriumFeedLaneFavor) {
        commit = translation.x < -width * 0.28 || velocity.x < -700.0;
    } else {
        commit = translation.x > width * 0.28 || velocity.x > 700.0;
    }
    if (pan.state != UIGestureRecognizerStateEnded) {
        commit = NO;
    }
    CGFloat endX = 0.0;
    if (commit) {
        endX = self.laneSlideTarget == TwilightAtriumFeedLaneFavor ? -width : width;
    }
    [UIView animateWithDuration:0.28 delay:0.0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        [self applyLaneSlideProgress:endX];
    } completion:^(BOOL finished) {
        [self finishLaneSlideCommitted:commit];
    }];
}

#pragma mark - UICollectionView

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.feedCandidates.count;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    TwilightAtriumFeedCandidateCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TwilightAtriumFeedCandidateCell" forIndexPath:indexPath];
    TwilightAtriumFeedCandidateRecord *candidate = self.feedCandidates[indexPath.item];
    [cell applyCandidate:candidate lane:[self atriumLaneAPIKey]];
    return cell;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    return CGSizeMake([self atriumFeedCardWidth], [self atriumFeedCardHeight]);
}

- (void)presentAtriumFeedAlert:(NSString *)message {
    if (message.length == 0) {
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    [collectionView deselectItemAtIndexPath:indexPath animated:YES];
    TwilightAtriumFeedCandidateRecord *candidate = self.feedCandidates[indexPath.item];
    if (candidate.ledgerMark.length == 0) {
        return;
    }
    NSString *viewer = [[TwilightParlorReach shared] activeLedgerMark];
    [[TwilightParlorReach shared] fetchAtriumSignalsForParlorMark:candidate.ledgerMark
                                                 viewerLedgerMark:viewer
                                                       completion:^(NSArray<TwilightAtriumSignalRecord *> *signals, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (error) {
                [self presentAtriumFeedAlert:error.localizedDescription ?: NSLocalizedString(@"投稿を読み込めませんでした。", nil)];
                return;
            }
            TwilightAtriumSignalRecord *signal = [TwilightAtriumFeedCandidateRecord preferredIcebreakSignalFromSignals:signals];
            if (!signal) {
                [self presentAtriumFeedAlert:NSLocalizedString(@"まだ投稿がありません。", nil)];
                return;
            }
            [candidate applyFeedRecommendationContextToSignal:signal];
            TwilightExploreSignalDetailViewController *detail = [[TwilightExploreSignalDetailViewController alloc] initWithSignalRecord:signal];
            [self.navigationController pushViewController:detail animated:YES];
        });
    }];
}

@end
