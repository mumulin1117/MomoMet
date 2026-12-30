#import "TwilightParlorSettingsViewController.h"
#import "TwilightCovenantDocumentViewController.h"
#import "TwilightCovenantCorpus.h"
#import "TwilightParlorReach.h"
#import "SceneDelegate.h"
#import "TwilightParlorAccountPurgeSheetViewController.h"
#import "MoeLoadGifVeil.h"
#import "TwilightBlankEditing.h"

static NSString *TwilightParlorTimelineVisibleVaultKey(NSString *ledgerMark) {
    return [NSString stringWithFormat:@"TwilightParlorTimelineVisible.%@", ledgerMark ?: @""];
}

@interface TwilightParlorSpanLane : UIView

@property (nonatomic, assign) NSInteger minimumBound;
@property (nonatomic, assign) NSInteger maximumBound;
@property (nonatomic, assign) NSInteger lowerBracket;
@property (nonatomic, assign) NSInteger upperBracket;
@property (nonatomic, copy) void (^bracketShifted)(NSInteger lower, NSInteger upper);

@end

@interface TwilightParlorSpanLane ()

@property (nonatomic, strong) UIView *dimTrace;
@property (nonatomic, strong) UIView *litTrace;
@property (nonatomic, strong) UIView *lowerThumb;
@property (nonatomic, strong) UIView *upperThumb;

@end

static const CGFloat kTwilightSpanThumbRadius = 14.0;

@implementation TwilightParlorSpanLane

- (CGFloat)thumbCenterMinimumX {
    return kTwilightSpanThumbRadius;
}

- (CGFloat)thumbTravelWidth {
    return MAX(self.bounds.size.width - kTwilightSpanThumbRadius * 2.0, 0.0);
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.minimumBound = 18;
        self.maximumBound = 99;
        self.lowerBracket = 38;
        self.upperBracket = 88;
        [self assembleSpanLane];
    }
    return self;
}

- (void)assembleSpanLane {
    self.dimTrace = [[UIView alloc] init];
    self.dimTrace.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.12];
    self.dimTrace.layer.cornerRadius = 3.0;

    self.litTrace = [[UIView alloc] init];
    self.litTrace.backgroundColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    self.litTrace.layer.cornerRadius = 3.0;

    self.lowerThumb = [self spanThumbHalo];
    self.upperThumb = [self spanThumbHalo];

    [self addSubview:self.dimTrace];
    [self addSubview:self.litTrace];
    [self addSubview:self.lowerThumb];
    [self addSubview:self.upperThumb];

    UIPanGestureRecognizer *lowerPan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(lowerThumbPanned:)];
    [self.lowerThumb addGestureRecognizer:lowerPan];
    UIPanGestureRecognizer *upperPan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(upperThumbPanned:)];
    [self.upperThumb addGestureRecognizer:upperPan];
}

- (UIView *)spanThumbHalo {
    UIView *thumb = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 28.0, 28.0)];
    thumb.backgroundColor = UIColor.whiteColor;
    thumb.layer.cornerRadius = kTwilightSpanThumbRadius;
    thumb.layer.borderWidth = 3.0;
    thumb.layer.borderColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0].CGColor;
    thumb.userInteractionEnabled = YES;
    return thumb;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat trackHeight = 6.0;
    CGFloat trackY = (self.bounds.size.height - trackHeight) / 2.0;
    CGFloat trackWidth = self.bounds.size.width;
    self.dimTrace.frame = CGRectMake(0.0, trackY, trackWidth, trackHeight);

    CGFloat lowerX = [self xForBracket:self.lowerBracket];
    CGFloat upperX = [self xForBracket:self.upperBracket];
    self.lowerThumb.center = CGPointMake(lowerX, trackY + trackHeight / 2.0);
    self.upperThumb.center = CGPointMake(upperX, trackY + trackHeight / 2.0);

    CGFloat litLeft = MIN(lowerX, upperX);
    CGFloat litRight = MAX(lowerX, upperX);
    self.litTrace.frame = CGRectMake(litLeft, trackY, litRight - litLeft, trackHeight);
}

- (CGFloat)xForBracket:(NSInteger)bracket {
    CGFloat travelStart = [self thumbCenterMinimumX];
    CGFloat travelWidth = [self thumbTravelWidth];
    CGFloat ratio = (CGFloat)(bracket - self.minimumBound) / (CGFloat)(self.maximumBound - self.minimumBound);
    return travelStart + ratio * travelWidth;
}

- (NSInteger)bracketForX:(CGFloat)x {
    CGFloat travelStart = [self thumbCenterMinimumX];
    CGFloat travelWidth = [self thumbTravelWidth];
    if (travelWidth <= 0.0) {
        return self.minimumBound;
    }
    CGFloat clamped = MIN(MAX(x - travelStart, 0.0), travelWidth);
    CGFloat ratio = clamped / travelWidth;
    NSInteger span = self.maximumBound - self.minimumBound;
    NSInteger bracket = self.minimumBound + (NSInteger)round(ratio * span);
    return MIN(MAX(bracket, self.minimumBound), self.maximumBound);
}

- (UIScrollView *)enclosingScrollView {
    UIView *view = self.superview;
    while (view) {
        if ([view isKindOfClass:[UIScrollView class]]) {
            return (UIScrollView *)view;
        }
        view = view.superview;
    }
    return nil;
}

- (void)coordinateScrollForPan:(UIPanGestureRecognizer *)gesture {
    UIScrollView *scroll = [self enclosingScrollView];
    if (!scroll) {
        return;
    }
    if (gesture.state == UIGestureRecognizerStateBegan) {
        scroll.scrollEnabled = NO;
    } else if (gesture.state == UIGestureRecognizerStateEnded ||
               gesture.state == UIGestureRecognizerStateCancelled ||
               gesture.state == UIGestureRecognizerStateFailed) {
        scroll.scrollEnabled = YES;
    }
}

- (void)lowerThumbPanned:(UIPanGestureRecognizer *)gesture {
    [self coordinateScrollForPan:gesture];
    CGPoint translation = [gesture translationInView:self];
    [gesture setTranslation:CGPointZero inView:self];
    CGFloat nextX = self.lowerThumb.center.x + translation.x;
    NSInteger nextBracket = [self bracketForX:nextX];
    nextBracket = MIN(nextBracket, self.upperBracket);
    if (nextBracket == self.lowerBracket) {
        return;
    }
    self.lowerBracket = nextBracket;
    [self setNeedsLayout];
    [self emitBracketShift];
}

