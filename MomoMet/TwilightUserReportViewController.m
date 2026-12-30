#import "TwilightUserReportViewController.h"
#import "TwilightUserReportReasonCell.h"
#import "MoeLoadGifVeil.h"

static NSArray<NSString *> *TwilightUserReportReasonTitles(void) {
    return @[
        NSLocalizedString(@"スパム・詐欺行為", nil),
        NSLocalizedString(@"不適切な写真", nil),
        NSLocalizedString(@"なりすまし", nil),
        NSLocalizedString(@"嫌がらせ・ハラスメント", nil),
        NSLocalizedString(@"不適切なメッセージ", nil),
        NSLocalizedString(@"未成年の疑い", nil),
        NSLocalizedString(@"その他", nil)
    ];
}

@interface TwilightUserReportViewController () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, copy) NSString *reportedLedgerMark;
@property (nonatomic, copy, nullable) NSString *reportedParlorName;
@property (nonatomic, assign) NSInteger selectedReasonIndex;

@property (nonatomic, strong) UITableView *reasonsTable;
@property (nonatomic, strong) UIButton *submitPlate;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;
@property (nonatomic, assign) BOOL reportSubmitLatch;

@end

@implementation TwilightUserReportViewController

- (instancetype)initWithReportedLedgerMark:(NSString *)ledgerMark
                                parlorName:(nullable NSString *)parlorName {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _reportedLedgerMark = [ledgerMark copy];
        _reportedParlorName = [parlorName copy];
        _selectedReasonIndex = NSNotFound;
    }
    return self;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)reportFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)reportFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    [self stageUserReportCanvas];
    [self refreshSubmitPlateEnabled];
}

- (void)stageUserReportCanvas {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;

    UIView *navPlate = [[UIView alloc] init];
    navPlate.translatesAutoresizingMaskIntoConstraints = NO;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched) forControlEvents:UIControlEventTouchUpInside];

    UILabel *navTitle = [[UILabel alloc] init];
    navTitle.translatesAutoresizingMaskIntoConstraints = NO;
    navTitle.text = NSLocalizedString(@"ユーザーを通報", nil);
    navTitle.textColor = UIColor.whiteColor;
    navTitle.font = [self reportFaceW7:17.0];
    navTitle.textAlignment = NSTextAlignmentCenter;

    self.reasonsTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.reasonsTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.reasonsTable.backgroundColor = UIColor.clearColor;
    self.reasonsTable.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.reasonsTable.dataSource = self;
    self.reasonsTable.delegate = self;
    self.reasonsTable.rowHeight = 62.0;
    self.reasonsTable.tableHeaderView = [self buildReasonsHeaderView];
    self.reasonsTable.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 0, 12.0)];
    [self.reasonsTable registerClass:[TwilightUserReportReasonCell class] forCellReuseIdentifier:@"TwilightUserReportReasonCell"];

    self.submitPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.submitPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.submitPlate.backgroundColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    self.submitPlate.layer.cornerRadius = 8.0;
    self.submitPlate.clipsToBounds = YES;
    [self.submitPlate setTitle:NSLocalizedString(@"通報する", nil) forState:UIControlStateNormal];
    [self.submitPlate setTitleColor:[UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0] forState:UIControlStateNormal];
    self.submitPlate.titleLabel.font = [self reportFaceW7:16.0];
    [self.submitPlate addTarget:self action:@selector(submitReportTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:navPlate];
    [navPlate addSubview:preludeRecall];
    [navPlate addSubview:navTitle];
    [self.view addSubview:self.reasonsTable];
    [self.view addSubview:self.submitPlate];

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

        [self.submitPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:16.0],
        [self.submitPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-16.0],
        [self.submitPlate.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-16.0],
        [self.submitPlate.heightAnchor constraintEqualToConstant:52.0],

        [self.reasonsTable.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.reasonsTable.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.reasonsTable.topAnchor constraintEqualToAnchor:navPlate.bottomAnchor],
        [self.reasonsTable.bottomAnchor constraintEqualToAnchor:self.submitPlate.topAnchor constant:-12.0]
    ]];
}

