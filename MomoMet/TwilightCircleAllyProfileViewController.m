#import "TwilightCircleAllyProfileViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorLedgerRecord.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightCircleAllyProfileSignalCell.h"
#import "TwilightCircleSignalDetailViewController.h"
#import "TwilightRelayChatViewController.h"
#import "TwilightRelayCallViewController.h"
#import "TwilightSignalMotionPlayerViewController.h"
#import "TwilightRelayThreadRecord.h"
#import "TwilightRemotePortrait.h"
#import "MoeLoadGifVeil.h"

static UIColor *AllyProfileCanvasTone(void) {
    return [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
}

static UIColor *AllyProfileMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
}

static NSString *AllyProfileStatCaption(NSInteger count) {
    if (count >= 10000) {
        return [NSString stringWithFormat:@"%.1fK", count / 1000.0];
    }
    if (count >= 1000) {
        return [NSString stringWithFormat:@"%.1fK", count / 1000.0];
    }
    return [NSString stringWithFormat:@"%ld", (long)count];
}

@interface TwilightCircleAllyProfileViewController () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, copy) NSString *ledgerMark;
@property (nonatomic, strong, nullable) TwilightParlorLedgerRecord *ledger;
@property (nonatomic, copy) NSArray<TwilightAtriumSignalRecord *> *signals;
@property (nonatomic, copy, nullable) NSString *acclaimLatchMark;

@property (nonatomic, strong) UIView *profileNavPlate;
@property (nonatomic, strong) UILabel *profileNavTitle;
@property (nonatomic, strong) UITableView *signalTable;
@property (nonatomic, strong) UIView *profileHeaderPlate;
@property (nonatomic, strong) UIImageView *portraitMark;
@property (nonatomic, strong) UILabel *parlorNameLabel;
@property (nonatomic, strong) UIImageView *vipSeal;
@property (nonatomic, strong) UIView *bioPlate;
@property (nonatomic, strong) UILabel *bioLabel;
@property (nonatomic, strong) UILabel *postCountLabel;
@property (nonatomic, strong) UILabel *acclaimTallyLabel;
@property (nonatomic, strong) UILabel *glimpseTallyLabel;
@property (nonatomic, strong) UIView *actionDock;
@property (nonatomic, strong) UIButton *messagePlate;
@property (nonatomic, strong) UIButton *callPlate;
@property (nonatomic, strong) CAGradientLayer *messageGradient;
@property (nonatomic, strong) CAGradientLayer *callGradient;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;

@end

@implementation TwilightCircleAllyProfileViewController

- (instancetype)initWithLedgerMark:(NSString *)ledgerMark {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _ledgerMark = [ledgerMark copy];
        _signals = @[];
    }
    return self;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)profileFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)profileFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = AllyProfileCanvasTone();

    [self stageAllyProfileCanvas];
    [self reloadAllyProfileFromParlor];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    if (self.messageGradient && self.messagePlate) {
        self.messageGradient.frame = self.messagePlate.bounds;
    }
    if (self.callGradient && self.callPlate) {
        self.callGradient.frame = self.callPlate.bounds;
    }
    [self refreshProfileHeaderLayout];
}

