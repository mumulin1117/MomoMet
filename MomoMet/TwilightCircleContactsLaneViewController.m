#import "TwilightCircleContactsLaneViewController.h"
#import "TwilightKinshipInviteSupport.h"
#import "TwilightParlorReach.h"
#import <Contacts/Contacts.h>

static UIColor *TwilightContactsPinkTone(void) {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

static UIColor *TwilightContactsMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
}

static UIColor *TwilightContactsCardTone(void) {
    return [UIColor colorWithRed:1.0 green:1.0 blue:1.0 alpha:0.06];
}

static CGFloat const kTwilightContactsCardRadius = 16.0;
static CGFloat const kTwilightContactsSectionLetterHeight = 18.0;
static CGFloat const kTwilightContactsRowHeight = 68.0;

static CGFloat TwilightContactsNameLineBoxHeight(UIFont *font) {
    if (!font) {
        return 22.0;
    }
    return ceil(font.lineHeight) + 2.0;
}
static CGFloat const kTwilightContactsSectionLetterTop = 20.0;
static CGFloat const kTwilightContactsSectionLetterBottom = 12.0;

@interface TwilightCircleContactsLaneEntry : NSObject
@property (nonatomic, copy) NSString *displayName;
@property (nonatomic, strong, nullable) UIImage *portraitMark;
@end

@implementation TwilightCircleContactsLaneEntry
@end

@interface TwilightCircleContactsLaneCell : UITableViewCell
@property (nonatomic, strong) UIImageView *portraitMark;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UIButton *invitePlate;
@property (nonatomic, strong) UIView *cardPlate;
@property (nonatomic, strong, nullable) TwilightCircleContactsLaneEntry *laneEntry;
@property (nonatomic, copy, nullable) void (^inviteTouchedHandler)(TwilightCircleContactsLaneEntry *entry, UIButton *sender);
- (void)applyTwilightContactsLaneEntry:(TwilightCircleContactsLaneEntry *)entry;
- (void)applyTwilightContactsLaneCardPlateTop:(BOOL)isTop bottom:(BOOL)isBottom;
@end

@implementation TwilightCircleContactsLaneCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = UIColor.clearColor;
        self.contentView.backgroundColor = UIColor.clearColor;
        self.clipsToBounds = NO;
        self.contentView.clipsToBounds = NO;

        self.cardPlate = [[UIView alloc] init];
        self.cardPlate.backgroundColor = TwilightContactsCardTone();
        self.backgroundView = self.cardPlate;

        self.portraitMark = [[UIImageView alloc] init];
        self.portraitMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.portraitMark.contentMode = UIViewContentModeScaleAspectFill;
        self.portraitMark.layer.cornerRadius = 18.0;
        self.portraitMark.clipsToBounds = YES;
        self.portraitMark.backgroundColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];

        self.nameLabel = [[UILabel alloc] init];
        self.nameLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.nameLabel.textColor = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
        UIFont *nameFace = [UIFont fontWithName:@"HiraginoSans-W6" size:15.0];
        self.nameLabel.font = nameFace ?: [UIFont systemFontOfSize:15.0 weight:UIFontWeightSemibold];
        self.nameLabel.numberOfLines = 1;
        self.nameLabel.lineBreakMode = NSLineBreakByTruncatingTail;
        self.nameLabel.clipsToBounds = NO;
        CGFloat nameLineBox = TwilightContactsNameLineBoxHeight(self.nameLabel.font);

        self.invitePlate = [UIButton buttonWithType:UIButtonTypeCustom];
        self.invitePlate.translatesAutoresizingMaskIntoConstraints = NO;
        UIColor *inviteInk = TwilightContactsPinkTone();
        UIColor *invitePlateTone = [UIColor colorWithRed:0xF6 / 255.0 green:0x5C / 255.0 blue:0xDC / 255.0 alpha:0.10];
        UIColor *invitePlatePressedTone = [UIColor colorWithRed:0xF6 / 255.0 green:0x5C / 255.0 blue:0xDC / 255.0 alpha:0.24];
        UIButtonConfiguration *inviteConfig = [UIButtonConfiguration plainButtonConfiguration];
        inviteConfig.cornerStyle = UIButtonConfigurationCornerStyleFixed;
        inviteConfig.background.cornerRadius = 12.0;
        inviteConfig.background.backgroundColor = invitePlateTone;
        inviteConfig.baseForegroundColor = inviteInk;
        inviteConfig.contentInsets = NSDirectionalEdgeInsetsZero;
        inviteConfig.title = NSLocalizedString(@"招待", nil);
        UIFont *inviteFace = [UIFont fontWithName:@"HiraginoSans-W6" size:13.0];
        inviteConfig.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *incoming) {
            NSMutableDictionary<NSAttributedStringKey, id> *outgoing = [incoming mutableCopy];
            outgoing[NSFontAttributeName] = inviteFace ?: [UIFont systemFontOfSize:13.0 weight:UIFontWeightSemibold];
            outgoing[NSForegroundColorAttributeName] = inviteInk;
            return outgoing;
        };
        self.invitePlate.configuration = inviteConfig;
        self.invitePlate.configurationUpdateHandler = ^(UIButton *button) {
            UIButtonConfiguration *updated = [button.configuration copy];
            BOOL pressed = button.isHighlighted || button.isSelected;
            updated.background.backgroundColor = pressed ? invitePlatePressedTone : invitePlateTone;
            button.configuration = updated;
        };
        [self.invitePlate addTarget:self action:@selector(contactsInvitePlateTouched) forControlEvents:UIControlEventTouchUpInside];

        [self.contentView addSubview:self.portraitMark];
        [self.contentView addSubview:self.nameLabel];
        [self.contentView addSubview:self.invitePlate];

        [NSLayoutConstraint activateConstraints:@[
            [self.portraitMark.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:16.0],
            [self.portraitMark.centerYAnchor constraintEqualToAnchor:self.contentView.centerYAnchor],
            [self.portraitMark.widthAnchor constraintEqualToConstant:36.0],
            [self.portraitMark.heightAnchor constraintEqualToConstant:36.0],

            [self.invitePlate.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-16.0],
            [self.invitePlate.centerYAnchor constraintEqualToAnchor:self.contentView.centerYAnchor],
            [self.invitePlate.widthAnchor constraintEqualToConstant:50.0],
            [self.invitePlate.heightAnchor constraintEqualToConstant:28.0],

            [self.nameLabel.leadingAnchor constraintEqualToAnchor:self.portraitMark.trailingAnchor constant:12.0],
            [self.nameLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.invitePlate.leadingAnchor constant:-12.0],
            [self.nameLabel.centerYAnchor constraintEqualToAnchor:self.contentView.centerYAnchor],
            [self.nameLabel.heightAnchor constraintEqualToConstant:nameLineBox]
        ]];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.cardPlate.frame = self.bounds;
}

- (void)prepareForReuse {
    [super prepareForReuse];
    self.inviteTouchedHandler = nil;
    self.laneEntry = nil;
}

- (void)contactsInvitePlateTouched {
    if (self.laneEntry && self.inviteTouchedHandler) {
        self.inviteTouchedHandler(self.laneEntry, self.invitePlate);
    }
}

- (void)applyTwilightContactsLaneEntry:(TwilightCircleContactsLaneEntry *)entry {
    self.laneEntry = entry;
    self.nameLabel.text = entry.displayName;
    UIImage *preludeMark = [UIImage imageNamed:@"momomet-prelude-mark"];
    if (entry.portraitMark) {
        self.portraitMark.contentMode = UIViewContentModeScaleAspectFill;
        self.portraitMark.image = entry.portraitMark;
    } else {
        self.portraitMark.contentMode = UIViewContentModeScaleAspectFit;
        self.portraitMark.image = preludeMark;
    }
}