- (void)upperThumbPanned:(UIPanGestureRecognizer *)gesture {
    [self coordinateScrollForPan:gesture];
    CGPoint translation = [gesture translationInView:self];
    [gesture setTranslation:CGPointZero inView:self];
    CGFloat nextX = self.upperThumb.center.x + translation.x;
    NSInteger nextBracket = [self bracketForX:nextX];
    nextBracket = MAX(nextBracket, self.lowerBracket);
    if (nextBracket == self.upperBracket) {
        return;
    }
    self.upperBracket = nextBracket;
    [self setNeedsLayout];
    [self emitBracketShift];
}

- (void)emitBracketShift {
    if (self.bracketShifted) {
        self.bracketShifted(self.lowerBracket, self.upperBracket);
    }
}

@end

@interface TwilightParlorSettingsViewController () <UITextViewDelegate, TwilightParlorAccountPurgeSheetDelegate>

@property (nonatomic, strong) UIScrollView *settingsScroll;
@property (nonatomic, strong) UIView *settingsCanvas;
@property (nonatomic, strong) UITextView *feedbackDraft;
@property (nonatomic, strong) UILabel *feedbackPlaceholderMark;
@property (nonatomic, assign) NSInteger chosenCreedIndex;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;
@property (nonatomic, strong) UIButton *timelineLatch;
@property (nonatomic, assign) BOOL timelineVisible;

@end

@implementation TwilightParlorSettingsViewController

- (UIColor *)settingsMutedTone {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
}

- (UIColor *)settingsCardTone {
    return [UIColor colorWithRed:0x11 / 255.0 green:0x10 / 255.0 blue:0x1A / 255.0 alpha:1.0];
}

- (UIColor *)settingsBorderTone {
    return [UIColor colorWithRed:0x25 / 255.0 green:0x24 / 255.0 blue:0x31 / 255.0 alpha:1.0];
}

