#import "TwilightParlorBlocklistViewController.h"
#import "TwilightRemotePortrait.h"
#import "TwilightParlorReach.h"
#import "MoeLoadGifVeil.h"

static const CGFloat kBlocklistPlateInset = 16.0;
static const CGFloat kBlocklistColumnGap = 10.0;
static const CGFloat kBlocklistRowGap = 10.0;
static const CGFloat kBlocklistCardCorner = 12.0;
static const CGFloat kBlocklistCardAspect = 1.32;
static const CGFloat kBlocklistCaptionInset = 8.0;

@interface TwilightParlorBlocklistEntry : NSObject
@property (nonatomic, copy) NSString *ledgerMark;
@property (nonatomic, copy) NSString *parlorName;
@property (nonatomic, copy, nullable) NSString *portrait;
@property (nonatomic, copy, nullable) NSString *spotlightCover;
@end

@implementation TwilightParlorBlocklistEntry
@end

@interface TwilightParlorBlocklistCell : UICollectionViewCell
@property (nonatomic, strong) UIImageView *coverMark;
@property (nonatomic, strong) UIButton *removePlate;
@property (nonatomic, strong) UIView *captionPlate;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, copy, nullable) void (^removeTouchedHandler)(void);
- (void)applyBlocklistEntry:(TwilightParlorBlocklistEntry *)entry;
@end

@implementation TwilightParlorBlocklistCell

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.contentView.layer.cornerRadius = kBlocklistCardCorner;
        self.contentView.clipsToBounds = YES;

        self.coverMark = [[UIImageView alloc] init];
        self.coverMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.coverMark.contentMode = UIViewContentModeScaleAspectFill;
        self.coverMark.clipsToBounds = YES;
        self.coverMark.backgroundColor = [UIColor colorWithRed:0x1A / 255.0 green:0x18 / 255.0 blue:0x22 / 255.0 alpha:1.0];

        self.removePlate = [UIButton buttonWithType:UIButtonTypeCustom];
        self.removePlate.translatesAutoresizingMaskIntoConstraints = NO;
        UIImage *trashGlyph = [[UIImage imageNamed:@"twilight-parlor-delete-glyph"] imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
        [self.removePlate setImage:trashGlyph forState:UIControlStateNormal];
        self.removePlate.tintColor = UIColor.whiteColor;
        [self.removePlate addTarget:self action:@selector(blocklistRemoveTouched) forControlEvents:UIControlEventTouchUpInside];

        self.captionPlate = [[UIView alloc] init];
        self.captionPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.captionPlate.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
        self.captionPlate.layer.cornerRadius = kBlocklistCardCorner;
        self.captionPlate.clipsToBounds = YES;

        self.nameLabel = [[UILabel alloc] init];
        self.nameLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.nameLabel.textColor = UIColor.whiteColor;
        self.nameLabel.font = [UIFont fontWithName:@"HiraginoSans-W6" size:13.0] ?: [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
        self.nameLabel.lineBreakMode = NSLineBreakByTruncatingTail;

        [self.contentView addSubview:self.coverMark];
        [self.contentView addSubview:self.removePlate];
        [self.contentView addSubview:self.captionPlate];
        [self.captionPlate addSubview:self.nameLabel];

        [NSLayoutConstraint activateConstraints:@[
            [self.coverMark.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor],
            [self.coverMark.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor],
            [self.coverMark.topAnchor constraintEqualToAnchor:self.contentView.topAnchor],
            [self.coverMark.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor],

            [self.removePlate.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:8.0],
            [self.removePlate.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-8.0],
            [self.removePlate.widthAnchor constraintEqualToConstant:32.0],
            [self.removePlate.heightAnchor constraintEqualToConstant:32.0],

            [self.captionPlate.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:kBlocklistCaptionInset],
            [self.captionPlate.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-kBlocklistCaptionInset],
            [self.captionPlate.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-kBlocklistCaptionInset],
            [self.captionPlate.heightAnchor constraintEqualToConstant:36.0],

            [self.nameLabel.leadingAnchor constraintEqualToAnchor:self.captionPlate.leadingAnchor constant:10.0],
            [self.nameLabel.trailingAnchor constraintEqualToAnchor:self.captionPlate.trailingAnchor constant:-10.0],
            [self.nameLabel.centerYAnchor constraintEqualToAnchor:self.captionPlate.centerYAnchor]
        ]];
    }
    return self;
}