- (void)stageAllyProfileCanvas {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;

    self.profileNavPlate = [[UIView alloc] init];
    self.profileNavPlate.translatesAutoresizingMaskIntoConstraints = NO;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched) forControlEvents:UIControlEventTouchUpInside];

    self.profileNavTitle = [[UILabel alloc] init];
    self.profileNavTitle.translatesAutoresizingMaskIntoConstraints = NO;
    self.profileNavTitle.text = NSLocalizedString(@"友達のプロフィール", nil);
    self.profileNavTitle.textColor = UIColor.whiteColor;
    self.profileNavTitle.font = [self profileFaceW7:16.0];
    self.profileNavTitle.textAlignment = NSTextAlignmentCenter;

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
    self.signalTable.estimatedRowHeight = 380.0;
    self.signalTable.contentInset = UIEdgeInsetsMake(0, 0, 88.0, 0);
    [self.signalTable registerClass:[TwilightCircleAllyProfileSignalCell class] forCellReuseIdentifier:@"TwilightCircleAllyProfileSignalCell"];

    [self buildProfileHeaderContent];
    self.signalTable.tableHeaderView = self.profileHeaderPlate;

    self.actionDock = [[UIView alloc] init];
    self.actionDock.translatesAutoresizingMaskIntoConstraints = NO;
    self.actionDock.backgroundColor = AllyProfileCanvasTone();

    self.messagePlate = [self gradientActionPlateWithTitle:NSLocalizedString(@"メッセージ", nil) glyph:@"twilight-circle-ally-profile-message-glyph"];
    self.callPlate = [self gradientActionPlateWithTitle:NSLocalizedString(@"通話", nil) glyph:@"twilight-circle-ally-profile-call-glyph"];
    [self.messagePlate addTarget:self action:@selector(messagePlateTouched) forControlEvents:UIControlEventTouchUpInside];
    [self.callPlate addTarget:self action:@selector(callPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    self.messageGradient = [CAGradientLayer layer];
    self.messageGradient.colors = @[
        (id)[UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:0xFF / 255.0 green:0x3A / 255.0 blue:0x9E / 255.0 alpha:1.0].CGColor
    ];
    self.messageGradient.startPoint = CGPointMake(0, 0.5);
    self.messageGradient.endPoint = CGPointMake(1, 0.5);
    self.messageGradient.cornerRadius = 24.0;
    [self.messagePlate.layer insertSublayer:self.messageGradient atIndex:0];

    self.callGradient = [CAGradientLayer layer];
    self.callGradient.colors = @[
        (id)[UIColor colorWithRed:0x8A / 255.0 green:0x42 / 255.0 blue:0xFF / 255.0 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:0xFF / 255.0 green:0x3A / 255.0 blue:0x9E / 255.0 alpha:1.0].CGColor
    ];
    self.callGradient.startPoint = CGPointMake(0, 0.5);
    self.callGradient.endPoint = CGPointMake(1, 0.5);
    self.callGradient.cornerRadius = 24.0;
    [self.callPlate.layer insertSublayer:self.callGradient atIndex:0];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:self.profileNavPlate];
    [self.profileNavPlate addSubview:preludeRecall];
    [self.profileNavPlate addSubview:self.profileNavTitle];
    [self.view addSubview:self.signalTable];
    [self.view addSubview:self.actionDock];
    [self.actionDock addSubview:self.messagePlate];
    [self.actionDock addSubview:self.callPlate];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.profileNavPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.profileNavPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.profileNavPlate.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [self.profileNavPlate.heightAnchor constraintEqualToConstant:50.0],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.profileNavPlate.leadingAnchor constant:15.0],
        [preludeRecall.centerYAnchor constraintEqualToAnchor:self.profileNavPlate.centerYAnchor],

        [self.profileNavTitle.centerXAnchor constraintEqualToAnchor:self.profileNavPlate.centerXAnchor],
        [self.profileNavTitle.centerYAnchor constraintEqualToAnchor:self.profileNavPlate.centerYAnchor],
        [self.profileNavTitle.leadingAnchor constraintGreaterThanOrEqualToAnchor:preludeRecall.trailingAnchor constant:8.0],

        [self.signalTable.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.signalTable.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.signalTable.topAnchor constraintEqualToAnchor:self.profileNavPlate.bottomAnchor],
        [self.signalTable.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.actionDock.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.actionDock.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.actionDock.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor],

        [self.messagePlate.leadingAnchor constraintEqualToAnchor:self.actionDock.leadingAnchor constant:16.0],
        [self.messagePlate.topAnchor constraintEqualToAnchor:self.actionDock.topAnchor constant:8.0],
        [self.messagePlate.bottomAnchor constraintEqualToAnchor:self.actionDock.bottomAnchor constant:-8.0],
        [self.messagePlate.heightAnchor constraintEqualToConstant:48.0],

        [self.callPlate.leadingAnchor constraintEqualToAnchor:self.messagePlate.trailingAnchor constant:12.0],
        [self.callPlate.trailingAnchor constraintEqualToAnchor:self.actionDock.trailingAnchor constant:-16.0],
        [self.callPlate.centerYAnchor constraintEqualToAnchor:self.messagePlate.centerYAnchor],
        [self.callPlate.heightAnchor constraintEqualToAnchor:self.messagePlate.heightAnchor],
        [self.callPlate.widthAnchor constraintEqualToAnchor:self.messagePlate.widthAnchor]
    ]];
}

