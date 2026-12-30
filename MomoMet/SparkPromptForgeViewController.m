#import "SparkPromptForgeViewController.h"
#import "TwilightFlowScrollStage.h"
#import "SparkPromptPickerSheetViewController.h"
#import "TwilightCircleMediaSheetViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightAtriumSignalRecord.h"
#import "MoeLoadGifVeil.h"
#import <AVFoundation/AVFoundation.h>
#import <PhotosUI/PhotosUI.h>
#import <math.h>

static const NSInteger kSparkPromptReplyLimit = 300;
static const NSInteger kSparkRecordWaveformBarCount = 28;
static const NSTimeInterval kSparkRecordMaxDuration = 180.0;

@interface SparkPromptForgeViewController () <UITextViewDelegate, UITextFieldDelegate, SparkPromptPickerSheetDelegate, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UIGestureRecognizerDelegate>
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;

@property (nonatomic, strong) UITextField *captionField;
@property (nonatomic, strong) UIView *replyCanvas;
@property (nonatomic, strong) UITextView *replyChannel;
@property (nonatomic, strong) UILabel *replyMeter;
@property (nonatomic, strong) UILabel *replyPlaceholder;
@property (nonatomic, strong) UIView *promptLane;
@property (nonatomic, strong) UILabel *promptQuestion;
@property (nonatomic, assign) NSInteger selectedPromptIndex;

@property (nonatomic, strong) UIView *recordLane;
@property (nonatomic, strong) UIButton *recordLanePrompt;
@property (nonatomic, strong) UIView *recordLaneClip;
@property (nonatomic, strong) UIButton *recordStopPlate;
@property (nonatomic, strong) UIView *waveformCanvas;
@property (nonatomic, strong) UILabel *recordDurationLabel;
@property (nonatomic, strong) NSArray<UIView *> *waveformBars;
@property (nonatomic, strong) AVAudioRecorder *sparkRecorder;
@property (nonatomic, strong) NSURL *sparkRecordingFileURL;
@property (nonatomic, strong) NSTimer *sparkRecordPulseTimer;
@property (nonatomic, assign) NSTimeInterval sparkRecordElapsed;
@property (nonatomic, assign) BOOL sparkRecordSessionLive;
@property (nonatomic, assign) BOOL sparkHasRecordingClip;
@property (nonatomic, strong) UIButton *photoLane;
@property (nonatomic, strong) UIImageView *photoLaneLens;
@property (nonatomic, strong) UILabel *photoLaneCaption;
@property (nonatomic, strong) UIImageView *photoLanePreview;
@property (nonatomic, strong) UIButton *preservePlate;
@property (nonatomic, strong) UIImage *attachedStill;
@property (nonatomic, assign) BOOL sparkPreserveInFlight;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;

@end

@implementation SparkPromptForgeViewController

- (UIFont *)sparkFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)sparkFaceW5:(CGFloat)size {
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
    self.selectedPromptIndex = 1;
    [self stageSparkPromptCanvas];
    [self installSparkDismissEditingGesture];
}

- (void)installSparkDismissEditingGesture {
    UITapGestureRecognizer *canvasTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(sparkCanvasDismissEditing)];
    canvasTap.cancelsTouchesInView = NO;
    canvasTap.delegate = self;
    [self.view addGestureRecognizer:canvasTap];
}

- (void)sparkCanvasDismissEditing {
    if (!self.captionField.isFirstResponder && !self.replyChannel.isFirstResponder) {
        return;
    }
    [self.view endEditing:YES];
    [self refreshReplyCanvasBorder];
}

#pragma mark - UIGestureRecognizerDelegate

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    UIView *view = touch.view;
    while (view) {
        if ([view isKindOfClass:[UIControl class]]) {
            return NO;
        }
        if (view == self.captionField || view == self.replyChannel) {
            return NO;
        }
        view = view.superview;
    }
    return YES;
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    if (self.sparkRecordSessionLive) {
        [self finishSparkRecordingKeepingClip:YES];
    }
    [self invalidateSparkRecordPulseTimer];
}

- (void)dealloc {
    [self invalidateSparkRecordPulseTimer];
    [self.sparkRecorder stop];
}

#pragma mark - Composition

