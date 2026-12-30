#import "PortraitForgeViewController.h"
#import "SceneDelegate.h"
#import "TwilightFlowScrollStage.h"
#import "ForgePhotoWell.h"
#import "SparkOfferingSheetViewController.h"
#import "KinshipViaViewController.h"
#import "KinshipInviteViewController.h"
#import "SparkPromptForgeViewController.h"
#import "TwilightCircleMediaSheetViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorFoyerRecord.h"
#import "TwilightRemotePortrait.h"
#import <PhotosUI/PhotosUI.h>
#import "MoeLoadGifVeil.h"

@interface PortraitForgeViewController () <SparkOfferingSheetDelegate, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, strong) ForgePhotoWell *forgePhotoWell;
@property (nonatomic, strong) UIStackView *photoSummonStack;
@property (nonatomic, strong) UIImageView *photoPreviewMark;
@property (nonatomic, assign) BOOL portraitSubmitLatch;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;

@end

@implementation PortraitForgeViewController

- (UIFont *)forgeFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)forgeFaceW6:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W6" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightSemibold];
}

- (UIFont *)forgeFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0.06 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    [self stageForgeCanvas];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self reloadForgePortraitsFromParlor];
}

#pragma mark - Composition

- (void)stageForgeCanvas {
    self.flowStage = [[TwilightFlowScrollStage alloc] init];
    [self.flowStage installInHostView:self.view];

    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    UILabel *forgeBanner = [[UILabel alloc] init];
    forgeBanner.translatesAutoresizingMaskIntoConstraints = NO;
    forgeBanner.text = NSLocalizedString(@"プロフィールを作成", nil);
    forgeBanner.textColor = UIColor.whiteColor;
    forgeBanner.font = [self forgeFaceW7:17.0];
    forgeBanner.textAlignment = NSTextAlignmentCenter;

    UIColor *forgeMutedTone = [UIColor colorWithRed:142.0 / 255.0 green:142.0 / 255.0 blue:159.0 / 255.0 alpha:1.0];
    UILabel *forgeWhisper = [[UILabel alloc] init];
    forgeWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    forgeWhisper.numberOfLines = 0;
    UIColor *forgeIntroTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    UIFont *forgeIntroFont = [self forgeFaceW5:13.0];
    NSMutableParagraphStyle *forgeIntroParagraph = [[NSMutableParagraphStyle alloc] init];
    forgeIntroParagraph.lineSpacing = 5.0;
    forgeIntroParagraph.alignment = NSTextAlignmentLeft;
    NSString *forgeIntroCopy = NSLocalizedString(@"ここに表示される内容が、他の人に見えるプロフィールです。写真を追加して、アイスブレイクにも答えてみましょう。", nil);
    forgeWhisper.attributedText = [[NSAttributedString alloc] initWithString:forgeIntroCopy attributes:@{
        NSFontAttributeName: forgeIntroFont,
        NSForegroundColorAttributeName: forgeIntroTone,
        NSParagraphStyleAttributeName: forgeIntroParagraph
    }];

    self.forgePhotoWell = [[ForgePhotoWell alloc] init];
    self.forgePhotoWell.translatesAutoresizingMaskIntoConstraints = NO;
    self.forgePhotoWell.userInteractionEnabled = YES;
    UITapGestureRecognizer *photoWellTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(forgePhotoWellTouched)];
    [self.forgePhotoWell addGestureRecognizer:photoWellTap];

    self.photoPreviewMark = [[UIImageView alloc] init];
    self.photoPreviewMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.photoPreviewMark.contentMode = UIViewContentModeScaleAspectFill;
    self.photoPreviewMark.clipsToBounds = YES;
    self.photoPreviewMark.layer.cornerRadius = 16.0;
    self.photoPreviewMark.hidden = YES;

    UIImageView *lensHalo = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"forge-lens-halo"]];
    lensHalo.translatesAutoresizingMaskIntoConstraints = NO;
    lensHalo.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *photoSummon = [self inscriptionForMoment:NSLocalizedString(@"最初の写真を追加", nil)
                                               color:forgeMutedTone
                                                font:[self forgeFaceW6:14.0]];
    photoSummon.textAlignment = NSTextAlignmentCenter;

    UIColor *forgePolicyTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    UILabel *photoPolicy = [self inscriptionForMoment:NSLocalizedString(@"公開するには写真を2枚以上追加してください", nil)
                                               color:forgePolicyTone
                                                font:[self forgeFaceW5:13.0]];
    photoPolicy.textAlignment = NSTextAlignmentLeft;
    photoPolicy.numberOfLines = 0;

    UILabel *sparkHeading = [self inscriptionForMoment:NSLocalizedString(@"アイスブレイク", nil)
                                                color:UIColor.whiteColor
                                                 font:[self forgeFaceW7:18.0]];

    UILabel *sparkWhisper = [self inscriptionForMoment:NSLocalizedString(@"1つ以上回答してください", nil)
                                               color:forgePolicyTone
                                                font:[self forgeFaceW5:12.0]];

    UIButton *sparkPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    sparkPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [sparkPlate setImage:[UIImage imageNamed:@"forge-spark-plate"] forState:UIControlStateNormal];
    [sparkPlate addTarget:self action:@selector(sparkPlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIButton *allyPlate = [self outlineForgePlateWithTitle:NSLocalizedString(@"友だち経由", nil)
                                                     image:[UIImage imageNamed:@"forge-ally-arrow"]];
    [allyPlate addTarget:self action:@selector(allyPlateTouched:) forControlEvents:UIControlEventTouchUpInside];
    UIButton *completePlate = [self filledForgePlateWithTitle:NSLocalizedString(@"完了してネットワークを作る", nil)
                                                        image:[UIImage imageNamed:@"orbit-forward"]];
    [completePlate addTarget:self action:@selector(ascendToTwilightPivot) forControlEvents:UIControlEventTouchUpInside];

    UIStackView *photoSummonStack = [[UIStackView alloc] initWithArrangedSubviews:@[lensHalo, photoSummon]];
    photoSummonStack.translatesAutoresizingMaskIntoConstraints = NO;
    photoSummonStack.axis = UILayoutConstraintAxisVertical;
    photoSummonStack.spacing = 16.0;
    photoSummonStack.alignment = UIStackViewAlignmentCenter;

    self.photoSummonStack = photoSummonStack;
    [self.forgePhotoWell addSubview:self.photoPreviewMark];
    [self.forgePhotoWell addSubview:photoSummonStack];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:forgeBanner];
    [self.flowStage.canvas addSubview:forgeWhisper];
    [self.flowStage.canvas addSubview:self.forgePhotoWell];
    [self.flowStage.canvas addSubview:photoPolicy];
    [self.flowStage.canvas addSubview:sparkHeading];
    [self.flowStage.canvas addSubview:sparkWhisper];
    [self.flowStage.canvas addSubview:sparkPlate];
    [self.flowStage.canvas addSubview:allyPlate];
    [self.flowStage.canvas addSubview:completePlate];

    UILayoutGuide *twilightSafe = self.flowStage.safeGuide;
    CGFloat plateInset = 23.5;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.flowStage.canvas.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.flowStage.canvas.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:twilightSafe.topAnchor constant:12.0],
        [preludeRecall.widthAnchor constraintEqualToConstant:28.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:28.0],

        [forgeBanner.centerXAnchor constraintEqualToAnchor:self.flowStage.canvas.centerXAnchor],
        [forgeBanner.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],
        [forgeBanner.leadingAnchor constraintGreaterThanOrEqualToAnchor:preludeRecall.trailingAnchor constant:8.0],
        [forgeBanner.trailingAnchor constraintLessThanOrEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-15.0],

        [forgeWhisper.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [forgeWhisper.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [forgeWhisper.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:24.0],

        [self.forgePhotoWell.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:23.0],
        [self.forgePhotoWell.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-23.0],
        [self.forgePhotoWell.topAnchor constraintEqualToAnchor:forgeWhisper.bottomAnchor constant:15.0],
        [self.forgePhotoWell.heightAnchor constraintEqualToAnchor:self.forgePhotoWell.widthAnchor multiplier:0.96],

        [self.photoPreviewMark.leadingAnchor constraintEqualToAnchor:self.forgePhotoWell.leadingAnchor],
        [self.photoPreviewMark.trailingAnchor constraintEqualToAnchor:self.forgePhotoWell.trailingAnchor],
        [self.photoPreviewMark.topAnchor constraintEqualToAnchor:self.forgePhotoWell.topAnchor],
        [self.photoPreviewMark.bottomAnchor constraintEqualToAnchor:self.forgePhotoWell.bottomAnchor],

        [photoSummonStack.centerXAnchor constraintEqualToAnchor:self.forgePhotoWell.centerXAnchor],
        [photoSummonStack.centerYAnchor constraintEqualToAnchor:self.forgePhotoWell.centerYAnchor],
        [lensHalo.widthAnchor constraintEqualToConstant:80.0],
        [lensHalo.heightAnchor constraintEqualToConstant:80.0],

        [photoPolicy.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [photoPolicy.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [photoPolicy.topAnchor constraintEqualToAnchor:self.forgePhotoWell.bottomAnchor constant:18.0],

        [sparkHeading.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [sparkHeading.topAnchor constraintEqualToAnchor:photoPolicy.bottomAnchor constant:18.0],

        [sparkWhisper.leadingAnchor constraintEqualToAnchor:sparkHeading.trailingAnchor constant:10.0],
        [sparkWhisper.firstBaselineAnchor constraintEqualToAnchor:sparkHeading.firstBaselineAnchor],
        [sparkWhisper.trailingAnchor constraintLessThanOrEqualToAnchor:sparkPlate.leadingAnchor constant:-12.0],

        [sparkPlate.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [sparkPlate.centerYAnchor constraintEqualToAnchor:sparkHeading.centerYAnchor],
        [sparkPlate.widthAnchor constraintEqualToConstant:35.0],
        [sparkPlate.heightAnchor constraintEqualToConstant:35.0],

        [completePlate.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [completePlate.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [allyPlate.topAnchor constraintGreaterThanOrEqualToAnchor:sparkHeading.bottomAnchor constant:20.0],
        [completePlate.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-16.0],
        [completePlate.heightAnchor constraintEqualToConstant:50.0],

        [allyPlate.leadingAnchor constraintEqualToAnchor:completePlate.leadingAnchor],
        [allyPlate.trailingAnchor constraintEqualToAnchor:completePlate.trailingAnchor],
        [allyPlate.bottomAnchor constraintEqualToAnchor:completePlate.topAnchor constant:-12.0],
        [allyPlate.heightAnchor constraintEqualToConstant:50.0]
    ]];
}

- (UIButton *)outlineForgePlateWithTitle:(NSString *)title image:(UIImage *)image {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
    plate.layer.cornerRadius = 12.0;
    plate.layer.borderWidth = 1.5;
    plate.layer.borderColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0].CGColor;
    [plate setTitle:title forState:UIControlStateNormal];
    [plate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    plate.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [plate setImage:image forState:UIControlStateNormal];
    plate.semanticContentAttribute = UISemanticContentAttributeForceRightToLeft;
    plate.imageEdgeInsets = UIEdgeInsetsMake(0, 8, 0, -8);
    plate.contentEdgeInsets = UIEdgeInsetsMake(0, 16, 0, 16);
    return plate;
}

- (UIButton *)filledForgePlateWithTitle:(NSString *)title image:(UIImage *)image {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    plate.layer.cornerRadius = 12.0;
    [plate setTitle:title forState:UIControlStateNormal];
    [plate setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
    plate.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [plate setImage:image forState:UIControlStateNormal];
    plate.semanticContentAttribute = UISemanticContentAttributeForceRightToLeft;
    plate.imageEdgeInsets = UIEdgeInsetsMake(0, 8, 0, -8);
    plate.contentEdgeInsets = UIEdgeInsetsMake(0, 16, 0, 16);
    return plate;
}

- (UILabel *)inscriptionForMoment:(NSString *)text color:(UIColor *)color font:(UIFont *)font {
    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.text = text;
    label.textColor = color;
    label.font = font;
    label.numberOfLines = 0;
    return label;
}

#pragma mark - Interaction

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)ascendToTwilightPivot {
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        [self presentForgePortraitAlert:NSLocalizedString(@"アカウント情報を取得できませんでした。", nil)];
        return;
    }

    // 注册已在自我介绍页完成，沿用登录后的首页切换逻辑。
    UIWindow *hostWindow = self.view.window;
    [SceneDelegate applyTwilightRootForCurrentSessionInWindow:hostWindow];
    [hostWindow makeKeyAndVisible];
}

- (void)reloadForgePortraitsFromParlor {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    [[TwilightParlorReach shared] fetchParlorFoyerForLedgerMark:ledgerMark completion:^(TwilightParlorFoyerRecord *foyer, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (error || foyer.portraits.count == 0) {
                return;
            }
            [self applyForgePortraitPreviewWithURL:foyer.portraits.firstObject];
        });
    }];
}

- (void)applyForgePortraitPreviewWithURL:(NSString *)portraitURL {
    if (portraitURL.length == 0) {
        self.photoPreviewMark.hidden = YES;
        self.photoSummonStack.hidden = NO;
        self.photoPreviewMark.image = nil;
        return;
    }
    self.photoPreviewMark.hidden = NO;
    self.photoSummonStack.hidden = YES;
    [TwilightRemotePortrait applyPortraitURL:portraitURL toImageView:self.photoPreviewMark];
}

- (void)presentForgePortraitAlert:(NSString *)message {
    if (message.length == 0) {
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)forgePhotoWellTouched {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        [self presentForgePortraitAlert:NSLocalizedString(@"アカウント情報を取得できませんでした。", nil)];
        return;
    }
    if (self.portraitSubmitLatch) {
        return;
    }
    __weak typeof(self) weakSelf = self;
    [TwilightCircleMediaSheetViewController presentOverViewController:self cameraChosen:^{
        [weakSelf presentForgePortraitCameraPicker];
    } albumChosen:^{
        [weakSelf presentForgePortraitAlbumPicker];
    }];
}

- (void)presentForgePortraitAlbumPicker {
    PHPickerConfiguration *config = [[PHPickerConfiguration alloc] init];
    config.filter = [PHPickerFilter imagesFilter];
    config.selectionLimit = 1;
    PHPickerViewController *picker = [[PHPickerViewController alloc] initWithConfiguration:config];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)presentForgePortraitCameraPicker {
    if (![UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
        return;
    }
    UIImagePickerController *picker = [[UIImagePickerController alloc] init];
    picker.sourceType = UIImagePickerControllerSourceTypeCamera;
    picker.mediaTypes = @[@"public.image"];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (NSData *)forgePortraitJPEGDataForUploadFromImage:(UIImage *)image {
    return image ? UIImageJPEGRepresentation(image, 0.88) : nil;
}

- (void)presentForgePortraitLoadVeil {
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
    }
    [self.moeLoadVeil coverHostView:self.view];
}

- (void)finishForgePortraitSubmit {
    self.portraitSubmitLatch = NO;
    [self.moeLoadVeil liftCover];
}

- (void)submitForgePortraitImage:(UIImage *)image {
    if (!image || self.portraitSubmitLatch) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    NSData *frameData = [self forgePortraitJPEGDataForUploadFromImage:image];
    if (!frameData) {
        return;
    }
    if ((NSInteger)frameData.length > 8 * 1024 * 1024) {
        [self presentForgePortraitAlert:NSLocalizedString(@"画像は 8MB 以下にしてください。", nil)];
        return;
    }
    self.portraitSubmitLatch = YES;
    [self presentForgePortraitLoadVeil];
    __weak typeof(self) weakSelf = self;
    [[TwilightParlorReach shared] uploadVintageFrameWithLane:@"portrait"
                                                    fileData:frameData
                                                    fileName:@"portrait-frame.jpg"
                                                    mimeType:@"image/jpeg"
                                                  completion:^(NSString *frameURL, NSString *framePath, NSError *error) {
        __strong typeof(weakSelf) self = weakSelf;
        if (!self) {
            return;
        }
        if (error) {
            [self finishForgePortraitSubmit];
            [self presentForgePortraitAlert:error.localizedDescription];
            return;
        }
        NSString *uploadedURL = frameURL.length > 0 ? frameURL : framePath;
        [[TwilightParlorReach shared] addParlorFoyerPortraitForLedgerMark:ledgerMark
                                                                 frameURL:uploadedURL
                                                               completion:^(TwilightParlorFoyerRecord *foyer, NSError *postError) {
            [self finishForgePortraitSubmit];
            if (postError) {
                [self presentForgePortraitAlert:postError.localizedDescription];
                return;
            }
            NSString *previewURL = foyer.portraits.count > 0 ? foyer.portraits.lastObject : uploadedURL;
            [self applyForgePortraitPreviewWithURL:previewURL];
        }];
    }];
}

- (void)picker:(PHPickerViewController *)picker didFinishPicking:(NSArray<PHPickerResult *> *)results {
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
            [self submitForgePortraitImage:image];
        });
    }];
}

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey,id> *)info {
    [picker dismissViewControllerAnimated:YES completion:nil];
    UIImage *image = info[UIImagePickerControllerOriginalImage];
    if (![image isKindOfClass:[UIImage class]]) {
        return;
    }
    [self submitForgePortraitImage:image];
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:nil];
}

- (void)sparkPlateTouched:(UIButton *)sender {
    SparkOfferingSheetViewController *offering = [[SparkOfferingSheetViewController alloc] init];
    offering.offeringDelegate = self;
    offering.modalPresentationStyle = UIModalPresentationOverFullScreen;
    offering.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [self presentViewController:offering animated:NO completion:nil];
}

- (void)sparkOfferingSheetDidChoosePrompt {
    SparkPromptForgeViewController *promptForge = [[SparkPromptForgeViewController alloc] init];
    [self.navigationController pushViewController:promptForge animated:YES];
}

- (void)sparkOfferingSheetDidChooseAlternate {
    KinshipInviteViewController *invite = [[KinshipInviteViewController alloc] init];
    [self.navigationController pushViewController:invite animated:YES];
}

- (void)allyPlateTouched:(UIButton *)sender {
    KinshipViaViewController *via = [[KinshipViaViewController alloc] init];
    [self.navigationController pushViewController:via animated:YES];
}

@end
