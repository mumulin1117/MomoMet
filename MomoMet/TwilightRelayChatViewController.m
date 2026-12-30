#import "TwilightRelayChatViewController.h"
#import "TwilightRelayCallViewController.h"
#import "TwilightRelayChatMessageCell.h"
#import "TwilightRelayLineRecord.h"
#import "TwilightRelayThreadRecord.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorPeerModeration.h"
#import "TwilightParlorLedgerRecord.h"
#import "TwilightRemotePortrait.h"
#import "TwilightBlankEditing.h"
#import "TwilightCircleMediaSheetViewController.h"
#import <PhotosUI/PhotosUI.h>

@interface TwilightRelayChatViewController () <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>

@property (nonatomic, strong) TwilightRelayThreadRecord *threadRecord;
@property (nonatomic, copy) NSArray<TwilightRelayLineRecord *> *lines;
@property (nonatomic, copy, nullable) NSString *viewerPortraitURL;

@property (nonatomic, strong) UIImageView *navPortraitMark;
@property (nonatomic, strong) UILabel *navNameLabel;
@property (nonatomic, strong) UITableView *linesTable;
@property (nonatomic, strong) UIView *composeBar;
@property (nonatomic, strong) UIView *composeCapsule;
@property (nonatomic, strong) UITextField *composeDraft;
@property (nonatomic, strong) UIButton *composeSendPlate;
@property (nonatomic, assign) BOOL lineSubmitLatch;

@end

@implementation TwilightRelayChatViewController

- (instancetype)initWithThreadRecord:(TwilightRelayThreadRecord *)threadRecord {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _threadRecord = threadRecord;
        _lines = @[];
        self.hidesBottomBarWhenPushed = YES;
    }
    return self;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)chatFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)chatFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    [self stageRelayChatCanvas];
    [self applyThreadHeader];
    [self reloadViewerPortrait];
    [self reloadRelayLinesFromParlor];
    [self installTwilightBlankDismissEditing];
    [self installTwilightBlankDismissEditingOnView:self.linesTable];
}

