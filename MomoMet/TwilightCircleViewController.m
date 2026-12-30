#import "TwilightCircleViewController.h"
#import "TwilightCircleFindAllyViewController.h"
#import "TwilightCircleMomentsSignalCell.h"
#import "TwilightCircleSignalDetailViewController.h"
#import "TwilightCircleAllyProfileViewController.h"
#import "TwilightCircleAllyIntroKindSheetViewController.h"
#import "TwilightCircleMomentsComposeViewController.h"
#import "KinshipInviteViewController.h"
#import "TwilightCircleNameSearchViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorPeerModeration.h"
#import "TwilightSignalMotionPlayerViewController.h"
#import "TwilightCircleAllyRecord.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightRemotePortrait.h"
#import "TwilightSystemNoticeViewController.h"
#import "TwilightCircleIntroHueLegendViewController.h"
#import "MoeLoadGifVeil.h"

static NSString *TwilightCircleSystemNoticeBadgeClearedKey(NSString *ledgerMark) {
    return [NSString stringWithFormat:@"twilight.circle.systemNoticeBadgeCleared.%@", ledgerMark ?: @""];
}

static NSString *TwilightCircleIntroHueLegendSeenKey(NSString *ledgerMark) {
    return [NSString stringWithFormat:@"twilight.circle.introHueLegendSeen.%@", ledgerMark ?: @""];
}

static UIColor *TwilightCirclePinkTone(void) {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

static UIColor *TwilightCircleMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
}

static UIColor *TwilightCircleIntroPlateTone(NSString *introKind) {
    if ([introKind isEqualToString:@"priority"]) {
        return [UIColor colorWithRed:0x17 / 255.0 green:0xC5 / 255.0 blue:0x96 / 255.0 alpha:1.0];
    }
    if ([introKind isEqualToString:@"ordinary"]) {
        return [UIColor colorWithRed:0xFF / 255.0 green:0xC4 / 255.0 blue:0x00 / 255.0 alpha:1.0];
    }
    return [UIColor colorWithRed:0xFF / 255.0 green:0x4B / 255.0 blue:0x55 / 255.0 alpha:1.0];
}

static CGFloat const kTwilightCircleAllyPortraitRingInnerRatio = 130.0 / 138.0;
static CGFloat const kTwilightCircleAllyPortraitSize = 69.0;
static CGFloat const kTwilightCircleAllyPortraitInset = 10.0;
static CGFloat const kTwilightCircleAllyNameTopInset = 18.0;
static CGFloat const kTwilightCircleAllyNameLeadingGap = 13.0;
static CGFloat const kTwilightCircleAllyNameHeight = 18.0;
static CGFloat const kTwilightCircleAllyKinshipSize = 15.0;
static CGFloat const kTwilightCircleAllyKinshipLeadingGap = 7.0;
static CGFloat const kTwilightCircleAllyIntroPlateHeight = 23.0;
static CGFloat const kTwilightCircleAllyIntroPlateTopGap = 12.0;
static CGFloat const kTwilightCircleAllyIntroGlyphSize = 17.0;
static CGFloat const kTwilightCircleAllyIntroLabelSize = 11.0;
static CGFloat const kTwilightCircleAllyIntroChevronWidth = 5.5;
static CGFloat const kTwilightCircleAllyIntroChevronHeight = 9.5;
static CGFloat const kTwilightCircleAllyIntroPlateHorizontalInset = 8.0;

static CGFloat const kTwilightCircleAllyCardHeight = 93.0;
static CGFloat const kTwilightCircleAllyRowSpacing = 10.0;
static CGFloat const kTwilightCircleAllyRowHeight = kTwilightCircleAllyCardHeight + kTwilightCircleAllyRowSpacing;

static CGFloat const kTwilightCircleTabTitleSelectedSize = 19.0;
static CGFloat const kTwilightCircleTabTitleNormalSize = 15.0;
static CGFloat const kTwilightCircleTabTitleStrokeWidth = -5.0;

static UIFont *TwilightCircleTabFace(CGFloat size) {
    UIFont *face = [UIFont fontWithName:@"Hiragino Sans" size:size];
    if (!face) {
        face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    }
    if (!face) {
        face = [UIFont systemFontOfSize:size weight:UIFontWeightBold];
    }
    return face;
}

static NSArray *TwilightCircleTabTitleGradientColors(void) {
    return @[
        (id)[UIColor colorWithRed:0x2F / 255.0 green:0x72 / 255.0 blue:0xFF / 255.0 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:0x8A / 255.0 green:0x42 / 255.0 blue:0xFF / 255.0 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:0xFF / 255.0 green:0x3A / 255.0 blue:0x9E / 255.0 alpha:1.0].CGColor
    ];
}

static NSArray<NSNumber *> *TwilightCircleTabTitleGradientLocations(void) {
    return @[ @0.0, @0.38, @1.0 ];
}

@interface TwilightCircleGradientStrokeLabel : UILabel
@end

@implementation TwilightCircleGradientStrokeLabel {
    CAGradientLayer *_gradientLayer;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = UIColor.clearColor;
        self.textColor = UIColor.clearColor;
        _gradientLayer = [CAGradientLayer layer];
        _gradientLayer.startPoint = CGPointMake(0.0, 0.5);
        _gradientLayer.endPoint = CGPointMake(1.0, 0.5);
        _gradientLayer.colors = TwilightCircleTabTitleGradientColors();
        _gradientLayer.locations = TwilightCircleTabTitleGradientLocations();
        [self.layer addSublayer:_gradientLayer];
    }
    return self;
}

- (CGSize)intrinsicContentSize {
    if (!self.text.length || !self.font) {
        return CGSizeZero;
    }
    CGSize textSize = [self.text sizeWithAttributes:@{NSFontAttributeName: self.font}];
    return CGSizeMake(ceil(textSize.width + 4.0), ceil(textSize.height + 4.0));
}

- (void)setText:(NSString *)text {
    [super setText:text];
    [self setNeedsLayout];
}

- (void)setFont:(UIFont *)font {
    [super setFont:font];
    [self invalidateIntrinsicContentSize];
    [self setNeedsLayout];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    _gradientLayer.frame = self.bounds;
    [self refreshGradientMask];
}

- (void)drawTextInRect:(CGRect)rect {
    // Gradient + stroke are rendered via the mask layer.
}

- (void)refreshGradientMask {
    NSString *text = self.text;
    UIFont *font = self.font;
    if (text.length == 0 || !font || CGRectIsEmpty(self.bounds)) {
        _gradientLayer.mask = nil;
        return;
    }

    CGSize bounds = self.bounds.size;
    UIGraphicsImageRendererFormat *format = [UIGraphicsImageRendererFormat defaultFormat];
    format.opaque = NO;
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:bounds format:format];
    UIImage *maskImage = [renderer imageWithActions:^(UIGraphicsImageRendererContext *context) {
        CGSize textSize = [text sizeWithAttributes:@{NSFontAttributeName: font}];
        CGFloat originY = (bounds.height - textSize.height) * 0.5;
        CGRect drawRect = CGRectMake(0.0, originY, bounds.width, textSize.height);
        NSMutableAttributedString *strokeText = [[NSMutableAttributedString alloc] initWithString:text attributes:@{
            NSFontAttributeName: font,
            NSForegroundColorAttributeName: UIColor.whiteColor,
            NSStrokeColorAttributeName: UIColor.blackColor,
            NSStrokeWidthAttributeName: @(kTwilightCircleTabTitleStrokeWidth)
        }];
        [strokeText drawInRect:drawRect];
    }];

    CALayer *maskLayer = [CALayer layer];
    maskLayer.frame = CGRectMake(0.0, 0.0, bounds.width, bounds.height);
    maskLayer.contents = (__bridge id)maskImage.CGImage;
    _gradientLayer.mask = maskLayer;
}

@end

static UIColor *TwilightCircleAllyCardPlateTone(NSInteger cycleIndex) {
    switch (cycleIndex % 3) {
        case 0:
            return [UIColor colorWithRed:0x70 / 255.0 green:0x15 / 255.0 blue:0x78 / 255.0 alpha:0.36];
        case 1:
            return [UIColor colorWithRed:0x35 / 255.0 green:0x15 / 255.0 blue:0x78 / 255.0 alpha:0.36];
        default:
            return [UIColor colorWithRed:0x5A / 255.0 green:0x23 / 255.0 blue:0x17 / 255.0 alpha:0.36];
    }
}

