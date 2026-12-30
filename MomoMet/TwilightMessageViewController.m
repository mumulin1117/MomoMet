#import "TwilightMessageViewController.h"
#import "TwilightMessageThreadCell.h"
#import "TwilightParlorReach.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightRelayThreadRecord.h"
#import "TwilightRelayChatViewController.h"
#import "TwilightSystemNoticeViewController.h"
#import "MoeLoadGifVeil.h"

static UIColor *TwilightMessageCanvasTone(void) {
    return [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
}

@interface TwilightMessageViewController () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, copy) NSArray<TwilightRelayThreadRecord *> *messageThreads;
@property (nonatomic, strong) UIImageView *titleSeal;
@property (nonatomic, strong) UIButton *noticePlate;
@property (nonatomic, strong) UITableView *threadsTable;
@property (nonatomic, strong) UIView *emptyLanePlate;
@property (nonatomic, strong) UIImageView *emptyVeilMark;
@property (nonatomic, strong) UILabel *emptyHeading;
@property (nonatomic, strong) UILabel *emptyWhisper;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;
@property (nonatomic, assign) NSInteger messageListVeilDepth;
@property (nonatomic, assign) BOOL messageThreadsResolved;

@end

@implementation TwilightMessageViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)messageFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)messageFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.messageThreads = @[];
    self.view.backgroundColor = TwilightMessageCanvasTone();

    [self stageMessageHomeCanvas];
    [self syncMessageLanePresentation];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self refreshMessageThreadsFromParlor];
}

- (void)stageMessageHomeCanvas {
    static CGFloat const kPlateInset = 15.0;

    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    self.titleSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-message-title-seal"]];
    self.titleSeal.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleSeal.contentMode = UIViewContentModeScaleAspectFit;

    self.noticePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.noticePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.noticePlate setImage:[UIImage imageNamed:@"twilight-atrium-notice-plate"] forState:UIControlStateNormal];
    [self.noticePlate addTarget:self action:@selector(messageSystemNoticeTouched) forControlEvents:UIControlEventTouchUpInside];

    self.threadsTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.threadsTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.threadsTable.backgroundColor = UIColor.clearColor;
    self.threadsTable.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.threadsTable.showsVerticalScrollIndicator = NO;
    self.threadsTable.dataSource = self;
    self.threadsTable.delegate = self;
    self.threadsTable.rowHeight = UITableViewAutomaticDimension;
    self.threadsTable.estimatedRowHeight = 100.0;
    self.threadsTable.contentInset = UIEdgeInsetsMake(8.0, 0.0, 24.0, 0.0);
    [self.threadsTable registerClass:[TwilightMessageThreadCell class] forCellReuseIdentifier:@"TwilightMessageThreadCell"];
    UIRefreshControl *relayRefresh = [[UIRefreshControl alloc] init];
    relayRefresh.tintColor = UIColor.whiteColor;
    [relayRefresh addTarget:self action:@selector(refreshMessageThreadsFromParlor) forControlEvents:UIControlEventValueChanged];
    self.threadsTable.refreshControl = relayRefresh;

    self.emptyLanePlate = [[UIView alloc] init];
    self.emptyLanePlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyLanePlate.backgroundColor = UIColor.clearColor;

    UIImage *emptyVeil = [UIImage imageNamed:@"twilight-atrium-empty-veil"];
    self.emptyVeilMark = [[UIImageView alloc] initWithImage:emptyVeil];
    self.emptyVeilMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyVeilMark.contentMode = UIViewContentModeScaleAspectFit;

    self.emptyHeading = [[UILabel alloc] init];
    self.emptyHeading.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyHeading.text = NSLocalizedString(@"まだ会話はありません", nil);
    self.emptyHeading.textColor = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
    self.emptyHeading.font = [self messageFaceW7:19.0];
    self.emptyHeading.textAlignment = NSTextAlignmentCenter;
    self.emptyHeading.numberOfLines = 1;

    self.emptyWhisper = [[UILabel alloc] init];
    self.emptyWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    self.emptyWhisper.numberOfLines = 0;
    self.emptyWhisper.textAlignment = NSTextAlignmentCenter;
    NSMutableParagraphStyle *emptyParagraph = [[NSMutableParagraphStyle alloc] init];
    emptyParagraph.lineSpacing = 6.0;
    emptyParagraph.alignment = NSTextAlignmentCenter;
    self.emptyWhisper.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"紹介が成立すると、ここにチャットが表示されます。", nil) attributes:@{
        NSFontAttributeName: [self messageFaceW5:13.0],
        NSForegroundColorAttributeName: [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0],
        NSParagraphStyleAttributeName: emptyParagraph
    }];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:self.titleSeal];
    [self.view addSubview:self.noticePlate];
    [self.view addSubview:self.threadsTable];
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

        [self.titleSeal.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:15.0],
        [self.titleSeal.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [self.titleSeal.widthAnchor constraintEqualToConstant:158.0],
        [self.titleSeal.heightAnchor constraintEqualToConstant:71.0],

        [self.noticePlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-kPlateInset],
        [self.noticePlate.centerYAnchor constraintEqualToAnchor:self.titleSeal.centerYAnchor],
        [self.noticePlate.widthAnchor constraintEqualToConstant:32.0],
        [self.noticePlate.heightAnchor constraintEqualToConstant:32.0],

        [self.threadsTable.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.threadsTable.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.threadsTable.topAnchor constraintEqualToAnchor:self.titleSeal.bottomAnchor constant:12.0],
        [self.threadsTable.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.emptyLanePlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24.0],
        [self.emptyLanePlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24.0],
        [self.emptyLanePlate.topAnchor constraintEqualToAnchor:self.titleSeal.bottomAnchor constant:132.0],

        [self.emptyVeilMark.centerXAnchor constraintEqualToAnchor:self.emptyLanePlate.centerXAnchor],
        [self.emptyVeilMark.topAnchor constraintEqualToAnchor:self.emptyLanePlate.topAnchor],
        [self.emptyVeilMark.widthAnchor constraintEqualToConstant:162.0],
        [self.emptyVeilMark.heightAnchor constraintEqualToConstant:109.0],

        [self.emptyHeading.leadingAnchor constraintEqualToAnchor:self.emptyLanePlate.leadingAnchor],
        [self.emptyHeading.trailingAnchor constraintEqualToAnchor:self.emptyLanePlate.trailingAnchor],
        [self.emptyHeading.topAnchor constraintEqualToAnchor:self.emptyVeilMark.bottomAnchor constant:12.0],
        [self.emptyHeading.heightAnchor constraintEqualToConstant:29.0],

        [self.emptyWhisper.leadingAnchor constraintEqualToAnchor:self.emptyLanePlate.leadingAnchor],
        [self.emptyWhisper.trailingAnchor constraintEqualToAnchor:self.emptyLanePlate.trailingAnchor],
        [self.emptyWhisper.topAnchor constraintEqualToAnchor:self.emptyHeading.bottomAnchor constant:12.0],
        [self.emptyWhisper.heightAnchor constraintEqualToConstant:20.0],
        [self.emptyWhisper.bottomAnchor constraintEqualToAnchor:self.emptyLanePlate.bottomAnchor]
    ]];
}