- (UIColor *)settingsPinkTone {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

- (BOOL)settingsUsesLatinFace {
    NSString *language = NSLocale.preferredLanguages.firstObject ?: @"";
    return [language hasPrefix:@"en"];
}

- (UIFont *)settingsFaceW7:(CGFloat)size {
    if ([self settingsUsesLatinFace]) {
        return [UIFont systemFontOfSize:size weight:UIFontWeightBold];
    }
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)settingsFaceW5:(CGFloat)size {
    if ([self settingsUsesLatinFace]) {
        return [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
    }
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    self.navigationController.navigationBarHidden = YES;
    self.chosenCreedIndex = 0;
    [self stageTwilightParlorSettings];
    [self installTwilightBlankDismissEditing];
    [self installTwilightBlankDismissEditingOnView:self.settingsScroll];
}

#pragma mark - Composition

- (void)stageTwilightParlorSettings {
    CGFloat plateInset = 15.0;
    UIColor *muted = [self settingsMutedTone];
    UIColor *pink = [self settingsPinkTone];

    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    UILabel *settingsBanner = [[UILabel alloc] init];
    settingsBanner.translatesAutoresizingMaskIntoConstraints = NO;
    settingsBanner.text = NSLocalizedString(@"設定とプライバシー", nil);
    settingsBanner.textColor = UIColor.whiteColor;
    settingsBanner.font = [self settingsFaceW7:17.0];
    settingsBanner.textAlignment = NSTextAlignmentCenter;

    self.settingsScroll = [[UIScrollView alloc] init];
    self.settingsScroll.translatesAutoresizingMaskIntoConstraints = NO;
    self.settingsScroll.showsVerticalScrollIndicator = NO;
    self.settingsScroll.alwaysBounceVertical = YES;
    self.settingsScroll.backgroundColor = UIColor.clearColor;

    self.settingsCanvas = [[UIView alloc] init];
    self.settingsCanvas.translatesAutoresizingMaskIntoConstraints = NO;

    UIView *noticeCard = [self settingsOutlinedPlate];
    UILabel *noticeTitle = [self settingsRowTitle:NSLocalizedString(@"通知", nil)];
    noticeTitle.font = [self settingsFaceW7:16.0];
    noticeTitle.textColor = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
    UILabel *noticeWhisper = [self settingsWhisper:NSLocalizedString(@"新しいメッセージや友だち申請", nil)];
    noticeWhisper.font = [self settingsFaceW5:12.0];
    noticeWhisper.textColor = [self settingsMutedTone];
    UISwitch *noticeLatch = [[UISwitch alloc] init];
    noticeLatch.translatesAutoresizingMaskIntoConstraints = NO;
    noticeLatch.on = YES;
    noticeLatch.onTintColor = pink;
    [noticeCard addSubview:noticeTitle];
    [noticeCard addSubview:noticeWhisper];
    [noticeCard addSubview:noticeLatch];

    UIView *spanCard = [self settingsOutlinedPlate];
    UILabel *spanTitle = [self settingsRowTitle:NSLocalizedString(@"年齢範囲", nil)];
    spanTitle.font = [self settingsFaceW7:16.0];
    spanTitle.textColor = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
    UILabel *spanTally = [[UILabel alloc] init];
    spanTally.translatesAutoresizingMaskIntoConstraints = NO;
    spanTally.text = @"38 - 88";
    spanTally.textColor = pink;
    spanTally.font = [self settingsFaceW7:16.0];
    UILabel *spanWhisper = [self settingsWhisperParagraph:NSLocalizedString(@"フィードに表示する相手の年齢です。\nあなた自身のプロフィールには影響しません。", nil)];
    TwilightParlorSpanLane *spanTrack = [self settingsSpanTrackPlate];
    spanTrack.bracketShifted = ^(NSInteger lower, NSInteger upper) {
        spanTally.text = [NSString stringWithFormat:@"%ld - %ld", (long)lower, (long)upper];
    };
    [spanCard addSubview:spanTitle];
    [spanCard addSubview:spanTally];
    [spanCard addSubview:spanWhisper];
    [spanCard addSubview:spanTrack];

    UIView *creedCard = [self settingsOutlinedPlate];
    UILabel *creedHeading = [self settingsRowTitle:NSLocalizedString(@"宗教", nil)];
    creedHeading.font = [self settingsFaceW7:16.0];
    creedHeading.textColor = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
    UILabel *creedWhisper = [self settingsWhisperParagraph:NSLocalizedString(@"フィードに表示する相手を絞り込みます。完全に非公開で、他の人に見られることはありません。", nil)];
    UIView *creedLattice = [self settingsCreedLattice];
    [creedCard addSubview:creedHeading];
    [creedCard addSubview:creedWhisper];
    [creedCard addSubview:creedLattice];

    UIView *skipCard = [self settingsOutlinedPlate];
    UILabel *skipTitle = [self settingsRowTitle:NSLocalizedString(@"共通の友だちによる紹介をスキップ", nil)];
    skipTitle.numberOfLines = 2;
    UISwitch *skipLatch = [[UISwitch alloc] init];
    skipLatch.translatesAutoresizingMaskIntoConstraints = NO;
    skipLatch.on = NO;
    skipLatch.onTintColor = pink;
    UILabel *skipWhisper = [self settingsWhisperParagraph:NSLocalizedString(@"通常、誰かがあなたと知り合いたいときは、共通の友だちが最初に紹介を承認します。これをオンにすると、その手順を省き、リクエストが直接あなたに届きます。承認・拒否の最終判断は，いつでもあなた自身が行います。", nil)];
    [skipCard addSubview:skipTitle];
    [skipCard addSubview:skipLatch];
    [skipCard addSubview:skipWhisper];

    UIView *policyCard = [self settingsOutlinedPlate];
    UIView *termsLane = [self settingsMenuLaneWithTitle:NSLocalizedString(@"利用規約", nil) value:nil];
    UIView *termsRule = [self settingsHorizontalRule];
    UIView *privacyLane = [self settingsMenuLaneWithTitle:NSLocalizedString(@"プライバシーポリシー", nil) value:nil];
    UIView *privacyRule = [self settingsHorizontalRule];
    UIView *tongueLane = [self settingsMenuLaneWithTitle:NSLocalizedString(@"言語 / שפה", nil) value:NSLocalizedString(@"日本語", nil) showsChevron:NO];
    tongueLane.userInteractionEnabled = NO;
    termsLane.tag = TwilightCovenantDocumentKindTerms;
    privacyLane.tag = TwilightCovenantDocumentKindPrivacy;
    termsLane.userInteractionEnabled = YES;
    privacyLane.userInteractionEnabled = YES;
    [termsLane addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(settingsCovenantLaneTouched:)]];
    [privacyLane addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(settingsCovenantLaneTouched:)]];
    for (UIView *piece in @[termsLane, termsRule, privacyLane, privacyRule, tongueLane]) {
        [policyCard addSubview:piece];
    }

    UIView *timelineCard = [self settingsOutlinedPlate];
    UILabel *timelineTitle = [self settingsRowTitle:NSLocalizedString(@"タイムラインに表示する", nil)];
    timelineTitle.numberOfLines = 2;
    UILabel *timelineWhisper = [self settingsWhisperParagraph:NSLocalizedString(@"オフにすると紹介役のみになり、出会いの対象にはなりません。", nil)];
    self.timelineLatch = [self settingsPillLatchWithTitle:@"Off"];
    self.timelineLatch.layer.cornerRadius = 12.0;
    self.timelineLatch.contentEdgeInsets = UIEdgeInsetsZero;
    [self.timelineLatch addTarget:self action:@selector(settingsTimelineLatchTouched:) forControlEvents:UIControlEventTouchUpInside];
    [timelineCard addSubview:timelineTitle];
    [timelineCard addSubview:timelineWhisper];
    [timelineCard addSubview:self.timelineLatch];
    [self reloadTimelineLatchFromVault];

    UILabel *feedbackHeading = [self settingsRowTitle:NSLocalizedString(@"ご意見・ご要望", nil)];
    UILabel *feedbackWhisper = [self settingsWhisper:NSLocalizedString(@"匿名で送信され、誰が送ったかは分かりません。", nil)];
    feedbackWhisper.numberOfLines = 0;
    UIView *feedbackCard = [self settingsOutlinedPlate];
    self.feedbackDraft = [[UITextView alloc] init];
    self.feedbackDraft.translatesAutoresizingMaskIntoConstraints = NO;
    self.feedbackDraft.backgroundColor = UIColor.clearColor;
    self.feedbackDraft.textColor = UIColor.whiteColor;
    self.feedbackDraft.font = [self settingsFaceW5:12.0];
    self.feedbackDraft.delegate = self;
    self.feedbackDraft.scrollEnabled = NO;
    self.feedbackDraft.textContainerInset = UIEdgeInsetsMake(17.0, 0.0, 16.0, 0.0);
    self.feedbackDraft.textContainer.lineFragmentPadding = 0.0;
    self.feedbackDraft.tintColor = pink;
    self.feedbackPlaceholderMark = [[UILabel alloc] init];
    self.feedbackPlaceholderMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.feedbackPlaceholderMark.numberOfLines = 0;
    self.feedbackPlaceholderMark.userInteractionEnabled = NO;
    self.feedbackPlaceholderMark.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"不具合や、もっと良くしてほしい点を教えてください。", nil) attributes:@{
        NSFontAttributeName: [self settingsFaceW5:12.0],
        NSForegroundColorAttributeName: muted
    }];
    [feedbackCard addSubview:self.feedbackDraft];
    [feedbackCard addSubview:self.feedbackPlaceholderMark];

    UIButton *feedbackSealPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    feedbackSealPlate.translatesAutoresizingMaskIntoConstraints = NO;
    feedbackSealPlate.backgroundColor = pink;
    feedbackSealPlate.layer.cornerRadius = 8.0;
    [feedbackSealPlate setTitle:NSLocalizedString(@"匿名で送信", nil) forState:UIControlStateNormal];
    [feedbackSealPlate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    feedbackSealPlate.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [feedbackSealPlate addTarget:self action:@selector(settingsFeedbackSealPlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIButton *departurePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    departurePlate.translatesAutoresizingMaskIntoConstraints = NO;
    departurePlate.backgroundColor = [UIColor colorWithRed:0x0D / 255.0 green:0x0C / 255.0 blue:0x13 / 255.0 alpha:1.0];
    departurePlate.layer.cornerRadius = 8.0;
    departurePlate.layer.borderWidth = 1.0;
    departurePlate.layer.borderColor = [self settingsBorderTone].CGColor;
    [departurePlate setTitle:NSLocalizedString(@"ログアウト", nil) forState:UIControlStateNormal];
    [departurePlate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    departurePlate.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [departurePlate addTarget:self action:@selector(settingsDeparturePlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIButton *accountPurgePlate = [UIButton buttonWithType:UIButtonTypeSystem];
    accountPurgePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [accountPurgePlate setTitle:NSLocalizedString(@"アカウントを削除", nil) forState:UIControlStateNormal];
    [accountPurgePlate setTitleColor:[UIColor colorWithRed:0xEF / 255.0 green:0x44 / 255.0 blue:0x44 / 255.0 alpha:1.0] forState:UIControlStateNormal];
    accountPurgePlate.titleLabel.font = [self settingsFaceW7:14.0];
    [accountPurgePlate setImage:[UIImage imageNamed:@"twilight-parlor-delete-glyph"] forState:UIControlStateNormal];
    accountPurgePlate.tintColor = [UIColor colorWithRed:0xEF / 255.0 green:0x44 / 255.0 blue:0x44 / 255.0 alpha:1.0];
    accountPurgePlate.semanticContentAttribute = UISemanticContentAttributeForceLeftToRight;
    accountPurgePlate.imageEdgeInsets = UIEdgeInsetsMake(0, -4, 0, 4);
    [accountPurgePlate addTarget:self action:@selector(settingsAccountPurgePlateTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:preludeRecall];
    [self.view addSubview:settingsBanner];
    [self.view addSubview:self.settingsScroll];
    [self.settingsScroll addSubview:self.settingsCanvas];

    [self.settingsCanvas addSubview:noticeCard];
    [self.settingsCanvas addSubview:spanCard];
    [self.settingsCanvas addSubview:creedCard];
    [self.settingsCanvas addSubview:skipCard];
    [self.settingsCanvas addSubview:policyCard];
    [self.settingsCanvas addSubview:timelineCard];
    [self.settingsCanvas addSubview:feedbackHeading];
    [self.settingsCanvas addSubview:feedbackWhisper];
    [self.settingsCanvas addSubview:feedbackCard];
    [self.settingsCanvas addSubview:feedbackSealPlate];
    [self.settingsCanvas addSubview:departurePlate];
    [self.settingsCanvas addSubview:accountPurgePlate];

    UILayoutGuide *twilightSafe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:plateInset],
        [preludeRecall.topAnchor constraintEqualToAnchor:twilightSafe.topAnchor constant:8.0],
        [preludeRecall.widthAnchor constraintEqualToConstant:28.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:28.0],

        [settingsBanner.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [settingsBanner.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],

        [self.settingsScroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.settingsScroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.settingsScroll.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:14.0],
        [self.settingsScroll.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.settingsCanvas.leadingAnchor constraintEqualToAnchor:self.settingsScroll.contentLayoutGuide.leadingAnchor],
        [self.settingsCanvas.trailingAnchor constraintEqualToAnchor:self.settingsScroll.contentLayoutGuide.trailingAnchor],
        [self.settingsCanvas.topAnchor constraintEqualToAnchor:self.settingsScroll.contentLayoutGuide.topAnchor],
        [self.settingsCanvas.bottomAnchor constraintEqualToAnchor:self.settingsScroll.contentLayoutGuide.bottomAnchor],
        [self.settingsCanvas.widthAnchor constraintEqualToAnchor:self.settingsScroll.frameLayoutGuide.widthAnchor],

        [noticeCard.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:plateInset],
        [noticeCard.trailingAnchor constraintEqualToAnchor:self.settingsCanvas.trailingAnchor constant:-plateInset],
        [noticeCard.topAnchor constraintEqualToAnchor:self.settingsCanvas.topAnchor],
        [noticeCard.heightAnchor constraintEqualToConstant:88.0],
        [noticeTitle.leadingAnchor constraintEqualToAnchor:noticeCard.leadingAnchor constant:16.0],
        [noticeTitle.topAnchor constraintEqualToAnchor:noticeCard.topAnchor constant:18.0],
        [noticeWhisper.leadingAnchor constraintEqualToAnchor:noticeCard.leadingAnchor constant:16.0],
        [noticeWhisper.trailingAnchor constraintLessThanOrEqualToAnchor:noticeLatch.leadingAnchor constant:-12.0],
        [noticeWhisper.bottomAnchor constraintEqualToAnchor:noticeCard.bottomAnchor constant:-24.0],
        [noticeLatch.trailingAnchor constraintEqualToAnchor:noticeCard.trailingAnchor constant:-16.0],
        [noticeLatch.centerYAnchor constraintEqualToAnchor:noticeCard.centerYAnchor],

        [spanCard.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:plateInset],
        [spanCard.trailingAnchor constraintEqualToAnchor:self.settingsCanvas.trailingAnchor constant:-plateInset],
        [spanCard.topAnchor constraintEqualToAnchor:noticeCard.bottomAnchor constant:12.0],
        [spanTitle.leadingAnchor constraintEqualToAnchor:spanCard.leadingAnchor constant:16.0],
        [spanTitle.topAnchor constraintEqualToAnchor:spanCard.topAnchor constant:18.0],
        [spanTally.trailingAnchor constraintEqualToAnchor:spanCard.trailingAnchor constant:-16.0],
        [spanTally.centerYAnchor constraintEqualToAnchor:spanTitle.centerYAnchor],
        [spanWhisper.leadingAnchor constraintEqualToAnchor:spanCard.leadingAnchor constant:16.0],
        [spanWhisper.trailingAnchor constraintEqualToAnchor:spanCard.trailingAnchor constant:-16.0],
        [spanWhisper.topAnchor constraintEqualToAnchor:spanTitle.bottomAnchor constant:12.0],
        [spanTrack.leadingAnchor constraintEqualToAnchor:spanCard.leadingAnchor constant:16.0],
        [spanTrack.trailingAnchor constraintEqualToAnchor:spanCard.trailingAnchor constant:-44.0],
        [spanTrack.topAnchor constraintEqualToAnchor:spanWhisper.bottomAnchor constant:12.0],
        [spanTrack.bottomAnchor constraintEqualToAnchor:spanCard.bottomAnchor constant:-18.0],
        [spanTrack.heightAnchor constraintEqualToConstant:28.0],

        [creedCard.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:plateInset],
        [creedCard.trailingAnchor constraintEqualToAnchor:self.settingsCanvas.trailingAnchor constant:-plateInset],
        [creedCard.topAnchor constraintEqualToAnchor:spanCard.bottomAnchor constant:24.0],
        [creedHeading.leadingAnchor constraintEqualToAnchor:creedCard.leadingAnchor constant:16.0],
        [creedHeading.topAnchor constraintEqualToAnchor:creedCard.topAnchor constant:18.0],
        [creedWhisper.leadingAnchor constraintEqualToAnchor:creedCard.leadingAnchor constant:16.0],
        [creedWhisper.trailingAnchor constraintEqualToAnchor:creedCard.trailingAnchor constant:-16.0],
        [creedWhisper.topAnchor constraintEqualToAnchor:creedHeading.bottomAnchor constant:12.0],
        [creedLattice.leadingAnchor constraintEqualToAnchor:creedCard.leadingAnchor constant:16.0],
        [creedLattice.trailingAnchor constraintEqualToAnchor:creedCard.trailingAnchor constant:-16.0],
        [creedLattice.topAnchor constraintEqualToAnchor:creedWhisper.bottomAnchor constant:16.0],
        [creedCard.bottomAnchor constraintEqualToAnchor:creedLattice.bottomAnchor constant:20.0],

        [skipCard.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:plateInset],
        [skipCard.trailingAnchor constraintEqualToAnchor:self.settingsCanvas.trailingAnchor constant:-plateInset],
        [skipCard.topAnchor constraintEqualToAnchor:creedCard.bottomAnchor constant:12.0],
        [skipTitle.leadingAnchor constraintEqualToAnchor:skipCard.leadingAnchor constant:16.0],
        [skipTitle.trailingAnchor constraintLessThanOrEqualToAnchor:skipLatch.leadingAnchor constant:-12.0],
        [skipTitle.topAnchor constraintEqualToAnchor:skipCard.topAnchor constant:18.0],
        [skipLatch.trailingAnchor constraintEqualToAnchor:skipCard.trailingAnchor constant:-16.0],
        [skipLatch.centerYAnchor constraintEqualToAnchor:skipTitle.centerYAnchor],
        [skipWhisper.leadingAnchor constraintEqualToAnchor:skipCard.leadingAnchor constant:16.0],
        [skipWhisper.trailingAnchor constraintEqualToAnchor:skipCard.trailingAnchor constant:-16.0],
        [skipWhisper.topAnchor constraintEqualToAnchor:skipTitle.bottomAnchor constant:16.0],
        [skipCard.bottomAnchor constraintEqualToAnchor:skipWhisper.bottomAnchor constant:18.0],

        [policyCard.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:plateInset],
        [policyCard.trailingAnchor constraintEqualToAnchor:self.settingsCanvas.trailingAnchor constant:-plateInset],
        [policyCard.topAnchor constraintEqualToAnchor:skipCard.bottomAnchor constant:12.0],
        [termsLane.leadingAnchor constraintEqualToAnchor:policyCard.leadingAnchor],
        [termsLane.trailingAnchor constraintEqualToAnchor:policyCard.trailingAnchor],
        [termsLane.topAnchor constraintEqualToAnchor:policyCard.topAnchor],
        [termsRule.leadingAnchor constraintEqualToAnchor:policyCard.leadingAnchor],
        [termsRule.trailingAnchor constraintEqualToAnchor:policyCard.trailingAnchor],
        [termsRule.topAnchor constraintEqualToAnchor:termsLane.bottomAnchor],
        [termsRule.heightAnchor constraintEqualToConstant:1.0],
        [privacyLane.leadingAnchor constraintEqualToAnchor:policyCard.leadingAnchor],
        [privacyLane.trailingAnchor constraintEqualToAnchor:policyCard.trailingAnchor],
        [privacyLane.topAnchor constraintEqualToAnchor:termsRule.bottomAnchor],
        [privacyRule.leadingAnchor constraintEqualToAnchor:policyCard.leadingAnchor],
        [privacyRule.trailingAnchor constraintEqualToAnchor:policyCard.trailingAnchor],
        [privacyRule.topAnchor constraintEqualToAnchor:privacyLane.bottomAnchor],
        [privacyRule.heightAnchor constraintEqualToConstant:1.0],
        [tongueLane.leadingAnchor constraintEqualToAnchor:policyCard.leadingAnchor],
        [tongueLane.trailingAnchor constraintEqualToAnchor:policyCard.trailingAnchor],
        [tongueLane.topAnchor constraintEqualToAnchor:privacyRule.bottomAnchor],
        [tongueLane.bottomAnchor constraintEqualToAnchor:policyCard.bottomAnchor],

        [timelineCard.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:plateInset],
        [timelineCard.trailingAnchor constraintEqualToAnchor:self.settingsCanvas.trailingAnchor constant:-plateInset],
        [timelineCard.topAnchor constraintEqualToAnchor:policyCard.bottomAnchor constant:12.0],
        [timelineTitle.leadingAnchor constraintEqualToAnchor:timelineCard.leadingAnchor constant:16.0],
        [timelineTitle.trailingAnchor constraintLessThanOrEqualToAnchor:self.timelineLatch.leadingAnchor constant:-12.0],
        [timelineTitle.topAnchor constraintEqualToAnchor:timelineCard.topAnchor constant:16.0],
        [self.timelineLatch.trailingAnchor constraintEqualToAnchor:timelineCard.trailingAnchor constant:-16.0],
        [self.timelineLatch.centerYAnchor constraintEqualToAnchor:timelineCard.centerYAnchor],
        [self.timelineLatch.widthAnchor constraintEqualToConstant:54.0],
        [self.timelineLatch.heightAnchor constraintEqualToConstant:34.0],
        [timelineWhisper.leadingAnchor constraintEqualToAnchor:timelineCard.leadingAnchor constant:16.0],
        [timelineWhisper.trailingAnchor constraintLessThanOrEqualToAnchor:self.timelineLatch.leadingAnchor constant:-32.0],
        [timelineWhisper.topAnchor constraintEqualToAnchor:timelineTitle.bottomAnchor constant:8.0],
        [timelineCard.bottomAnchor constraintEqualToAnchor:timelineWhisper.bottomAnchor constant:16.0],

        [feedbackHeading.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:16.0],
        [feedbackHeading.topAnchor constraintEqualToAnchor:timelineCard.bottomAnchor constant:18.0],
        [feedbackWhisper.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:16.0],
        [feedbackWhisper.trailingAnchor constraintEqualToAnchor:self.settingsCanvas.trailingAnchor constant:-plateInset],
        [feedbackWhisper.topAnchor constraintEqualToAnchor:feedbackHeading.bottomAnchor constant:10.0],
        [feedbackCard.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:plateInset],
        [feedbackCard.trailingAnchor constraintEqualToAnchor:self.settingsCanvas.trailingAnchor constant:-plateInset],
        [feedbackCard.topAnchor constraintEqualToAnchor:feedbackWhisper.bottomAnchor constant:16.0],
        [self.feedbackDraft.leadingAnchor constraintEqualToAnchor:feedbackCard.leadingAnchor constant:16.0],
        [self.feedbackDraft.trailingAnchor constraintEqualToAnchor:feedbackCard.trailingAnchor constant:-16.0],
        [self.feedbackDraft.topAnchor constraintEqualToAnchor:feedbackCard.topAnchor],
        [self.feedbackDraft.bottomAnchor constraintEqualToAnchor:feedbackCard.bottomAnchor],
        [self.feedbackPlaceholderMark.leadingAnchor constraintEqualToAnchor:self.feedbackDraft.leadingAnchor],
        [self.feedbackPlaceholderMark.trailingAnchor constraintEqualToAnchor:self.feedbackDraft.trailingAnchor],
        [self.feedbackPlaceholderMark.topAnchor constraintEqualToAnchor:feedbackCard.topAnchor constant:17.0],
        [feedbackCard.heightAnchor constraintGreaterThanOrEqualToConstant:120.0],

        [feedbackSealPlate.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:24.0],
        [feedbackSealPlate.trailingAnchor constraintEqualToAnchor:self.settingsCanvas.trailingAnchor constant:-24.0],
        [feedbackSealPlate.topAnchor constraintEqualToAnchor:feedbackCard.bottomAnchor constant:25.0],
        [feedbackSealPlate.heightAnchor constraintEqualToConstant:50.0],

        [departurePlate.leadingAnchor constraintEqualToAnchor:self.settingsCanvas.leadingAnchor constant:24.0],
        [departurePlate.trailingAnchor constraintEqualToAnchor:self.settingsCanvas.trailingAnchor constant:-24.0],
        [departurePlate.topAnchor constraintEqualToAnchor:feedbackSealPlate.bottomAnchor constant:25.0],
        [departurePlate.heightAnchor constraintEqualToConstant:50.0],

        [accountPurgePlate.centerXAnchor constraintEqualToAnchor:self.settingsCanvas.centerXAnchor],
        [accountPurgePlate.topAnchor constraintEqualToAnchor:departurePlate.bottomAnchor constant:20.0],
        [accountPurgePlate.bottomAnchor constraintEqualToAnchor:self.settingsCanvas.bottomAnchor constant:-32.0]
    ]];
}

#pragma mark - Building blocks

- (UILabel *)settingsRowTitle:(NSString *)title {
    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.text = title;
    label.textColor = UIColor.whiteColor;
    label.font = [self settingsFaceW7:16.0];
    return label;
}

- (UILabel *)settingsWhisper:(NSString *)text {
    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.text = text;
    label.textColor = [self settingsMutedTone];
    label.font = [self settingsFaceW5:12.0];
    label.numberOfLines = 0;
    return label;
}

- (UILabel *)settingsWhisperParagraph:(NSString *)text {
    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.numberOfLines = 0;
    NSMutableParagraphStyle *paragraph = [[NSMutableParagraphStyle alloc] init];
    paragraph.lineSpacing = 4.0;
    label.attributedText = [[NSAttributedString alloc] initWithString:text attributes:@{
        NSFontAttributeName: [self settingsFaceW5:12.0],
        NSForegroundColorAttributeName: [self settingsMutedTone],
        NSParagraphStyleAttributeName: paragraph
    }];
    return label;
}

- (UIView *)settingsOutlinedPlate {
    UIView *plate = [[UIView alloc] init];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = [self settingsCardTone];
    plate.layer.cornerRadius = 16.0;
    plate.layer.borderWidth = 1.0;
    plate.layer.borderColor = [self settingsBorderTone].CGColor;
    return plate;
}

- (UIView *)settingsHorizontalRule {
    UIView *rule = [[UIView alloc] init];
    rule.translatesAutoresizingMaskIntoConstraints = NO;
    rule.backgroundColor = [self settingsBorderTone];
    return rule;
}

- (TwilightParlorSpanLane *)settingsSpanTrackPlate {
    TwilightParlorSpanLane *lane = [[TwilightParlorSpanLane alloc] init];
    lane.translatesAutoresizingMaskIntoConstraints = NO;
    return lane;
}

- (UIButton *)settingsPillLatchWithTitle:(NSString *)title {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.layer.cornerRadius = 16.0;
    plate.layer.borderWidth = 1.0;
    plate.layer.borderColor = [self settingsBorderTone].CGColor;
    plate.backgroundColor = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    [plate setTitle:title forState:UIControlStateNormal];
    [plate setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    plate.titleLabel.font = [self settingsFaceW7:13.0];
    plate.contentEdgeInsets = UIEdgeInsetsMake(6, 14, 6, 14);
    return plate;
}

- (void)reloadTimelineLatchFromVault {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark] ?: @"";
    NSString *vaultKey = TwilightParlorTimelineVisibleVaultKey(ledgerMark);
    if (ledgerMark.length == 0 || [[NSUserDefaults standardUserDefaults] objectForKey:vaultKey] == nil) {
        self.timelineVisible = NO;
    } else {
        self.timelineVisible = [[NSUserDefaults standardUserDefaults] boolForKey:vaultKey];
    }
    [self applyTimelineLatchPresentation];
}

- (void)applyTimelineLatchPresentation {
    if (!self.timelineLatch) {
        return;
    }
    BOOL lit = self.timelineVisible;
    NSString *title = lit ? @"On" : @"Off";
    [self.timelineLatch setTitle:title forState:UIControlStateNormal];
    if (lit) {
        self.timelineLatch.backgroundColor = [self settingsPinkTone];
        self.timelineLatch.layer.borderWidth = 0.0;
        [self.timelineLatch setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
    } else {
        self.timelineLatch.backgroundColor = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
        self.timelineLatch.layer.borderWidth = 1.0;
        self.timelineLatch.layer.borderColor = [self settingsBorderTone].CGColor;
        [self.timelineLatch setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    }
}

- (void)persistTimelineVisible {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    [[NSUserDefaults standardUserDefaults] setBool:self.timelineVisible forKey:TwilightParlorTimelineVisibleVaultKey(ledgerMark)];
}

- (UIView *)settingsMenuLaneWithTitle:(NSString *)title value:(NSString *)value {
    return [self settingsMenuLaneWithTitle:title value:value showsChevron:YES];
}

- (UIView *)settingsMenuLaneWithTitle:(NSString *)title value:(NSString *)value showsChevron:(BOOL)showsChevron {
    UIView *lane = [[UIView alloc] init];
    lane.translatesAutoresizingMaskIntoConstraints = NO;

    UILabel *titleLabel = [self settingsRowTitle:title];
    titleLabel.font = [self settingsFaceW7:15.0];
    [lane addSubview:titleLabel];

    UIImageView *chevron = nil;
    if (showsChevron) {
        chevron = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"spark-lane-chevron"]];
        chevron.translatesAutoresizingMaskIntoConstraints = NO;
        chevron.contentMode = UIViewContentModeScaleAspectFit;
        [lane addSubview:chevron];
    }

    UILabel *valueLabel = nil;
    if (value.length > 0) {
        valueLabel = [[UILabel alloc] init];
        valueLabel.translatesAutoresizingMaskIntoConstraints = NO;
        valueLabel.text = value;
        valueLabel.textColor = [self settingsMutedTone];
        valueLabel.font = [self settingsFaceW5:14.0];
        [lane addSubview:valueLabel];
    }

    NSLayoutAnchor *trailingAnchor = showsChevron ? chevron.leadingAnchor : lane.trailingAnchor;
    CGFloat trailingInset = showsChevron ? -8.0 : -16.0;

    NSMutableArray<NSLayoutConstraint *> *rules = [NSMutableArray arrayWithArray:@[
        [titleLabel.leadingAnchor constraintEqualToAnchor:lane.leadingAnchor constant:16.0],
        [titleLabel.centerYAnchor constraintEqualToAnchor:lane.centerYAnchor],
        [lane.heightAnchor constraintEqualToConstant:63.0]
    ]];
    if (showsChevron) {
        [rules addObjectsFromArray:@[
            [chevron.trailingAnchor constraintEqualToAnchor:lane.trailingAnchor constant:-16.0],
            [chevron.centerYAnchor constraintEqualToAnchor:lane.centerYAnchor],
            [chevron.widthAnchor constraintEqualToConstant:20.0],
            [chevron.heightAnchor constraintEqualToConstant:20.0]
        ]];
    }
    if (valueLabel) {
        [rules addObjectsFromArray:@[
            [valueLabel.trailingAnchor constraintEqualToAnchor:trailingAnchor constant:trailingInset],
            [valueLabel.centerYAnchor constraintEqualToAnchor:lane.centerYAnchor],
            [titleLabel.trailingAnchor constraintLessThanOrEqualToAnchor:valueLabel.leadingAnchor constant:-8.0]
        ]];
    } else if (showsChevron) {
        [rules addObject:[titleLabel.trailingAnchor constraintLessThanOrEqualToAnchor:chevron.leadingAnchor constant:-8.0]];
    } else {
        [rules addObject:[titleLabel.trailingAnchor constraintLessThanOrEqualToAnchor:lane.trailingAnchor constant:-16.0]];
    }
    [NSLayoutConstraint activateConstraints:rules];
    return lane;
}

- (UIView *)settingsCreedLattice {
    NSArray<NSString *> *creedLabels = @[
        NSLocalizedString(@"すべて", nil), NSLocalizedString(@"ユダヤ教", nil), NSLocalizedString(@"イスラム教", nil), NSLocalizedString(@"キリスト教", nil), NSLocalizedString(@"ドルーズ派", nil), NSLocalizedString(@"その他", nil)
    ];

    UIView *lattice = [[UIView alloc] init];
    lattice.translatesAutoresizingMaskIntoConstraints = NO;

    UIView *rowOne = [[UIView alloc] init];
    rowOne.translatesAutoresizingMaskIntoConstraints = NO;
    UIView *rowTwo = [[UIView alloc] init];
    rowTwo.translatesAutoresizingMaskIntoConstraints = NO;
    [lattice addSubview:rowOne];
    [lattice addSubview:rowTwo];

    NSMutableArray<UIButton *> *chips = [NSMutableArray arrayWithCapacity:creedLabels.count];
    for (NSString *label in creedLabels) {
        [chips addObject:[self settingsCreedChipWithTitle:label tag:chips.count]];
    }

    UIButton *chipAll = chips[0];
    UIButton *chipJudaism = chips[1];
    UIButton *chipIslam = chips[2];
    UIButton *chipChristianity = chips[3];
    UIButton *chipDruze = chips[4];
    UIButton *chipOther = chips[5];

    for (UIButton *chip in @[chipAll, chipJudaism, chipIslam]) {
        [rowOne addSubview:chip];
    }
    for (UIButton *chip in @[chipChristianity, chipDruze, chipOther]) {
        [rowTwo addSubview:chip];
    }

    CGFloat chipGap = 8.0;
    [NSLayoutConstraint activateConstraints:@[
        [rowOne.topAnchor constraintEqualToAnchor:lattice.topAnchor],
        [rowOne.leadingAnchor constraintEqualToAnchor:lattice.leadingAnchor],
        [rowOne.trailingAnchor constraintEqualToAnchor:lattice.trailingAnchor],

        [chipAll.leadingAnchor constraintEqualToAnchor:rowOne.leadingAnchor],
        [chipAll.topAnchor constraintEqualToAnchor:rowOne.topAnchor],
        [chipAll.bottomAnchor constraintEqualToAnchor:rowOne.bottomAnchor],

        [chipJudaism.leadingAnchor constraintEqualToAnchor:chipAll.trailingAnchor constant:chipGap],
        [chipJudaism.centerYAnchor constraintEqualToAnchor:chipAll.centerYAnchor],

        [chipIslam.leadingAnchor constraintEqualToAnchor:chipJudaism.trailingAnchor constant:chipGap],
        [chipIslam.centerYAnchor constraintEqualToAnchor:chipAll.centerYAnchor],

        [rowTwo.topAnchor constraintEqualToAnchor:rowOne.bottomAnchor constant:chipGap],
        [rowTwo.leadingAnchor constraintEqualToAnchor:lattice.leadingAnchor],
        [rowTwo.trailingAnchor constraintEqualToAnchor:lattice.trailingAnchor],
        [rowTwo.bottomAnchor constraintEqualToAnchor:lattice.bottomAnchor],

        [chipChristianity.leadingAnchor constraintEqualToAnchor:rowTwo.leadingAnchor],
        [chipChristianity.topAnchor constraintEqualToAnchor:rowTwo.topAnchor],
        [chipChristianity.bottomAnchor constraintEqualToAnchor:rowTwo.bottomAnchor],

        [chipDruze.leadingAnchor constraintEqualToAnchor:chipChristianity.trailingAnchor constant:chipGap],
        [chipDruze.centerYAnchor constraintEqualToAnchor:chipChristianity.centerYAnchor],

        [chipOther.leadingAnchor constraintEqualToAnchor:chipDruze.trailingAnchor constant:chipGap],
        [chipOther.centerYAnchor constraintEqualToAnchor:chipChristianity.centerYAnchor]
    ]];
    return lattice;
}

- (UIButton *)settingsCreedChipWithTitle:(NSString *)title tag:(NSInteger)tag {
    UIButton *chip = [UIButton buttonWithType:UIButtonTypeCustom];
    chip.translatesAutoresizingMaskIntoConstraints = NO;
    chip.tag = tag;
    chip.layer.cornerRadius = 19.0;
    chip.titleLabel.font = [self settingsFaceW7:13.0];
    chip.titleLabel.numberOfLines = 1;
    chip.contentEdgeInsets = UIEdgeInsetsZero;
    [chip setTitle:title forState:UIControlStateNormal];
    [chip addTarget:self action:@selector(settingsCreedChipTouched:) forControlEvents:UIControlEventTouchUpInside];
    [chip.widthAnchor constraintEqualToConstant:88.0].active = YES;
    [chip.heightAnchor constraintEqualToConstant:38.0].active = YES;
    [self applySettingsCreedChipLit:(tag == self.chosenCreedIndex) toChip:chip];
    return chip;
}

- (void)applySettingsCreedChipLit:(BOOL)lit toChip:(UIButton *)chip {
    if (lit) {
        chip.backgroundColor = [self settingsPinkTone];
        chip.layer.borderWidth = 0.0;
        [chip setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
    } else {
        chip.backgroundColor = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
        chip.layer.borderWidth = 1.0;
        chip.layer.borderColor = [self settingsBorderTone].CGColor;
        [chip setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    }
}

#pragma mark - Interaction

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)settingsTimelineLatchTouched:(UIButton *)sender {
    self.timelineVisible = !self.timelineVisible;
    [self applyTimelineLatchPresentation];
    [self persistTimelineVisible];
}

- (void)settingsFeedbackSealPlateTouched:(UIButton *)sender {
    [self.view endEditing:YES];
    NSString *body = [self.feedbackDraft.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (body.length == 0) {
        [self presentSettingsAlert:NSLocalizedString(@"内容を入力してください。", nil)];
        return;
    }
    sender.enabled = NO;
    [self presentSettingsMoeLoadVeil];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self dismissSettingsMoeLoadVeil];
        sender.enabled = YES;
        self.feedbackDraft.text = @"";
        [self refreshFeedbackPlaceholderMark];
        [self presentSettingsAlert:NSLocalizedString(@"ご意見・ご要望をお送りいただき、ありがとうございます。", nil)];
    });
}

- (void)presentSettingsMoeLoadVeil {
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
    [self.moeLoadVeil beginMoeLoadCycle];
}

- (void)dismissSettingsMoeLoadVeil {
    if (!self.moeLoadVeil.superview) {
        return;
    }
    [self.moeLoadVeil endMoeLoadCycle];
    [self.moeLoadVeil removeFromSuperview];
}

- (void)settingsAccountPurgePlateTouched:(UIButton *)sender {
    [TwilightParlorAccountPurgeSheetViewController presentOverViewController:self delegate:self];
}

- (void)accountPurgeSheetDidConfirmDelete {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        [self presentSettingsAlert:NSLocalizedString(@"アカウント情報を取得できませんでした。", nil)];
        return;
    }
    [self presentSettingsMoeLoadVeil];
    [[TwilightParlorReach shared] purgeParlorAccountForLedgerMark:ledgerMark completion:^(NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [self dismissSettingsMoeLoadVeil];
            if (error) {
                [self presentSettingsAlert:error.localizedDescription ?: NSLocalizedString(@"アカウントを削除できませんでした。", nil)];
                return;
            }
            [[TwilightParlorReach shared] clearActiveLedgerSession];
            [SceneDelegate applyTwilightRootForCurrentSessionInWindow:self.view.window];
            [self.view.window makeKeyAndVisible];
        });
    }];
}