@interface TwilightCircleAllyCell : UITableViewCell

@property (nonatomic, copy, nullable) void (^introPlateTouchedHandler)(void);

- (void)applyAllyRecord:(TwilightCircleAllyRecord *)ally
            nameFont:(UIFont *)nameFont
           pillFont:(UIFont *)pillFont
         cycleIndex:(NSInteger)cycleIndex;

@end

@implementation TwilightCircleAllyCell {
    UIView *_cardPlate;
    UIImageView *_portraitRing;
    UIImageView *_portraitMark;
    UILabel *_parlorName;
    UIImageView *_kinshipMark;
    UIImageView *_vipSeal;
    UIView *_introPlate;
    UIImageView *_introGlyph;
    UILabel *_introLabel;
    UIImageView *_introChevron;
    UIButton *_introSummonPlate;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = UIColor.clearColor;
        self.contentView.backgroundColor = UIColor.clearColor;

        _cardPlate = [[UIView alloc] init];
        _cardPlate.translatesAutoresizingMaskIntoConstraints = NO;
        _cardPlate.backgroundColor = UIColor.clearColor;
        _cardPlate.layer.cornerRadius = 14.0;
        _cardPlate.clipsToBounds = YES;

        _portraitRing = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-ally-portrait-ring"]];
        _portraitRing.translatesAutoresizingMaskIntoConstraints = NO;
        _portraitRing.contentMode = UIViewContentModeScaleAspectFit;

        _portraitMark = [[UIImageView alloc] init];
        _portraitMark.translatesAutoresizingMaskIntoConstraints = NO;
        _portraitMark.contentMode = UIViewContentModeScaleAspectFill;
        _portraitMark.clipsToBounds = YES;

        _parlorName = [[UILabel alloc] init];
        _parlorName.translatesAutoresizingMaskIntoConstraints = NO;
        _parlorName.textColor = UIColor.whiteColor;

        _kinshipMark = [[UIImageView alloc] init];
        _kinshipMark.translatesAutoresizingMaskIntoConstraints = NO;
        _kinshipMark.contentMode = UIViewContentModeScaleAspectFit;

        _vipSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-ally-vip-seal"]];
        _vipSeal.translatesAutoresizingMaskIntoConstraints = NO;
        _vipSeal.contentMode = UIViewContentModeScaleAspectFit;
        _vipSeal.hidden = YES;

        _introPlate = [[UIView alloc] init];
        _introPlate.translatesAutoresizingMaskIntoConstraints = NO;
        _introPlate.layer.cornerRadius = kTwilightCircleAllyIntroPlateHeight * 0.5;
        _introPlate.clipsToBounds = YES;

        _introLabel.numberOfLines = 1;
        [_introLabel setContentCompressionResistancePriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];

        _introGlyph = [[UIImageView alloc] init];
        _introGlyph.translatesAutoresizingMaskIntoConstraints = NO;
        _introGlyph.contentMode = UIViewContentModeScaleAspectFit;

        _introLabel = [[UILabel alloc] init];
        _introLabel.translatesAutoresizingMaskIntoConstraints = NO;
        _introLabel.textColor = UIColor.whiteColor;

        _introChevron = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-ally-intro-chevron"]];
        _introChevron.translatesAutoresizingMaskIntoConstraints = NO;
        _introChevron.contentMode = UIViewContentModeScaleAspectFit;

        _introSummonPlate = [UIButton buttonWithType:UIButtonTypeCustom];
        _introSummonPlate.translatesAutoresizingMaskIntoConstraints = NO;
        [_introSummonPlate addTarget:self action:@selector(introSummonPlateTouched) forControlEvents:UIControlEventTouchUpInside];

        [self.contentView addSubview:_cardPlate];
        [_cardPlate addSubview:_portraitMark];
        [_cardPlate addSubview:_portraitRing];
        [_cardPlate addSubview:_parlorName];
        [_cardPlate addSubview:_kinshipMark];
        [_cardPlate addSubview:_vipSeal];
        [_cardPlate addSubview:_introPlate];
        [_introPlate addSubview:_introGlyph];
        [_introPlate addSubview:_introLabel];
        [_introPlate addSubview:_introChevron];
        [_introPlate addSubview:_introSummonPlate];

        [NSLayoutConstraint activateConstraints:@[
            [self.contentView.heightAnchor constraintEqualToConstant:kTwilightCircleAllyRowHeight],

            [_cardPlate.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:16.0],
            [_cardPlate.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-16.0],
            [_cardPlate.topAnchor constraintEqualToAnchor:self.contentView.topAnchor],
            [_cardPlate.heightAnchor constraintEqualToConstant:kTwilightCircleAllyCardHeight],
            [_cardPlate.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-kTwilightCircleAllyRowSpacing],

            [_portraitRing.leadingAnchor constraintEqualToAnchor:_cardPlate.leadingAnchor constant:kTwilightCircleAllyPortraitInset],
            [_portraitRing.centerYAnchor constraintEqualToAnchor:_cardPlate.centerYAnchor],
            [_portraitRing.widthAnchor constraintEqualToConstant:kTwilightCircleAllyPortraitSize],
            [_portraitRing.heightAnchor constraintEqualToConstant:kTwilightCircleAllyPortraitSize],

            [_portraitMark.centerXAnchor constraintEqualToAnchor:_portraitRing.centerXAnchor],
            [_portraitMark.centerYAnchor constraintEqualToAnchor:_portraitRing.centerYAnchor],
            [_portraitMark.widthAnchor constraintEqualToAnchor:_portraitRing.widthAnchor multiplier:kTwilightCircleAllyPortraitRingInnerRatio],
            [_portraitMark.heightAnchor constraintEqualToAnchor:_portraitRing.heightAnchor multiplier:kTwilightCircleAllyPortraitRingInnerRatio],

            [_parlorName.leadingAnchor constraintEqualToAnchor:_portraitRing.trailingAnchor constant:kTwilightCircleAllyNameLeadingGap],
            [_parlorName.topAnchor constraintEqualToAnchor:_cardPlate.topAnchor constant:kTwilightCircleAllyNameTopInset],
            [_parlorName.heightAnchor constraintEqualToConstant:kTwilightCircleAllyNameHeight],

            [_kinshipMark.leadingAnchor constraintEqualToAnchor:_parlorName.trailingAnchor constant:kTwilightCircleAllyKinshipLeadingGap],
            [_kinshipMark.centerYAnchor constraintEqualToAnchor:_parlorName.centerYAnchor],
            [_kinshipMark.widthAnchor constraintEqualToConstant:kTwilightCircleAllyKinshipSize],
            [_kinshipMark.heightAnchor constraintEqualToConstant:kTwilightCircleAllyKinshipSize],

            [_vipSeal.leadingAnchor constraintEqualToAnchor:_kinshipMark.trailingAnchor constant:6.0],
            [_vipSeal.centerYAnchor constraintEqualToAnchor:_parlorName.centerYAnchor],
            [_vipSeal.widthAnchor constraintEqualToConstant:46.0],
            [_vipSeal.heightAnchor constraintEqualToConstant:20.0],
            [_vipSeal.trailingAnchor constraintLessThanOrEqualToAnchor:_cardPlate.trailingAnchor constant:-12.0],

            [_introPlate.leadingAnchor constraintEqualToAnchor:_parlorName.leadingAnchor],
            [_introPlate.trailingAnchor constraintLessThanOrEqualToAnchor:_cardPlate.trailingAnchor constant:-10.0],
            [_introPlate.topAnchor constraintEqualToAnchor:_parlorName.bottomAnchor constant:kTwilightCircleAllyIntroPlateTopGap],
            [_introPlate.heightAnchor constraintEqualToConstant:kTwilightCircleAllyIntroPlateHeight],

            [_introGlyph.leadingAnchor constraintEqualToAnchor:_introPlate.leadingAnchor constant:kTwilightCircleAllyIntroPlateHorizontalInset],
            [_introGlyph.centerYAnchor constraintEqualToAnchor:_introPlate.centerYAnchor],
            [_introGlyph.widthAnchor constraintEqualToConstant:kTwilightCircleAllyIntroGlyphSize],
            [_introGlyph.heightAnchor constraintEqualToConstant:kTwilightCircleAllyIntroGlyphSize],

            [_introChevron.trailingAnchor constraintEqualToAnchor:_introPlate.trailingAnchor constant:-kTwilightCircleAllyIntroPlateHorizontalInset],
            [_introChevron.centerYAnchor constraintEqualToAnchor:_introPlate.centerYAnchor],
            [_introChevron.widthAnchor constraintEqualToConstant:kTwilightCircleAllyIntroChevronWidth],
            [_introChevron.heightAnchor constraintEqualToConstant:kTwilightCircleAllyIntroChevronHeight],

            [_introLabel.leadingAnchor constraintEqualToAnchor:_introGlyph.trailingAnchor constant:5.0],
            [_introLabel.trailingAnchor constraintEqualToAnchor:_introChevron.leadingAnchor constant:-5.0],
            [_introLabel.centerYAnchor constraintEqualToAnchor:_introPlate.centerYAnchor],

            [_introSummonPlate.leadingAnchor constraintEqualToAnchor:_introPlate.leadingAnchor],
            [_introSummonPlate.trailingAnchor constraintEqualToAnchor:_introPlate.trailingAnchor],
            [_introSummonPlate.topAnchor constraintEqualToAnchor:_introPlate.topAnchor],
            [_introSummonPlate.bottomAnchor constraintEqualToAnchor:_introPlate.bottomAnchor]
        ]];
    }
    return self;
}