- (UIButton *)gradientActionPlateWithTitle:(NSString *)title glyph:(NSString *)glyphName {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.layer.cornerRadius = 24.0;
    plate.clipsToBounds = YES;
    UIImage *glyph = [[UIImage imageNamed:glyphName] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIButtonConfiguration *config = [UIButtonConfiguration plainButtonConfiguration];
    config.image = glyph;
    config.title = [NSString stringWithFormat:@" %@", title];
    config.imagePlacement = NSDirectionalRectEdgeLeading;
    config.imagePadding = 6.0;
    config.baseForegroundColor = UIColor.whiteColor;
    config.background.backgroundColor = UIColor.clearColor;
    config.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *incoming) {
        NSMutableDictionary<NSAttributedStringKey, id> *outgoing = [incoming mutableCopy];
        outgoing[NSFontAttributeName] = [UIFont fontWithName:@"HiraginoSans-W7" size:15.0] ?: [UIFont systemFontOfSize:15 weight:UIFontWeightBold];
        return outgoing;
    };
    plate.configuration = config;
    return plate;
}

- (UIView *)buildStatColumnAssigningCountLabel:(UILabel *)countLabel caption:(NSString *)caption {
    UIView *column = [[UIView alloc] init];
    column.translatesAutoresizingMaskIntoConstraints = NO;

    countLabel.translatesAutoresizingMaskIntoConstraints = NO;
    countLabel.textColor = UIColor.whiteColor;
    countLabel.font = [self profileFaceW7:18.0];
    countLabel.textAlignment = NSTextAlignmentCenter;
    countLabel.text = @"—";

    UILabel *whisper = [[UILabel alloc] init];
    whisper.translatesAutoresizingMaskIntoConstraints = NO;
    whisper.textColor = AllyProfileMutedTone();
    whisper.font = [self profileFaceW5:11.0];
    whisper.textAlignment = NSTextAlignmentCenter;
    whisper.text = caption;

    [column addSubview:countLabel];
    [column addSubview:whisper];
    [NSLayoutConstraint activateConstraints:@[
        [countLabel.topAnchor constraintEqualToAnchor:column.topAnchor],
        [countLabel.leadingAnchor constraintEqualToAnchor:column.leadingAnchor],
        [countLabel.trailingAnchor constraintEqualToAnchor:column.trailingAnchor],
        [whisper.topAnchor constraintEqualToAnchor:countLabel.bottomAnchor constant:8.0],
        [whisper.leadingAnchor constraintEqualToAnchor:column.leadingAnchor],
        [whisper.trailingAnchor constraintEqualToAnchor:column.trailingAnchor],
        [whisper.bottomAnchor constraintEqualToAnchor:column.bottomAnchor]
    ]];
    return column;
}

