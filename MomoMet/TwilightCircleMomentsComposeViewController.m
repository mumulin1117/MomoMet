#import "TwilightCircleMomentsComposeViewController.h"
#import "TwilightCircleMediaSheetViewController.h"
#import "TwilightParlorReach.h"
#import <AVFoundation/AVFoundation.h>
#import <PhotosUI/PhotosUI.h>
#import "TwilightBlankEditing.h"
#import "MoeLoadGifVeil.h"

static const NSInteger kTwilightCircleComposeBodyLimit = 300;
static const CGFloat kTwilightCircleComposeMediaSide = 108.0;

@interface TwilightCircleMomentsComposeViewController () <UITextFieldDelegate, UITextViewDelegate, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>

@property (nonatomic, strong) UIScrollView *composeScroll;
@property (nonatomic, strong) UITextField *titleField;
@property (nonatomic, strong) UIView *bodyCanvas;
@property (nonatomic, strong) UITextView *bodyChannel;
@property (nonatomic, strong) UILabel *bodyPlaceholder;
@property (nonatomic, strong) UILabel *bodyMeter;
@property (nonatomic, strong) UIButton *photoUploadPlate;
@property (nonatomic, strong) UIView *mediaPreviewPlate;
@property (nonatomic, strong) UIImageView *mediaPreviewMark;
@property (nonatomic, strong) UILabel *mediaDurationLabel;
@property (nonatomic, strong) UIButton *mediaRemovePlate;
@property (nonatomic, strong) UIButton *publishPlate;

@property (nonatomic, strong) UIImage *attachedStill;
@property (nonatomic, strong, nullable) NSURL *attachedMotionURL;
@property (nonatomic, copy, nullable) NSString *attachedMotionDurationCaption;

@property (nonatomic, assign) BOOL composePublishInFlight;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;

@end

@implementation TwilightCircleMomentsComposeViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIColor *)composePanelTone {
    return [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
}

- (UIColor *)composeRimTone {
    return [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
}

- (UIColor *)composePinkTone {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

- (UIColor *)composeMutedTone {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
}

- (UIFont *)composeFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)composeFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    [self stageMomentsComposeCanvas];
    [self refreshBodyMeter];
    [self refreshMediaPresentation];
    [self refreshBodyCanvasBorder];
    [self installTwilightBlankDismissEditing];
    [self installTwilightBlankDismissEditingOnView:self.composeScroll];
}

#pragma mark - Layout

- (void)stageMomentsComposeCanvas {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched) forControlEvents:UIControlEventTouchUpInside];

    UILabel *navTitle = [[UILabel alloc] init];
    navTitle.translatesAutoresizingMaskIntoConstraints = NO;
    navTitle.text = NSLocalizedString(@"投稿を作成", nil);
    navTitle.textColor = UIColor.whiteColor;
    navTitle.font = [self composeFaceW7:16.0];
    navTitle.textAlignment = NSTextAlignmentCenter;

    self.composeScroll = [[UIScrollView alloc] init];
    self.composeScroll.translatesAutoresizingMaskIntoConstraints = NO;
    self.composeScroll.alwaysBounceVertical = YES;
    self.composeScroll.keyboardDismissMode = UIScrollViewKeyboardDismissModeInteractive;

    UIView *composeCanvas = [[UIView alloc] init];
    composeCanvas.translatesAutoresizingMaskIntoConstraints = NO;

    self.titleField = [[UITextField alloc] init];
    self.titleField.translatesAutoresizingMaskIntoConstraints = NO;
    self.titleField.backgroundColor = [self composePanelTone];
    self.titleField.layer.cornerRadius = 10.0;
    self.titleField.layer.borderWidth = 1.0;
    self.titleField.layer.borderColor = [self composeRimTone].CGColor;
    self.titleField.textColor = UIColor.whiteColor;
    self.titleField.font = [self composeFaceW5:14.0];
    self.titleField.delegate = self;
    self.titleField.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"タイトルを入力", nil) attributes:@{
        NSForegroundColorAttributeName: [self composeMutedTone],
        NSFontAttributeName: [self composeFaceW5:14.0]
    }];
    self.titleField.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 14.0, 1.0)];
    self.titleField.leftViewMode = UITextFieldViewModeAlways;

    self.bodyCanvas = [[UIView alloc] init];
    self.bodyCanvas.translatesAutoresizingMaskIntoConstraints = NO;
    self.bodyCanvas.backgroundColor = [self composePanelTone];
    self.bodyCanvas.layer.cornerRadius = 12.0;
    self.bodyCanvas.layer.borderWidth = 1.5;
    self.bodyCanvas.clipsToBounds = YES;

    self.bodyChannel = [[UITextView alloc] init];
    self.bodyChannel.translatesAutoresizingMaskIntoConstraints = NO;
    self.bodyChannel.backgroundColor = UIColor.clearColor;
    self.bodyChannel.textColor = UIColor.whiteColor;
    self.bodyChannel.font = [self composeFaceW5:14.0];
    self.bodyChannel.textContainerInset = UIEdgeInsetsMake(16.0, 10.0, 36.0, 10.0);
    self.bodyChannel.delegate = self;

    self.bodyPlaceholder = [[UILabel alloc] init];
    self.bodyPlaceholder.translatesAutoresizingMaskIntoConstraints = NO;
    self.bodyPlaceholder.text = NSLocalizedString(@"今の気持ちや出来事を書いてみよう", nil);
    self.bodyPlaceholder.textColor = [self composeMutedTone];
    self.bodyPlaceholder.font = [self composeFaceW5:14.0];
    self.bodyPlaceholder.numberOfLines = 0;

    self.bodyMeter = [[UILabel alloc] init];
    self.bodyMeter.translatesAutoresizingMaskIntoConstraints = NO;
    self.bodyMeter.textColor = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    self.bodyMeter.font = [self composeFaceW5:11.0];
    self.bodyMeter.textAlignment = NSTextAlignmentRight;

    self.photoUploadPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.photoUploadPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.photoUploadPlate setImage:[UIImage imageNamed:@"twilight-circle-moments-photo-upload-plate"] forState:UIControlStateNormal];
    self.photoUploadPlate.imageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.photoUploadPlate addTarget:self action:@selector(photoUploadPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    self.mediaPreviewPlate = [[UIView alloc] init];
    self.mediaPreviewPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.mediaPreviewPlate.layer.cornerRadius = 12.0;
    self.mediaPreviewPlate.clipsToBounds = YES;
    self.mediaPreviewPlate.hidden = YES;

    self.mediaPreviewMark = [[UIImageView alloc] init];
    self.mediaPreviewMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.mediaPreviewMark.contentMode = UIViewContentModeScaleAspectFill;
    self.mediaPreviewMark.clipsToBounds = YES;

    self.mediaDurationLabel = [[UILabel alloc] init];
    self.mediaDurationLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.mediaDurationLabel.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
    self.mediaDurationLabel.textColor = UIColor.whiteColor;
    self.mediaDurationLabel.font = [self composeFaceW5:11.0];
    self.mediaDurationLabel.textAlignment = NSTextAlignmentCenter;
    self.mediaDurationLabel.layer.cornerRadius = 8.0;
    self.mediaDurationLabel.clipsToBounds = YES;
    self.mediaDurationLabel.hidden = YES;

    self.mediaRemovePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.mediaRemovePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.mediaRemovePlate setImage:[UIImage imageNamed:@"twilight-circle-compose-media-remove-plate"] forState:UIControlStateNormal];
    self.mediaRemovePlate.imageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.mediaRemovePlate addTarget:self action:@selector(mediaRemovePlateTouched) forControlEvents:UIControlEventTouchUpInside];

    self.publishPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.publishPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.publishPlate.backgroundColor = [self composePinkTone];
    self.publishPlate.layer.cornerRadius = 26.0;
    [self.publishPlate setTitle:NSLocalizedString(@"投稿", nil) forState:UIControlStateNormal];
    [self.publishPlate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    self.publishPlate.titleLabel.font = [self composeFaceW7:16.0];
    [self.publishPlate addTarget:self action:@selector(publishPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:preludeRecall];
    [self.view addSubview:navTitle];
    [self.view addSubview:self.composeScroll];
    [self.view addSubview:self.publishPlate];
    [self.composeScroll addSubview:composeCanvas];

    [composeCanvas addSubview:self.titleField];
    [composeCanvas addSubview:self.bodyCanvas];
    [self.bodyCanvas addSubview:self.bodyChannel];
    [self.bodyCanvas addSubview:self.bodyPlaceholder];
    [self.bodyCanvas addSubview:self.bodyMeter];
    [composeCanvas addSubview:self.photoUploadPlate];
    [composeCanvas addSubview:self.mediaPreviewPlate];
    [self.mediaPreviewPlate addSubview:self.mediaPreviewMark];
    [self.mediaPreviewPlate addSubview:self.mediaDurationLabel];
    [self.mediaPreviewPlate addSubview:self.mediaRemovePlate];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    CGFloat inset = 16.0;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:safe.topAnchor constant:8.0],

        [navTitle.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [navTitle.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],

        [self.publishPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:inset],
        [self.publishPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-inset],
        [self.publishPlate.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-16.0],
        [self.publishPlate.heightAnchor constraintEqualToConstant:52.0],

        [self.composeScroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.composeScroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.composeScroll.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:12.0],
        [self.composeScroll.bottomAnchor constraintEqualToAnchor:self.publishPlate.topAnchor constant:-16.0],

        [composeCanvas.leadingAnchor constraintEqualToAnchor:self.composeScroll.contentLayoutGuide.leadingAnchor],
        [composeCanvas.trailingAnchor constraintEqualToAnchor:self.composeScroll.contentLayoutGuide.trailingAnchor],
        [composeCanvas.topAnchor constraintEqualToAnchor:self.composeScroll.contentLayoutGuide.topAnchor],
        [composeCanvas.bottomAnchor constraintEqualToAnchor:self.composeScroll.contentLayoutGuide.bottomAnchor],
        [composeCanvas.widthAnchor constraintEqualToAnchor:self.composeScroll.frameLayoutGuide.widthAnchor],

        [self.titleField.leadingAnchor constraintEqualToAnchor:composeCanvas.leadingAnchor constant:inset],
        [self.titleField.trailingAnchor constraintEqualToAnchor:composeCanvas.trailingAnchor constant:-inset],
        [self.titleField.topAnchor constraintEqualToAnchor:composeCanvas.topAnchor],
        [self.titleField.heightAnchor constraintEqualToConstant:52.0],

        [self.bodyCanvas.leadingAnchor constraintEqualToAnchor:self.titleField.leadingAnchor],
        [self.bodyCanvas.trailingAnchor constraintEqualToAnchor:self.titleField.trailingAnchor],
        [self.bodyCanvas.topAnchor constraintEqualToAnchor:self.titleField.bottomAnchor constant:12.0],
        [self.bodyCanvas.heightAnchor constraintGreaterThanOrEqualToConstant:196.0],

        [self.bodyChannel.leadingAnchor constraintEqualToAnchor:self.bodyCanvas.leadingAnchor],
        [self.bodyChannel.trailingAnchor constraintEqualToAnchor:self.bodyCanvas.trailingAnchor],
        [self.bodyChannel.topAnchor constraintEqualToAnchor:self.bodyCanvas.topAnchor],
        [self.bodyChannel.bottomAnchor constraintEqualToAnchor:self.bodyCanvas.bottomAnchor],

        [self.bodyPlaceholder.leadingAnchor constraintEqualToAnchor:self.bodyCanvas.leadingAnchor constant:16.0],
        [self.bodyPlaceholder.trailingAnchor constraintEqualToAnchor:self.bodyCanvas.trailingAnchor constant:-16.0],
        [self.bodyPlaceholder.topAnchor constraintEqualToAnchor:self.bodyCanvas.topAnchor constant:16.0],

        [self.bodyMeter.trailingAnchor constraintEqualToAnchor:self.bodyCanvas.trailingAnchor constant:-14.0],
        [self.bodyMeter.bottomAnchor constraintEqualToAnchor:self.bodyCanvas.bottomAnchor constant:-12.0],

        [self.photoUploadPlate.leadingAnchor constraintEqualToAnchor:self.titleField.leadingAnchor],
        [self.photoUploadPlate.topAnchor constraintEqualToAnchor:self.bodyCanvas.bottomAnchor constant:12.0],
        [self.photoUploadPlate.widthAnchor constraintEqualToConstant:kTwilightCircleComposeMediaSide],
        [self.photoUploadPlate.heightAnchor constraintEqualToConstant:kTwilightCircleComposeMediaSide],
        [self.photoUploadPlate.bottomAnchor constraintEqualToAnchor:composeCanvas.bottomAnchor constant:-8.0],

        [self.mediaPreviewPlate.leadingAnchor constraintEqualToAnchor:self.photoUploadPlate.leadingAnchor],
        [self.mediaPreviewPlate.topAnchor constraintEqualToAnchor:self.photoUploadPlate.topAnchor],
        [self.mediaPreviewPlate.widthAnchor constraintEqualToConstant:kTwilightCircleComposeMediaSide],
        [self.mediaPreviewPlate.heightAnchor constraintEqualToConstant:kTwilightCircleComposeMediaSide],

        [self.mediaPreviewMark.leadingAnchor constraintEqualToAnchor:self.mediaPreviewPlate.leadingAnchor],
        [self.mediaPreviewMark.trailingAnchor constraintEqualToAnchor:self.mediaPreviewPlate.trailingAnchor],
        [self.mediaPreviewMark.topAnchor constraintEqualToAnchor:self.mediaPreviewPlate.topAnchor],
        [self.mediaPreviewMark.bottomAnchor constraintEqualToAnchor:self.mediaPreviewPlate.bottomAnchor],

        [self.mediaDurationLabel.leadingAnchor constraintEqualToAnchor:self.mediaPreviewPlate.leadingAnchor constant:6.0],
        [self.mediaDurationLabel.bottomAnchor constraintEqualToAnchor:self.mediaPreviewPlate.bottomAnchor constant:-6.0],
        [self.mediaDurationLabel.heightAnchor constraintEqualToConstant:20.0],
        [self.mediaDurationLabel.widthAnchor constraintGreaterThanOrEqualToConstant:40.0],

        [self.mediaRemovePlate.topAnchor constraintEqualToAnchor:self.mediaPreviewPlate.topAnchor constant:6.0],
        [self.mediaRemovePlate.trailingAnchor constraintEqualToAnchor:self.mediaPreviewPlate.trailingAnchor constant:-6.0],
        [self.mediaRemovePlate.widthAnchor constraintEqualToConstant:15.0],
        [self.mediaRemovePlate.heightAnchor constraintEqualToConstant:15.0]
    ]];
}