- (void)prepareForReuse {
    [super prepareForReuse];
    self.introPlateTouchedHandler = nil;
}

- (void)introSummonPlateTouched {
    if (self.introPlateTouchedHandler) {
        self.introPlateTouchedHandler();
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    _portraitMark.layer.cornerRadius = _portraitMark.bounds.size.width * 0.5;
}

- (void)applyAllyRecord:(TwilightCircleAllyRecord *)ally nameFont:(UIFont *)nameFont pillFont:(UIFont *)pillFont cycleIndex:(NSInteger)cycleIndex {
    _cardPlate.backgroundColor = TwilightCircleAllyCardPlateTone(cycleIndex);
    _parlorName.font = nameFont;
    _parlorName.text = ally.parlorName.length > 0 ? ally.parlorName : ally.ledgerMark;
    _introLabel.font = pillFont;
    _introLabel.text = [TwilightCircleAllyRecord introKindLabelForCode:ally.introKind ?: @""];
    _introPlate.backgroundColor = TwilightCircleIntroPlateTone(ally.introKind ?: @"");

    NSString *kinshipAsset = [ally.kinship isEqualToString:@"masculine"] ? @"twilight-circle-ally-kinship-masculine" : @"twilight-circle-ally-kinship-feminine";
    _kinshipMark.image = [UIImage imageNamed:kinshipAsset];

    NSString *introGlyphAsset = @"twilight-circle-intro-withhold-glyph";
    if ([ally.introKind isEqualToString:@"priority"]) {
        introGlyphAsset = @"twilight-circle-intro-priority-glyph";
    } else if ([ally.introKind isEqualToString:@"ordinary"]) {
        introGlyphAsset = @"twilight-circle-intro-ordinary-glyph";
    }
    _introGlyph.image = [UIImage imageNamed:introGlyphAsset];
    [TwilightRemotePortrait applyPortraitURL:ally.portrait toImageView:_portraitMark];
}

@end

@interface TwilightCircleViewController () <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate>

@property (nonatomic, strong) UIScrollView *circleScroll;
@property (nonatomic, strong) UIView *circleCanvas;
@property (nonatomic, strong) UIView *circleNoticeVeil;
@property (nonatomic, strong) UIImageView *friendsTitleSeal;
@property (nonatomic, strong) UIButton *noticePlate;
@property (nonatomic, strong) UIView *alliesTabHeader;
@property (nonatomic, strong) TwilightCircleGradientStrokeLabel *friendsTabLabel;
@property (nonatomic, strong) TwilightCircleGradientStrokeLabel *momentsTabLabel;
@property (nonatomic, strong) UITableView *alliesTable;
@property (nonatomic, strong) UITableView *momentsTable;
@property (nonatomic, strong) UIButton *momentsComposePlate;
@property (nonatomic, copy) NSArray<TwilightCircleAllyRecord *> *circleAllies;
@property (nonatomic, copy) NSArray<TwilightAtriumSignalRecord *> *circleMomentsSignals;
@property (nonatomic, assign) BOOL circleMomentsLaneSelected;
@property (nonatomic, copy, nullable) NSString *circleMomentsAcclaimLatchMark;
@property (nonatomic, copy, nullable) NSString *circleIntroKindPatchLatchMark;
@property (nonatomic, strong) UITextField *circleSearchDraft;
@property (nonatomic, strong) UIButton *circleSearchSummonPlate;
@property (nonatomic, strong) UIView *circleNoticeBellDot;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;
@property (nonatomic, assign) NSInteger circleListVeilDepth;
@property (nonatomic, copy, nullable) dispatch_block_t circleAlliesListCommit;
@property (nonatomic, copy, nullable) dispatch_block_t circleMomentsListCommit;

@end

@implementation TwilightCircleViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)circleFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)circleFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (UIFont *)circleFaceW6:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W6" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightSemibold];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    [self stageTwilightCircleCanvas];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self refreshCircleAlliesFromParlor];
    if (self.circleMomentsLaneSelected) {
        [self refreshCircleMomentsFromParlor];
    }
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self presentIntroHueLegendIfNeeded];
}

- (void)beginCircleListVeil:(BOOL)needed {
    if (!needed) {
        return;
    }
    self.circleListVeilDepth += 1;
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
    }
    [self.moeLoadVeil coverHostView:self.view];
}

- (void)finishCircleListVeil:(BOOL)needed alliesLane:(BOOL)alliesLane commit:(dispatch_block_t)commit {
    if (alliesLane) {
        self.circleAlliesListCommit = commit;
    } else {
        self.circleMomentsListCommit = commit;
    }
    if (!needed) {
        if (commit) {
            commit();
        }
        if (alliesLane) {
            self.circleAlliesListCommit = nil;
        } else {
            self.circleMomentsListCommit = nil;
        }
        return;
    }
    if (self.circleListVeilDepth > 0) {
        self.circleListVeilDepth -= 1;
    }
    if (self.circleListVeilDepth > 0) {
        return;
    }
    dispatch_block_t alliesCommit = self.circleAlliesListCommit;
    dispatch_block_t momentsCommit = self.circleMomentsListCommit;
    [self.moeLoadVeil performAfterMinimumCoverInterval:1.0 continuation:^{
        [self.moeLoadVeil liftCover];
        if (alliesCommit) {
            alliesCommit();
        }
        if (momentsCommit) {
            momentsCommit();
        }
        self.circleAlliesListCommit = nil;
        self.circleMomentsListCommit = nil;
    }];
}

- (void)refreshCircleAlliesFromParlor {
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        [self applyCircleAlliesPresentation:@[]];
        return;
    }
    BOOL cover = self.circleAllies.count == 0;
    if (cover) {
        self.circleScroll.hidden = YES;
        self.friendsTitleSeal.hidden = YES;
    }
    [self beginCircleListVeil:cover];
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    [[TwilightParlorReach shared] fetchCircleAlliesForLedgerMark:ledgerMark completion:^(NSDictionary *payload, NSError *error) {
        NSArray<TwilightCircleAllyRecord *> *parsed = nil;
        if (error) {
            NSLog(@"[CircleAllies] error: %@", error.localizedDescription);
            if (self.circleAllies.count == 0) {
                parsed = @[];
            }
        } else {
            NSLog(@"[CircleAllies] response: %@", payload);
            NSArray *raw = payload[@"allies"];
            NSMutableArray<TwilightCircleAllyRecord *> *records = [NSMutableArray array];
            if ([raw isKindOfClass:[NSArray class]]) {
                for (id item in raw) {
                    if ([item isKindOfClass:[NSDictionary class]]) {
                        [records addObject:[TwilightCircleAllyRecord recordWithDictionary:item]];
                    }
                }
            }
            parsed = records;
        }
        if (!parsed) {
            [self finishCircleListVeil:cover alliesLane:YES commit:nil];
            return;
        }
        [self finishCircleListVeil:cover alliesLane:YES commit:^{
            [self applyCircleAlliesPresentation:parsed];
        }];
    }];
}