- (void)stageSparkPromptCanvas {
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

    UILabel *sparkBanner = [[UILabel alloc] init];
    sparkBanner.translatesAutoresizingMaskIntoConstraints = NO;
    sparkBanner.text = NSLocalizedString(@"アイスブレイク", nil);
    sparkBanner.textColor = UIColor.whiteColor;
    sparkBanner.font = [self sparkFaceW7:17.0];
    sparkBanner.textAlignment = NSTextAlignmentCenter;

    self.promptLane = [[UIView alloc] init];
    self.promptLane.translatesAutoresizingMaskIntoConstraints = NO;
    self.promptLane.backgroundColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:0.54];
    self.promptLane.layer.cornerRadius = 8.0;
    self.promptLane.clipsToBounds = YES;

    UIImageView *dialogSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"spark-dialog-seal"]];
    dialogSeal.translatesAutoresizingMaskIntoConstraints = NO;
    dialogSeal.contentMode = UIViewContentModeScaleAspectFit;

    self.promptQuestion = [[UILabel alloc] init];
    self.promptQuestion.translatesAutoresizingMaskIntoConstraints = NO;
    self.promptQuestion.text = [SparkPromptPickerSheetViewController sparkPromptChoices][self.selectedPromptIndex];
    self.promptQuestion.textColor = UIColor.whiteColor;
    self.promptQuestion.font = [self sparkFaceW7:15.0];
    self.promptQuestion.numberOfLines = 2;

    UIButton *promptLaneTap = [UIButton buttonWithType:UIButtonTypeCustom];
    promptLaneTap.translatesAutoresizingMaskIntoConstraints = NO;
    promptLaneTap.backgroundColor = UIColor.clearColor;
    [promptLaneTap addTarget:self action:@selector(promptLaneTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIImageView *promptChevron = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"spark-prompt-chevron"]];
    promptChevron.translatesAutoresizingMaskIntoConstraints = NO;
    promptChevron.contentMode = UIViewContentModeScaleAspectFit;

    UIColor *sparkRimTone = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    UIColor *sparkPanelTone = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    UIColor *sparkMutedTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
    UIColor *sparkPinkTone = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];

    self.captionField = [[UITextField alloc] init];
    self.captionField.translatesAutoresizingMaskIntoConstraints = NO;
    self.captionField.backgroundColor = sparkPanelTone;
    self.captionField.layer.cornerRadius = 10.0;
    self.captionField.layer.borderWidth = 1.5;
    self.captionField.layer.borderColor = sparkRimTone.CGColor;
    self.captionField.textColor = UIColor.whiteColor;
    self.captionField.font = [self sparkFaceW5:14.0];
    self.captionField.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"キャプションを追加...", nil)
                                                                             attributes:@{NSForegroundColorAttributeName: sparkMutedTone}];
    self.captionField.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 14.0, 1.0)];
    self.captionField.leftViewMode = UITextFieldViewModeAlways;
    self.captionField.delegate = self;

    self.replyCanvas = [[UIView alloc] init];
    self.replyCanvas.translatesAutoresizingMaskIntoConstraints = NO;
    self.replyCanvas.backgroundColor = sparkPanelTone;
    self.replyCanvas.layer.cornerRadius = 12.0;
    self.replyCanvas.layer.borderWidth = 1.5;
    self.replyCanvas.clipsToBounds = YES;
    [self refreshReplyCanvasBorder];

    self.replyChannel = [[UITextView alloc] init];
    self.replyChannel.translatesAutoresizingMaskIntoConstraints = NO;
    self.replyChannel.backgroundColor = UIColor.clearColor;
    self.replyChannel.textColor = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
    self.replyChannel.font = [self sparkFaceW5:14.0];
    self.replyChannel.textContainerInset = UIEdgeInsetsMake(20.0, 10.0, 32.0, 10.0);
    self.replyChannel.delegate = self;

    self.replyPlaceholder = [[UILabel alloc] init];
    self.replyPlaceholder.translatesAutoresizingMaskIntoConstraints = NO;
    self.replyPlaceholder.numberOfLines = 0;
    self.replyPlaceholder.text = NSLocalizedString(@"回答を入力してください", nil);
    self.replyPlaceholder.textColor = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    self.replyPlaceholder.font = [self sparkFaceW5:14.0];

    self.replyMeter = [[UILabel alloc] init];
    self.replyMeter.translatesAutoresizingMaskIntoConstraints = NO;
    self.replyMeter.textColor = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    self.replyMeter.font = [self sparkFaceW5:11.0];
    self.replyMeter.textAlignment = NSTextAlignmentRight;
    [self refreshReplyMeter];

    self.recordLane = [self buildSparkRecordLane];

    self.photoLane = [self sparkPhotoLane];
    [self.photoLane addTarget:self action:@selector(sparkPhotoLaneTouched) forControlEvents:UIControlEventTouchUpInside];

    self.preservePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.preservePlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.preservePlate.backgroundColor = sparkPinkTone;
    self.preservePlate.layer.cornerRadius = 8.0;
    [self.preservePlate setTitle:NSLocalizedString(@"保存する", nil) forState:UIControlStateNormal];
    [self.preservePlate setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
    self.preservePlate.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [self.preservePlate addTarget:self action:@selector(preservePlateTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.promptLane addSubview:dialogSeal];
    [self.promptLane addSubview:self.promptQuestion];
    [self.promptLane addSubview:promptChevron];
    [self.promptLane addSubview:promptLaneTap];

    [self.replyCanvas addSubview:self.replyChannel];
    [self.replyCanvas addSubview:self.replyPlaceholder];
    [self.replyCanvas addSubview:self.replyMeter];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:sparkBanner];
    [self.flowStage.canvas addSubview:self.promptLane];
    [self.flowStage.canvas addSubview:self.captionField];
    [self.flowStage.canvas addSubview:self.replyCanvas];
    [self.flowStage.canvas addSubview:self.recordLane];
    [self.flowStage.canvas addSubview:self.photoLane];
    [self.flowStage.canvas addSubview:self.preservePlate];

    UILayoutGuide *twilightSafe = self.flowStage.safeGuide;
    CGFloat plateInset = 24.0;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.flowStage.canvas.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.flowStage.canvas.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:twilightSafe.topAnchor constant:12.0],
        [preludeRecall.widthAnchor constraintEqualToConstant:28.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:28.0],

        [sparkBanner.centerXAnchor constraintEqualToAnchor:self.flowStage.canvas.centerXAnchor],
        [sparkBanner.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],

        [self.promptLane.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [self.promptLane.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [self.promptLane.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:20.0],
        [self.promptLane.heightAnchor constraintEqualToConstant:55.0],

        [dialogSeal.leadingAnchor constraintEqualToAnchor:self.promptLane.leadingAnchor constant:14.0],
        [dialogSeal.centerYAnchor constraintEqualToAnchor:self.promptLane.centerYAnchor],
        [dialogSeal.widthAnchor constraintEqualToConstant:25.0],
        [dialogSeal.heightAnchor constraintEqualToConstant:25.0],

        [promptChevron.trailingAnchor constraintEqualToAnchor:self.promptLane.trailingAnchor constant:-14.0],
        [promptChevron.centerYAnchor constraintEqualToAnchor:self.promptLane.centerYAnchor],
        [promptChevron.widthAnchor constraintEqualToConstant:8.5],
        [promptChevron.heightAnchor constraintEqualToConstant:14.5],

        [self.promptQuestion.leadingAnchor constraintEqualToAnchor:dialogSeal.trailingAnchor constant:12.0],
        [self.promptQuestion.trailingAnchor constraintLessThanOrEqualToAnchor:promptChevron.leadingAnchor constant:-8.0],
        [self.promptQuestion.centerYAnchor constraintEqualToAnchor:self.promptLane.centerYAnchor],

        [promptLaneTap.leadingAnchor constraintEqualToAnchor:self.promptLane.leadingAnchor],
        [promptLaneTap.trailingAnchor constraintEqualToAnchor:self.promptLane.trailingAnchor],
        [promptLaneTap.topAnchor constraintEqualToAnchor:self.promptLane.topAnchor],
        [promptLaneTap.bottomAnchor constraintEqualToAnchor:self.promptLane.bottomAnchor],

        [self.captionField.leadingAnchor constraintEqualToAnchor:self.promptLane.leadingAnchor],
        [self.captionField.trailingAnchor constraintEqualToAnchor:self.promptLane.trailingAnchor],
        [self.captionField.topAnchor constraintEqualToAnchor:self.promptLane.bottomAnchor constant:12.0],
        [self.captionField.heightAnchor constraintEqualToConstant:44.0],

        [self.replyCanvas.leadingAnchor constraintEqualToAnchor:self.promptLane.leadingAnchor],
        [self.replyCanvas.trailingAnchor constraintEqualToAnchor:self.promptLane.trailingAnchor],
        [self.replyCanvas.topAnchor constraintEqualToAnchor:self.captionField.bottomAnchor constant:12.0],
        [self.replyCanvas.heightAnchor constraintEqualToConstant:200.0],

        [self.replyChannel.leadingAnchor constraintEqualToAnchor:self.replyCanvas.leadingAnchor],
        [self.replyChannel.trailingAnchor constraintEqualToAnchor:self.replyCanvas.trailingAnchor],
        [self.replyChannel.topAnchor constraintEqualToAnchor:self.replyCanvas.topAnchor],
        [self.replyChannel.bottomAnchor constraintEqualToAnchor:self.replyCanvas.bottomAnchor],

        [self.replyPlaceholder.leadingAnchor constraintEqualToAnchor:self.replyCanvas.leadingAnchor constant:15.0],
        [self.replyPlaceholder.trailingAnchor constraintEqualToAnchor:self.replyCanvas.trailingAnchor constant:-15.0],
        [self.replyPlaceholder.topAnchor constraintEqualToAnchor:self.replyCanvas.topAnchor constant:20.0],

        [self.replyMeter.trailingAnchor constraintEqualToAnchor:self.replyCanvas.trailingAnchor constant:-16.0],
        [self.replyMeter.bottomAnchor constraintEqualToAnchor:self.replyCanvas.bottomAnchor constant:-16.0],

        [self.recordLane.leadingAnchor constraintEqualToAnchor:self.promptLane.leadingAnchor],
        [self.recordLane.trailingAnchor constraintEqualToAnchor:self.promptLane.trailingAnchor],
        [self.recordLane.topAnchor constraintEqualToAnchor:self.replyCanvas.bottomAnchor constant:12.0],
        [self.recordLane.heightAnchor constraintEqualToConstant:52.0],

        [self.photoLane.leadingAnchor constraintEqualToAnchor:self.promptLane.leadingAnchor],
        [self.photoLane.topAnchor constraintEqualToAnchor:self.recordLane.bottomAnchor constant:12.0],
        [self.photoLane.widthAnchor constraintEqualToAnchor:self.replyCanvas.widthAnchor multiplier:0.34],
        [self.photoLane.heightAnchor constraintEqualToAnchor:self.photoLane.widthAnchor],
        [self.photoLane.bottomAnchor constraintLessThanOrEqualToAnchor:self.preservePlate.topAnchor constant:-16.0],

        [self.preservePlate.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [self.preservePlate.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [self.preservePlate.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-16.0],
        [self.preservePlate.heightAnchor constraintEqualToConstant:52.0]
    ]];
}

- (UIView *)buildSparkRecordLane {
    UIColor *sparkRimTone = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    UIColor *sparkPanelTone = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    UIColor *sparkPinkTone = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    UIColor *waveformWellTone = [UIColor colorWithRed:0x2A / 255.0 green:0x2A / 255.0 blue:0x2E / 255.0 alpha:1.0];

    UIView *host = [[UIView alloc] init];
    host.translatesAutoresizingMaskIntoConstraints = NO;
    host.backgroundColor = UIColor.clearColor;

    self.recordLanePrompt = [self sparkAccessoryLaneWithTitle:NSLocalizedString(@"録音を追加", nil)
                                                       glyph:@"spark-record-stop"
                                                   glyphSize:29.0];
    [self.recordLanePrompt addTarget:self action:@selector(sparkRecordPromptTouched) forControlEvents:UIControlEventTouchUpInside];

    self.recordLaneClip = [[UIView alloc] init];
    self.recordLaneClip.translatesAutoresizingMaskIntoConstraints = NO;
    self.recordLaneClip.backgroundColor = sparkPanelTone;
    self.recordLaneClip.layer.cornerRadius = 12.0;
    self.recordLaneClip.layer.borderWidth = 1.5;
    self.recordLaneClip.layer.borderColor = sparkRimTone.CGColor;
    self.recordLaneClip.hidden = YES;

    UIView *recordHalo = [[UIView alloc] init];
    recordHalo.translatesAutoresizingMaskIntoConstraints = NO;
    recordHalo.backgroundColor = [sparkPinkTone colorWithAlphaComponent:0.35];
    recordHalo.layer.cornerRadius = 18.0;
    recordHalo.userInteractionEnabled = NO;

    self.recordStopPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.recordStopPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.recordStopPlate.backgroundColor = [UIColor colorWithRed:0xFF / 255.0 green:0x3B / 255.0 blue:0x5C / 255.0 alpha:1.0];
    self.recordStopPlate.layer.cornerRadius = 9.0;
    [self.recordStopPlate addTarget:self action:@selector(sparkRecordStopPlateTouched) forControlEvents:UIControlEventTouchUpInside];

    self.waveformCanvas = [[UIView alloc] init];
    self.waveformCanvas.translatesAutoresizingMaskIntoConstraints = NO;
    self.waveformCanvas.backgroundColor = waveformWellTone;
    self.waveformCanvas.layer.cornerRadius = 16.0;
    self.waveformCanvas.clipsToBounds = YES;

    UIStackView *waveStack = [[UIStackView alloc] init];
    waveStack.translatesAutoresizingMaskIntoConstraints = NO;
    waveStack.axis = UILayoutConstraintAxisHorizontal;
    waveStack.alignment = UIStackViewAlignmentCenter;
    waveStack.distribution = UIStackViewDistributionFillEqually;
    waveStack.spacing = 2.0;

    NSMutableArray<UIView *> *bars = [NSMutableArray array];
    for (NSInteger i = 0; i < kSparkRecordWaveformBarCount; i++) {
        UIView *bar = [[UIView alloc] init];
        bar.backgroundColor = sparkPinkTone;
        bar.layer.cornerRadius = 1.0;
        [bars addObject:bar];
        [waveStack addArrangedSubview:bar];
        [bar.widthAnchor constraintEqualToConstant:2.5].active = YES;
        [bar.heightAnchor constraintEqualToConstant:6.0].active = YES;
    }
    self.waveformBars = bars;

    self.recordDurationLabel = [[UILabel alloc] init];
    self.recordDurationLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.recordDurationLabel.textColor = UIColor.whiteColor;
    self.recordDurationLabel.font = [UIFont monospacedDigitSystemFontOfSize:13 weight:UIFontWeightSemibold];
    self.recordDurationLabel.textAlignment = NSTextAlignmentRight;
    self.recordDurationLabel.text = @"0:00S";

    [self.waveformCanvas addSubview:waveStack];
    [self.recordLaneClip addSubview:recordHalo];
    [self.recordLaneClip addSubview:self.recordStopPlate];
    [self.recordLaneClip addSubview:self.waveformCanvas];
    [self.recordLaneClip addSubview:self.recordDurationLabel];
    [host addSubview:self.recordLanePrompt];
    [host addSubview:self.recordLaneClip];

    [NSLayoutConstraint activateConstraints:@[
        [self.recordLanePrompt.leadingAnchor constraintEqualToAnchor:host.leadingAnchor],
        [self.recordLanePrompt.trailingAnchor constraintEqualToAnchor:host.trailingAnchor],
        [self.recordLanePrompt.topAnchor constraintEqualToAnchor:host.topAnchor],
        [self.recordLanePrompt.bottomAnchor constraintEqualToAnchor:host.bottomAnchor],

        [self.recordLaneClip.leadingAnchor constraintEqualToAnchor:host.leadingAnchor],
        [self.recordLaneClip.trailingAnchor constraintEqualToAnchor:host.trailingAnchor],
        [self.recordLaneClip.topAnchor constraintEqualToAnchor:host.topAnchor],
        [self.recordLaneClip.bottomAnchor constraintEqualToAnchor:host.bottomAnchor],

        [recordHalo.leadingAnchor constraintEqualToAnchor:self.recordLaneClip.leadingAnchor constant:10.0],
        [recordHalo.centerYAnchor constraintEqualToAnchor:self.recordLaneClip.centerYAnchor],
        [recordHalo.widthAnchor constraintEqualToConstant:36.0],
        [recordHalo.heightAnchor constraintEqualToConstant:36.0],

        [self.recordStopPlate.centerXAnchor constraintEqualToAnchor:recordHalo.centerXAnchor],
        [self.recordStopPlate.centerYAnchor constraintEqualToAnchor:recordHalo.centerYAnchor],
        [self.recordStopPlate.widthAnchor constraintEqualToConstant:18.0],
        [self.recordStopPlate.heightAnchor constraintEqualToConstant:18.0],

        [self.waveformCanvas.leadingAnchor constraintEqualToAnchor:recordHalo.trailingAnchor constant:10.0],
        [self.waveformCanvas.centerYAnchor constraintEqualToAnchor:self.recordLaneClip.centerYAnchor],
        [self.waveformCanvas.heightAnchor constraintEqualToConstant:32.0],
        [self.waveformCanvas.trailingAnchor constraintEqualToAnchor:self.recordDurationLabel.leadingAnchor constant:-12.0],

        [waveStack.leadingAnchor constraintEqualToAnchor:self.waveformCanvas.leadingAnchor constant:10.0],
        [waveStack.trailingAnchor constraintEqualToAnchor:self.waveformCanvas.trailingAnchor constant:-10.0],
        [waveStack.centerYAnchor constraintEqualToAnchor:self.waveformCanvas.centerYAnchor],
        [waveStack.heightAnchor constraintEqualToConstant:22.0],

        [self.recordDurationLabel.trailingAnchor constraintEqualToAnchor:self.recordLaneClip.trailingAnchor constant:-14.0],
        [self.recordDurationLabel.centerYAnchor constraintEqualToAnchor:self.recordLaneClip.centerYAnchor],
        [self.recordDurationLabel.widthAnchor constraintGreaterThanOrEqualToConstant:52.0]
    ]];

    return host;
}

- (UIButton *)sparkAccessoryLaneWithTitle:(NSString *)title glyph:(NSString *)glyphName glyphSize:(CGFloat)glyphSize {
    UIColor *sparkRimTone = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    UIColor *sparkPanelTone = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];

    UIButton *lane = [UIButton buttonWithType:UIButtonTypeCustom];
    lane.translatesAutoresizingMaskIntoConstraints = NO;
    lane.backgroundColor = sparkPanelTone;
    lane.layer.cornerRadius = 12.0;
    lane.layer.borderWidth = 1.5;
    lane.layer.borderColor = sparkRimTone.CGColor;

    UIImageView *glyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:glyphName]];
    glyph.translatesAutoresizingMaskIntoConstraints = NO;
    glyph.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *laneCaption = [[UILabel alloc] init];
    laneCaption.translatesAutoresizingMaskIntoConstraints = NO;
    laneCaption.text = title;
    laneCaption.textColor = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    laneCaption.font = [UIFont systemFontOfSize:14.0 weight:UIFontWeightRegular];

    [lane addSubview:glyph];
    [lane addSubview:laneCaption];
    [NSLayoutConstraint activateConstraints:@[
        [glyph.leadingAnchor constraintEqualToAnchor:lane.leadingAnchor constant:14.0],
        [glyph.centerYAnchor constraintEqualToAnchor:lane.centerYAnchor],
        [glyph.widthAnchor constraintEqualToConstant:glyphSize],
        [glyph.heightAnchor constraintEqualToConstant:glyphSize],

        [laneCaption.leadingAnchor constraintEqualToAnchor:glyph.trailingAnchor constant:12.0],
        [laneCaption.centerYAnchor constraintEqualToAnchor:lane.centerYAnchor],
        [laneCaption.trailingAnchor constraintLessThanOrEqualToAnchor:lane.trailingAnchor constant:-12.0]
    ]];
    return lane;
}