- (void)applyTwilightContactsLaneCardPlateTop:(BOOL)isTop bottom:(BOOL)isBottom {
    self.cardPlate.backgroundColor = TwilightContactsCardTone();
    self.cardPlate.layer.cornerRadius = kTwilightContactsCardRadius;
    self.cardPlate.layer.masksToBounds = YES;
    if (@available(iOS 11.0, *)) {
        CACornerMask corners = 0;
        if (isTop) {
            corners |= kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
        }
        if (isBottom) {
            corners |= kCALayerMinXMaxYCorner | kCALayerMaxXMaxYCorner;
        }
        self.cardPlate.layer.maskedCorners = corners;
    }
}

@end

@interface TwilightCircleContactsLaneViewController () <UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, strong) UITableView *contactsTable;
@property (nonatomic, copy) NSArray<NSString *> *sectionTitles;
@property (nonatomic, copy) NSArray<NSArray<TwilightCircleContactsLaneEntry *> *> *sectionEntries;
@end

@implementation TwilightCircleContactsLaneViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)contactsLaneFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    self.sectionTitles = @[];
    self.sectionEntries = @[];
    [self stageTwilightContactsLaneCanvas];
    [self reloadTwilightContactsLane];
}

- (void)stageTwilightContactsLaneCanvas {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    UILabel *laneBanner = [[UILabel alloc] init];
    laneBanner.translatesAutoresizingMaskIntoConstraints = NO;
    laneBanner.text = NSLocalizedString(@"連絡先", nil);
    laneBanner.textColor = UIColor.whiteColor;
    laneBanner.font = [self contactsLaneFaceW7:17.0];
    laneBanner.textAlignment = NSTextAlignmentCenter;

    self.contactsTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleInsetGrouped];
    self.contactsTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.contactsTable.backgroundColor = UIColor.clearColor;
    self.contactsTable.separatorStyle = UITableViewCellSeparatorStyleSingleLine;
    self.contactsTable.separatorColor = [UIColor colorWithRed:0x36 / 255.0 green:0x36 / 255.0 blue:0x36 / 255.0 alpha:0.5];
    self.contactsTable.separatorInset = UIEdgeInsetsMake(0, 64.0, 0, 16.0);
    self.contactsTable.dataSource = self;
    self.contactsTable.delegate = self;
    self.contactsTable.rowHeight = kTwilightContactsRowHeight;
    self.contactsTable.estimatedRowHeight = kTwilightContactsRowHeight;
    self.contactsTable.sectionFooterHeight = CGFLOAT_MIN;
    self.contactsTable.estimatedSectionHeaderHeight = kTwilightContactsSectionLetterTop + kTwilightContactsSectionLetterHeight + kTwilightContactsSectionLetterBottom;
    self.contactsTable.sectionIndexColor = TwilightContactsPinkTone();
    self.contactsTable.sectionIndexBackgroundColor = UIColor.clearColor;
    if (@available(iOS 15.0, *)) {
        self.contactsTable.sectionHeaderTopPadding = 0.0;
    }
    self.contactsTable.layoutMargins = UIEdgeInsetsMake(0, 15.0, 0, 16.0);
    self.contactsTable.cellLayoutMarginsFollowReadableWidth = NO;
    [self.contactsTable registerClass:[TwilightCircleContactsLaneCell class] forCellReuseIdentifier:@"TwilightCircleContactsLaneCell"];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:preludeRecall];
    [self.view addSubview:laneBanner];
    [self.view addSubview:self.contactsTable];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:safe.topAnchor constant:4.0],

        [laneBanner.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [laneBanner.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],

        [self.contactsTable.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.contactsTable.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.contactsTable.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:12.0],
        [self.contactsTable.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
    ]];
}

- (NSString *)twilightContactsDisplayNameForContact:(CNContact *)contact {
    NSString *family = contact.familyName ?: @"";
    NSString *given = contact.givenName ?: @"";
    if (family.length > 0 && given.length > 0) {
        return [NSString stringWithFormat:@"%@ %@", family, given];
    }
    if (family.length > 0) {
        return family;
    }
    if (given.length > 0) {
        return given;
    }
    return @"";
}