- (void)applyCircleAlliesPresentation:(NSArray<TwilightCircleAllyRecord *> *)allies {
    self.circleAllies = allies;
    BOOL hasAllies = allies.count > 0;
    self.friendsTitleSeal.hidden = hasAllies;
    self.circleScroll.hidden = hasAllies;
    self.noticePlate.hidden = hasAllies;
    self.alliesTable.tableFooterView = nil;
    [self refreshCircleSystemNoticeBellDot];
    if (!hasAllies) {
        self.circleMomentsLaneSelected = NO;
    }
    [self updateCircleTabTitleStyles];
    [self updateCircleLaneVisibility];
    [self.alliesTable reloadData];
    [self presentIntroHueLegendIfNeeded];
}

- (void)updateCircleTabTitleStyles {
    CGFloat friendsSize = self.circleMomentsLaneSelected ? kTwilightCircleTabTitleNormalSize : kTwilightCircleTabTitleSelectedSize;
    CGFloat momentsSize = self.circleMomentsLaneSelected ? kTwilightCircleTabTitleSelectedSize : kTwilightCircleTabTitleNormalSize;
    self.friendsTabLabel.font = TwilightCircleTabFace(friendsSize);
    self.momentsTabLabel.font = TwilightCircleTabFace(momentsSize);
    [self.friendsTabLabel invalidateIntrinsicContentSize];
    [self.momentsTabLabel invalidateIntrinsicContentSize];
    [self.friendsTabLabel setNeedsLayout];
    [self.momentsTabLabel setNeedsLayout];
}

- (void)updateCircleLaneVisibility {
    BOOL hasAllies = self.circleAllies.count > 0;
    BOOL moments = self.circleMomentsLaneSelected;
    self.alliesTabHeader.hidden = !hasAllies;
    self.alliesTable.hidden = !hasAllies || moments;
    self.momentsTable.hidden = !hasAllies || !moments;
    self.momentsComposePlate.hidden = !hasAllies || !moments;
}

- (void)circleFriendsTabTouched {
    if (!self.circleMomentsLaneSelected) {
        return;
    }
    self.circleMomentsLaneSelected = NO;
    [self updateCircleTabTitleStyles];
    [self updateCircleLaneVisibility];
    [self presentIntroHueLegendIfNeeded];
}

- (void)circleMomentsTabTouched {
    if (self.circleMomentsLaneSelected) {
        return;
    }
    self.circleMomentsLaneSelected = YES;
    [self updateCircleTabTitleStyles];
    [self updateCircleLaneVisibility];
    [self refreshCircleMomentsFromParlor];
}

- (void)refreshCircleMomentsFromParlor {
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        self.circleMomentsSignals = @[];
        [self.momentsTable reloadData];
        return;
    }
    BOOL cover = self.circleMomentsSignals.count == 0 && !self.momentsTable.refreshControl.refreshing;
    [self beginCircleListVeil:cover];
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    [[TwilightParlorReach shared] fetchAtriumSignalsWithLedgerMark:ledgerMark completion:^(NSArray<TwilightAtriumSignalRecord *> *signals, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.momentsTable.refreshControl endRefreshing];
            if (error) {
                NSLog(@"[CircleMoments] error: %@", error.localizedDescription);
                [self finishCircleListVeil:cover alliesLane:NO commit:nil];
                return;
            }
            NSArray<TwilightAtriumSignalRecord *> *parsed = signals ?: @[];
            [self finishCircleListVeil:cover alliesLane:NO commit:^{
                self.circleMomentsSignals = parsed;
                [self.momentsTable reloadData];
            }];
        });
    }];
}

- (NSString *)momentsTimeCaptionForRecord:(TwilightAtriumSignalRecord *)record {
    return TwilightSocialTimeCaption(record.signalAt);
}

- (void)toggleCircleMomentsAcclaimForSignalMark:(NSString *)signalMark {
    if (signalMark.length == 0 || [self.circleMomentsAcclaimLatchMark isEqualToString:signalMark]) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    self.circleMomentsAcclaimLatchMark = signalMark;
    [[TwilightParlorReach shared] toggleAtriumSignalAcclaimForSignalMark:signalMark
                                                              ledgerMark:ledgerMark
                                                              completion:^(TwilightAtriumSignalRecord *signal, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.circleMomentsAcclaimLatchMark = nil;
            if (error || !signal) {
                NSLog(@"[CircleMoments] acclaim error: %@", error.localizedDescription);
                return;
            }
            NSUInteger index = [self.circleMomentsSignals indexOfObjectPassingTest:^BOOL(TwilightAtriumSignalRecord *item, NSUInteger idx, BOOL *stop) {
                return [item.signalMark isEqualToString:signal.signalMark];
            }];
            if (index == NSNotFound) {
                return;
            }
            NSMutableArray<TwilightAtriumSignalRecord *> *mutable = [self.circleMomentsSignals mutableCopy];
            mutable[index] = signal;
            self.circleMomentsSignals = mutable;

            NSIndexPath *indexPath = [NSIndexPath indexPathForRow:(NSInteger)index inSection:0];
            TwilightCircleMomentsSignalCell *cell = (TwilightCircleMomentsSignalCell *)[self.momentsTable cellForRowAtIndexPath:indexPath];
            if ([cell isKindOfClass:[TwilightCircleMomentsSignalCell class]]) {
                [cell applyAcclaimMetricsForRecord:signal];
            } else {
                [self.momentsTable reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
            }
        });
    }];
}

#pragma mark - Allies list

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (tableView == self.momentsTable) {
        return (NSInteger)self.circleMomentsSignals.count;
    }
    return self.circleAllies.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (tableView == self.momentsTable) {
        TwilightCircleMomentsSignalCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TwilightCircleMomentsSignalCell" forIndexPath:indexPath];
        TwilightAtriumSignalRecord *record = self.circleMomentsSignals[(NSUInteger)indexPath.row];
        [cell applySignalRecord:record timeCaption:[self momentsTimeCaptionForRecord:record]];
        NSString *signalMark = record.signalMark;
        __weak typeof(self) weakSelf = self;
        cell.acclaimPlateTouchedHandler = ^{
            [weakSelf toggleCircleMomentsAcclaimForSignalMark:signalMark];
        };
        NSString *authorMark = record.ledgerMark;
        NSString *parlorName = record.parlorName;
        cell.morePlateTouchedHandler = ^{
            [TwilightParlorPeerModeration presentFromViewController:weakSelf
                                                         ledgerMark:authorMark
                                                         parlorName:parlorName
                                                  afterBlockHandler:^{
                [weakSelf removeCircleMomentsForLedgerMark:authorMark];
            }];
        };
        NSString *motionURL = record.signalMotion;
        cell.motionPlateTouchedHandler = ^{
            [TwilightSignalMotionPlayerViewController presentFromViewController:weakSelf motionURL:motionURL];
        };
        return cell;
    }
    TwilightCircleAllyCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TwilightCircleAllyCell" forIndexPath:indexPath];
    TwilightCircleAllyRecord *ally = self.circleAllies[indexPath.row];
    [cell applyAllyRecord:ally nameFont:[self circleFaceW7:15.0] pillFont:[self circleFaceW6:kTwilightCircleAllyIntroLabelSize] cycleIndex:indexPath.row];
    NSString *allyMark = ally.ledgerMark;
    __weak typeof(self) weakSelf = self;
    cell.introPlateTouchedHandler = ^{
        [weakSelf presentIntroKindSheetForAllyMark:allyMark];
    };
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (tableView == self.momentsTable) {
        return UITableViewAutomaticDimension;
    }
    return kTwilightCircleAllyRowHeight;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    if (tableView == self.alliesTable) {
        TwilightCircleAllyRecord *ally = self.circleAllies[(NSUInteger)indexPath.row];
        TwilightCircleAllyProfileViewController *profile = [[TwilightCircleAllyProfileViewController alloc] initWithLedgerMark:ally.ledgerMark];
        [self.navigationController pushViewController:profile animated:YES];
        return;
    }
    if (tableView != self.momentsTable) {
        return;
    }
    TwilightAtriumSignalRecord *record = self.circleMomentsSignals[(NSUInteger)indexPath.row];
    TwilightCircleSignalDetailViewController *detail = [[TwilightCircleSignalDetailViewController alloc] initWithSignalRecord:record];
    [self.navigationController pushViewController:detail animated:YES];
}

