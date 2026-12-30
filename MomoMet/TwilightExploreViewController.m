#import "TwilightExploreViewController.h"
#import "TwilightExploreSignalDetailViewController.h"
#import "SparkPromptForgeViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorPeerModeration.h"
#import "TwilightSignalMotionPlayerViewController.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightRemotePortrait.h"
#import "MoeLoadGifVeil.h"

static UIColor *TwilightExploreCanvasTone(void) {
    return [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
}

static UIColor *TwilightExploreMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
}

@interface TwilightExploreSignalCell : UITableViewCell

@property (nonatomic, strong) NSLayoutConstraint *mediaWidthConstraint;
@property (nonatomic, strong) NSLayoutConstraint *mediaHeightConstraint;
@property (nonatomic, strong) NSLayoutConstraint *titleTopToMediaConstraint;
@property (nonatomic, strong) NSLayoutConstraint *titleTopToHeaderConstraint;
@property (nonatomic, strong) UIImageView *portraitMark;
@property (nonatomic, strong) UILabel *parlorNameLabel;
@property (nonatomic, strong) UILabel *signalTimeLabel;
@property (nonatomic, strong) UIButton *morePlate;
@property (nonatomic, copy, nullable) void (^morePlateTouchedHandler)(void);
@property (nonatomic, copy, nullable) void (^motionPlateTouchedHandler)(void);
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *bodyLabel;
@property (nonatomic, strong) UIView *mediaPlate;
@property (nonatomic, strong) UIImageView *coverMark;
@property (nonatomic, strong) UIImageView *playMark;
@property (nonatomic, strong) UIButton *motionPlate;
@property (nonatomic, strong) UIImageView *kindMark;
@property (nonatomic, strong) NSLayoutConstraint *kindTopConstraint;
@property (nonatomic, strong) NSLayoutConstraint *kindWidthConstraint;
@property (nonatomic, strong) NSLayoutConstraint *kindHeightConstraint;

@end

@implementation TwilightExploreSignalCell