- (void)buildProfileHeaderContent {
    CGFloat width = self.view.bounds.size.width > 0 ? self.view.bounds.size.width : UIScreen.mainScreen.bounds.size.width;
    self.profileHeaderPlate = [[UIView alloc] initWithFrame:CGRectMake(0, 0, width, 10.0)];

    self.portraitMark = [[UIImageView alloc] init];
    self.portraitMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.portraitMark.layer.cornerRadius = 44.0;
    self.portraitMark.clipsToBounds = YES;
    self.portraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];

    self.parlorNameLabel = [[UILabel alloc] init];
    self.parlorNameLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.parlorNameLabel.textColor = UIColor.whiteColor;
    self.parlorNameLabel.font = [self profileFaceW7:18.0];
    self.parlorNameLabel.textAlignment = NSTextAlignmentCenter;

    self.vipSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-ally-vip-seal"]];
    self.vipSeal.translatesAutoresizingMaskIntoConstraints = NO;
    self.vipSeal.contentMode = UIViewContentModeScaleAspectFit;

    UIStackView *nameRow = [[UIStackView alloc] initWithArrangedSubviews:@[self.parlorNameLabel, self.vipSeal]];
    nameRow.translatesAutoresizingMaskIntoConstraints = NO;
    nameRow.axis = UILayoutConstraintAxisHorizontal;
    nameRow.spacing = 6.0;
    nameRow.alignment = UIStackViewAlignmentCenter;

    self.bioPlate = [[UIView alloc] init];
    self.bioPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.bioPlate.backgroundColor = [UIColor colorWithRed:0x17 / 255.0 green:0x14 / 255.0 blue:0x24 / 255.0 alpha:1.0];
    self.bioPlate.layer.cornerRadius = 12.0;
    self.bioPlate.layer.borderWidth = 1.0;
    self.bioPlate.layer.borderColor = [UIColor colorWithRed:0x2A / 255.0 green:0x24 / 255.0 blue:0x45 / 255.0 alpha:1.0].CGColor;

    self.bioLabel = [[UILabel alloc] init];
    self.bioLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.bioLabel.textColor = UIColor.whiteColor;
    self.bioLabel.font = [self profileFaceW5:13.0];
    self.bioLabel.numberOfLines = 0;
    self.bioLabel.textAlignment = NSTextAlignmentLeft;

    self.postCountLabel = [[UILabel alloc] init];
    self.acclaimTallyLabel = [[UILabel alloc] init];
    self.glimpseTallyLabel = [[UILabel alloc] init];
    UIView *postColumn = [self buildStatColumnAssigningCountLabel:self.postCountLabel caption:NSLocalizedString(@"投稿", nil)];
    UIView *acclaimColumn = [self buildStatColumnAssigningCountLabel:self.acclaimTallyLabel caption:NSLocalizedString(@"いいね", nil)];
    UIView *glimpseColumn = [self buildStatColumnAssigningCountLabel:self.glimpseTallyLabel caption:NSLocalizedString(@"閲覧", nil)];

    UIStackView *statsRow = [[UIStackView alloc] initWithArrangedSubviews:@[postColumn, acclaimColumn, glimpseColumn]];
    statsRow.translatesAutoresizingMaskIntoConstraints = NO;
    statsRow.axis = UILayoutConstraintAxisHorizontal;
    statsRow.distribution = UIStackViewDistributionFillEqually;
    statsRow.alignment = UIStackViewAlignmentCenter;

    [self.profileHeaderPlate addSubview:self.portraitMark];
    [self.profileHeaderPlate addSubview:nameRow];
    [self.profileHeaderPlate addSubview:self.bioPlate];
    [self.bioPlate addSubview:self.bioLabel];
    [self.profileHeaderPlate addSubview:statsRow];

    [NSLayoutConstraint activateConstraints:@[
        [self.portraitMark.topAnchor constraintEqualToAnchor:self.profileHeaderPlate.topAnchor constant:20.0],
        [self.portraitMark.centerXAnchor constraintEqualToAnchor:self.profileHeaderPlate.centerXAnchor],
        [self.portraitMark.widthAnchor constraintEqualToConstant:88.0],
        [self.portraitMark.heightAnchor constraintEqualToConstant:88.0],

        [nameRow.topAnchor constraintEqualToAnchor:self.portraitMark.bottomAnchor constant:12.0],
        [nameRow.centerXAnchor constraintEqualToAnchor:self.profileHeaderPlate.centerXAnchor],
        [self.vipSeal.widthAnchor constraintEqualToConstant:46.0],
        [self.vipSeal.heightAnchor constraintEqualToConstant:20.0],

        [self.bioPlate.topAnchor constraintEqualToAnchor:nameRow.bottomAnchor constant:14.0],
        [self.bioPlate.leadingAnchor constraintEqualToAnchor:self.profileHeaderPlate.leadingAnchor constant:24.0],
        [self.bioPlate.trailingAnchor constraintEqualToAnchor:self.profileHeaderPlate.trailingAnchor constant:-24.0],

        [self.bioLabel.topAnchor constraintEqualToAnchor:self.bioPlate.topAnchor constant:12.0],
        [self.bioLabel.leadingAnchor constraintEqualToAnchor:self.bioPlate.leadingAnchor constant:16.0],
        [self.bioLabel.trailingAnchor constraintEqualToAnchor:self.bioPlate.trailingAnchor constant:-16.0],
        [self.bioLabel.bottomAnchor constraintEqualToAnchor:self.bioPlate.bottomAnchor constant:-12.0],

        [statsRow.topAnchor constraintEqualToAnchor:self.bioPlate.bottomAnchor constant:20.0],
        [statsRow.leadingAnchor constraintEqualToAnchor:self.profileHeaderPlate.leadingAnchor constant:32.0],
        [statsRow.trailingAnchor constraintEqualToAnchor:self.profileHeaderPlate.trailingAnchor constant:-32.0],
        [statsRow.bottomAnchor constraintEqualToAnchor:self.profileHeaderPlate.bottomAnchor constant:-10.0]
    ]];
}