- (UIView *)buildReasonsHeaderView {
    CGFloat width = UIScreen.mainScreen.bounds.size.width;
    UIView *header = [[UIView alloc] initWithFrame:CGRectMake(0, 0, width, 10.0)];

    UILabel *heading = [[UILabel alloc] init];
    heading.translatesAutoresizingMaskIntoConstraints = NO;
    heading.text = NSLocalizedString(@"通報理由の選択", nil);
    heading.textColor = UIColor.whiteColor;
    heading.font = [self reportFaceW7:20.0];
    heading.numberOfLines = 0;

    UILabel *whisper = [[UILabel alloc] init];
    whisper.translatesAutoresizingMaskIntoConstraints = NO;
    NSString *whisperBody = NSLocalizedString(@"このユーザーを通報する理由を選んでください。運営チームが確認いたします。", nil);
    UIColor *whisperTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    NSMutableParagraphStyle *whisperParagraph = [[NSMutableParagraphStyle alloc] init];
    whisperParagraph.lineSpacing = 4.0;
    whisper.attributedText = [[NSAttributedString alloc] initWithString:whisperBody attributes:@{
        NSFontAttributeName: [self reportFaceW5:13.0],
        NSForegroundColorAttributeName: whisperTone,
        NSParagraphStyleAttributeName: whisperParagraph
    }];
    whisper.numberOfLines = 0;

    [header addSubview:heading];
    [header addSubview:whisper];

    [NSLayoutConstraint activateConstraints:@[
        [heading.leadingAnchor constraintEqualToAnchor:header.leadingAnchor constant:16.0],
        [heading.trailingAnchor constraintEqualToAnchor:header.trailingAnchor constant:-16.0],
        [heading.topAnchor constraintEqualToAnchor:header.topAnchor constant:16.0],

        [whisper.leadingAnchor constraintEqualToAnchor:heading.leadingAnchor],
        [whisper.trailingAnchor constraintEqualToAnchor:heading.trailingAnchor],
        [whisper.topAnchor constraintEqualToAnchor:heading.bottomAnchor constant:10.0],
        [whisper.bottomAnchor constraintEqualToAnchor:header.bottomAnchor constant:-20.0]
    ]];

    [header setNeedsLayout];
    [header layoutIfNeeded];
    CGSize fit = [header systemLayoutSizeFittingSize:CGSizeMake(width, UILayoutFittingCompressedSize.height)
                       withHorizontalFittingPriority:UILayoutPriorityRequired
                             verticalFittingPriority:UILayoutPriorityFittingSizeLevel];
    CGRect frame = header.frame;
    frame.size.height = fit.height;
    header.frame = frame;
    return header;
}

- (void)refreshSubmitPlateEnabled {
    if (self.reportSubmitLatch) {
        return;
    }
    BOOL enabled = self.selectedReasonIndex != NSNotFound;
    self.submitPlate.enabled = enabled;
    self.submitPlate.alpha = enabled ? 1.0 : 0.45;
}

- (void)preludeRecallTouched {
    if (self.reportSubmitLatch) {
        return;
    }
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)presentMoeLoadVeil {
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
        self.moeLoadVeil.translatesAutoresizingMaskIntoConstraints = NO;
    }
    if (self.moeLoadVeil.superview != self.view) {
        [self.view addSubview:self.moeLoadVeil];
        [NSLayoutConstraint activateConstraints:@[
            [self.moeLoadVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
            [self.moeLoadVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
            [self.moeLoadVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
            [self.moeLoadVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
        ]];
    }
    [self.view bringSubviewToFront:self.moeLoadVeil];
    [self.moeLoadVeil beginMoeLoadCycle];
}

- (void)dismissMoeLoadVeil {
    if (!self.moeLoadVeil.superview) {
        return;
    }
    [self.moeLoadVeil endMoeLoadCycle];
    [self.moeLoadVeil removeFromSuperview];
}

- (void)beginReportSubmission {
    self.reportSubmitLatch = YES;
    self.reasonsTable.userInteractionEnabled = NO;
    self.submitPlate.enabled = NO;
    self.submitPlate.alpha = 0.85;
    [self presentMoeLoadVeil];
}

- (void)presentReportSubmittedNotice {
    [self dismissMoeLoadVeil];
    UIImpactFeedbackGenerator *feedback = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight];
    [feedback impactOccurred];
    UIAlertController *notice = [UIAlertController alertControllerWithTitle:NSLocalizedString(@"通報を受け付けました", nil)
                                                                    message:NSLocalizedString(@"運営チームが内容を確認します。", nil)
                                                             preferredStyle:UIAlertControllerStyleAlert];
    [self presentViewController:notice animated:YES completion:^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.9 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [notice dismissViewControllerAnimated:YES completion:^{
                [self.navigationController popViewControllerAnimated:YES];
            }];
        });
    }];
}

- (void)submitReportTouched {
    if (self.reportSubmitLatch || self.selectedReasonIndex == NSNotFound) {
        return;
    }
    [self beginReportSubmission];
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if (!strongSelf) {
            return;
        }
        [strongSelf presentReportSubmittedNotice];
    });
}

#pragma mark - UITableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)TwilightUserReportReasonTitles().count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    TwilightUserReportReasonCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TwilightUserReportReasonCell" forIndexPath:indexPath];
    NSArray<NSString *> *reasons = TwilightUserReportReasonTitles();
    NSString *title = reasons[(NSUInteger)indexPath.row];
    BOOL selected = (NSInteger)indexPath.row == self.selectedReasonIndex;
    [cell applyTitle:title selected:selected];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    self.selectedReasonIndex = indexPath.row;
    [tableView reloadData];
    [self refreshSubmitPlateEnabled];
}

@end