- (TwilightCircleContactsLaneEntry *)twilightContactsEntryFromContact:(CNContact *)contact {
    NSString *displayName = [self twilightContactsDisplayNameForContact:contact];
    if (displayName.length == 0) {
        return nil;
    }
    TwilightCircleContactsLaneEntry *entry = [[TwilightCircleContactsLaneEntry alloc] init];
    entry.displayName = displayName;
    if (contact.thumbnailImageData.length > 0) {
        entry.portraitMark = [UIImage imageWithData:contact.thumbnailImageData];
    }
    return entry;
}

- (void)reloadTwilightContactsLane {
    NSMutableArray<TwilightCircleContactsLaneEntry *> *entries = [NSMutableArray array];
    CNContactStore *store = [[CNContactStore alloc] init];
    NSArray<id<CNKeyDescriptor>> *keys = @[
        CNContactGivenNameKey,
        CNContactFamilyNameKey,
        CNContactThumbnailImageDataKey
    ];
    CNContactFetchRequest *fetchRequest = [[CNContactFetchRequest alloc] initWithKeysToFetch:keys];
    fetchRequest.sortOrder = CNContactSortOrderFamilyName;
    NSError *fetchError = nil;
    [store enumerateContactsWithFetchRequest:fetchRequest error:&fetchError usingBlock:^(CNContact *contact, BOOL *stop) {
        TwilightCircleContactsLaneEntry *entry = [self twilightContactsEntryFromContact:contact];
        if (entry) {
            [entries addObject:entry];
        }
    }];

    UILocalizedIndexedCollation *collation = [UILocalizedIndexedCollation currentCollation];
    NSInteger sectionCount = collation.sectionTitles.count;
    NSMutableArray<NSMutableArray<TwilightCircleContactsLaneEntry *> *> *buckets = [NSMutableArray arrayWithCapacity:sectionCount];
    for (NSInteger i = 0; i < sectionCount; i++) {
        [buckets addObject:[NSMutableArray array]];
    }
    for (TwilightCircleContactsLaneEntry *entry in entries) {
        NSInteger bucketIndex = [collation sectionForObject:entry collationStringSelector:@selector(displayName)];
        [buckets[bucketIndex] addObject:entry];
    }

    NSMutableArray<NSString *> *titles = [NSMutableArray array];
    NSMutableArray<NSArray<TwilightCircleContactsLaneEntry *> *> *sections = [NSMutableArray array];
    for (NSInteger i = 0; i < sectionCount; i++) {
        NSMutableArray<TwilightCircleContactsLaneEntry *> *bucket = buckets[i];
        if (bucket.count == 0) {
            continue;
        }
        NSArray<TwilightCircleContactsLaneEntry *> *sortedBucket = [collation sortedArrayFromArray:bucket collationStringSelector:@selector(displayName)];
        [titles addObject:collation.sectionTitles[i]];
        [sections addObject:sortedBucket];
    }

    self.sectionTitles = titles;
    self.sectionEntries = sections;
    [self.contactsTable reloadData];
}