- (void)applyBlocklistEntry:(TwilightParlorBlocklistEntry *)entry {
    self.nameLabel.text = entry.parlorName.length > 0 ? entry.parlorName : entry.ledgerMark;
    [TwilightRemotePortrait applyPortraitURL:entry.portrait toImageView:self.coverMark];
}

- (void)blocklistRemoveTouched {
    if (self.removeTouchedHandler) {
        self.removeTouchedHandler();
    }
}

- (void)prepareForReuse {
    [super prepareForReuse];
    self.coverMark.image = nil;
    self.nameLabel.text = @"";
    self.removeTouchedHandler = nil;
}

@end

@interface TwilightParlorBlocklistViewController () <UICollectionViewDataSource, UICollectionViewDelegateFlowLayout>

@property (nonatomic, copy) NSArray<TwilightParlorBlocklistEntry *> *blocklistEntries;
@property (nonatomic, strong) UICollectionView *blocklistGrid;
@property (nonatomic, strong) UIView *emptyLanePlate;
@property (nonatomic, strong) UIImageView *emptyVeilMark;
@property (nonatomic, strong) UILabel *emptyHeading;
@property (nonatomic, strong) UILabel *emptyWhisper;
@property (nonatomic, assign) BOOL blocklistFetchLatch;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;

@end

@implementation TwilightParlorBlocklistViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)blocklistFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)blocklistFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    self.blocklistEntries = @[];
    [self stageParlorBlocklistCanvas];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self fetchBlocklistFromReach];
}

- (TwilightParlorBlocklistEntry *)blocklistEntryFromDictionary:(NSDictionary *)dictionary {
    if (![dictionary isKindOfClass:[NSDictionary class]]) {
        return nil;
    }
    NSString *ledgerMark = [dictionary[@"ledgerMark"] isKindOfClass:[NSString class]] ? dictionary[@"ledgerMark"] : @"";
    if (ledgerMark.length == 0) {
        return nil;
    }
    TwilightParlorBlocklistEntry *entry = [[TwilightParlorBlocklistEntry alloc] init];
    entry.ledgerMark = ledgerMark;
    entry.parlorName = [dictionary[@"parlorName"] isKindOfClass:[NSString class]] ? dictionary[@"parlorName"] : @"";
    entry.portrait = [dictionary[@"portrait"] isKindOfClass:[NSString class]] ? dictionary[@"portrait"] : nil;
    id spotlight = dictionary[@"spotlightCover"];
    if ([spotlight isKindOfClass:[NSString class]] && [(NSString *)spotlight length] > 0) {
        entry.spotlightCover = spotlight;
    }
    return entry;
}

- (void)fetchBlocklistFromReach {
    if (self.blocklistFetchLatch) {
        return;
    }
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (viewerMark.length == 0) {
        self.blocklistEntries = @[];
        [self reloadBlocklistLane];
        return;
    }
    BOOL cover = self.blocklistEntries.count == 0;
    if (cover) {
        self.blocklistGrid.hidden = YES;
        self.emptyLanePlate.hidden = YES;
        if (!self.moeLoadVeil) {
            self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
        }
        [self.moeLoadVeil coverHostView:self.view];
    }
    self.blocklistFetchLatch = YES;
    [[TwilightParlorReach shared] fetchParlorBlocksForLedgerMark:viewerMark completion:^(NSArray<NSDictionary *> *blocks, NSError *error) {
        NSMutableArray<TwilightParlorBlocklistEntry *> *entries = [NSMutableArray array];
        if (error) {
            NSLog(@"[Blocklist] fetch error: %@", error.localizedDescription);
        } else {
            for (NSDictionary *raw in blocks) {
                TwilightParlorBlocklistEntry *entry = [self blocklistEntryFromDictionary:raw];
                if (entry) {
                    [entries addObject:entry];
                }
            }
        }
        void (^reveal)(void) = ^{
            self.blocklistFetchLatch = NO;
            if (!error) {
                self.blocklistEntries = entries;
            }
            [self reloadBlocklistLane];
        };
        if (!cover) {
            reveal();
            return;
        }
        [self.moeLoadVeil performAfterMinimumCoverInterval:1.0 continuation:^{
            [self.moeLoadVeil liftCover];
            reveal();
        }];
    }];
}