- (void)refreshProfileHeaderLayout {
    if (!self.profileHeaderPlate) {
        return;
    }
    CGFloat width = self.view.bounds.size.width;
    if (width <= 0) {
        return;
    }
    self.profileHeaderPlate.frame = CGRectMake(0, 0, width, 10.0);
    [self.profileHeaderPlate setNeedsLayout];
    [self.profileHeaderPlate layoutIfNeeded];
    CGSize fit = [self.profileHeaderPlate systemLayoutSizeFittingSize:CGSizeMake(width, UILayoutFittingCompressedSize.height)
                                       withHorizontalFittingPriority:UILayoutPriorityRequired
                                             verticalFittingPriority:UILayoutPriorityFittingSizeLevel];
    CGRect frame = self.profileHeaderPlate.frame;
    frame.size.height = ceil(fit.height);
    self.profileHeaderPlate.frame = frame;
    self.signalTable.tableHeaderView = self.profileHeaderPlate;
}

- (void)applyLedgerRecord:(TwilightParlorLedgerRecord *)ledger {
    self.ledger = ledger;
    NSString *displayName = ledger.parlorName.length > 0 ? ledger.parlorName : ledger.ledgerMark;
    self.parlorNameLabel.text = displayName;
    NSString *bio = ledger.echo.length > 0 ? ledger.echo : (ledger.sparkReply.length > 0 ? ledger.sparkReply : @"");
    self.bioLabel.text = bio.length > 0 ? bio : @" ";
    [TwilightRemotePortrait applyPortraitURL:ledger.portrait toImageView:self.portraitMark];
    [self applyStatTalliesFromLedger:ledger];
    [self refreshProfileHeaderLayout];
}

- (void)applyStatTalliesFromLedger:(TwilightParlorLedgerRecord *)ledger {
    self.postCountLabel.text = AllyProfileStatCaption(ledger.signalTally);
    self.acclaimTallyLabel.text = AllyProfileStatCaption(ledger.acclaimTally);
    self.glimpseTallyLabel.text = AllyProfileStatCaption(ledger.glimpseTally);
}

- (void)applySignalsPresentation {
    [self.signalTable reloadData];
    [self refreshProfileHeaderLayout];
}

- (void)reloadAllyProfileFromParlor {
    NSString *mark = self.ledgerMark;
    BOOL cover = self.signals.count == 0;
    if (cover) {
        if (!self.moeLoadVeil) {
            self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
        }
        [self.moeLoadVeil coverHostView:self.view];
    }
    [[TwilightParlorReach shared] fetchLedgerWithMark:mark completion:^(TwilightParlorLedgerRecord *ledger, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (error || !ledger) {
                [self presentProfileAlert:error.localizedDescription ?: NSLocalizedString(@"プロフィールを読み込めませんでした。", nil)];
                return;
            }
            [self applyLedgerRecord:ledger];
        });
    }];

    NSString *viewer = [[TwilightParlorReach shared] activeLedgerMark];
    [[TwilightParlorReach shared] fetchAtriumSignalsForParlorMark:mark viewerLedgerMark:viewer completion:^(NSArray<TwilightAtriumSignalRecord *> *signals, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            void (^reveal)(void) = ^{
                if (error) {
                    [self presentProfileAlert:error.localizedDescription];
                    return;
                }
                self.signals = signals ?: @[];
                [self applySignalsPresentation];
            };
            if (!cover) {
                reveal();
                return;
            }
            [self.moeLoadVeil performAfterMinimumCoverInterval:1.0 continuation:^{
                [self.moeLoadVeil liftCover];
                reveal();
            }];
        });
    }];
}

- (NSString *)timeCaptionForRecord:(TwilightAtriumSignalRecord *)record {
    return TwilightSocialTimeCaption(record.signalAt);
}