- (void)stageRelayChatCanvas {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;

    UIView *navPlate = [[UIView alloc] init];
    navPlate.translatesAutoresizingMaskIntoConstraints = NO;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched) forControlEvents:UIControlEventTouchUpInside];

    self.navPortraitMark = [[UIImageView alloc] init];
    self.navPortraitMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.navPortraitMark.layer.cornerRadius = 13.0;
    self.navPortraitMark.clipsToBounds = YES;

    self.navNameLabel = [[UILabel alloc] init];
    self.navNameLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.navNameLabel.textColor = UIColor.whiteColor;
    self.navNameLabel.font = [self chatFaceW7:15.0];

    UIButton *videoPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    videoPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [videoPlate setImage:[UIImage imageNamed:@"twilight-relay-chat-video-plate"] forState:UIControlStateNormal];
    [videoPlate addTarget:self action:@selector(relayVideoPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    UIButton *morePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    morePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [morePlate setImage:[UIImage imageNamed:@"twilight-discover-detail-more-glyph"] forState:UIControlStateNormal];
    [morePlate addTarget:self action:@selector(relayMorePlateTouched) forControlEvents:UIControlEventTouchUpInside];

    UIStackView *navIdentityRow = [[UIStackView alloc] initWithArrangedSubviews:@[self.navPortraitMark, self.navNameLabel]];
    navIdentityRow.translatesAutoresizingMaskIntoConstraints = NO;
    navIdentityRow.axis = UILayoutConstraintAxisHorizontal;
    navIdentityRow.spacing = 8.0;
    navIdentityRow.alignment = UIStackViewAlignmentCenter;

    self.linesTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.linesTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.linesTable.backgroundColor = UIColor.clearColor;
    self.linesTable.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.linesTable.dataSource = self;
    self.linesTable.delegate = self;
    self.linesTable.rowHeight = UITableViewAutomaticDimension;
    self.linesTable.estimatedRowHeight = 88.0;
    self.linesTable.keyboardDismissMode = UIScrollViewKeyboardDismissModeInteractive;
    [self.linesTable registerClass:[TwilightRelayChatMessageCell class] forCellReuseIdentifier:@"TwilightRelayChatMessageCell"];

    self.composeBar = [[UIView alloc] init];
    self.composeBar.translatesAutoresizingMaskIntoConstraints = NO;
    self.composeBar.backgroundColor = [UIColor colorWithRed:0x21 / 255.0 green:0x18 / 255.0 blue:0x2B / 255.0 alpha:1.0];

    UIView *composeSeparator = [[UIView alloc] init];
    composeSeparator.translatesAutoresizingMaskIntoConstraints = NO;
    composeSeparator.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];

    UIButton *albumPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    albumPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [albumPlate setImage:[[UIImage imageNamed:@"twilight-relay-chat-album-plate"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] forState:UIControlStateNormal];
    [albumPlate addTarget:self action:@selector(composeAlbumPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    self.composeCapsule = [[UIView alloc] init];
    self.composeCapsule.translatesAutoresizingMaskIntoConstraints = NO;
    self.composeCapsule.backgroundColor = [UIColor colorWithRed:0x3E / 255.0 green:0x3E / 255.0 blue:0x4F / 255.0 alpha:1.0];
    self.composeCapsule.layer.cornerRadius = 22.0;
    self.composeCapsule.clipsToBounds = YES;

    self.composeDraft = [[UITextField alloc] init];
    self.composeDraft.translatesAutoresizingMaskIntoConstraints = NO;
    self.composeDraft.delegate = self;
    self.composeDraft.textColor = UIColor.whiteColor;
    self.composeDraft.font = [self chatFaceW5:14.0];
    self.composeDraft.returnKeyType = UIReturnKeySend;
    self.composeDraft.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"何か話してみよう…", nil) attributes:@{
        NSForegroundColorAttributeName: [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0],
        NSFontAttributeName: [self chatFaceW5:14.0]
    }];

    self.composeSendPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.composeSendPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.composeSendPlate setImage:[[UIImage imageNamed:@"twilight-relay-chat-send-plate"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] forState:UIControlStateNormal];
    [self.composeSendPlate addTarget:self action:@selector(composeSendPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:navPlate];
    [navPlate addSubview:preludeRecall];
    [navPlate addSubview:navIdentityRow];
    [navPlate addSubview:videoPlate];
    [navPlate addSubview:morePlate];
    [self.view addSubview:self.linesTable];
    [self.view addSubview:self.composeBar];
    [self.composeBar addSubview:composeSeparator];
    [self.composeBar addSubview:albumPlate];
    [self.composeBar addSubview:self.composeCapsule];
    [self.composeCapsule addSubview:self.composeDraft];
    [self.composeBar addSubview:self.composeSendPlate];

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
        [navIdentityRow.leadingAnchor constraintEqualToAnchor:preludeRecall.trailingAnchor constant:12.0],
        [navIdentityRow.centerYAnchor constraintEqualToAnchor:navPlate.centerYAnchor],
        [self.navPortraitMark.widthAnchor constraintEqualToConstant:26.0],
        [self.navPortraitMark.heightAnchor constraintEqualToConstant:26.0],

        [morePlate.trailingAnchor constraintEqualToAnchor:navPlate.trailingAnchor constant:-15.0],
        [morePlate.centerYAnchor constraintEqualToAnchor:navPlate.centerYAnchor],
        [morePlate.widthAnchor constraintEqualToConstant:24.0],
        [morePlate.heightAnchor constraintEqualToConstant:24.0],

        [videoPlate.trailingAnchor constraintEqualToAnchor:morePlate.leadingAnchor constant:-16.0],
        [videoPlate.centerYAnchor constraintEqualToAnchor:navPlate.centerYAnchor],
        [videoPlate.widthAnchor constraintEqualToConstant:34.0],
        [videoPlate.heightAnchor constraintEqualToConstant:34.0],
        [navIdentityRow.trailingAnchor constraintLessThanOrEqualToAnchor:videoPlate.leadingAnchor constant:-8.0],

        [self.composeBar.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.composeBar.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.composeBar.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [composeSeparator.leadingAnchor constraintEqualToAnchor:self.composeBar.leadingAnchor],
        [composeSeparator.trailingAnchor constraintEqualToAnchor:self.composeBar.trailingAnchor],
        [composeSeparator.topAnchor constraintEqualToAnchor:self.composeBar.topAnchor],
        [composeSeparator.heightAnchor constraintEqualToConstant:0.5],

        [albumPlate.leadingAnchor constraintEqualToAnchor:self.composeBar.leadingAnchor constant:15.0],
        [albumPlate.centerYAnchor constraintEqualToAnchor:self.composeCapsule.centerYAnchor],
        [albumPlate.widthAnchor constraintEqualToConstant:36.0],
        [albumPlate.heightAnchor constraintEqualToConstant:36.0],

        [self.composeSendPlate.trailingAnchor constraintEqualToAnchor:self.composeBar.trailingAnchor constant:-15.0],
        [self.composeSendPlate.centerYAnchor constraintEqualToAnchor:self.composeCapsule.centerYAnchor],
        [self.composeSendPlate.widthAnchor constraintEqualToConstant:36.0],
        [self.composeSendPlate.heightAnchor constraintEqualToConstant:36.0],

        [self.composeCapsule.leadingAnchor constraintEqualToAnchor:albumPlate.trailingAnchor constant:10.0],
        [self.composeCapsule.trailingAnchor constraintEqualToAnchor:self.composeSendPlate.leadingAnchor constant:-10.0],
        [self.composeCapsule.topAnchor constraintEqualToAnchor:composeSeparator.bottomAnchor constant:8.0],
        [self.composeCapsule.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-8.0],
        [self.composeCapsule.heightAnchor constraintEqualToConstant:44.0],

        [self.composeDraft.leadingAnchor constraintEqualToAnchor:self.composeCapsule.leadingAnchor constant:16.0],
        [self.composeDraft.trailingAnchor constraintEqualToAnchor:self.composeCapsule.trailingAnchor constant:-12.0],
        [self.composeDraft.centerYAnchor constraintEqualToAnchor:self.composeCapsule.centerYAnchor],

        [self.linesTable.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.linesTable.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.linesTable.topAnchor constraintEqualToAnchor:navPlate.bottomAnchor constant:12.0],
        [self.linesTable.bottomAnchor constraintEqualToAnchor:self.composeBar.topAnchor]
    ]];
}

- (void)applyThreadHeader {
    self.navNameLabel.text = self.threadRecord.parlorName.length > 0 ? self.threadRecord.parlorName : self.threadRecord.ledgerMark;
    [TwilightRemotePortrait applyPortraitURL:self.threadRecord.portrait toImageView:self.navPortraitMark];
}

- (void)reloadViewerPortrait {
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (viewerMark.length == 0) {
        return;
    }
    [[TwilightParlorReach shared] fetchLedgerWithMark:viewerMark completion:^(TwilightParlorLedgerRecord *ledger, NSError *error) {
        if (ledger.portrait.length > 0) {
            self.viewerPortraitURL = ledger.portrait;
            [self.linesTable reloadData];
        }
    }];
}

- (void)reloadRelayLinesFromParlor {
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (viewerMark.length == 0 || self.threadRecord.threadMark.length == 0) {
        return;
    }
    [[TwilightParlorReach shared] fetchRelayLinesForThreadMark:self.threadRecord.threadMark
                                                    ledgerMark:viewerMark
                                                    completion:^(NSArray<TwilightRelayLineRecord *> *lines, NSError *error) {
        if (error) {
            NSLog(@"[RelayChat] lines error: %@", error.localizedDescription);
            return;
        }
        self.lines = lines ?: @[];
        [self.linesTable reloadData];
        [self scrollLinesTableToBottomAnimated:NO];
    }];
}

- (void)scrollLinesTableToBottomAnimated:(BOOL)animated {
    if (self.lines.count == 0) {
        return;
    }
    NSIndexPath *last = [NSIndexPath indexPathForRow:(NSInteger)self.lines.count - 1 inSection:0];
    [self.linesTable scrollToRowAtIndexPath:last atScrollPosition:UITableViewScrollPositionBottom animated:animated];
}

- (NSString *)timeCaptionForLine:(TwilightRelayLineRecord *)line {
    return TwilightSocialTimeCaption(line.lineAt);
}

- (void)preludeRecallTouched {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)relayVideoPlateTouched {
    [self.composeDraft resignFirstResponder];
    NSString *name = self.threadRecord.parlorName.length > 0 ? self.threadRecord.parlorName : self.threadRecord.ledgerMark;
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
        NSString *callPortrait = weakSelf.threadRecord.callPortrait.length > 0 ? weakSelf.threadRecord.callPortrait : weakSelf.threadRecord.portrait;
        TwilightRelayCallViewController *call = [[TwilightRelayCallViewController alloc] initWithParlorName:name
                                                                                                portraitURL:callPortrait];
        [weakSelf.navigationController pushViewController:call animated:YES];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)composeSendPlateTouched {
    [self submitComposeLine];
}

- (void)composeAlbumPlateTouched {
    [self.composeDraft resignFirstResponder];
    __weak typeof(self) weakSelf = self;
    [TwilightCircleMediaSheetViewController presentOverViewController:self cameraChosen:^{
        [weakSelf presentRelayCameraPicker];
    } albumChosen:^{
        [weakSelf presentRelayAlbumPicker];
    }];
}

- (void)presentRelayAlbumPicker {
    if (@available(iOS 14.0, *)) {
        PHPickerConfiguration *config = [[PHPickerConfiguration alloc] init];
        config.filter = [PHPickerFilter imagesFilter];
        config.selectionLimit = 1;
        PHPickerViewController *picker = [[PHPickerViewController alloc] initWithConfiguration:config];
        picker.delegate = self;
        [self presentViewController:picker animated:YES completion:nil];
        return;
    }
    UIImagePickerController *picker = [[UIImagePickerController alloc] init];
    picker.sourceType = UIImagePickerControllerSourceTypePhotoLibrary;
    picker.mediaTypes = @[@"public.image"];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)presentRelayCameraPicker {
    if (![UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
        return;
    }
    UIImagePickerController *picker = [[UIImagePickerController alloc] init];
    picker.sourceType = UIImagePickerControllerSourceTypeCamera;
    picker.mediaTypes = @[@"public.image"];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (NSData *)relayJPEGDataForUploadFromImage:(UIImage *)image {
    if (!image) {
        return nil;
    }
    return UIImageJPEGRepresentation(image, 0.88);
}

- (void)submitRelayFrameImage:(UIImage *)image {
    if (!image || self.lineSubmitLatch) {
        return;
    }
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (viewerMark.length == 0) {
        return;
    }
    NSData *frameData = [self relayJPEGDataForUploadFromImage:image];
    if (!frameData) {
        return;
    }
    if ((NSInteger)frameData.length > 8 * 1024 * 1024) {
        return;
    }
    NSString *caption = [self.composeDraft.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    self.lineSubmitLatch = YES;
    __weak typeof(self) weakSelf = self;
    [[TwilightParlorReach shared] uploadVintageFrameWithLane:@"relay"
                                                    fileData:frameData
                                                    fileName:@"relay-frame.jpg"
                                                    mimeType:@"image/jpeg"
                                                  completion:^(NSString *frameURL, NSString *framePath, NSError *error) {
        __strong typeof(weakSelf) self = weakSelf;
        if (!self) {
            return;
        }
        if (error) {
            self.lineSubmitLatch = NO;
            NSLog(@"[RelayChat] frame upload error: %@", error.localizedDescription);
            return;
        }
        NSString *uploadedURL = frameURL.length > 0 ? frameURL : framePath;
        [[TwilightParlorReach shared] postRelayFrameForThreadMark:self.threadRecord.threadMark
                                                       ledgerMark:viewerMark
                                                         frameURL:uploadedURL
                                                         lineBody:caption
                                                       completion:^(TwilightRelayLineRecord *line, NSError *postError) {
            self.lineSubmitLatch = NO;
            if (postError) {
                NSLog(@"[RelayChat] frame send error: %@", postError.localizedDescription);
                return;
            }
            self.composeDraft.text = @"";
            if (line) {
                self.lines = [self.lines arrayByAddingObject:line];
                [self.linesTable reloadData];
                [self scrollLinesTableToBottomAnimated:YES];
            } else {
                [self reloadRelayLinesFromParlor];
            }
        }];
    }];
}

#pragma mark - PHPicker

- (void)picker:(PHPickerViewController *)picker didFinishPicking:(NSArray<PHPickerResult *> *)results API_AVAILABLE(ios(14.0)) {
    [picker dismissViewControllerAnimated:YES completion:nil];
    PHPickerResult *result = results.firstObject;
    if (!result) {
        return;
    }
    NSItemProvider *provider = result.itemProvider;
    if (![provider canLoadObjectOfClass:[UIImage class]]) {
        return;
    }
    [provider loadObjectOfClass:[UIImage class] completionHandler:^(UIImage *image, NSError *error) {
        if (!image || error) {
            return;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            [self submitRelayFrameImage:image];
        });
    }];
}

#pragma mark - UIImagePicker

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey,id> *)info {
    [picker dismissViewControllerAnimated:YES completion:nil];
    UIImage *image = info[UIImagePickerControllerOriginalImage];
    if (![image isKindOfClass:[UIImage class]]) {
        return;
    }
    [self submitRelayFrameImage:image];
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:nil];
}

- (void)relayMorePlateTouched {
    __weak typeof(self) weakSelf = self;
    [TwilightParlorPeerModeration presentFromViewController:self
                                                 ledgerMark:self.threadRecord.ledgerMark
                                                 parlorName:self.threadRecord.parlorName
                                          afterBlockHandler:^{
        [weakSelf.navigationController popViewControllerAnimated:YES];
    }];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [self submitComposeLine];
    return NO;
}

- (void)submitComposeLine {
    if (self.lineSubmitLatch) {
        return;
    }
    NSString *body = [self.composeDraft.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (body.length == 0) {
        return;
    }
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (viewerMark.length == 0) {
        return;
    }
    self.lineSubmitLatch = YES;
    [[TwilightParlorReach shared] postRelayWhisperForThreadMark:self.threadRecord.threadMark
                                                     ledgerMark:viewerMark
                                                       lineBody:body
                                                     completion:^(TwilightRelayLineRecord *line, NSError *error) {
        self.lineSubmitLatch = NO;
        if (error) {
            NSLog(@"[RelayChat] send error: %@", error.localizedDescription);
            return;
        }
        self.composeDraft.text = @"";
        if (line) {
            self.lines = [self.lines arrayByAddingObject:line];
            [self.linesTable reloadData];
            [self scrollLinesTableToBottomAnimated:YES];
        } else {
            [self reloadRelayLinesFromParlor];
        }
    }];
}

#pragma mark - UITableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.lines.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    TwilightRelayChatMessageCell *cell = [tableView dequeueReusableCellWithIdentifier:@"TwilightRelayChatMessageCell" forIndexPath:indexPath];
    TwilightRelayLineRecord *line = self.lines[(NSUInteger)indexPath.row];
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark] ?: @"";
    [cell applyLineRecord:line
               viewerMark:viewerMark
              timeCaption:[self timeCaptionForLine:line]
            viewerPortrait:self.viewerPortraitURL
               peerPortrait:self.threadRecord.portrait];
    return cell;
}

@end