- (void)removeCircleMomentsForLedgerMark:(NSString *)ledgerMark {
    if (ledgerMark.length == 0) {
        return;
    }
    NSMutableArray<TwilightAtriumSignalRecord *> *kept = [NSMutableArray array];
    for (TwilightAtriumSignalRecord *record in self.circleMomentsSignals) {
        if (![record.ledgerMark isEqualToString:ledgerMark]) {
            [kept addObject:record];
        }
    }
    self.circleMomentsSignals = kept;
    [self.momentsTable reloadData];
}

- (void)stageTwilightCircleCanvas {
    static CGFloat const kPlateInset = 15.0;
    static CGFloat const kWideInset = 24.0;

    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;

    self.friendsTitleSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-friends-title-seal"]];
    self.friendsTitleSeal.translatesAutoresizingMaskIntoConstraints = NO;
    self.friendsTitleSeal.contentMode = UIViewContentModeScaleAspectFit;

    self.noticePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.noticePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.noticePlate setImage:[UIImage imageNamed:@"twilight-circle-notice-plate"] forState:UIControlStateNormal];
    [self.noticePlate addTarget:self action:@selector(circleNoticePlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    self.alliesTabHeader = [self buildAlliesTabHeader];
    self.alliesTabHeader.hidden = YES;

    self.alliesTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.alliesTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.alliesTable.backgroundColor = UIColor.clearColor;
    self.alliesTable.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.alliesTable.showsVerticalScrollIndicator = NO;
    self.alliesTable.dataSource = self;
    self.alliesTable.delegate = self;
    self.alliesTable.rowHeight = kTwilightCircleAllyRowHeight;
    self.alliesTable.estimatedRowHeight = kTwilightCircleAllyRowHeight;
    self.alliesTable.hidden = YES;
    self.alliesTable.contentInset = UIEdgeInsetsMake(8.0, 0.0, 24.0, 0.0);
    [self.alliesTable registerClass:[TwilightCircleAllyCell class] forCellReuseIdentifier:@"TwilightCircleAllyCell"];

    self.circleMomentsSignals = @[];

    self.momentsTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.momentsTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.momentsTable.backgroundColor = UIColor.clearColor;
    self.momentsTable.separatorStyle = UITableViewCellSeparatorStyleSingleLine;
    self.momentsTable.separatorColor = [UIColor colorWithRed:0x36 / 255.0 green:0x36 / 255.0 blue:0x36 / 255.0 alpha:0.5];
    self.momentsTable.separatorInset = UIEdgeInsetsMake(0, 15.0, 0, 15.0);
    self.momentsTable.separatorInsetReference = UITableViewSeparatorInsetFromCellEdges;
    self.momentsTable.showsVerticalScrollIndicator = NO;
    self.momentsTable.dataSource = self;
    self.momentsTable.delegate = self;
    self.momentsTable.rowHeight = UITableViewAutomaticDimension;
    self.momentsTable.estimatedRowHeight = 420.0;
    self.momentsTable.hidden = YES;
    self.momentsTable.contentInset = UIEdgeInsetsMake(4.0, 0.0, 96.0, 0.0);
    [self.momentsTable registerClass:[TwilightCircleMomentsSignalCell class] forCellReuseIdentifier:@"TwilightCircleMomentsSignalCell"];
    UIRefreshControl *momentsRefresh = [[UIRefreshControl alloc] init];
    momentsRefresh.tintColor = UIColor.whiteColor;
    [momentsRefresh addTarget:self action:@selector(refreshCircleMomentsFromParlor) forControlEvents:UIControlEventValueChanged];
    self.momentsTable.refreshControl = momentsRefresh;

    self.momentsComposePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.momentsComposePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.momentsComposePlate setImage:[UIImage imageNamed:@"twilight-circle-moments-compose-plate"] forState:UIControlStateNormal];
    [self.momentsComposePlate addTarget:self action:@selector(circleMomentsComposeTouched) forControlEvents:UIControlEventTouchUpInside];
    self.momentsComposePlate.hidden = YES;

    self.circleScroll = [[UIScrollView alloc] init];
    self.circleScroll.translatesAutoresizingMaskIntoConstraints = NO;
    self.circleScroll.showsVerticalScrollIndicator = NO;
    self.circleScroll.alwaysBounceVertical = YES;

    self.circleCanvas = [[UIView alloc] init];
    self.circleCanvas.translatesAutoresizingMaskIntoConstraints = NO;

    UIImageView *networkVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-network-veil"]];
    networkVeil.translatesAutoresizingMaskIntoConstraints = NO;
    networkVeil.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *networkHeading = [[UILabel alloc] init];
    networkHeading.translatesAutoresizingMaskIntoConstraints = NO;
    networkHeading.text = NSLocalizedString(@"MomoMetのネットワークを作ろう", nil);
    networkHeading.textColor = UIColor.whiteColor;
    networkHeading.font = [self circleFaceW7:20.0];
    networkHeading.textAlignment = NSTextAlignmentCenter;
    networkHeading.numberOfLines = 0;

    UILabel *networkWhisper = [[UILabel alloc] init];
    networkWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    networkWhisper.textAlignment = NSTextAlignmentCenter;
    networkWhisper.numberOfLines = 0;
    NSMutableParagraphStyle *whisperParagraph = [[NSMutableParagraphStyle alloc] init];
    whisperParagraph.lineSpacing = 6.0;
    whisperParagraph.alignment = NSTextAlignmentCenter;
    networkWhisper.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"MomoMet では、共通の友だちを通じて人と出会います。友だちが増えるほど、つながりも広がります。", nil) attributes:@{
        NSFontAttributeName: [self circleFaceW5:14.0],
        NSForegroundColorAttributeName: TwilightCircleMutedTone(),
        NSParagraphStyleAttributeName: whisperParagraph
    }];

    UIButton *allySummonPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    allySummonPlate.translatesAutoresizingMaskIntoConstraints = NO;
    UIColor *allyPlateTone = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    allySummonPlate.backgroundColor = allyPlateTone;
    allySummonPlate.layer.cornerRadius = 8.0;
    allySummonPlate.clipsToBounds = YES;
    UIColor *allyInkTone = [UIColor colorWithRed:0x06 / 255.0 green:0x18 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    UIImage *plusGlyph = [[UIImage imageNamed:@"twilight-circle-ally-plus-glyph"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIButtonConfiguration *allyConfig = [UIButtonConfiguration plainButtonConfiguration];
    allyConfig.image = plusGlyph;
    allyConfig.title = NSLocalizedString(@"  友だちを追加", nil);
    allyConfig.imagePlacement = NSDirectionalRectEdgeLeading;
    allyConfig.imagePadding = 4.0;
    allyConfig.baseForegroundColor = allyInkTone;
    allyConfig.background.backgroundColor = allyPlateTone;
    allyConfig.background.cornerRadius = 8.0;
    allyConfig.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *incoming) {
        NSMutableDictionary<NSAttributedStringKey, id> *outgoing = [incoming mutableCopy];
        outgoing[NSFontAttributeName] = [self circleFaceW6:15.0];
        outgoing[NSForegroundColorAttributeName] = allyInkTone;
        return outgoing;
    };
    allySummonPlate.configuration = allyConfig;
    [allySummonPlate addTarget:self action:@selector(circleFindAllySummonTouched) forControlEvents:UIControlEventTouchUpInside];

    UIColor *invitePlateTone = [UIColor colorWithRed:0x11 / 255.0 green:0x10 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    UIColor *inviteBorderTone = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    UIButton *invitePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    invitePlate.translatesAutoresizingMaskIntoConstraints = NO;
    invitePlate.clipsToBounds = YES;
    UIImage *linkGlyph = [[UIImage imageNamed:@"twilight-circle-invite-link-glyph"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIButtonConfiguration *inviteConfig = [UIButtonConfiguration plainButtonConfiguration];
    inviteConfig.cornerStyle = UIButtonConfigurationCornerStyleFixed;
    inviteConfig.image = linkGlyph;
    inviteConfig.title = NSLocalizedString(@"  リンクまたはQRで招待", nil);
    inviteConfig.imagePlacement = NSDirectionalRectEdgeLeading;
    inviteConfig.imagePadding = 6.0;
    inviteConfig.baseForegroundColor = UIColor.whiteColor;
    inviteConfig.background.backgroundColor = invitePlateTone;
    inviteConfig.background.cornerRadius = 8.0;
    inviteConfig.background.strokeColor = inviteBorderTone;
    inviteConfig.background.strokeWidth = 1.5;
    inviteConfig.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *incoming) {
        NSMutableDictionary<NSAttributedStringKey, id> *outgoing = [incoming mutableCopy];
        outgoing[NSFontAttributeName] = [self circleFaceW6:15.0];
        return outgoing;
    };
    invitePlate.configuration = inviteConfig;
    invitePlate.configurationUpdateHandler = ^(UIButton *button) {
        UIButtonConfiguration *updated = [button.configuration copy];
        updated.cornerStyle = UIButtonConfigurationCornerStyleFixed;
        updated.background.cornerRadius = 8.0;
        updated.background.strokeColor = inviteBorderTone;
        updated.background.strokeWidth = 1.5;
        updated.background.backgroundColor = invitePlateTone;
        button.configuration = updated;
    };
    [invitePlate addTarget:self action:@selector(circleKinshipInviteTouched) forControlEvents:UIControlEventTouchUpInside];

    UILabel *searchHeading = [[UILabel alloc] init];
    searchHeading.translatesAutoresizingMaskIntoConstraints = NO;
    searchHeading.text = NSLocalizedString(@"友だちを探す", nil);
    searchHeading.textColor = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    searchHeading.font = [self circleFaceW7:13.0];

    UIView *searchFieldPlate = [[UIView alloc] init];
    searchFieldPlate.translatesAutoresizingMaskIntoConstraints = NO;
    searchFieldPlate.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x10 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    searchFieldPlate.layer.cornerRadius = 12.0;
    searchFieldPlate.layer.borderWidth = 1.5;
    searchFieldPlate.layer.borderColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0].CGColor;

    self.circleSearchDraft = [[UITextField alloc] init];
    self.circleSearchDraft.translatesAutoresizingMaskIntoConstraints = NO;
    self.circleSearchDraft.textColor = UIColor.whiteColor;
    self.circleSearchDraft.font = [self circleFaceW5:14.0];
    self.circleSearchDraft.delegate = self;
    self.circleSearchDraft.returnKeyType = UIReturnKeySearch;
    UIColor *searchHintTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    self.circleSearchDraft.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"追加する人を検索…", nil) attributes:@{
        NSForegroundColorAttributeName: searchHintTone,
        NSFontAttributeName: [self circleFaceW5:14.0]
    }];
    self.circleSearchDraft.tintColor = TwilightCirclePinkTone();

    self.circleSearchSummonPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.circleSearchSummonPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.circleSearchSummonPlate setImage:[UIImage imageNamed:@"twilight-circle-search-plate"] forState:UIControlStateNormal];
    self.circleSearchSummonPlate.imageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.circleSearchSummonPlate addTarget:self action:@selector(circleSearchSummonTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:self.friendsTitleSeal];
    [self.view addSubview:self.noticePlate];
    [self.view addSubview:self.alliesTabHeader];
    [self.view addSubview:self.alliesTable];
    [self.view addSubview:self.momentsTable];
    [self.view addSubview:self.momentsComposePlate];
    [self.view addSubview:self.circleScroll];
    [self.view bringSubviewToFront:self.momentsComposePlate];
    [self.circleScroll addSubview:self.circleCanvas];

    [self.circleCanvas addSubview:networkVeil];
    [self.circleCanvas addSubview:networkHeading];
    [self.circleCanvas addSubview:networkWhisper];
    [self.circleCanvas addSubview:allySummonPlate];
    [self.circleCanvas addSubview:invitePlate];
    [self.circleCanvas addSubview:searchHeading];
    [self.circleCanvas addSubview:searchFieldPlate];
    [searchFieldPlate addSubview:self.circleSearchDraft];
    [searchFieldPlate addSubview:self.circleSearchSummonPlate];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.friendsTitleSeal.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:22.0],
        [self.friendsTitleSeal.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [self.friendsTitleSeal.widthAnchor constraintEqualToConstant:119.0],
        [self.friendsTitleSeal.heightAnchor constraintEqualToConstant:71.0],

        [self.noticePlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-kPlateInset],
        [self.noticePlate.centerYAnchor constraintEqualToAnchor:self.friendsTitleSeal.centerYAnchor],
        [self.noticePlate.widthAnchor constraintEqualToConstant:32.0],
        [self.noticePlate.heightAnchor constraintEqualToConstant:32.0],

        [self.alliesTabHeader.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:22.0],
        [self.alliesTabHeader.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-15.0],
        [self.alliesTabHeader.topAnchor constraintEqualToAnchor:safe.topAnchor constant:8.0],
        [self.alliesTabHeader.heightAnchor constraintEqualToConstant:44.0],

        [self.alliesTable.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.alliesTable.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.alliesTable.topAnchor constraintEqualToAnchor:self.alliesTabHeader.bottomAnchor constant:12.0],
        [self.alliesTable.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.momentsTable.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.momentsTable.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.momentsTable.topAnchor constraintEqualToAnchor:self.alliesTabHeader.bottomAnchor constant:12.0],
        [self.momentsTable.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.momentsComposePlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-26.0],
        [self.momentsComposePlate.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-26.0],
        [self.momentsComposePlate.widthAnchor constraintEqualToConstant:48.0],
        [self.momentsComposePlate.heightAnchor constraintEqualToConstant:48.0],

        [self.circleScroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.circleScroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.circleScroll.topAnchor constraintEqualToAnchor:self.friendsTitleSeal.bottomAnchor constant:41.0],
        [self.circleScroll.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.circleCanvas.leadingAnchor constraintEqualToAnchor:self.circleScroll.contentLayoutGuide.leadingAnchor],
        [self.circleCanvas.trailingAnchor constraintEqualToAnchor:self.circleScroll.contentLayoutGuide.trailingAnchor],
        [self.circleCanvas.topAnchor constraintEqualToAnchor:self.circleScroll.contentLayoutGuide.topAnchor],
        [self.circleCanvas.bottomAnchor constraintEqualToAnchor:self.circleScroll.contentLayoutGuide.bottomAnchor],
        [self.circleCanvas.widthAnchor constraintEqualToAnchor:self.circleScroll.frameLayoutGuide.widthAnchor],

        [networkVeil.centerXAnchor constraintEqualToAnchor:self.circleCanvas.centerXAnchor],
        [networkVeil.topAnchor constraintEqualToAnchor:self.circleCanvas.topAnchor],
        [networkVeil.widthAnchor constraintEqualToConstant:56.0],
        [networkVeil.heightAnchor constraintEqualToConstant:56.0],

        [networkHeading.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:kWideInset],
        [networkHeading.trailingAnchor constraintEqualToAnchor:self.circleCanvas.trailingAnchor constant:-kWideInset],
        [networkHeading.topAnchor constraintEqualToAnchor:networkVeil.bottomAnchor constant:16.0],
        [networkHeading.heightAnchor constraintEqualToConstant:29.0],

        [networkWhisper.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:42.0],
        [networkWhisper.trailingAnchor constraintEqualToAnchor:self.circleCanvas.trailingAnchor constant:-42.0],
        [networkWhisper.topAnchor constraintEqualToAnchor:networkHeading.bottomAnchor constant:16.0],

        [allySummonPlate.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:16.0],
        [allySummonPlate.trailingAnchor constraintEqualToAnchor:self.circleCanvas.trailingAnchor constant:-16.0],
        [allySummonPlate.topAnchor constraintEqualToAnchor:networkWhisper.bottomAnchor constant:16.0],
        [allySummonPlate.heightAnchor constraintEqualToConstant:48.0],

        [invitePlate.leadingAnchor constraintEqualToAnchor:allySummonPlate.leadingAnchor],
        [invitePlate.trailingAnchor constraintEqualToAnchor:allySummonPlate.trailingAnchor],
        [invitePlate.topAnchor constraintEqualToAnchor:allySummonPlate.bottomAnchor constant:13.0],
        [invitePlate.heightAnchor constraintEqualToConstant:48.0],

        [searchHeading.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:16.0],
        [searchHeading.topAnchor constraintEqualToAnchor:invitePlate.bottomAnchor constant:28.0],
        [searchHeading.heightAnchor constraintEqualToConstant:20.0],

        [searchFieldPlate.leadingAnchor constraintEqualToAnchor:self.circleCanvas.leadingAnchor constant:16.0],
        [searchFieldPlate.trailingAnchor constraintEqualToAnchor:self.circleCanvas.trailingAnchor constant:-16.0],
        [searchFieldPlate.topAnchor constraintEqualToAnchor:searchHeading.bottomAnchor constant:7.0],
        [searchFieldPlate.heightAnchor constraintEqualToConstant:44.0],
        [searchFieldPlate.bottomAnchor constraintEqualToAnchor:self.circleCanvas.bottomAnchor constant:-32.0],

        [self.circleSearchDraft.leadingAnchor constraintEqualToAnchor:searchFieldPlate.leadingAnchor constant:16.0],
        [self.circleSearchDraft.trailingAnchor constraintEqualToAnchor:self.circleSearchSummonPlate.leadingAnchor constant:-8.0],
        [self.circleSearchDraft.centerYAnchor constraintEqualToAnchor:searchFieldPlate.centerYAnchor],

        [self.circleSearchSummonPlate.trailingAnchor constraintEqualToAnchor:searchFieldPlate.trailingAnchor constant:-6.0],
        [self.circleSearchSummonPlate.centerYAnchor constraintEqualToAnchor:searchFieldPlate.centerYAnchor],
        [self.circleSearchSummonPlate.widthAnchor constraintEqualToConstant:30.0],
        [self.circleSearchSummonPlate.heightAnchor constraintEqualToConstant:30.0]
    ]];
}