- (UIButton *)sparkPhotoLane {
    UIColor *sparkRimTone = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    UIColor *sparkPanelTone = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    UIColor *sparkMutedTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];

    UIButton *lane = [UIButton buttonWithType:UIButtonTypeCustom];
    lane.translatesAutoresizingMaskIntoConstraints = NO;
    lane.backgroundColor = sparkPanelTone;
    lane.layer.cornerRadius = 12.0;
    lane.layer.borderWidth = 1.5;
    lane.layer.borderColor = sparkRimTone.CGColor;

    self.photoLaneLens = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"spark-caption-lens"]];
    self.photoLaneLens.translatesAutoresizingMaskIntoConstraints = NO;
    self.photoLaneLens.contentMode = UIViewContentModeScaleAspectFit;

    self.photoLaneCaption = [[UILabel alloc] init];
    self.photoLaneCaption.translatesAutoresizingMaskIntoConstraints = NO;
    self.photoLaneCaption.text = NSLocalizedString(@"写真を追加", nil);
    self.photoLaneCaption.textColor = sparkMutedTone;
    self.photoLaneCaption.font = [self sparkFaceW5:12.0];
    self.photoLaneCaption.textAlignment = NSTextAlignmentCenter;

    self.photoLanePreview = [[UIImageView alloc] init];
    self.photoLanePreview.translatesAutoresizingMaskIntoConstraints = NO;
    self.photoLanePreview.contentMode = UIViewContentModeScaleAspectFill;
    self.photoLanePreview.clipsToBounds = YES;
    self.photoLanePreview.layer.cornerRadius = 10.0;
    self.photoLanePreview.hidden = YES;

    [lane addSubview:self.photoLanePreview];
    [lane addSubview:self.photoLaneLens];
    [lane addSubview:self.photoLaneCaption];
    [NSLayoutConstraint activateConstraints:@[
        [self.photoLanePreview.leadingAnchor constraintEqualToAnchor:lane.leadingAnchor constant:4.0],
        [self.photoLanePreview.trailingAnchor constraintEqualToAnchor:lane.trailingAnchor constant:-4.0],
        [self.photoLanePreview.topAnchor constraintEqualToAnchor:lane.topAnchor constant:4.0],
        [self.photoLanePreview.bottomAnchor constraintEqualToAnchor:lane.bottomAnchor constant:-4.0],

        [self.photoLaneLens.centerXAnchor constraintEqualToAnchor:lane.centerXAnchor],
        [self.photoLaneLens.centerYAnchor constraintEqualToAnchor:lane.centerYAnchor constant:-12.0],
        [self.photoLaneLens.widthAnchor constraintEqualToConstant:35.0],
        [self.photoLaneLens.heightAnchor constraintEqualToConstant:35.0],

        [self.photoLaneCaption.centerXAnchor constraintEqualToAnchor:lane.centerXAnchor],
        [self.photoLaneCaption.topAnchor constraintEqualToAnchor:self.photoLaneLens.bottomAnchor constant:10.0]
    ]];
    return lane;
}