- (void)presentSettingsAlert:(NSString *)message {
    if (message.length == 0) {
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)settingsDeparturePlateTouched:(UIButton *)sender {
    UIAlertController *confirm = [UIAlertController alertControllerWithTitle:nil
                                                                     message:NSLocalizedString(@"ログアウトしますか？", nil)
                                                              preferredStyle:UIAlertControllerStyleAlert];
    [confirm addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"キャンセル", nil) style:UIAlertActionStyleCancel handler:nil]];
    [confirm addAction:[UIAlertAction actionWithTitle:NSLocalizedString(@"ログアウト", nil) style:UIAlertActionStyleDestructive handler:^(UIAlertAction *action) {
        [[TwilightParlorReach shared] clearActiveLedgerSession];
        [SceneDelegate applyTwilightRootForCurrentSessionInWindow:self.view.window];
        [self.view.window makeKeyAndVisible];
    }]];
    [self presentViewController:confirm animated:YES completion:nil];
}

- (void)settingsCovenantLaneTouched:(UITapGestureRecognizer *)sender {
    UIView *lane = sender.view;
    if (!lane) {
        return;
    }
    TwilightCovenantDocumentKind kind = (TwilightCovenantDocumentKind)lane.tag;
    TwilightCovenantDocumentViewController *document = [[TwilightCovenantDocumentViewController alloc] initWithCovenantKind:kind];
    [self.navigationController pushViewController:document animated:YES];
}

- (void)settingsCreedChipTouched:(UIButton *)sender {
    self.chosenCreedIndex = sender.tag;
    UIView *lattice = sender.superview.superview;
    if (!lattice) {
        return;
    }
    for (UIView *row in lattice.subviews) {
        for (UIView *chip in row.subviews) {
            if ([chip isKindOfClass:[UIButton class]]) {
                [self applySettingsCreedChipLit:chip.tag == self.chosenCreedIndex toChip:(UIButton *)chip];
            }
        }
    }
}

- (void)refreshFeedbackPlaceholderMark {
    self.feedbackPlaceholderMark.hidden = self.feedbackDraft.text.length > 0;
}

- (void)textViewDidChange:(UITextView *)textView {
    [self refreshFeedbackPlaceholderMark];
}

- (void)textViewDidBeginEditing:(UITextView *)textView {
    [self refreshFeedbackPlaceholderMark];
}

- (void)textViewDidEndEditing:(UITextView *)textView {
    [self refreshFeedbackPlaceholderMark];
}

@end