- (void)stageParlorBlocklistCanvas {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    UIView *navPlate = [[UIView alloc] init];
    navPlate.translatesAutoresizingMaskIntoConstraints = NO;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched) forControlEvents:UIControlEventTouchUpInside];

    UILabel *navTitle = [[UILabel alloc] init];
    navTitle.translatesAutoresizingMaskIntoConstraints = NO;
    navTitle.text = NSLocalizedString(@"ブラックリスト", nil);
    navTitle.textColor = UIColor.whiteColor;
    navTitle.font = [self blocklistFaceW7:17.0];
    navTitle.textAlignment = NSTextAlignmentCenter;

    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.minimumInteritemSpacing = kBlocklistColumnGap;
    layout.minimumLineSpacing = kBlocklistRowGap;
    layout.sectionInset = UIEdgeInsetsMake(12.0, kBlocklistPlateInset, 24.0, kBlocklistPlateInset);

    self.blocklistGrid = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    self.blocklistGrid.translatesAutoresizingMaskIntoConstraints = NO;
    self.blocklistGrid.backgroundColor = UIColor.clearColor;
    self.blocklistGrid.dataSource = self;
    self.blocklistGrid.delegate = self;
    self.blocklistGrid.showsVerticalScrollIndicator = NO;
    [self.blocklistGrid registerClass:[TwilightParlorBlocklistCell class] forCellWithReuseIdentifier:@"TwilightParlorBlocklistCell"];

    self.emptyLanePlate = [[UIView alloc] init];
    self.emptyLanePlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyLanePlate.backgroundColor = UIColor.clearColor;
    self.emptyLanePlate.hidden = YES;

    UIImage *emptyVeil = [UIImage imageNamed:@"twilight-atrium-empty-veil"];
    self.emptyVeilMark = [[UIImageView alloc] initWithImage:emptyVeil];
    self.emptyVeilMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyVeilMark.contentMode = UIViewContentModeScaleAspectFit;

    self.emptyHeading = [[UILabel alloc] init];
    self.emptyHeading.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyHeading.text = NSLocalizedString(@"ブロックしたユーザーはいません", nil);
    self.emptyHeading.textColor = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
    self.emptyHeading.font = [self blocklistFaceW7:19.0];
    self.emptyHeading.textAlignment = NSTextAlignmentCenter;
    self.emptyHeading.numberOfLines = 0;

    self.emptyWhisper = [[UILabel alloc] init];
    self.emptyWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyWhisper.numberOfLines = 0;
    self.emptyWhisper.textAlignment = NSTextAlignmentCenter;
    NSMutableParagraphStyle *emptyParagraph = [[NSMutableParagraphStyle alloc] init];
    emptyParagraph.lineSpacing = 6.0;
    emptyParagraph.alignment = NSTextAlignmentCenter;
    self.emptyWhisper.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"ブロックしたユーザーは、あなたに表示されなくなります。", nil) attributes:@{
        NSFontAttributeName: [self blocklistFaceW5:13.0],
        NSForegroundColorAttributeName: [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0],
        NSParagraphStyleAttributeName: emptyParagraph
    }];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:navPlate];
    [navPlate addSubview:preludeRecall];
    [navPlate addSubview:navTitle];
    [self.view addSubview:self.blocklistGrid];
    [self.view addSubview:self.emptyLanePlate];
    [self.emptyLanePlate addSubview:self.emptyVeilMark];
    [self.emptyLanePlate addSubview:self.emptyHeading];
    [self.emptyLanePlate addSubview:self.emptyWhisper];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [navPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [navPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [navPlate.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [navPlate.heightAnchor constraintEqualToConstant:50.0],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:navPlate.leadingAnchor constant:15.0],
        [preludeRecall.centerYAnchor constraintEqualToAnchor:navPlate.centerYAnchor],

        [navTitle.centerXAnchor constraintEqualToAnchor:navPlate.centerXAnchor],
        [navTitle.centerYAnchor constraintEqualToAnchor:navPlate.centerYAnchor],
        [navTitle.leadingAnchor constraintGreaterThanOrEqualToAnchor:preludeRecall.trailingAnchor constant:8.0],

        [self.blocklistGrid.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.blocklistGrid.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.blocklistGrid.topAnchor constraintEqualToAnchor:navPlate.bottomAnchor],
        [self.blocklistGrid.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.emptyLanePlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24.0],
        [self.emptyLanePlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24.0],
        [self.emptyLanePlate.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor constant:-40.0],

        [self.emptyVeilMark.centerXAnchor constraintEqualToAnchor:self.emptyLanePlate.centerXAnchor],
        [self.emptyVeilMark.topAnchor constraintEqualToAnchor:self.emptyLanePlate.topAnchor],
        [self.emptyVeilMark.widthAnchor constraintEqualToConstant:emptyVeil ? 162.0 : 0.0],
        [self.emptyVeilMark.heightAnchor constraintEqualToConstant:emptyVeil ? 109.0 : 0.0],

        [self.emptyHeading.leadingAnchor constraintEqualToAnchor:self.emptyLanePlate.leadingAnchor],
        [self.emptyHeading.trailingAnchor constraintEqualToAnchor:self.emptyLanePlate.trailingAnchor],
        [self.emptyHeading.topAnchor constraintEqualToAnchor:self.emptyVeilMark.bottomAnchor constant:14.0],

        [self.emptyWhisper.leadingAnchor constraintEqualToAnchor:self.emptyLanePlate.leadingAnchor],
        [self.emptyWhisper.trailingAnchor constraintEqualToAnchor:self.emptyLanePlate.trailingAnchor],
        [self.emptyWhisper.topAnchor constraintEqualToAnchor:self.emptyHeading.bottomAnchor constant:13.0],
        [self.emptyWhisper.bottomAnchor constraintEqualToAnchor:self.emptyLanePlate.bottomAnchor]
    ]];
}