- (UIFont *)exploreFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)exploreFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = UIColor.clearColor;
        self.contentView.backgroundColor = UIColor.clearColor;

        self.portraitMark = [[UIImageView alloc] init];
        self.portraitMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.portraitMark.contentMode = UIViewContentModeScaleAspectFill;
        self.portraitMark.layer.cornerRadius = 13.0;
        self.portraitMark.layer.borderWidth = 1.0;
        self.portraitMark.layer.borderColor = UIColor.whiteColor.CGColor;
        self.portraitMark.clipsToBounds = YES;
        self.portraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];

        self.parlorNameLabel = [[UILabel alloc] init];
        self.parlorNameLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.parlorNameLabel.textColor = UIColor.whiteColor;
        self.parlorNameLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightBold];

        self.signalTimeLabel = [[UILabel alloc] init];
        self.signalTimeLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.signalTimeLabel.textColor = TwilightExploreMutedTone();
        self.signalTimeLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];

        self.morePlate = [UIButton buttonWithType:UIButtonTypeCustom];
        self.morePlate.translatesAutoresizingMaskIntoConstraints = NO;
        [self.morePlate setImage:[UIImage imageNamed:@"twilight-discover-more-glyph"] forState:UIControlStateNormal];
        [self.morePlate addTarget:self action:@selector(morePlateTouched) forControlEvents:UIControlEventTouchUpInside];

        self.titleLabel = [[UILabel alloc] init];
        self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.titleLabel.textColor = UIColor.whiteColor;
        self.titleLabel.font = [self exploreFaceW7:16.0];
        self.titleLabel.numberOfLines = 0;

        self.bodyLabel = [[UILabel alloc] init];
        self.bodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.bodyLabel.textColor = UIColor.whiteColor;
        self.bodyLabel.font = [self exploreFaceW5:12.0];
        self.bodyLabel.numberOfLines = 2;

        self.mediaPlate = [[UIView alloc] init];
        self.mediaPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.mediaPlate.layer.cornerRadius = 16.0;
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

        UIButton *motionPlate = [UIButton buttonWithType:UIButtonTypeCustom];
        motionPlate.translatesAutoresizingMaskIntoConstraints = NO;
        motionPlate.hidden = YES;
        [motionPlate addTarget:self action:@selector(motionPlateTouched) forControlEvents:UIControlEventTouchUpInside];
        self.motionPlate = motionPlate;

        self.kindMark = [[UIImageView alloc] init];
        self.kindMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.kindMark.contentMode = UIViewContentModeScaleAspectFit;
        self.kindMark.userInteractionEnabled = NO;

        [self.contentView addSubview:self.portraitMark];
        [self.contentView addSubview:self.parlorNameLabel];
        [self.contentView addSubview:self.signalTimeLabel];
        [self.contentView addSubview:self.morePlate];
        [self.contentView addSubview:self.mediaPlate];
        [self.mediaPlate addSubview:self.coverMark];
        [self.mediaPlate addSubview:self.playMark];
        [self.mediaPlate addSubview:motionPlate];
        [self.contentView addSubview:self.titleLabel];
        [self.contentView addSubview:self.bodyLabel];
        [self.contentView addSubview:self.kindMark];

        UILayoutGuide *margins = self.contentView.layoutMarginsGuide;
        [NSLayoutConstraint activateConstraints:@[
            [self.portraitMark.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.portraitMark.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:15.0],
            [self.portraitMark.widthAnchor constraintEqualToConstant:26.0],
            [self.portraitMark.heightAnchor constraintEqualToConstant:26.0],

            [self.morePlate.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-6.0],
            [self.morePlate.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:15.0],
            [self.morePlate.widthAnchor constraintEqualToConstant:20.0],
            [self.morePlate.heightAnchor constraintEqualToConstant:20.0],

            [self.parlorNameLabel.leadingAnchor constraintEqualToAnchor:self.portraitMark.trailingAnchor constant:8.0],
            [self.parlorNameLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.morePlate.leadingAnchor constant:-8.0],
            [self.parlorNameLabel.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:10.0],
            [self.parlorNameLabel.heightAnchor constraintEqualToConstant:20.0],

            [self.signalTimeLabel.leadingAnchor constraintEqualToAnchor:self.portraitMark.trailingAnchor constant:8.0],
            [self.signalTimeLabel.topAnchor constraintEqualToAnchor:self.parlorNameLabel.bottomAnchor constant:2.0],
            [self.signalTimeLabel.heightAnchor constraintEqualToConstant:14.0],

            [self.mediaPlate.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.mediaPlate.topAnchor constraintEqualToAnchor:self.portraitMark.bottomAnchor constant:14.0],

            [self.titleLabel.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.titleLabel.trailingAnchor constraintEqualToAnchor:margins.trailingAnchor],

            [self.bodyLabel.leadingAnchor constraintEqualToAnchor:self.titleLabel.leadingAnchor],
            [self.bodyLabel.trailingAnchor constraintEqualToAnchor:self.titleLabel.trailingAnchor],
            [self.bodyLabel.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:7.0],

            [self.kindMark.leadingAnchor constraintEqualToAnchor:self.bodyLabel.leadingAnchor],
            [self.kindMark.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-15.0],

            [self.coverMark.leadingAnchor constraintEqualToAnchor:self.mediaPlate.leadingAnchor],
            [self.coverMark.trailingAnchor constraintEqualToAnchor:self.mediaPlate.trailingAnchor],
            [self.coverMark.topAnchor constraintEqualToAnchor:self.mediaPlate.topAnchor],
            [self.coverMark.bottomAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor],

            [self.playMark.centerXAnchor constraintEqualToAnchor:self.mediaPlate.centerXAnchor],
            [self.playMark.centerYAnchor constraintEqualToAnchor:self.mediaPlate.centerYAnchor],
            [self.playMark.widthAnchor constraintEqualToConstant:56.0],
            [self.playMark.heightAnchor constraintEqualToConstant:56.0],

            [motionPlate.leadingAnchor constraintEqualToAnchor:self.mediaPlate.leadingAnchor],
            [motionPlate.trailingAnchor constraintEqualToAnchor:self.mediaPlate.trailingAnchor],
            [motionPlate.topAnchor constraintEqualToAnchor:self.mediaPlate.topAnchor],
            [motionPlate.bottomAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor]
        ]];

        self.mediaWidthConstraint = [self.mediaPlate.widthAnchor constraintEqualToConstant:215.0];
        self.mediaHeightConstraint = [self.mediaPlate.heightAnchor constraintEqualToConstant:178.0];
        self.mediaWidthConstraint.active = YES;
        self.mediaHeightConstraint.active = YES;

        self.titleTopToMediaConstraint = [self.titleLabel.topAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor constant:12.0];
        self.titleTopToHeaderConstraint = [self.titleLabel.topAnchor constraintEqualToAnchor:self.portraitMark.bottomAnchor constant:14.0];
        self.titleTopToHeaderConstraint.active = YES;

        self.kindTopConstraint = [self.kindMark.topAnchor constraintEqualToAnchor:self.bodyLabel.bottomAnchor constant:10.0];
        self.kindWidthConstraint = [self.kindMark.widthAnchor constraintEqualToConstant:0.0];
        self.kindHeightConstraint = [self.kindMark.heightAnchor constraintEqualToConstant:0.0];
        self.kindTopConstraint.active = YES;
        self.kindWidthConstraint.active = YES;
        self.kindHeightConstraint.active = YES;
    }
    return self;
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