- (UIView *)buildAlliesTabHeader {
    UIView *header = [[UIView alloc] init];
    header.translatesAutoresizingMaskIntoConstraints = NO;

    self.friendsTabLabel = [[TwilightCircleGradientStrokeLabel alloc] init];
    self.friendsTabLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.friendsTabLabel.text = NSLocalizedString(@"友だち", nil);
    self.friendsTabLabel.font = TwilightCircleTabFace(kTwilightCircleTabTitleSelectedSize);
    self.friendsTabLabel.userInteractionEnabled = YES;
    [self.friendsTabLabel addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(circleFriendsTabTouched)]];

    self.momentsTabLabel = [[TwilightCircleGradientStrokeLabel alloc] init];
    self.momentsTabLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.momentsTabLabel.text = NSLocalizedString(@"投稿", nil);
    self.momentsTabLabel.font = TwilightCircleTabFace(kTwilightCircleTabTitleNormalSize);
    self.momentsTabLabel.userInteractionEnabled = YES;
    [self.momentsTabLabel addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(circleMomentsTabTouched)]];

    UIButton *bellPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    bellPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [bellPlate setImage:[UIImage imageNamed:@"twilight-atrium-notice-plate"] forState:UIControlStateNormal];
    [bellPlate addTarget:self action:@selector(circleSystemNoticeTouched) forControlEvents:UIControlEventTouchUpInside];

    self.circleNoticeBellDot = [[UIView alloc] init];
    self.circleNoticeBellDot.translatesAutoresizingMaskIntoConstraints = NO;
    self.circleNoticeBellDot.backgroundColor = [UIColor colorWithRed:1.0 green:0.23 blue:0.19 alpha:1.0];
    self.circleNoticeBellDot.layer.cornerRadius = 4.0;
    self.circleNoticeBellDot.userInteractionEnabled = NO;

    [header addSubview:self.friendsTabLabel];
    [header addSubview:self.momentsTabLabel];
    [header addSubview:bellPlate];
    [bellPlate addSubview:self.circleNoticeBellDot];

    [NSLayoutConstraint activateConstraints:@[
        [self.friendsTabLabel.leadingAnchor constraintEqualToAnchor:header.leadingAnchor],
        [self.friendsTabLabel.centerYAnchor constraintEqualToAnchor:header.centerYAnchor],

        [self.momentsTabLabel.leadingAnchor constraintEqualToAnchor:self.friendsTabLabel.trailingAnchor constant:18.0],
        [self.momentsTabLabel.firstBaselineAnchor constraintEqualToAnchor:self.friendsTabLabel.firstBaselineAnchor],

        [bellPlate.trailingAnchor constraintEqualToAnchor:header.trailingAnchor],
        [bellPlate.centerYAnchor constraintEqualToAnchor:header.centerYAnchor],
        [bellPlate.widthAnchor constraintEqualToConstant:32.0],
        [bellPlate.heightAnchor constraintEqualToConstant:32.0],

        [self.circleNoticeBellDot.topAnchor constraintEqualToAnchor:bellPlate.topAnchor constant:2.0],
        [self.circleNoticeBellDot.trailingAnchor constraintEqualToAnchor:bellPlate.trailingAnchor constant:-2.0],
        [self.circleNoticeBellDot.widthAnchor constraintEqualToConstant:8.0],
        [self.circleNoticeBellDot.heightAnchor constraintEqualToConstant:8.0]
    ]];
    [self refreshCircleSystemNoticeBellDot];
    return header;
}