- (void)reloadBlocklistLane {
    [self syncBlocklistLanePresentation];
    [self.blocklistGrid reloadData];
}

- (void)syncBlocklistLanePresentation {
    BOOL hasEntries = self.blocklistEntries.count > 0;
    self.blocklistGrid.hidden = !hasEntries;
    self.emptyLanePlate.hidden = hasEntries;
}

- (void)confirmRemoveEntryAtIndex:(NSInteger)index {
    if (index < 0 || index >= (NSInteger)self.blocklistEntries.count) {
        return;
    }
    TwilightParlorBlocklistEntry *entry = self.blocklistEntries[(NSUInteger)index];
    NSString *name = entry.parlorName.length > 0 ? entry.parlorName : entry.ledgerMark;
    NSString *message = [NSString stringWithFormat:NSLocalizedString(@"%@さんのブロックを解除しますか？", nil), name];
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"キャンセル", nil) style:UIAlertActionStyleCancel handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"解除する", nil) style:UIAlertActionStyleDestructive handler:^(UIAlertAction *action) {
        NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
        if (viewerMark.length == 0) {
            return;
        }
        [[TwilightParlorReach shared] unblockParlorUserForViewerMark:viewerMark targetMark:entry.ledgerMark completion:^(NSError *unblockError) {
            if (unblockError) {
                UIAlertController *failure = [UIAlertController alertControllerWithTitle:nil message:unblockError.localizedDescription preferredStyle:UIAlertControllerStyleAlert];
                [failure addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
                [self presentViewController:failure animated:YES completion:nil];
                return;
            }
            NSMutableArray<TwilightParlorBlocklistEntry *> *mutable = [self.blocklistEntries mutableCopy];
            if (index >= 0 && index < (NSInteger)mutable.count) {
                [mutable removeObjectAtIndex:(NSUInteger)index];
            }
            self.blocklistEntries = mutable;
            [self syncBlocklistLanePresentation];
            [self.blocklistGrid reloadData];
        }];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

#pragma mark - UICollectionView

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.blocklistEntries.count;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    TwilightParlorBlocklistCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TwilightParlorBlocklistCell" forIndexPath:indexPath];
    TwilightParlorBlocklistEntry *entry = self.blocklistEntries[indexPath.item];
    [cell applyBlocklistEntry:entry];
    __weak typeof(self) weakSelf = self;
    __weak UICollectionView *weakGrid = collectionView;
    __weak TwilightParlorBlocklistCell *weakCell = cell;
    cell.removeTouchedHandler = ^{
        NSIndexPath *currentPath = [weakGrid indexPathForCell:weakCell];
        if (currentPath) {
            [weakSelf confirmRemoveEntryAtIndex:currentPath.item];
        }
    };
    return cell;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    CGFloat width = floor((collectionView.bounds.size.width - kBlocklistPlateInset * 2.0 - kBlocklistColumnGap) / 2.0);
    return CGSizeMake(width, width * kBlocklistCardAspect);
}

- (void)preludeRecallTouched {
    [self.navigationController popViewControllerAnimated:YES];
}

@end