#pragma mark - UITableView

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.sectionEntries.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.sectionEntries[section].count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kTwilightContactsRowHeight;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    TwilightCircleContactsLaneCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TwilightCircleContactsLaneCell" forIndexPath:indexPath];
    TwilightCircleContactsLaneEntry *entry = self.sectionEntries[indexPath.section][indexPath.row];
    __weak typeof(self) weakSelf = self;
    cell.inviteTouchedHandler = ^(TwilightCircleContactsLaneEntry *touchedEntry, UIButton *sender) {
        [weakSelf presentContactsInviteShareForEntry:touchedEntry sender:sender];
    };
    [cell applyTwilightContactsLaneEntry:entry];
    return cell;
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (![cell isKindOfClass:[TwilightCircleContactsLaneCell class]]) {
        return;
    }
    NSInteger rowCount = [tableView numberOfRowsInSection:indexPath.section];
    BOOL isTop = indexPath.row == 0;
    BOOL isBottom = indexPath.row == rowCount - 1;
    TwilightCircleContactsLaneCell *laneCell = (TwilightCircleContactsLaneCell *)cell;
    laneCell.layoutMargins = UIEdgeInsetsMake(0, 15.0, 0, 16.0);
    laneCell.separatorInset = UIEdgeInsetsMake(0, 64.0, 0, 16.0);

    laneCell.backgroundConfiguration = nil;
    laneCell.backgroundView = laneCell.cardPlate;
    laneCell.clipsToBounds = NO;
    laneCell.contentView.clipsToBounds = NO;
    [laneCell applyTwilightContactsLaneCardPlateTop:isTop bottom:isBottom];
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return kTwilightContactsSectionLetterTop + kTwilightContactsSectionLetterHeight + kTwilightContactsSectionLetterBottom;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UIView *headerPlate = [[UIView alloc] init];
    headerPlate.backgroundColor = UIColor.clearColor;

    UILabel *sectionLetter = [[UILabel alloc] init];
    sectionLetter.translatesAutoresizingMaskIntoConstraints = NO;
    sectionLetter.text = self.sectionTitles[section];
    sectionLetter.textColor = [UIColor colorWithRed:0x6B / 255.0 green:0x72 / 255.0 blue:0x80 / 255.0 alpha:1.0];
    UIFont *letterFace = [UIFont fontWithName:@"HiraginoSans-W6" size:12.0];
    sectionLetter.font = letterFace ?: [UIFont systemFontOfSize:12.0 weight:UIFontWeightSemibold];
    sectionLetter.clipsToBounds = NO;
    [headerPlate addSubview:sectionLetter];

    [NSLayoutConstraint activateConstraints:@[
        [sectionLetter.leadingAnchor constraintEqualToAnchor:headerPlate.leadingAnchor constant:15.0],
        [sectionLetter.topAnchor constraintEqualToAnchor:headerPlate.topAnchor constant:kTwilightContactsSectionLetterTop],
        [sectionLetter.bottomAnchor constraintEqualToAnchor:headerPlate.bottomAnchor constant:-kTwilightContactsSectionLetterBottom]
    ]];

    return headerPlate;
}

- (NSArray<NSString *> *)sectionIndexTitlesForTableView:(UITableView *)tableView {
    return self.sectionTitles;
}

- (NSInteger)tableView:(UITableView *)tableView sectionForSectionIndexTitle:(NSString *)title atIndex:(NSInteger)index {
    return index;
}

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)presentContactsInviteShareForEntry:(TwilightCircleContactsLaneEntry *)entry sender:(UIButton *)sender {
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        [self presentContactsLaneAlert:NSLocalizedString(@"ログインしてから招待できます。", nil)];
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    NSURL *inviteURL = [TwilightKinshipInviteSupport inviteURLForLedgerMark:ledgerMark];
    if (!inviteURL) {
        [self presentContactsLaneAlert:NSLocalizedString(@"招待リンクを作成できませんでした。", nil)];
        return;
    }
    NSString *message = [TwilightKinshipInviteSupport shareMessageForInviteURL:inviteURL contactDisplayName:entry.displayName];
    UIActivityViewController *activity = [[UIActivityViewController alloc] initWithActivityItems:@[message, inviteURL]
                                                                             applicationActivities:nil];
    activity.completionWithItemsHandler = ^(UIActivityType activityType, BOOL completed, NSArray *returnedItems, NSError *activityError) {
        if (!completed) {
            return;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            UIImpactFeedbackGenerator *feedback = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight];
            [feedback impactOccurred];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.25 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [self presentContactsInviteSentToast];
            });
        });
    };
    UIPopoverPresentationController *popover = activity.popoverPresentationController;
    if (popover && sender) {
        popover.sourceView = sender;
        popover.sourceRect = sender.bounds;
    }
    [self presentViewController:activity animated:YES completion:nil];
}

- (void)presentContactsInviteSentToast {
    UIAlertController *toast = [UIAlertController alertControllerWithTitle:nil message:NSLocalizedString(@"送信済み", nil) preferredStyle:UIAlertControllerStyleAlert];
    [self presentViewController:toast animated:YES completion:^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.85 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [toast dismissViewControllerAnimated:YES completion:nil];
        });
    }];
}

- (void)presentContactsLaneAlert:(NSString *)message {
    if (message.length == 0) {
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

@end
