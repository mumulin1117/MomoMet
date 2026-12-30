#import "TwilightCircleSignalDetailViewController.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightAtriumMurmurRecord.h"
#import "TwilightCircleMurmurCell.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorPeerModeration.h"
#import "TwilightSignalMotionPlayerViewController.h"
#import "TwilightRemotePortrait.h"
#import "TwilightBlankEditing.h"

static UIColor *TwilightCircleDetailMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
}

static UIColor *TwilightCircleDetailPinkTone(void) {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

static UIColor *TwilightCircleDetailBodyTone(void) {
    return [UIColor colorWithRed:0x8C / 255.0 green:0x8A / 255.0 blue:0x94 / 255.0 alpha:1.0];
}

static UIColor *TwilightCircleDetailMetricPlateTone(void) {
    return [UIColor colorWithRed:0x17 / 255.0 green:0x15 / 255.0 blue:0x1D / 255.0 alpha:1.0];
}

static CGFloat const kMetricPlateHeight = 32.0;
static CGFloat const kMetricGlyphLeading = 10.0;
static CGFloat const kMetricLabelTrailing = 12.0;
static CGFloat const kMetricGlyphLabelGap = 8.0;
static CGFloat const kMetricGlyphSize = 17.0;
static CGFloat const kMetricPlateHorizontalPadding = kMetricGlyphLeading + kMetricGlyphSize + kMetricGlyphLabelGap + kMetricLabelTrailing;
static CGFloat const kMetricPlateSpacing = 15.0;

static NSString *TwilightCircleDetailCountCaption(NSInteger count) {
    if (count >= 1000) {
        return [NSString stringWithFormat:@"%.1fK", count / 1000.0];
    }
    return [NSString stringWithFormat:@"%ld", (long)count];
}

@interface TwilightCircleSignalDetailViewController () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, strong) TwilightAtriumSignalRecord *record;
@property (nonatomic, copy) NSArray<TwilightAtriumMurmurRecord *> *murmurs;
@property (nonatomic, copy, nullable) NSString *acclaimLatchMark;
@property (nonatomic, copy, nullable) NSString *murmurAcclaimLatchMark;
@property (nonatomic, assign) BOOL murmurSubmitLatch;

@property (nonatomic, strong) UIView *detailNavPlate;
@property (nonatomic, strong) UIImageView *navPortraitMark;
@property (nonatomic, strong) UILabel *navNameLabel;
@property (nonatomic, strong) UILabel *navTimeLabel;
@property (nonatomic, strong) UITableView *murmursTable;
@property (nonatomic, strong) UIView *postHeaderPlate;
@property (nonatomic, strong) UIView *mediaPlate;
@property (nonatomic, strong) UIImageView *coverMark;
@property (nonatomic, strong) UIImageView *playMark;
@property (nonatomic, strong) UIButton *motionPlate;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *bodyLabel;
@property (nonatomic, strong) UIView *acclaimPlate;
@property (nonatomic, strong) UIButton *acclaimSummonPlate;
@property (nonatomic, strong) UIImageView *acclaimGlyph;
@property (nonatomic, strong) UILabel *acclaimCountLabel;
@property (nonatomic, strong) UIView *murmurMetricPlate;
@property (nonatomic, strong) UIImageView *murmurMetricGlyph;
@property (nonatomic, strong) UILabel *murmurMetricCountLabel;
@property (nonatomic, strong) UILabel *murmursHeadingLabel;
@property (nonatomic, strong) UIView *murmurDraftBar;
@property (nonatomic, strong) UIView *murmurDraftSeparator;
@property (nonatomic, strong) UIView *murmurDraftCapsule;
@property (nonatomic, strong) UITextField *murmurDraft;
@property (nonatomic, strong) UIButton *murmurSendPlate;