- (void)refreshSparkPhotoPresentation {
    BOOL hasStill = self.attachedStill != nil;
    self.photoLanePreview.hidden = !hasStill;
    self.photoLaneLens.hidden = hasStill;
    self.photoLaneCaption.hidden = hasStill;
    self.photoLanePreview.image = self.attachedStill;
}

- (void)refreshReplyMeter {
    NSInteger count = self.replyChannel.text.length;
    self.replyMeter.text = [NSString stringWithFormat:@"%ld/300", (long)count];
}

- (void)refreshReplyCanvasBorder {
    UIColor *sparkRimTone = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    UIColor *sparkPinkTone = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    BOOL editing = self.replyChannel.isFirstResponder;
    self.replyCanvas.layer.borderColor = (editing ? sparkPinkTone : sparkRimTone).CGColor;
}

#pragma mark - UITextViewDelegate

- (void)textViewDidBeginEditing:(UITextView *)textView {
    [self refreshReplyCanvasBorder];
}

- (void)textViewDidEndEditing:(UITextView *)textView {
    [self refreshReplyCanvasBorder];
}

- (void)textViewDidChange:(UITextView *)textView {
    if (textView.text.length > kSparkPromptReplyLimit) {
        textView.text = [textView.text substringToIndex:(NSUInteger)kSparkPromptReplyLimit];
    }
    self.replyPlaceholder.hidden = textView.text.length > 0;
    [self refreshReplyMeter];
}