#pragma mark - State

- (void)refreshBodyMeter {
    NSInteger count = (NSInteger)self.bodyChannel.text.length;
    self.bodyMeter.text = [NSString stringWithFormat:@"%ld/%ld", (long)count, (long)kTwilightCircleComposeBodyLimit];
    self.bodyPlaceholder.hidden = count > 0;
}

- (void)refreshBodyCanvasBorder {
    BOOL bodyActive = self.bodyChannel.isFirstResponder;
    self.bodyCanvas.layer.borderColor = (bodyActive ? [self composePinkTone] : [self composeRimTone]).CGColor;
}

- (void)refreshMediaPresentation {
    BOOL hasMedia = self.attachedStill != nil || self.attachedMotionURL != nil;
    self.photoUploadPlate.hidden = hasMedia;
    self.mediaPreviewPlate.hidden = !hasMedia;
    self.mediaPreviewMark.image = self.attachedStill;
    BOOL hasMotion = self.attachedMotionURL != nil;
    self.mediaDurationLabel.hidden = !hasMotion;
    self.mediaDurationLabel.text = hasMotion ? (self.attachedMotionDurationCaption ?: @"0:00") : @"";
}

- (NSString *)motionDurationCaptionForURL:(NSURL *)url {
    AVURLAsset *asset = [AVURLAsset URLAssetWithURL:url options:nil];
    CMTime duration = asset.duration;
    if (!CMTIME_IS_NUMERIC(duration)) {
        return @"0:00";
    }
    NSInteger totalSeconds = (NSInteger)llround(CMTimeGetSeconds(duration));
    NSInteger minutes = totalSeconds / 60;
    NSInteger seconds = totalSeconds % 60;
    return [NSString stringWithFormat:@"%ld:%02ld", (long)minutes, (long)seconds];
}

