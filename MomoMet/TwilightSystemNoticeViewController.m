#import "TwilightSystemNoticeViewController.h"
#import "TwilightSystemNoticeCell.h"

@interface TwilightSystemNoticeEntry : NSObject
@property (nonatomic, copy) NSString *body;
@property (nonatomic, copy) NSString *timeCaption;
@end

@implementation TwilightSystemNoticeEntry
@end

@interface TwilightSystemNoticeViewController () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, copy) NSArray<TwilightSystemNoticeEntry *> *noticeEntries;
@property (nonatomic, strong) UITableView *noticesTable;

@end

@implementation TwilightSystemNoticeViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)noticeFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    self.noticeEntries = [self buildStaticNoticeEntries];
    [self stageSystemNoticeCanvas];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.navigationController.navigationBarHidden = YES;
}

- (NSArray<TwilightSystemNoticeEntry *> *)buildStaticNoticeEntries {
    TwilightSystemNoticeEntry *welcome = [[TwilightSystemNoticeEntry alloc] init];
    welcome.body = NSLocalizedString(@"MomoMetへようこそ。友だちのつながりから、新しい出会いを始めてみましょう。", nil);
    welcome.timeCaption = @"10:23";

    TwilightSystemNoticeEntry *profileHint = [[TwilightSystemNoticeEntry alloc] init];
    profileHint.body = NSLocalizedString(@"プロフィールと写真を整えると、紹介がスムーズになります。", nil);
    profileHint.timeCaption = NSLocalizedString(@"昨日", nil);

    return @[welcome, profileHint];
}

- (void)stageSystemNoticeCanvas {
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
    navTitle.text = NSLocalizedString(@"通知", nil);
    navTitle.textColor = UIColor.whiteColor;
    navTitle.font = [self noticeFaceW7:17.0];
    navTitle.textAlignment = NSTextAlignmentCenter;

    self.noticesTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.noticesTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.noticesTable.backgroundColor = UIColor.clearColor;
    self.noticesTable.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.noticesTable.dataSource = self;
    self.noticesTable.delegate = self;
    self.noticesTable.rowHeight = UITableViewAutomaticDimension;
    self.noticesTable.estimatedRowHeight = 96.0;
    self.noticesTable.contentInset = UIEdgeInsetsMake(8.0, 0.0, 24.0, 0.0);
    [self.noticesTable registerClass:[TwilightSystemNoticeCell class] forCellReuseIdentifier:@"TwilightSystemNoticeCell"];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:navPlate];
    [navPlate addSubview:preludeRecall];
    [navPlate addSubview:navTitle];
    [self.view addSubview:self.noticesTable];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [navPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [navPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [navPlate.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [navPlate.heightAnchor constraintEqualToConstant:44.0],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:navPlate.leadingAnchor constant:8.0],
        [preludeRecall.centerYAnchor constraintEqualToAnchor:navPlate.centerYAnchor],
        [preludeRecall.widthAnchor constraintEqualToConstant:44.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:44.0],

        [navTitle.centerXAnchor constraintEqualToAnchor:navPlate.centerXAnchor],
        [navTitle.centerYAnchor constraintEqualToAnchor:navPlate.centerYAnchor],

        [self.noticesTable.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:16.0],
        [self.noticesTable.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-16.0],
        [self.noticesTable.topAnchor constraintEqualToAnchor:navPlate.bottomAnchor constant:8.0],
        [self.noticesTable.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
    ]];
}

#pragma mark - UITableViewDataSource

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.noticeEntries.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    TwilightSystemNoticeCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TwilightSystemNoticeCell" forIndexPath:indexPath];
    TwilightSystemNoticeEntry *entry = self.noticeEntries[indexPath.row];
    [cell applyBody:entry.body timeCaption:entry.timeCaption];
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return UITableViewAutomaticDimension;
}

- (CGFloat)tableView:(UITableView *)tableView estimatedHeightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 96.0;
}

#pragma mark - Actions

- (void)preludeRecallTouched {
    [self.navigationController popViewControllerAnimated:YES];
}

@end