- (BOOL)circleSystemNoticeBadgeShouldShow {
    if (self.circleAllies.count == 0) {
        return NO;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return NO;
    }
    return ![[NSUserDefaults standardUserDefaults] boolForKey:TwilightCircleSystemNoticeBadgeClearedKey(ledgerMark)];
}

- (void)markCircleSystemNoticeBadgeCleared {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    [[NSUserDefaults standardUserDefaults] setBool:YES forKey:TwilightCircleSystemNoticeBadgeClearedKey(ledgerMark)];
}

- (void)refreshCircleSystemNoticeBellDot {
    self.circleNoticeBellDot.hidden = ![self circleSystemNoticeBadgeShouldShow];
}

- (void)buildCircleNoticeSheetIfNeeded {
    if (self.circleNoticeVeil) {
        return;
    }

    self.circleNoticeVeil = [[UIView alloc] init];
    self.circleNoticeVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.circleNoticeVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
    self.circleNoticeVeil.hidden = YES;

    UIView *noticeCard = [[UIView alloc] init];
    noticeCard.translatesAutoresizingMaskIntoConstraints = NO;
    noticeCard.backgroundColor = [UIColor colorWithRed:0xE4 / 255.0 green:0x8D / 255.0 blue:0xFF / 255.0 alpha:1.0];
    noticeCard.layer.cornerRadius = 20.0;
    noticeCard.clipsToBounds = NO;

    UIImageView *burstMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-notice-burst"]];
    burstMark.translatesAutoresizingMaskIntoConstraints = NO;
    burstMark.contentMode = UIViewContentModeScaleAspectFit;

    UIButton *dismissPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    dismissPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [dismissPlate setImage:[UIImage imageNamed:@"twilight-circle-notice-dismiss"] forState:UIControlStateNormal];
    [dismissPlate addTarget:self action:@selector(dismissCircleNoticeSheet) forControlEvents:UIControlEventTouchUpInside];

    UIView *noticeBodyPlate = [[UIView alloc] init];
    noticeBodyPlate.translatesAutoresizingMaskIntoConstraints = NO;
    noticeBodyPlate.backgroundColor = [UIColor colorWithRed:1.0 green:1.0 blue:1.0 alpha:0.58];
    noticeBodyPlate.layer.cornerRadius = 14.0;
    noticeBodyPlate.clipsToBounds = YES;

    UILabel *noticeBodyLabel = [[UILabel alloc] init];
    noticeBodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
    noticeBodyLabel.numberOfLines = 0;
    noticeBodyLabel.textColor = [UIColor colorWithRed:0x33 / 255.0 green:0x33 / 255.0 blue:0x3A / 255.0 alpha:1.0];
    noticeBodyLabel.font = [self circleFaceW5:13.0];
    NSMutableParagraphStyle *noticeParagraph = [[NSMutableParagraphStyle alloc] init];
    noticeParagraph.lineSpacing = 6.0;
    noticeParagraph.alignment = NSTextAlignmentLeft;
    noticeBodyLabel.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"知り合い、または共通の友だちや興味を通じて交流したい相手にのみ、友だちリクエストを送ってください。相手が承認すると友だちになり、チャットや通話を利用できるようになります。", nil) attributes:@{
        NSFontAttributeName: [self circleFaceW5:13.0],
        NSForegroundColorAttributeName: noticeBodyLabel.textColor,
        NSParagraphStyleAttributeName: noticeParagraph
    }];

    [self.view addSubview:self.circleNoticeVeil];
    [self.circleNoticeVeil addSubview:noticeCard];
    [self.circleNoticeVeil addSubview:burstMark];
    [noticeCard addSubview:dismissPlate];
    [noticeCard addSubview:noticeBodyPlate];
    [noticeBodyPlate addSubview:noticeBodyLabel];

    [NSLayoutConstraint activateConstraints:@[
        [self.circleNoticeVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.circleNoticeVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.circleNoticeVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.circleNoticeVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [noticeCard.centerXAnchor constraintEqualToAnchor:self.circleNoticeVeil.centerXAnchor],
        [noticeCard.widthAnchor constraintEqualToConstant:279.0],
        [noticeCard.centerYAnchor constraintEqualToAnchor:self.circleNoticeVeil.centerYAnchor],

        [burstMark.centerXAnchor constraintEqualToAnchor:noticeCard.centerXAnchor],
        [burstMark.bottomAnchor constraintEqualToAnchor:noticeBodyPlate.topAnchor],
        [burstMark.widthAnchor constraintEqualToConstant:103.0],
        [burstMark.heightAnchor constraintEqualToConstant:103.0],

        [dismissPlate.topAnchor constraintEqualToAnchor:noticeCard.topAnchor constant:12.0],
        [dismissPlate.trailingAnchor constraintEqualToAnchor:noticeCard.trailingAnchor constant:-12.0],
        [dismissPlate.widthAnchor constraintEqualToConstant:24.0],
        [dismissPlate.heightAnchor constraintEqualToConstant:24.0],

        [noticeBodyPlate.leadingAnchor constraintEqualToAnchor:noticeCard.leadingAnchor constant:22.0],
        [noticeBodyPlate.trailingAnchor constraintEqualToAnchor:noticeCard.trailingAnchor constant:-22.0],
        [noticeBodyPlate.topAnchor constraintEqualToAnchor:noticeCard.topAnchor constant:45.0],
        [noticeBodyPlate.bottomAnchor constraintEqualToAnchor:noticeCard.bottomAnchor constant:-22.0],

        [noticeBodyLabel.leadingAnchor constraintEqualToAnchor:noticeBodyPlate.leadingAnchor constant:14.0],
        [noticeBodyLabel.trailingAnchor constraintEqualToAnchor:noticeBodyPlate.trailingAnchor constant:-14.0],
        [noticeBodyLabel.topAnchor constraintEqualToAnchor:noticeBodyPlate.topAnchor constant:14.0],
        [noticeBodyLabel.bottomAnchor constraintEqualToAnchor:noticeBodyPlate.bottomAnchor constant:-14.0]
    ]];
}