#pragma mark - Actions

- (void)preludeRecallTouched {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)photoUploadPlateTouched {
    __weak typeof(self) weakSelf = self;
    [TwilightCircleMediaSheetViewController presentOverViewController:self cameraChosen:^{
        [weakSelf presentComposeCameraPicker];
    } albumChosen:^{
        [weakSelf presentComposeAlbumPicker];
    }];
}

- (void)presentComposeAlbumPicker {
    if (@available(iOS 14.0, *)) {
        PHPickerConfiguration *config = [[PHPickerConfiguration alloc] init];
        config.filter = [PHPickerFilter anyFilterMatchingSubfilters:@[PHPickerFilter.imagesFilter, PHPickerFilter.videosFilter]];
        config.selectionLimit = 1;
        PHPickerViewController *picker = [[PHPickerViewController alloc] initWithConfiguration:config];
        picker.delegate = self;
        [self presentViewController:picker animated:YES completion:nil];
        return;
    }
    UIImagePickerController *picker = [[UIImagePickerController alloc] init];
    picker.sourceType = UIImagePickerControllerSourceTypePhotoLibrary;
    picker.mediaTypes = @[@"public.image", @"public.movie"];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)presentComposeCameraPicker {
    if (![UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
        [self presentComposeAlert:NSLocalizedString(@"カメラを利用できません。", nil)];
        return;
    }
    UIImagePickerController *picker = [[UIImagePickerController alloc] init];
    picker.sourceType = UIImagePickerControllerSourceTypeCamera;
    picker.mediaTypes = @[@"public.image", @"public.movie"];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)mediaRemovePlateTouched {
    self.attachedStill = nil;
    self.attachedMotionURL = nil;
    self.attachedMotionDurationCaption = nil;
    [self refreshMediaPresentation];
}

- (void)publishPlateTouched {
    if (self.composePublishInFlight) {
        return;
    }
    NSString *title = [self.titleField.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *body = [self.bodyChannel.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (title.length == 0) {
        [self presentComposeAlert:NSLocalizedString(@"タイトルを入力してください。", nil)];
        return;
    }
    if (body.length == 0) {
        [self presentComposeAlert:NSLocalizedString(@"本文を入力してください。", nil)];
        return;
    }
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        [self presentComposeAlert:NSLocalizedString(@"ログインしてから投稿してください。", nil)];
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    BOOL hasMotion = self.attachedMotionURL != nil;
    BOOL hasStill = self.attachedStill != nil;
    NSString *signalKind = @"whisper";
    if (hasMotion) {
        signalKind = @"motion";
        if (!hasStill) {
            [self presentComposeAlert:NSLocalizedString(@"動画のプレビューを読み込めませんでした。", nil)];
            return;
        }
    } else if (hasStill) {
        signalKind = @"still";
    }

    [self setComposePublishInFlight:YES];
    __weak typeof(self) weakSelf = self;
    if ([signalKind isEqualToString:@"whisper"]) {
        [self submitAtriumSignalWithLedgerMark:ledgerMark signalKind:signalKind title:title body:body cover:nil motion:nil];
        return;
    }
    NSData *coverData = [self composeJPEGDataForUploadFromImage:self.attachedStill];
    if (!coverData) {
        [self setComposePublishInFlight:NO];
        [self presentComposeAlert:NSLocalizedString(@"画像を読み込めませんでした。", nil)];
        return;
    }
    if ((NSInteger)coverData.length > 8 * 1024 * 1024) {
        [self setComposePublishInFlight:NO];
        [self presentComposeAlert:NSLocalizedString(@"画像は 8MB 以下にしてください。", nil)];
        return;
    }
    [[TwilightParlorReach shared] uploadVintageFrameWithLane:@"cover"
                                                    fileData:coverData
                                                    fileName:@"compose-cover.jpg"
                                                    mimeType:@"image/jpeg"
                                                  completion:^(NSString *frameURL, NSString *framePath, NSError *error) {
        if (error) {
            [weakSelf setComposePublishInFlight:NO];
            [weakSelf presentComposeAlert:error.localizedDescription];
            return;
        }
        NSString *coverValue = frameURL.length > 0 ? frameURL : framePath;
        if (![signalKind isEqualToString:@"motion"]) {
            [weakSelf submitAtriumSignalWithLedgerMark:ledgerMark signalKind:signalKind title:title body:body cover:coverValue motion:nil];
            return;
        }
        NSData *motionData = [NSData dataWithContentsOfURL:weakSelf.attachedMotionURL];
        if (motionData.length == 0) {
            [weakSelf setComposePublishInFlight:NO];
            [weakSelf presentComposeAlert:NSLocalizedString(@"動画を読み込めませんでした。", nil)];
            return;
        }
        NSString *motionFileName = weakSelf.attachedMotionURL.lastPathComponent.length > 0 ? weakSelf.attachedMotionURL.lastPathComponent : @"compose-motion.mp4";
        [[TwilightParlorReach shared] uploadVintageMotionWithFileData:motionData
                                                              fileName:motionFileName
                                                            completion:^(NSString *motionURL, NSString *motionPath, NSError *motionError) {
            if (motionError) {
                [weakSelf setComposePublishInFlight:NO];
                [weakSelf presentComposeAlert:motionError.localizedDescription];
                return;
            }
            NSString *motionValue = motionPath.length > 0 ? motionPath : motionURL;
            [weakSelf submitAtriumSignalWithLedgerMark:ledgerMark signalKind:signalKind title:title body:body cover:coverValue motion:motionValue];
        }];
    }];
}

- (NSData *)composeJPEGDataForUploadFromImage:(UIImage *)image {
    if (!image) {
        return nil;
    }
    return UIImageJPEGRepresentation(image, 0.88);
}

- (void)setComposePublishInFlight:(BOOL)inFlight {
    self.composePublishInFlight = inFlight;
    self.publishPlate.enabled = !inFlight;
    self.publishPlate.alpha = inFlight ? 0.55 : 1.0;
    NSString *title = inFlight ? NSLocalizedString(@"送信中…", nil) : NSLocalizedString(@"投稿", nil);
    [self.publishPlate setTitle:title forState:UIControlStateNormal];
    if (inFlight) {
        if (!self.moeLoadVeil) {
            self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
        }
        [self.moeLoadVeil coverHostView:self.view];
    } else {
        [self.moeLoadVeil liftCover];
    }
}

- (void)submitAtriumSignalWithLedgerMark:(NSString *)ledgerMark
                              signalKind:(NSString *)signalKind
                                   title:(NSString *)title
                                    body:(NSString *)body
                                   cover:(NSString *)cover
                                  motion:(NSString *)motion {
    __weak typeof(self) weakSelf = self;
    [[TwilightParlorReach shared] postAtriumSignalWithLedgerMark:ledgerMark
                                                      signalKind:signalKind
                                                     signalTitle:title
                                                      signalBody:body
                                                     signalCover:cover
                                                    signalMotion:motion
                                                       favorMark:nil
                                                      completion:^(TwilightAtriumSignalRecord *signal, NSError *error) {
        [weakSelf setComposePublishInFlight:NO];
        if (error) {
            [weakSelf presentComposeAlert:error.localizedDescription];
            return;
        }
        (void)signal;
        [weakSelf.navigationController popViewControllerAnimated:YES];
    }];
}

- (void)presentComposeAlert:(NSString *)message {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

#pragma mark - UITextViewDelegate

- (void)textViewDidChange:(UITextView *)textView {
    if (textView.text.length > kTwilightCircleComposeBodyLimit) {
        textView.text = [textView.text substringToIndex:(NSUInteger)kTwilightCircleComposeBodyLimit];
    }
    [self refreshBodyMeter];
}

- (void)textViewDidBeginEditing:(UITextView *)textView {
    [self refreshBodyCanvasBorder];
}

- (void)textViewDidEndEditing:(UITextView *)textView {
    [self refreshBodyCanvasBorder];
}

#pragma mark - PHPicker

- (void)picker:(PHPickerViewController *)picker didFinishPicking:(NSArray<PHPickerResult *> *)results API_AVAILABLE(ios(14.0)) {
    [picker dismissViewControllerAnimated:YES completion:nil];
    PHPickerResult *result = results.firstObject;
    if (!result) {
        return;
    }
    NSItemProvider *provider = result.itemProvider;
    if ([provider hasItemConformingToTypeIdentifier:@"public.movie"]) {
        [provider loadFileRepresentationForTypeIdentifier:@"public.movie" completionHandler:^(NSURL *url, NSError *error) {
            if (!url || error) {
                return;
            }
            NSString *fileName = [NSString stringWithFormat:@"compose-motion-%@.mov", [[NSUUID UUID] UUIDString]];
            NSURL *dest = [NSURL fileURLWithPath:[NSTemporaryDirectory() stringByAppendingPathComponent:fileName]];
            [[NSFileManager defaultManager] removeItemAtURL:dest error:nil];
            [[NSFileManager defaultManager] copyItemAtURL:url toURL:dest error:nil];
            dispatch_async(dispatch_get_main_queue(), ^{
                self.attachedMotionURL = dest;
                self.attachedMotionDurationCaption = [self motionDurationCaptionForURL:dest];
                self.attachedStill = nil;
                [self generateVideoThumbnailForURL:dest];
                [self refreshMediaPresentation];
            });
        }];
        return;
    }
    if ([provider canLoadObjectOfClass:[UIImage class]]) {
        [provider loadObjectOfClass:[UIImage class] completionHandler:^(UIImage *image, NSError *error) {
            if (!image || error) {
                return;
            }
            dispatch_async(dispatch_get_main_queue(), ^{
                self.attachedStill = image;
                self.attachedMotionURL = nil;
                self.attachedMotionDurationCaption = nil;
                [self refreshMediaPresentation];
            });
        }];
    }
}

- (void)generateVideoThumbnailForURL:(NSURL *)url {
    AVAssetImageGenerator *generator = [[AVAssetImageGenerator alloc] initWithAsset:[AVURLAsset URLAssetWithURL:url options:nil]];
    generator.appliesPreferredTrackTransform = YES;
    CMTime time = CMTimeMakeWithSeconds(0.1, 600);
    CGImageRef imageRef = [generator copyCGImageAtTime:time actualTime:NULL error:nil];
    if (imageRef) {
        self.attachedStill = [UIImage imageWithCGImage:imageRef];
        CGImageRelease(imageRef);
    }
}

#pragma mark - UIImagePickerController

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey,id> *)info {
    [picker dismissViewControllerAnimated:YES completion:nil];
    NSURL *mediaURL = info[UIImagePickerControllerMediaURL];
    UIImage *image = info[UIImagePickerControllerOriginalImage];
    if (mediaURL) {
        self.attachedMotionURL = mediaURL;
        self.attachedMotionDurationCaption = [self motionDurationCaptionForURL:mediaURL];
        self.attachedStill = nil;
        [self generateVideoThumbnailForURL:mediaURL];
    } else if (image) {
        self.attachedStill = image;
        self.attachedMotionURL = nil;
        self.attachedMotionDurationCaption = nil;
    }
    [self refreshMediaPresentation];
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:nil];
}

@end