- (void)toggleAcclaimForSignalMark:(NSString *)signalMark {
    if (signalMark.length == 0 || [self.acclaimLatchMark isEqualToString:signalMark]) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    self.acclaimLatchMark = signalMark;
    [[TwilightParlorReach shared] toggleAtriumSignalAcclaimForSignalMark:signalMark ledgerMark:ledgerMark completion:^(TwilightAtriumSignalRecord *signal, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.acclaimLatchMark = nil;
            if (error || !signal) {
                return;
            }
            NSUInteger index = [self.signals indexOfObjectPassingTest:^BOOL(TwilightAtriumSignalRecord *item, NSUInteger idx, BOOL *stop) {
                return [item.signalMark isEqualToString:signalMark];
            }];
            if (index == NSNotFound) {
                return;
            }
            NSMutableArray<TwilightAtriumSignalRecord *> *mutable = [self.signals mutableCopy];
            mutable[index] = signal;
            self.signals = mutable;
            NSIndexPath *indexPath = [NSIndexPath indexPathForRow:(NSInteger)index inSection:0];
            TwilightCircleAllyProfileSignalCell *cell = (TwilightCircleAllyProfileSignalCell *)[self.signalTable cellForRowAtIndexPath:indexPath];
            if ([cell isKindOfClass:[TwilightCircleAllyProfileSignalCell class]]) {
                [cell applySignalRecord:signal timeCaption:[self timeCaptionForRecord:signal]];
            }
        });
    }];
}

#pragma mark - UITableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.signals.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    TwilightCircleAllyProfileSignalCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TwilightCircleAllyProfileSignalCell" forIndexPath:indexPath];
    TwilightAtriumSignalRecord *record = self.signals[(NSUInteger)indexPath.row];
    [cell applySignalRecord:record timeCaption:[self timeCaptionForRecord:record]];
    NSString *signalMark = record.signalMark;
    __weak typeof(self) weakSelf = self;
    cell.acclaimPlateTouchedHandler = ^{
        [weakSelf toggleAcclaimForSignalMark:signalMark];
    };
    NSString *motionURL = record.signalMotion;
    cell.motionPlateTouchedHandler = ^{
        [TwilightSignalMotionPlayerViewController presentFromViewController:weakSelf motionURL:motionURL];
    };
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    TwilightAtriumSignalRecord *record = self.signals[(NSUInteger)indexPath.row];
    TwilightCircleSignalDetailViewController *detail = [[TwilightCircleSignalDetailViewController alloc] initWithSignalRecord:record];
    [self.navigationController pushViewController:detail animated:YES];
}

#pragma mark - Actions

- (void)preludeRecallTouched {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)messagePlateTouched {
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    NSString *peerMark = self.ledger.ledgerMark.length > 0 ? self.ledger.ledgerMark : self.ledgerMark;
    if (viewerMark.length == 0 || peerMark.length == 0) {
        [self presentProfileAlert:NSLocalizedString(@"アカウント情報の取得に失敗しました。", nil)];
        return;
    }
    TwilightRelayThreadRecord *thread = [[TwilightRelayThreadRecord alloc] init];
    thread.threadMark = [NSString stringWithFormat:@"%@-%@", viewerMark, peerMark];
    thread.ledgerMark = peerMark;
    thread.parlorName = self.ledger.parlorName.length > 0 ? self.ledger.parlorName : peerMark;
    thread.portrait = self.ledger.portrait;
    thread.callPortrait = self.ledger.callPortrait;
    thread.kinship = self.ledger.kinship;
    thread.relayLineKind = @"whisper";
    TwilightRelayChatViewController *chat = [[TwilightRelayChatViewController alloc] initWithThreadRecord:thread];
    [self.navigationController pushViewController:chat animated:YES];
}

- (void)callPlateTouched {
    NSString *name = self.ledger.parlorName.length > 0 ? self.ledger.parlorName : self.parlorNameLabel.text;
    NSString *ask = name.length > 0
        ? [NSString stringWithFormat:NSLocalizedString(@"%@さんにビデオ通話をかけますか？", nil), name]
        : NSLocalizedString(@"ビデオ通話をかけますか？", nil);
    NSString *message = [NSString stringWithFormat:NSLocalizedString(@"%@\nビデオ通話は友だち同士でのみ利用できます。見知らぬ相手とは通話できません。", nil), ask];
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:NSLocalizedString(@"ビデオ通話", nil)
                                                                   message:message
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"キャンセル", nil) style:UIAlertActionStyleCancel handler:nil]];
    __weak typeof(self) weakSelf = self;
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"かける", nil) style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        NSString *callPortrait = weakSelf.ledger.callPortrait.length > 0 ? weakSelf.ledger.callPortrait : weakSelf.ledger.portrait;
        TwilightRelayCallViewController *call = [[TwilightRelayCallViewController alloc] initWithParlorName:name
                                                                                                portraitURL:callPortrait];
        [weakSelf.navigationController pushViewController:call animated:YES];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)presentProfileAlert:(NSString *)message {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

@end