@property (nonatomic, strong) NSLayoutConstraint *mediaHeightConstraint;
@property (nonatomic, strong) NSLayoutConstraint *titleTopToMediaConstraint;
@property (nonatomic, strong) NSLayoutConstraint *titleTopToHeaderConstraint;
@property (nonatomic, strong) NSLayoutConstraint *acclaimWidthConstraint;
@property (nonatomic, strong) NSLayoutConstraint *murmurMetricWidthConstraint;

@end

@implementation TwilightCircleSignalDetailViewController

- (instancetype)initWithSignalRecord:(TwilightAtriumSignalRecord *)record {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _record = record;
        _murmurs = @[];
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

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    [self stageCircleSignalDetail];
    [self applySignalRecord:self.record];
    [self refreshSignalFromReach];
    [self reloadMurmursFromReach];
    [self installTwilightBlankDismissEditing];
    [self installTwilightBlankDismissEditingOnView:self.murmursTable];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    [self refreshPostHeaderLayout];
}

- (void)stageCircleSignalDetail {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;

    self.detailNavPlate = [[UIView alloc] init];
    self.detailNavPlate.translatesAutoresizingMaskIntoConstraints = NO;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched) forControlEvents:UIControlEventTouchUpInside];

    self.navPortraitMark = [[UIImageView alloc] init];
    self.navPortraitMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.navPortraitMark.contentMode = UIViewContentModeScaleAspectFill;
    self.navPortraitMark.layer.cornerRadius = 13.0;
    self.navPortraitMark.layer.borderWidth = 1.0;
    self.navPortraitMark.layer.borderColor = UIColor.whiteColor.CGColor;
    self.navPortraitMark.clipsToBounds = YES;

    self.navNameLabel = [[UILabel alloc] init];
    self.navNameLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.navNameLabel.textColor = UIColor.whiteColor;
    self.navNameLabel.font = [self detailFaceW7:15.0];
    self.navNameLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    [self.navNameLabel setContentCompressionResistancePriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];

    self.navTimeLabel = [[UILabel alloc] init];
    self.navTimeLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.navTimeLabel.textColor = TwilightCircleDetailMutedTone();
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

    self.murmursTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.murmursTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.murmursTable.backgroundColor = UIColor.clearColor;
    self.murmursTable.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.murmursTable.dataSource = self;
    self.murmursTable.delegate = self;
    self.murmursTable.rowHeight = UITableViewAutomaticDimension;
    self.murmursTable.estimatedRowHeight = 120.0;
    [self.murmursTable registerClass:[TwilightCircleMurmurCell class] forCellReuseIdentifier:@"TwilightCircleMurmurCell"];

    self.postHeaderPlate = [[UIView alloc] initWithFrame:CGRectMake(0, 0, UIScreen.mainScreen.bounds.size.width, 10.0)];
    [self buildPostHeaderContent];

    UIColor *detailCanvasTone = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    self.murmurDraftBar = [[UIView alloc] init];
    self.murmurDraftBar.translatesAutoresizingMaskIntoConstraints = NO;
    self.murmurDraftBar.backgroundColor = detailCanvasTone;

    self.murmurDraftSeparator = [[UIView alloc] init];
    self.murmurDraftSeparator.translatesAutoresizingMaskIntoConstraints = NO;
    self.murmurDraftSeparator.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];

    self.murmurDraftCapsule = [[UIView alloc] init];
    self.murmurDraftCapsule.translatesAutoresizingMaskIntoConstraints = NO;
    self.murmurDraftCapsule.backgroundColor = [UIColor colorWithRed:0x20 / 255.0 green:0x1E / 255.0 blue:0x29 / 255.0 alpha:1.0];
    self.murmurDraftCapsule.layer.cornerRadius = 22.0;
    self.murmurDraftCapsule.clipsToBounds = YES;

    self.murmurDraft = [[UITextField alloc] init];
    self.murmurDraft.translatesAutoresizingMaskIntoConstraints = NO;
    self.murmurDraft.textColor = UIColor.whiteColor;
    self.murmurDraft.font = [self detailFaceW5:14.0];
    self.murmurDraft.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"コメントを追加...", nil) attributes:@{
        NSForegroundColorAttributeName: TwilightCircleDetailMutedTone(),
        NSFontAttributeName: [self detailFaceW5:14.0]
    }];

    self.murmurSendPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.murmurSendPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.murmurSendPlate setImage:[UIImage imageNamed:@"twilight-circle-signal-detail-send-plate"] forState:UIControlStateNormal];
    [self.murmurSendPlate addTarget:self action:@selector(murmurSendPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:self.detailNavPlate];
    [self.detailNavPlate addSubview:preludeRecall];
    [self.detailNavPlate addSubview:navIdentityRow];
    [self.detailNavPlate addSubview:morePlate];
    [self.view addSubview:self.murmursTable];
    [self.view addSubview:self.murmurDraftBar];
    [self.murmurDraftBar addSubview:self.murmurDraftSeparator];
    [self.murmurDraftBar addSubview:self.murmurDraftCapsule];
    [self.murmurDraftCapsule addSubview:self.murmurDraft];
    [self.murmurDraftCapsule addSubview:self.murmurSendPlate];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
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
        [morePlate.centerYAnchor constraintEqualToAnchor:self.detailNavPlate.centerYAnchor],
        [morePlate.widthAnchor constraintEqualToConstant:24.0],
        [morePlate.heightAnchor constraintEqualToConstant:24.0],

        [self.murmurDraftBar.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.murmurDraftBar.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.murmurDraftBar.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor],

        [self.murmurDraftSeparator.leadingAnchor constraintEqualToAnchor:self.murmurDraftBar.leadingAnchor],
        [self.murmurDraftSeparator.trailingAnchor constraintEqualToAnchor:self.murmurDraftBar.trailingAnchor],
        [self.murmurDraftSeparator.topAnchor constraintEqualToAnchor:self.murmurDraftBar.topAnchor],
        [self.murmurDraftSeparator.heightAnchor constraintEqualToConstant:0.5],

        [self.murmurDraftCapsule.leadingAnchor constraintEqualToAnchor:self.murmurDraftBar.leadingAnchor constant:16.0],
        [self.murmurDraftCapsule.trailingAnchor constraintEqualToAnchor:self.murmurDraftBar.trailingAnchor constant:-16.0],
        [self.murmurDraftCapsule.topAnchor constraintEqualToAnchor:self.murmurDraftSeparator.bottomAnchor constant:8.0],
        [self.murmurDraftCapsule.bottomAnchor constraintEqualToAnchor:self.murmurDraftBar.bottomAnchor constant:-4.0],
        [self.murmurDraftCapsule.heightAnchor constraintEqualToConstant:44.0],

        [self.murmurSendPlate.trailingAnchor constraintEqualToAnchor:self.murmurDraftCapsule.trailingAnchor constant:-4.0],
        [self.murmurSendPlate.centerYAnchor constraintEqualToAnchor:self.murmurDraftCapsule.centerYAnchor],
        [self.murmurSendPlate.widthAnchor constraintEqualToConstant:36.0],
        [self.murmurSendPlate.heightAnchor constraintEqualToConstant:36.0],

        [self.murmurDraft.leadingAnchor constraintEqualToAnchor:self.murmurDraftCapsule.leadingAnchor constant:16.0],
        [self.murmurDraft.trailingAnchor constraintEqualToAnchor:self.murmurSendPlate.leadingAnchor constant:-8.0],
        [self.murmurDraft.centerYAnchor constraintEqualToAnchor:self.murmurDraftCapsule.centerYAnchor],

        [self.murmursTable.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.murmursTable.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.murmursTable.topAnchor constraintEqualToAnchor:self.detailNavPlate.bottomAnchor],
        [self.murmursTable.bottomAnchor constraintEqualToAnchor:self.murmurDraftBar.topAnchor]
    ]];

    self.murmursTable.tableHeaderView = self.postHeaderPlate;
}