#pragma mark - Interaction

- (void)preludeRecallTouched:(UIButton *)sender {
    [self sparkCanvasDismissEditing];
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)promptLaneTouched:(UIButton *)sender {
    [self sparkCanvasDismissEditing];
    SparkPromptPickerSheetViewController *picker = [[SparkPromptPickerSheetViewController alloc] init];
    picker.pickerDelegate = self;
    picker.selectedPromptIndex = self.selectedPromptIndex;
    picker.modalPresentationStyle = UIModalPresentationOverFullScreen;
    picker.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [self presentViewController:picker animated:NO completion:nil];
}

- (void)sparkPromptPickerSheet:(UIViewController *)sheet didSelectPromptAtIndex:(NSInteger)index {
    NSArray<NSString *> *choices = [SparkPromptPickerSheetViewController sparkPromptChoices];
    if (index < 0 || index >= choices.count) {
        return;
    }
    self.selectedPromptIndex = index;
    self.promptQuestion.text = choices[index];
}

#pragma mark - Media & publish

- (NSString *)sparkRecordDurationCaptionForElapsed:(NSTimeInterval)elapsed {
    NSInteger totalSeconds = (NSInteger)floor(elapsed);
    if (totalSeconds < 0) {
        totalSeconds = 0;
    }
    NSInteger minutes = totalSeconds / 60;
    NSInteger seconds = totalSeconds % 60;
    return [NSString stringWithFormat:@"%ld:%02ldS", (long)minutes, (long)seconds];
}