- (void)presentIntroKindSheetForAllyMark:(NSString *)allyMark {
    NSUInteger index = [self.circleAllies indexOfObjectPassingTest:^BOOL(TwilightCircleAllyRecord *ally, NSUInteger idx, BOOL *stop) {
        return [ally.ledgerMark isEqualToString:allyMark];
    }];
    if (index == NSNotFound) {
        return;
    }
    TwilightCircleAllyRecord *ally = self.circleAllies[index];
    TwilightCircleAllyIntroKindSheetViewController *sheet = [[TwilightCircleAllyIntroKindSheetViewController alloc] init];
    sheet.ally = ally;
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    __weak typeof(self) weakSelf = self;
    sheet.introKindChosenHandler = ^(NSString *introKind) {
        [weakSelf patchIntroKind:introKind forAllyMark:allyMark];
    };
    [self presentViewController:sheet animated:NO completion:nil];
}

- (void)patchIntroKind:(NSString *)introKind forAllyMark:(NSString *)allyMark {
    if ([self.circleIntroKindPatchLatchMark isEqualToString:allyMark]) {
        return;
    }
    NSString *ownerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ownerMark.length == 0) {
        return;
    }
    self.circleIntroKindPatchLatchMark = allyMark;
    [[TwilightParlorReach shared] patchCircleAllyIntroKindForOwnerMark:ownerMark allyMark:allyMark introKind:introKind completion:^(TwilightCircleAllyRecord *ally, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.circleIntroKindPatchLatchMark = nil;
            if (error || !ally) {
                if (error.localizedDescription.length > 0) {
                    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:error.localizedDescription preferredStyle:UIAlertControllerStyleAlert];
                    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
                    [self presentViewController:alert animated:YES completion:nil];
                }
                return;
            }
            NSUInteger index = [self.circleAllies indexOfObjectPassingTest:^BOOL(TwilightCircleAllyRecord *item, NSUInteger idx, BOOL *stop) {
                return [item.ledgerMark isEqualToString:ally.ledgerMark];
            }];
            if (index == NSNotFound) {
                return;
            }
            NSMutableArray<TwilightCircleAllyRecord *> *mutable = [self.circleAllies mutableCopy];
            mutable[index] = ally;
            self.circleAllies = mutable;
            NSIndexPath *indexPath = [NSIndexPath indexPathForRow:(NSInteger)index inSection:0];
            TwilightCircleAllyCell *cell = (TwilightCircleAllyCell *)[self.alliesTable cellForRowAtIndexPath:indexPath];
            if ([cell isKindOfClass:[TwilightCircleAllyCell class]]) {
                [cell applyAllyRecord:ally nameFont:[self circleFaceW7:15.0] pillFont:[self circleFaceW6:kTwilightCircleAllyIntroLabelSize] cycleIndex:index];
            } else {
                [self.alliesTable reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
            }
        });
    }];
}

- (void)circleMomentsComposeTouched {
    TwilightCircleMomentsComposeViewController *compose = [[TwilightCircleMomentsComposeViewController alloc] init];
    [self.navigationController pushViewController:compose animated:YES];
}

- (void)circleFindAllySummonTouched {
    TwilightCircleFindAllyViewController *findAlly = [[TwilightCircleFindAllyViewController alloc] init];
    [self.navigationController pushViewController:findAlly animated:YES];
}

- (void)circleKinshipInviteTouched {
    KinshipInviteViewController *invite = [[KinshipInviteViewController alloc] init];
    [self.navigationController pushViewController:invite animated:YES];
}

- (void)presentCircleNameSearchWithQuery:(NSString *)query {
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        return;
    }
    [TwilightCircleNameSearchViewController presentOverViewController:self initialQuery:query];
}

- (void)circleSearchSummonTouched {
    [self presentCircleNameSearchWithQuery:self.circleSearchDraft.text];
}

#pragma mark - UITextFieldDelegate

- (BOOL)textFieldShouldBeginEditing:(UITextField *)textField {
    if (textField == self.circleSearchDraft) {
        [self presentCircleNameSearchWithQuery:textField.text];
        return NO;
    }
    return YES;
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    if (textField == self.circleSearchDraft) {
        [self presentCircleNameSearchWithQuery:textField.text];
        return NO;
    }
    return YES;
}

- (void)circleNoticePlateTouched:(UIButton *)sender {
    [self buildCircleNoticeSheetIfNeeded];
    self.circleNoticeVeil.hidden = NO;
    self.circleNoticeVeil.alpha = 0.0;
    [self.view bringSubviewToFront:self.circleNoticeVeil];
    [UIView animateWithDuration:0.2 animations:^{
        self.circleNoticeVeil.alpha = 1.0;
    }];
}

- (void)presentIntroHueLegendIfNeeded {
    if (self.circleMomentsLaneSelected || self.circleAllies.count == 0 || !self.view.window) {
        return;
    }
    if (![[TwilightParlorReach shared] hasActiveLedgerSession] || self.presentedViewController) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    NSString *seenKey = TwilightCircleIntroHueLegendSeenKey(ledgerMark);
    if ([[NSUserDefaults standardUserDefaults] boolForKey:seenKey]) {
        return;
    }
    [[NSUserDefaults standardUserDefaults] setBool:YES forKey:seenKey];
    [TwilightCircleIntroHueLegendViewController presentOverViewController:self];
}

- (void)circleSystemNoticeTouched {
    [self markCircleSystemNoticeBadgeCleared];
    [self refreshCircleSystemNoticeBellDot];
    TwilightSystemNoticeViewController *noticeLane = [[TwilightSystemNoticeViewController alloc] init];
    [self.navigationController pushViewController:noticeLane animated:YES];
}

- (void)dismissCircleNoticeSheet {
    if (!self.circleNoticeVeil || self.circleNoticeVeil.hidden) {
        return;
    }
    [UIView animateWithDuration:0.2 animations:^{
        self.circleNoticeVeil.alpha = 0.0;
    } completion:^(BOOL finished) {
        self.circleNoticeVeil.hidden = YES;
    }];
}

@end