- (void)applyRecord:(TwilightAtriumSignalRecord *)record timeCaption:(NSString *)timeCaption {
    self.parlorNameLabel.text = record.parlorName.length > 0 ? record.parlorName : @"—";
    self.signalTimeLabel.text = timeCaption;
    self.titleLabel.text = record.signalTitle;
    NSMutableParagraphStyle *bodyParagraph = [[NSMutableParagraphStyle alloc] init];
    bodyParagraph.lineSpacing = 5.0;
    NSString *bodyCopy = record.signalBody ?: @"";
    self.bodyLabel.attributedText = [[NSAttributedString alloc] initWithString:bodyCopy attributes:@{
        NSFontAttributeName: [self exploreFaceW5:12.0],
        NSForegroundColorAttributeName: UIColor.whiteColor,
        NSParagraphStyleAttributeName: bodyParagraph
    }];
    [TwilightRemotePortrait applyPortraitURL:record.portrait toImageView:self.portraitMark];
    [self applyKindMarkForSignalKind:record.signalKind];

    BOOL isMotion = [record.signalKind isEqualToString:@"motion"];
    BOOL isStill = [record.signalKind isEqualToString:@"still"];
    BOOL showMedia = (isMotion || isStill) && record.signalCover.length > 0;

    self.mediaPlate.hidden = !showMedia;
    self.playMark.hidden = !isMotion;
    self.motionPlate.hidden = !isMotion || record.signalMotion.length == 0;
    self.titleTopToMediaConstraint.active = showMedia;
    self.titleTopToHeaderConstraint.active = !showMedia;

    if (showMedia) {
        self.mediaWidthConstraint.constant = isMotion ? 215.0 : 183.0;
        self.mediaHeightConstraint.constant = isMotion ? 178.0 : 227.0;
        [TwilightRemotePortrait applyPortraitURL:record.signalCover toImageView:self.coverMark];
    } else {
        self.mediaWidthConstraint.constant = 0.0;
        self.mediaHeightConstraint.constant = 0.0;
        self.coverMark.image = nil;
    }
}

- (void)morePlateTouched {
    if (self.morePlateTouchedHandler) {
        self.morePlateTouchedHandler();
    }
}

- (void)motionPlateTouched {
    if (self.motionPlateTouchedHandler) {
        self.motionPlateTouchedHandler();
    }
}

- (void)prepareForReuse {
    [super prepareForReuse];
    self.morePlateTouchedHandler = nil;
    self.motionPlateTouchedHandler = nil;
}

@end

@interface TwilightExploreViewController () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, strong) UIView *exploreTopBar;
@property (nonatomic, strong) UIButton *icebreakPlate;
@property (nonatomic, strong) UITableView *signalTable;
@property (nonatomic, copy) NSArray<TwilightAtriumSignalRecord *> *signals;
@property (nonatomic, strong) CAGradientLayer *icebreakGradient;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;
@property (nonatomic, assign) NSInteger exploreListVeilDepth;

@end