- (void)refreshSparkRecordLanePresentation {
    BOOL showClip = self.sparkRecordSessionLive || self.sparkHasRecordingClip;
    self.recordLanePrompt.hidden = showClip;
    self.recordLaneClip.hidden = !showClip;
    self.recordDurationLabel.text = [self sparkRecordDurationCaptionForElapsed:self.sparkRecordElapsed];
}

- (void)sparkRecordPromptTouched {
    [self sparkCanvasDismissEditing];
    if (self.sparkPreserveInFlight || self.sparkRecordSessionLive || self.sparkHasRecordingClip) {
        return;
    }
    [self requestSparkMicrophoneAccess:^(BOOL granted) {
        if (!granted) {
            [self presentSparkAlert:NSLocalizedString(@"マイクへのアクセスが許可されていません。設定から許可してください。", nil)];
            return;
        }
        [self beginSparkRecording];
    }];
}

- (void)sparkRecordStopPlateTouched {
    [self sparkCanvasDismissEditing];
    if (self.sparkRecordSessionLive) {
        [self finishSparkRecordingKeepingClip:YES];
        return;
    }
    if (self.sparkHasRecordingClip) {
        [self clearSparkRecordingClip];
    }
}

- (void)requestSparkMicrophoneAccess:(void (^)(BOOL granted))completion {
    AVAudioSession *session = [AVAudioSession sharedInstance];
    switch (session.recordPermission) {
        case AVAudioSessionRecordPermissionGranted:
            completion(YES);
            return;
        case AVAudioSessionRecordPermissionDenied:
            completion(NO);
            return;
        case AVAudioSessionRecordPermissionUndetermined:
            [session requestRecordPermission:^(BOOL granted) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    completion(granted);
                });
            }];
            return;
    }
}