- (void)buildPostHeaderContent {
    self.mediaPlate = [[UIView alloc] init];
    self.mediaPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.mediaPlate.clipsToBounds = YES;

    self.coverMark = [[UIImageView alloc] init];
    self.coverMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.coverMark.contentMode = UIViewContentModeScaleAspectFill;
    self.coverMark.clipsToBounds = YES;

    self.playMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-discover-play-glyph"]];
    self.playMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.playMark.hidden = YES;

    self.motionPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.motionPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.motionPlate.hidden = YES;
    [self.motionPlate addTarget:self action:@selector(motionPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleLabel.textColor = UIColor.whiteColor;
    self.titleLabel.font = [UIFont fontWithName:@"HiraginoSans-W7" size:18.0] ?: [UIFont systemFontOfSize:18 weight:UIFontWeightBold];
    self.titleLabel.numberOfLines = 0;

    self.bodyLabel = [[UILabel alloc] init];
    self.bodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.bodyLabel.textColor = TwilightCircleDetailBodyTone();
    self.bodyLabel.font = [self detailFaceW5:13.0];
    self.bodyLabel.numberOfLines = 0;

    self.acclaimPlate = [self metricPlateView];
    self.acclaimGlyph = [[UIImageView alloc] init];
    self.acclaimGlyph.translatesAutoresizingMaskIntoConstraints = NO;
    self.acclaimCountLabel = [self metricCountLabel];
    self.acclaimSummonPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.acclaimSummonPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.acclaimSummonPlate addTarget:self action:@selector(acclaimPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    self.murmurMetricPlate = [self metricPlateView];
    self.murmurMetricGlyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-moments-murmur-glyph"]];
    self.murmurMetricGlyph.translatesAutoresizingMaskIntoConstraints = NO;
    self.murmurMetricCountLabel = [self metricCountLabel];

    self.murmursHeadingLabel = [[UILabel alloc] init];
    self.murmursHeadingLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.murmursHeadingLabel.textColor = UIColor.whiteColor;
    self.murmursHeadingLabel.font = [self detailFaceW7:16.0];

    [self.postHeaderPlate addSubview:self.mediaPlate];
    [self.mediaPlate addSubview:self.coverMark];
    [self.mediaPlate addSubview:self.playMark];
    [self.mediaPlate addSubview:self.motionPlate];
    [self.postHeaderPlate addSubview:self.titleLabel];
    [self.postHeaderPlate addSubview:self.bodyLabel];
    [self.postHeaderPlate addSubview:self.acclaimPlate];
    [self.acclaimPlate addSubview:self.acclaimGlyph];
    [self.acclaimPlate addSubview:self.acclaimCountLabel];
    [self.acclaimPlate addSubview:self.acclaimSummonPlate];
    [self.postHeaderPlate addSubview:self.murmurMetricPlate];
    [self.murmurMetricPlate addSubview:self.murmurMetricGlyph];
    [self.murmurMetricPlate addSubview:self.murmurMetricCountLabel];
    [self.postHeaderPlate addSubview:self.murmursHeadingLabel];

    [self attachMetricContentToPlate:self.acclaimPlate glyph:self.acclaimGlyph countLabel:self.acclaimCountLabel];
    [self attachMetricContentToPlate:self.murmurMetricPlate glyph:self.murmurMetricGlyph countLabel:self.murmurMetricCountLabel];

    CGFloat mediaWidth = UIScreen.mainScreen.bounds.size.width;
    [NSLayoutConstraint activateConstraints:@[
        [self.mediaPlate.leadingAnchor constraintEqualToAnchor:self.postHeaderPlate.leadingAnchor],
        [self.mediaPlate.trailingAnchor constraintEqualToAnchor:self.postHeaderPlate.trailingAnchor],
        [self.mediaPlate.topAnchor constraintEqualToAnchor:self.postHeaderPlate.topAnchor],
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
        [self.titleLabel.leadingAnchor constraintEqualToAnchor:self.postHeaderPlate.leadingAnchor constant:15.0],
        [self.titleLabel.trailingAnchor constraintEqualToAnchor:self.postHeaderPlate.trailingAnchor constant:-15.0],
        [self.bodyLabel.leadingAnchor constraintEqualToAnchor:self.titleLabel.leadingAnchor],
        [self.bodyLabel.trailingAnchor constraintEqualToAnchor:self.titleLabel.trailingAnchor],
        [self.bodyLabel.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:10.0],
        [self.acclaimPlate.leadingAnchor constraintEqualToAnchor:self.titleLabel.leadingAnchor],
        [self.acclaimPlate.topAnchor constraintEqualToAnchor:self.bodyLabel.bottomAnchor constant:12.0],
        [self.acclaimPlate.heightAnchor constraintEqualToConstant:kMetricPlateHeight],
        [self.acclaimSummonPlate.leadingAnchor constraintEqualToAnchor:self.acclaimPlate.leadingAnchor],
        [self.acclaimSummonPlate.trailingAnchor constraintEqualToAnchor:self.acclaimPlate.trailingAnchor],
        [self.acclaimSummonPlate.topAnchor constraintEqualToAnchor:self.acclaimPlate.topAnchor],
        [self.acclaimSummonPlate.bottomAnchor constraintEqualToAnchor:self.acclaimPlate.bottomAnchor],
        [self.murmurMetricPlate.leadingAnchor constraintEqualToAnchor:self.acclaimPlate.trailingAnchor constant:kMetricPlateSpacing],
        [self.murmurMetricPlate.centerYAnchor constraintEqualToAnchor:self.acclaimPlate.centerYAnchor],
        [self.murmurMetricPlate.heightAnchor constraintEqualToConstant:kMetricPlateHeight],
        [self.murmursHeadingLabel.leadingAnchor constraintEqualToAnchor:self.titleLabel.leadingAnchor],
        [self.murmursHeadingLabel.trailingAnchor constraintEqualToAnchor:self.titleLabel.trailingAnchor],
        [self.murmursHeadingLabel.topAnchor constraintEqualToAnchor:self.acclaimPlate.bottomAnchor constant:20.0],
        [self.murmursHeadingLabel.bottomAnchor constraintEqualToAnchor:self.postHeaderPlate.bottomAnchor constant:-8.0]
    ]];

    self.mediaHeightConstraint = [self.mediaPlate.heightAnchor constraintEqualToConstant:mediaWidth - 40.0];
    self.mediaHeightConstraint.active = YES;
    self.titleTopToMediaConstraint = [self.titleLabel.topAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor constant:15.0];
    self.titleTopToHeaderConstraint = [self.titleLabel.topAnchor constraintEqualToAnchor:self.postHeaderPlate.topAnchor constant:15.0];
    self.titleTopToHeaderConstraint.active = YES;
    self.acclaimWidthConstraint = [self.acclaimPlate.widthAnchor constraintEqualToConstant:72.0];
    self.acclaimWidthConstraint.active = YES;
    self.murmurMetricWidthConstraint = [self.murmurMetricPlate.widthAnchor constraintEqualToConstant:72.0];
    self.murmurMetricWidthConstraint.active = YES;
}

- (UIView *)metricPlateView {
    UIView *plate = [[UIView alloc] init];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = TwilightCircleDetailMetricPlateTone();
    plate.layer.cornerRadius = kMetricPlateHeight * 0.5;
    return plate;
}

- (UILabel *)metricCountLabel {
    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.font = [self detailFaceW5:12.0];
    label.textColor = TwilightCircleDetailMutedTone();
    return label;
}

- (void)attachMetricContentToPlate:(UIView *)plate glyph:(UIImageView *)glyph countLabel:(UILabel *)countLabel {
    glyph.contentMode = UIViewContentModeScaleAspectFit;
    [NSLayoutConstraint activateConstraints:@[
        [glyph.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor constant:kMetricGlyphLeading],
        [glyph.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [glyph.widthAnchor constraintEqualToConstant:kMetricGlyphSize],
        [glyph.heightAnchor constraintEqualToConstant:kMetricGlyphSize],
        [countLabel.leadingAnchor constraintEqualToAnchor:glyph.trailingAnchor constant:kMetricGlyphLabelGap],
        [countLabel.trailingAnchor constraintEqualToAnchor:plate.trailingAnchor constant:-kMetricLabelTrailing],
        [countLabel.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor]
    ]];
}

- (void)refreshPostHeaderLayout {
    if (!self.postHeaderPlate || !self.murmursTable) {
        return;
    }
    CGFloat width = self.murmursTable.bounds.size.width;
    if (width <= 0.0) {
        width = UIScreen.mainScreen.bounds.size.width;
    }
    self.postHeaderPlate.translatesAutoresizingMaskIntoConstraints = YES;
    CGFloat height = [self.postHeaderPlate systemLayoutSizeFittingSize:CGSizeMake(width, UILayoutFittingCompressedSize.height)
                                         withHorizontalFittingPriority:UILayoutPriorityRequired
                                               verticalFittingPriority:UILayoutPriorityFittingSizeLevel].height;
    CGRect frame = self.postHeaderPlate.frame;
    frame.size.width = width;
    frame.size.height = ceil(height);
    self.postHeaderPlate.frame = frame;
    self.murmursTable.tableHeaderView = self.postHeaderPlate;
}

- (void)applySignalRecord:(TwilightAtriumSignalRecord *)record {
    self.record = record;
    self.navNameLabel.text = record.parlorName.length > 0 ? record.parlorName : @"—";
    NSString *postedCaption = TwilightSocialTimeCaption(record.signalAt);
    self.navTimeLabel.text = postedCaption;
    self.navTimeLabel.hidden = postedCaption.length == 0;
    [TwilightRemotePortrait applyPortraitURL:record.portrait toImageView:self.navPortraitMark];
    self.titleLabel.text = record.signalTitle;

    NSMutableParagraphStyle *paragraph = [[NSMutableParagraphStyle alloc] init];
    paragraph.lineSpacing = 7.0;
    self.bodyLabel.attributedText = [[NSAttributedString alloc] initWithString:record.signalBody ?: @"" attributes:@{
        NSFontAttributeName: [self detailFaceW5:13.0],
        NSForegroundColorAttributeName: TwilightCircleDetailBodyTone(),
        NSParagraphStyleAttributeName: paragraph
    }];

    BOOL isMotion = [record.signalKind isEqualToString:@"motion"];
    BOOL isStill = [record.signalKind isEqualToString:@"still"];
    BOOL showMedia = (isMotion || isStill) && record.signalCover.length > 0;
    CGFloat mediaWidth = UIScreen.mainScreen.bounds.size.width;
    self.mediaPlate.hidden = !showMedia;
    self.playMark.hidden = !isMotion;
    self.motionPlate.hidden = !isMotion || record.signalMotion.length == 0;
    self.titleTopToMediaConstraint.active = showMedia;
    self.titleTopToHeaderConstraint.active = !showMedia;
    if (showMedia) {
        self.mediaHeightConstraint.constant = mediaWidth - 40.0;
        [TwilightRemotePortrait applyPortraitURL:record.signalCover toImageView:self.coverMark];
    } else {
        self.mediaHeightConstraint.constant = 0.0;
        self.coverMark.image = nil;
    }

    [self applyAcclaimMetricsForRecord:record];
    NSString *murmurCaption = TwilightCircleDetailCountCaption(record.murmurCount);
    self.murmurMetricCountLabel.text = murmurCaption;
    self.murmurMetricWidthConstraint.constant = [self metricPlateWidthForCaption:murmurCaption];
    self.murmursHeadingLabel.text = [NSString stringWithFormat:NSLocalizedString(@"コメント・%@", nil), murmurCaption];
    [self refreshPostHeaderLayout];
}

- (CGFloat)metricPlateWidthForCaption:(NSString *)caption {
    UIFont *font = [self detailFaceW5:12.0];
    CGFloat textWidth = [caption boundingRectWithSize:CGSizeMake(CGFLOAT_MAX, kMetricPlateHeight)
                                              options:NSStringDrawingUsesLineFragmentOrigin
                                           attributes:@{NSFontAttributeName: font}
                                              context:nil].size.width;
    return ceil(textWidth) + kMetricPlateHorizontalPadding;
}

- (void)applyAcclaimMetricsForRecord:(TwilightAtriumSignalRecord *)record {
    NSString *caption = TwilightCircleDetailCountCaption(record.acclaimCount);
    self.acclaimCountLabel.text = caption;
    self.acclaimCountLabel.textColor = record.acclaimHeld ? TwilightCircleDetailPinkTone() : TwilightCircleDetailMutedTone();
    NSString *asset = record.acclaimHeld ? @"twilight-circle-moments-acclaim-lit-glyph" : @"twilight-circle-moments-acclaim-dim-glyph";
    self.acclaimGlyph.image = [UIImage imageNamed:asset];
    self.acclaimWidthConstraint.constant = [self metricPlateWidthForCaption:caption];
}

- (void)refreshSignalFromReach {
    if (self.record.signalMark.length == 0) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    [[TwilightParlorReach shared] fetchAtriumSignalWithMark:self.record.signalMark ledgerMark:ledgerMark completion:^(TwilightAtriumSignalRecord *signal, NSError *error) {
        if (!error && signal) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [self applySignalRecord:signal];
            });
        }
    }];
}

- (void)reloadMurmursFromReach {
    if (self.record.signalMark.length == 0) {
        return;
    }
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    [[TwilightParlorReach shared] fetchAtriumMurmursForSignalMark:self.record.signalMark
                                                       ledgerMark:viewerMark
                                                       completion:^(NSArray<TwilightAtriumMurmurRecord *> *murmurs, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (error) {
                NSLog(@"[CircleSignalDetail] murmurs error: %@", error.localizedDescription);
                return;
            }
            self.murmurs = murmurs ?: @[];
            NSInteger loadedTally = (NSInteger)self.murmurs.count;
            if (loadedTally > self.record.murmurCount) {
                self.record.murmurCount = loadedTally;
                [self applySignalRecord:self.record];
            }
            [self.murmursTable reloadData];
        });
    }];
}