@implementation TwilightExploreViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = TwilightExploreCanvasTone();
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    [self.view addSubview:twilightVeil];
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
    ]];
    self.signals = @[];

    self.signalTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.signalTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.signalTable.backgroundColor = UIColor.clearColor;
    self.signalTable.separatorStyle = UITableViewCellSeparatorStyleSingleLine;
    self.signalTable.separatorColor = [UIColor colorWithRed:0x36 / 255.0 green:0x36 / 255.0 blue:0x36 / 255.0 alpha:0.5];
    self.signalTable.separatorInset = UIEdgeInsetsMake(0, 15.0, 0, 15.0);
    self.signalTable.separatorInsetReference = UITableViewSeparatorInsetFromCellEdges;
    self.signalTable.dataSource = self;
    self.signalTable.delegate = self;
    self.signalTable.rowHeight = UITableViewAutomaticDimension;
    self.signalTable.estimatedRowHeight = 420.0;
    [self.signalTable registerClass:[TwilightExploreSignalCell class] forCellReuseIdentifier:@"TwilightExploreSignalCell"];

    [self stageExploreTopBar];

    UIRefreshControl *refresh = [[UIRefreshControl alloc] init];
    refresh.tintColor = UIColor.whiteColor;
    [refresh addTarget:self action:@selector(reloadExploreSignals) forControlEvents:UIControlEventValueChanged];
    self.signalTable.refreshControl = refresh;

    [self.view addSubview:self.exploreTopBar];
    [self.view addSubview:self.signalTable];
    [self.view bringSubviewToFront:self.exploreTopBar];
    [self.view bringSubviewToFront:self.signalTable];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [self.exploreTopBar.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.exploreTopBar.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.exploreTopBar.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [self.exploreTopBar.heightAnchor constraintEqualToConstant:71.0],

        [self.signalTable.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.signalTable.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.signalTable.topAnchor constraintEqualToAnchor:self.exploreTopBar.bottomAnchor],
        [self.signalTable.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
    ]];

    [self reloadExploreSignals];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self reloadExploreSignals];
}

- (void)stageExploreTopBar {
    static CGFloat const kPlateInset = 15.0;
    static CGFloat const kTitleSealWidth = 158.0;
    static CGFloat const kTitleSealHeight = 71.0;
    static CGFloat const kIcebreakWidth = 110.0;
    static CGFloat const kIcebreakHeight = 32.0;

    self.exploreTopBar = [[UIView alloc] init];
    self.exploreTopBar.translatesAutoresizingMaskIntoConstraints = NO;
    self.exploreTopBar.backgroundColor = UIColor.clearColor;

    UIImageView *titleSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-discover-title-seal"]];
    titleSeal.translatesAutoresizingMaskIntoConstraints = NO;
    titleSeal.contentMode = UIViewContentModeScaleAspectFit;

    self.icebreakPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.icebreakPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.icebreakPlate.layer.cornerRadius = kIcebreakHeight * 0.5;
    self.icebreakPlate.clipsToBounds = YES;

    UIImage *plusGlyph = [[UIImage imageNamed:@"twilight-discover-icebreak-plus"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIButtonConfiguration *icebreakConfig = [UIButtonConfiguration plainButtonConfiguration];
    icebreakConfig.image = plusGlyph;
    icebreakConfig.title = NSLocalizedString(@"アイスブレイク", nil);
    icebreakConfig.imagePlacement = NSDirectionalRectEdgeLeading;
    icebreakConfig.imagePadding = 4.0;
    icebreakConfig.baseForegroundColor = UIColor.whiteColor;
    icebreakConfig.background.backgroundColor = UIColor.clearColor;
    icebreakConfig.contentInsets = NSDirectionalEdgeInsetsMake(0, 8, 0, 8);
    icebreakConfig.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *incoming) {
        NSMutableDictionary<NSAttributedStringKey, id> *outgoing = [incoming mutableCopy];
        outgoing[NSFontAttributeName] = [UIFont systemFontOfSize:11 weight:UIFontWeightBold];
        return outgoing;
    };
    self.icebreakPlate.configuration = icebreakConfig;

    self.icebreakGradient = [CAGradientLayer layer];
    self.icebreakGradient.colors = @[
        (id)[UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:0xCB / 255.0 green:0x36 / 255.0 blue:0x62 / 255.0 alpha:1.0].CGColor
    ];
    self.icebreakGradient.startPoint = CGPointMake(0, 0.5);
    self.icebreakGradient.endPoint = CGPointMake(1, 0.5);
    self.icebreakGradient.cornerRadius = kIcebreakHeight * 0.5;
    [self.icebreakPlate.layer insertSublayer:self.icebreakGradient atIndex:0];
    [self.icebreakPlate addTarget:self action:@selector(exploreIcebreakPlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.exploreTopBar addSubview:titleSeal];
    [self.exploreTopBar addSubview:self.icebreakPlate];

    [NSLayoutConstraint activateConstraints:@[
        [titleSeal.leadingAnchor constraintEqualToAnchor:self.exploreTopBar.leadingAnchor constant:kPlateInset],
        [titleSeal.topAnchor constraintEqualToAnchor:self.exploreTopBar.topAnchor],
        [titleSeal.widthAnchor constraintEqualToConstant:kTitleSealWidth],
        [titleSeal.heightAnchor constraintEqualToConstant:kTitleSealHeight],

        [self.icebreakPlate.trailingAnchor constraintEqualToAnchor:self.exploreTopBar.trailingAnchor constant:-kPlateInset],
        [self.icebreakPlate.centerYAnchor constraintEqualToAnchor:titleSeal.centerYAnchor],
        [self.icebreakPlate.widthAnchor constraintEqualToConstant:kIcebreakWidth],
        [self.icebreakPlate.heightAnchor constraintEqualToConstant:kIcebreakHeight]
    ]];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    if (self.icebreakGradient && self.icebreakPlate) {
        self.icebreakGradient.frame = self.icebreakPlate.bounds;
    }
}

- (void)exploreIcebreakPlateTouched:(UIButton *)sender {
    SparkPromptForgeViewController *promptForge = [[SparkPromptForgeViewController alloc] init];
    [self.navigationController pushViewController:promptForge animated:YES];
}

- (NSString *)timeCaptionForRecord:(TwilightAtriumSignalRecord *)record {
    return TwilightSocialTimeCaption(record.signalAt);
}

- (void)beginExploreListVeil:(BOOL)needed {
    if (!needed) {
        return;
    }
    self.exploreListVeilDepth += 1;
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
    }
    [self.moeLoadVeil coverHostView:self.view];
}

- (void)endExploreListVeil:(BOOL)needed {
    if (!needed) {
        return;
    }
    if (self.exploreListVeilDepth > 0) {
        self.exploreListVeilDepth -= 1;
    }
    if (self.exploreListVeilDepth > 0) {
        return;
    }
    [self.moeLoadVeil performAfterMinimumCoverInterval:1.0 continuation:^{
        [self.moeLoadVeil liftCover];
        [self.signalTable reloadData];
    }];
}

- (void)reloadExploreSignals {
    BOOL cover = self.signals.count == 0 && !self.signalTable.refreshControl.refreshing;
    [self beginExploreListVeil:cover];
    [[TwilightParlorReach shared] fetchAtriumSignalsWithCompletion:^(NSArray<TwilightAtriumSignalRecord *> *signals, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.signalTable.refreshControl endRefreshing];
            if (!error) {
                self.signals = signals ?: @[];
            }
            if (!cover) {
                if (!error) {
                    [self.signalTable reloadData];
                }
                return;
            }
            [self endExploreListVeil:cover];
        });
    }];
}