- (void)beginSparkRecording {
    [self clearSparkRecordingClipSilently];

    NSError *sessionError = nil;
    AVAudioSession *session = [AVAudioSession sharedInstance];
    [session setCategory:AVAudioSessionCategoryPlayAndRecord
             withOptions:AVAudioSessionCategoryOptionDefaultToSpeaker | AVAudioSessionCategoryOptionAllowBluetooth
                   error:&sessionError];
    [session setActive:YES error:&sessionError];
    if (sessionError) {
        [self presentSparkAlert:sessionError.localizedDescription];
        return;
    }

    NSString *fileName = [NSString stringWithFormat:@"spark-clip-%@.m4a", [[NSUUID UUID] UUIDString]];
    self.sparkRecordingFileURL = [NSURL fileURLWithPath:[NSTemporaryDirectory() stringByAppendingPathComponent:fileName]];

    NSDictionary *settings = @{
        AVFormatIDKey: @(kAudioFormatMPEG4AAC),
        AVSampleRateKey: @44100,
        AVNumberOfChannelsKey: @1,
        AVEncoderAudioQualityKey: @(AVAudioQualityMedium)
    };
    NSError *recorderError = nil;
    self.sparkRecorder = [[AVAudioRecorder alloc] initWithURL:self.sparkRecordingFileURL settings:settings error:&recorderError];
    if (!self.sparkRecorder || recorderError) {
        [self presentSparkAlert:NSLocalizedString(@"録音を開始できませんでした。", nil)];
        return;
    }
    self.sparkRecorder.meteringEnabled = YES;
    if (![self.sparkRecorder prepareToRecord] || ![self.sparkRecorder record]) {
        [self presentSparkAlert:NSLocalizedString(@"録音を開始できませんでした。", nil)];
        self.sparkRecorder = nil;
        return;
    }

    self.sparkRecordElapsed = 0;
    self.sparkRecordSessionLive = YES;
    self.sparkHasRecordingClip = NO;
    [self refreshSparkRecordLanePresentation];
    [self startSparkRecordPulseTimer];
}

- (void)finishSparkRecordingKeepingClip:(BOOL)keepClip {
    [self invalidateSparkRecordPulseTimer];
    if (self.sparkRecorder.isRecording) {
        [self.sparkRecorder stop];
    }
    self.sparkRecorder = nil;
    self.sparkRecordSessionLive = NO;
    if (keepClip && self.sparkRecordElapsed >= 0.5) {
        self.sparkHasRecordingClip = YES;
    } else {
        [self clearSparkRecordingClipSilently];
    }
    [self refreshSparkRecordLanePresentation];
    [self updateSparkWaveformBarsAnimated:self.sparkRecordSessionLive];
}

- (void)clearSparkRecordingClip {
    [self invalidateSparkRecordPulseTimer];
    if (self.sparkRecorder.isRecording) {
        [self.sparkRecorder stop];
    }
    self.sparkRecorder = nil;
    [self clearSparkRecordingClipSilently];
    [self refreshSparkRecordLanePresentation];
    [self updateSparkWaveformBarsAnimated:NO];
}

- (void)clearSparkRecordingClipSilently {
    self.sparkHasRecordingClip = NO;
    self.sparkRecordSessionLive = NO;
    self.sparkRecordElapsed = 0;
    self.sparkRecorder = nil;
    if (self.sparkRecordingFileURL) {
        [[NSFileManager defaultManager] removeItemAtURL:self.sparkRecordingFileURL error:nil];
        self.sparkRecordingFileURL = nil;
    }
}

- (void)startSparkRecordPulseTimer {
    [self invalidateSparkRecordPulseTimer];
    self.sparkRecordPulseTimer = [NSTimer scheduledTimerWithTimeInterval:0.05
                                                                  target:self
                                                                selector:@selector(sparkRecordPulseFired)
                                                                userInfo:nil
                                                                 repeats:YES];
}

- (void)invalidateSparkRecordPulseTimer {
    [self.sparkRecordPulseTimer invalidate];
    self.sparkRecordPulseTimer = nil;
}

- (void)sparkRecordPulseFired {
    if (self.sparkRecordSessionLive) {
        self.sparkRecordElapsed += 0.05;
        if (self.sparkRecordElapsed >= kSparkRecordMaxDuration) {
            [self finishSparkRecordingKeepingClip:YES];
            return;
        }
        [self.sparkRecorder updateMeters];
    }
    self.recordDurationLabel.text = [self sparkRecordDurationCaptionForElapsed:self.sparkRecordElapsed];
    [self updateSparkWaveformBarsAnimated:self.sparkRecordSessionLive];
}

- (void)updateSparkWaveformBarsAnimated:(BOOL)liveMeters {
    CGFloat minHeight = 4.0;
    CGFloat maxHeight = 20.0;
    for (NSInteger i = 0; i < self.waveformBars.count; i++) {
        UIView *bar = self.waveformBars[(NSUInteger)i];
        CGFloat normalized = 0.0;
        if (liveMeters && self.sparkRecorder) {
            float power = [self.sparkRecorder averagePowerForChannel:0];
            normalized = (power + 60.0) / 60.0;
            normalized = MIN(1.0, MAX(0.08, normalized));
            CGFloat phase = (CGFloat)i * 0.45 + (CGFloat)self.sparkRecordElapsed * 3.0;
            normalized *= (0.55 + 0.45 * fabs(sin(phase)));
        } else if (self.sparkHasRecordingClip) {
            CGFloat phase = (CGFloat)i * 0.7;
            normalized = 0.25 + 0.55 * fabs(sin(phase));
        } else {
            normalized = 0.15;
        }
        CGFloat height = minHeight + (maxHeight - minHeight) * normalized;
        for (NSLayoutConstraint *constraint in bar.constraints) {
            if (constraint.firstAttribute == NSLayoutAttributeHeight) {
                constraint.constant = height;
                break;
            }
        }
    }
}

- (void)sparkPhotoLaneTouched {
    [self sparkCanvasDismissEditing];
    if (self.sparkPreserveInFlight) {
        return;
    }
    __weak typeof(self) weakSelf = self;
    [TwilightCircleMediaSheetViewController presentOverViewController:self cameraChosen:^{
        [weakSelf presentSparkPhotoCameraPicker];
    } albumChosen:^{
        [weakSelf presentSparkPhotoAlbumPicker];
    }];
}