- (void)murmurSendPlateTouched {
    if (self.murmurSubmitLatch || self.record.signalMark.length == 0) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    NSString *body = [self.murmurDraft.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (body.length == 0) {
        [self presentMurmurAlertWithMessage:NSLocalizedString(@"コメントを入力してください。", nil)];
        return;
    }
    if (ledgerMark.length == 0) {
        [self presentMurmurAlertWithMessage:NSLocalizedString(@"アカウント情報の取得に失敗しました。", nil)];
        return;
    }
    self.murmurSubmitLatch = YES;
    self.murmurSendPlate.enabled = NO;
    [[TwilightParlorReach shared] postAtriumMurmurForSignalMark:self.record.signalMark
                                                       ledgerMark:ledgerMark
                                                       murmurBody:body
                                                       completion:^(TwilightAtriumMurmurRecord *murmur, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.murmurSubmitLatch = NO;
            self.murmurSendPlate.enabled = YES;
            if (error || !murmur) {
                NSString *message = error.localizedDescription.length > 0 ? error.localizedDescription : NSLocalizedString(@"通信に失敗しました。しばらくしてからお試しください。", nil);
                [self presentMurmurAlertWithMessage:message];
                return;
            }
            self.murmurDraft.text = @"";
            [self.murmurDraft resignFirstResponder];
            NSMutableArray<TwilightAtriumMurmurRecord *> *updated = [self.murmurs mutableCopy] ?: [NSMutableArray array];
            [updated addObject:murmur];
            self.murmurs = updated;
            self.record.murmurCount = MAX(self.record.murmurCount + 1, (NSInteger)self.murmurs.count);
            [self applySignalRecord:self.record];
            [self.murmursTable reloadData];
            if (self.murmurs.count > 0) {
                NSIndexPath *last = [NSIndexPath indexPathForRow:(NSInteger)self.murmurs.count - 1 inSection:0];
                [self.murmursTable scrollToRowAtIndexPath:last atScrollPosition:UITableViewScrollPositionBottom animated:YES];
            }
        });
    }];
}