#pragma mark - UITableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.signals.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    TwilightExploreSignalCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TwilightExploreSignalCell" forIndexPath:indexPath];
    TwilightAtriumSignalRecord *record = self.signals[(NSUInteger)indexPath.row];
    [cell applyRecord:record
         timeCaption:[self timeCaptionForRecord:record]];
    cell.layoutMargins = UIEdgeInsetsMake(0, 15, 0, 15);
    cell.preservesSuperviewLayoutMargins = NO;
    NSString *ledgerMark = record.ledgerMark;
    NSString *parlorName = record.parlorName;
    __weak typeof(self) weakSelf = self;
    cell.morePlateTouchedHandler = ^{
        [TwilightParlorPeerModeration presentFromViewController:weakSelf
                                                     ledgerMark:ledgerMark
                                                     parlorName:parlorName
                                              afterBlockHandler:^{
            [weakSelf removeExploreSignalsForLedgerMark:ledgerMark];
        }];
    };
    NSString *motionURL = record.signalMotion;
    cell.motionPlateTouchedHandler = ^{
        [TwilightSignalMotionPlayerViewController presentFromViewController:weakSelf motionURL:motionURL];
    };
    return cell;
}

- (void)removeExploreSignalsForLedgerMark:(NSString *)ledgerMark {
    if (ledgerMark.length == 0) {
        return;
    }
    NSMutableArray<TwilightAtriumSignalRecord *> *kept = [NSMutableArray array];
    for (TwilightAtriumSignalRecord *record in self.signals) {
        if (![record.ledgerMark isEqualToString:ledgerMark]) {
            [kept addObject:record];
        }
    }
    self.signals = kept;
    [self.signalTable reloadData];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    TwilightAtriumSignalRecord *record = self.signals[(NSUInteger)indexPath.row];
    TwilightExploreSignalDetailViewController *detail = [[TwilightExploreSignalDetailViewController alloc] initWithSignalRecord:record];
    [self.navigationController pushViewController:detail animated:YES];
}

@end