- (void)presentSparkPhotoAlbumPicker {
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

- (void)presentSparkPhotoCameraPicker {
    if (![UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
        [self presentSparkAlert:NSLocalizedString(@"カメラを利用できません。", nil)];
        return;
    }
    UIImagePickerController *picker = [[UIImagePickerController alloc] init];
    picker.sourceType = UIImagePickerControllerSourceTypeCamera;
    picker.mediaTypes = @[@"public.image"];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)preservePlateTouched {
    [self.view endEditing:YES];
    [self refreshReplyCanvasBorder];

    if (self.sparkPreserveInFlight) {
        return;
    }

    NSString *title = [self.captionField.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *body = [self.replyChannel.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (title.length == 0) {
        [self presentSparkAlert:NSLocalizedString(@"キャプションを入力してください。", nil)];
        return;
    }
    if (body.length == 0) {
        [self presentSparkAlert:NSLocalizedString(@"回答を入力してください。", nil)];
        return;
    }
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        [self presentSparkAlert:NSLocalizedString(@"ログインしてから保存してください。", nil)];
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    NSString *signalKind = self.attachedStill ? @"still" : @"whisper";

    UIImage *stillForUpload = self.attachedStill;
    __weak typeof(self) weakSelf = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if (!strongSelf || strongSelf.sparkPreserveInFlight) {
            return;
        }
        [strongSelf setSparkPreserveInFlight:YES];

        if (!stillForUpload) {
            [strongSelf submitSparkAtriumSignalWithLedgerMark:ledgerMark signalKind:signalKind title:title body:body cover:nil];
            return;
        }
        dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
            NSData *coverData = UIImageJPEGRepresentation(stillForUpload, 0.88);
            dispatch_async(dispatch_get_main_queue(), ^{
                __strong typeof(weakSelf) jpegSelf = weakSelf;
                if (!jpegSelf) {
                    return;
                }
                if (!coverData) {
                    [jpegSelf setSparkPreserveInFlight:NO];
                    [jpegSelf presentSparkAlert:NSLocalizedString(@"画像を読み込めませんでした。", nil)];
                    return;
                }
                if ((NSInteger)coverData.length > 8 * 1024 * 1024) {
                    [jpegSelf setSparkPreserveInFlight:NO];
                    [jpegSelf presentSparkAlert:NSLocalizedString(@"画像は 8MB 以下にしてください。", nil)];
                    return;
                }
                [[TwilightParlorReach shared] uploadVintageFrameWithLane:@"cover"
                                                                fileData:coverData
                                                                fileName:@"spark-cover.jpg"
                                                                mimeType:@"image/jpeg"
                                                              completion:^(NSString *frameURL, NSString *framePath, NSError *error) {
                    __strong typeof(weakSelf) uploadSelf = weakSelf;
                    if (!uploadSelf) {
                        return;
                    }
                    if (error) {
                        [uploadSelf setSparkPreserveInFlight:NO];
                        [uploadSelf presentSparkAlert:error.localizedDescription];
                        return;
                    }
                    NSString *coverValue = frameURL.length > 0 ? frameURL : framePath;
                    [uploadSelf submitSparkAtriumSignalWithLedgerMark:ledgerMark signalKind:@"still" title:title body:body cover:coverValue];
                }];
            });
        });
    });
}

- (void)setSparkPreserveInFlight:(BOOL)inFlight {
    if (_sparkPreserveInFlight == inFlight) {
        return;
    }
    _sparkPreserveInFlight = inFlight;
    self.preservePlate.userInteractionEnabled = !inFlight;
    self.preservePlate.alpha = inFlight ? 0.55 : 1.0;
    if (inFlight) {
        [self presentMoeLoadVeil];
    } else {
        [self dismissMoeLoadVeil];
    }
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

- (void)presentSparkSavedNotice {
    UIAlertController *notice = [UIAlertController alertControllerWithTitle:nil message:NSLocalizedString(@"保存しました", nil) preferredStyle:UIAlertControllerStyleAlert];
    [self presentViewController:notice animated:YES completion:^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.9 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [notice dismissViewControllerAnimated:YES completion:^{
                [self.navigationController popViewControllerAnimated:YES];
            }];
        });
    }];
}

- (void)submitSparkAtriumSignalWithLedgerMark:(NSString *)ledgerMark
                                   signalKind:(NSString *)signalKind
                                        title:(NSString *)title
                                         body:(NSString *)body
                                        cover:(NSString *)cover {
    __weak typeof(self) weakSelf = self;
    [[TwilightParlorReach shared] postAtriumSignalWithLedgerMark:ledgerMark
                                                      signalKind:signalKind
                                                     signalTitle:title
                                                      signalBody:body
                                                     signalCover:cover
                                                    signalMotion:nil
                                                       favorMark:nil
                                                      completion:^(TwilightAtriumSignalRecord *signal, NSError *error) {
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if (!strongSelf) {
            return;
        }
        if (error) {
            [strongSelf setSparkPreserveInFlight:NO];
            [strongSelf presentSparkAlert:error.localizedDescription];
            return;
        }
        [strongSelf setSparkPreserveInFlight:NO];
        [strongSelf presentSparkSavedNotice];
    }];
}

- (void)presentSparkAlert:(NSString *)message {
    if (message.length == 0) {
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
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
            self.attachedStill = image;
            [self refreshSparkPhotoPresentation];
        });
    }];
}

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey,id> *)info {
    [picker dismissViewControllerAnimated:YES completion:nil];
    UIImage *image = info[UIImagePickerControllerOriginalImage];
    if (![image isKindOfClass:[UIImage class]]) {
        return;
    }
    self.attachedStill = image;
    [self refreshSparkPhotoPresentation];
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:nil];
}

@end