- (void)presentMurmurAlertWithMessage:(NSString *)message {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)acclaimPlateTouched {
    if (self.record.signalMark.length == 0 || [self.acclaimLatchMark isEqualToString:self.record.signalMark]) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    self.acclaimLatchMark = self.record.signalMark;
    [[TwilightParlorReach shared] toggleAtriumSignalAcclaimForSignalMark:self.record.signalMark ledgerMark:ledgerMark completion:^(TwilightAtriumSignalRecord *signal, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.acclaimLatchMark = nil;
            if (error || !signal) {
                return;
            }
            [self applySignalRecord:signal];
        });
    }];
}

- (void)toggleMurmurAcclaimAtIndex:(NSInteger)index {
    if (index < 0 || index >= (NSInteger)self.murmurs.count) {
        return;
    }
    TwilightAtriumMurmurRecord *murmur = self.murmurs[(NSUInteger)index];
    if (murmur.murmurMark.length == 0 || [self.murmurAcclaimLatchMark isEqualToString:murmur.murmurMark]) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    self.murmurAcclaimLatchMark = murmur.murmurMark;
    [[TwilightParlorReach shared] toggleAtriumMurmurAcclaimForMurmurMark:murmur.murmurMark ledgerMark:ledgerMark completion:^(TwilightAtriumMurmurRecord *updated, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.murmurAcclaimLatchMark = nil;
            if (error || !updated) {
                return;
            }
            NSMutableArray<TwilightAtriumMurmurRecord *> *mutable = [self.murmurs mutableCopy] ?: [NSMutableArray array];
            for (NSUInteger i = 0; i < mutable.count; i++) {
                if ([mutable[i].murmurMark isEqualToString:updated.murmurMark]) {
                    mutable[i] = updated;
                    self.murmurs = mutable;
                    [self.murmursTable reloadRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:(NSInteger)i inSection:0]] withRowAnimation:UITableViewRowAnimationNone];
                    return;
                }
            }
        });
    }];
}

#pragma mark - UITableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.murmurs.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    TwilightCircleMurmurCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TwilightCircleMurmurCell" forIndexPath:indexPath];
    TwilightAtriumMurmurRecord *murmur = self.murmurs[(NSUInteger)indexPath.row];
    [cell applyMurmurRecord:murmur timeCaption:TwilightSocialTimeCaption(murmur.murmurAt)];
    __weak typeof(self) weakSelf = self;
    NSInteger row = indexPath.row;
    cell.acclaimPlateTouchedHandler = ^{
        [weakSelf toggleMurmurAcclaimAtIndex:row];
    };
    return cell;
}

#pragma mark - Actions

- (void)preludeRecallTouched {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)motionPlateTouched {
    [TwilightSignalMotionPlayerViewController presentFromViewController:self motionURL:self.record.signalMotion];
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

@end