- (void)beginMessageListVeil:(BOOL)needed {
    if (!needed) {
        return;
    }
    self.messageListVeilDepth += 1;
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
    }
    [self.moeLoadVeil coverHostView:self.view];
}

- (void)endMessageListVeil:(BOOL)needed {
    if (!needed) {
        return;
    }
    if (self.messageListVeilDepth > 0) {
        self.messageListVeilDepth -= 1;
    }
    if (self.messageListVeilDepth > 0) {
        return;
    }
    [self.moeLoadVeil performAfterMinimumCoverInterval:1.0 continuation:^{
        [self.moeLoadVeil liftCover];
        self.messageThreadsResolved = YES;
        [self syncMessageLanePresentation];
    }];
}

- (void)refreshMessageThreadsFromParlor {
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        self.messageThreadsResolved = YES;
        self.messageThreads = @[];
        [self syncMessageLanePresentation];
        [self.threadsTable.refreshControl endRefreshing];
        return;
    }
    BOOL cover = self.messageThreads.count == 0 && !self.threadsTable.refreshControl.refreshing;
    if (cover) {
        self.threadsTable.hidden = YES;
        self.emptyLanePlate.hidden = YES;
    }
    [self beginMessageListVeil:cover];
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    [[TwilightParlorReach shared] fetchRelayThreadsForLedgerMark:ledgerMark completion:^(NSArray<TwilightRelayThreadRecord *> *threads, NSError *error) {
        [self.threadsTable.refreshControl endRefreshing];
        if (error) {
            NSLog(@"[MessageRelay] error: %@", error.localizedDescription);
        } else {
            self.messageThreads = threads ?: @[];
        }
        if (!cover) {
            self.messageThreadsResolved = YES;
            if (error && self.messageThreads.count == 0) {
                self.messageThreads = @[];
            }
            [self syncMessageLanePresentation];
            return;
        }
        if (error && self.messageThreads.count == 0) {
            self.messageThreads = @[];
        }
        [self endMessageListVeil:cover];
    }];
}

- (NSString *)relayTimeCaptionForRecord:(TwilightRelayThreadRecord *)record {
    return TwilightSocialTimeCaption(record.relayAt);
}

- (void)syncMessageLanePresentation {
    if (!self.messageThreadsResolved) {
        self.threadsTable.hidden = YES;
        self.emptyLanePlate.hidden = YES;
        return;
    }
    BOOL hasThreads = self.messageThreads.count > 0;
    self.threadsTable.hidden = !hasThreads;
    self.emptyLanePlate.hidden = hasThreads;
    if (hasThreads) {
        [self.threadsTable reloadData];
    }
}

- (void)messageSystemNoticeTouched {
    TwilightSystemNoticeViewController *noticeLane = [[TwilightSystemNoticeViewController alloc] init];
    [self.navigationController pushViewController:noticeLane animated:YES];
}

#pragma mark - UITableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.messageThreads.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    TwilightRelayThreadRecord *record = self.messageThreads[(NSUInteger)indexPath.row];
    TwilightRelayChatViewController *chat = [[TwilightRelayChatViewController alloc] initWithThreadRecord:record];
    [self.navigationController pushViewController:chat animated:YES];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    TwilightMessageThreadCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TwilightMessageThreadCell" forIndexPath:indexPath];
    TwilightRelayThreadRecord *record = self.messageThreads[(NSUInteger)indexPath.row];
    [cell applyThreadRecord:record timeCaption:[self relayTimeCaptionForRecord:record]];
    return cell;
}

@end
