#import "TwilightParlorPremiumViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorFoyerRecord.h"
#import "TwilightPremiumStore.h"
#import "MoeLoadGifVeil.h"

typedef NS_ENUM(NSInteger, TwilightPremiumPlanKind) {
    TwilightPremiumPlanKindAnnual = 0,
    TwilightPremiumPlanKindMonthly = 1
};

@interface TwilightParlorPremiumViewController ()

@property (nonatomic, strong) UIScrollView *premiumScroll;
@property (nonatomic, strong) UIView *premiumCanvas;
@property (nonatomic, strong) UIButton *annualPlanPlate;
@property (nonatomic, strong) UIButton *monthlyPlanPlate;
@property (nonatomic, strong) UIImageView *annualRadioMark;
@property (nonatomic, strong) UIImageView *monthlyRadioMark;
@property (nonatomic, strong) UIImageView *annualBorderVeil;
@property (nonatomic, strong) UIImageView *annualSavingsBadge;
@property (nonatomic, assign) TwilightPremiumPlanKind chosenPlan;
@property (nonatomic, strong) UIButton *upgradePlate;
@property (nonatomic, strong) UIButton *restorePlate;
@property (nonatomic, strong) UIView *subscribedPlate;
@property (nonatomic, strong) UILabel *subscribedExpiryLabel;
@property (nonatomic, assign) BOOL purchaseLatch;
@property (nonatomic, assign) BOOL purchaseVeilActive;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;

@end

@implementation TwilightParlorPremiumViewController

- (UIColor *)premiumPinkTone {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

- (UIFont *)premiumFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)premiumFaceW6:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W6" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightSemibold];
}

- (UIFont *)premiumFaceW5:(CGFloat)size {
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
    self.chosenPlan = TwilightPremiumPlanKindAnnual;
    [self stagePremiumCanvas];
    [self refreshPlanSelection];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self syncPremiumFromStore];
}

#pragma mark - Composition

- (void)stagePremiumCanvas {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    self.premiumScroll = [[UIScrollView alloc] init];
    self.premiumScroll.translatesAutoresizingMaskIntoConstraints = NO;
    self.premiumScroll.showsVerticalScrollIndicator = NO;
    self.premiumScroll.alwaysBounceVertical = YES;
    self.premiumScroll.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;

    self.premiumCanvas = [[UIView alloc] init];
    self.premiumCanvas.translatesAutoresizingMaskIntoConstraints = NO;

    UIImageView *heroDiamond = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-premium-hero-diamond"]];
    heroDiamond.translatesAutoresizingMaskIntoConstraints = NO;
    heroDiamond.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *titleMark = [[UILabel alloc] init];
    titleMark.translatesAutoresizingMaskIntoConstraints = NO;
    titleMark.text = @"Momo Premium";
    titleMark.textColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    titleMark.font = [self premiumFaceW7:17.0];
    titleMark.textAlignment = NSTextAlignmentCenter;

    UILabel *titleWhisper = [[UILabel alloc] init];
    titleWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    titleWhisper.numberOfLines = 0;
    titleWhisper.textAlignment = NSTextAlignmentCenter;
    titleWhisper.textColor = UIColor.whiteColor;
    UIFont *whisperFont = [self premiumFaceW6:15.0];
    NSMutableParagraphStyle *whisperParagraph = [[NSMutableParagraphStyle alloc] init];
    whisperParagraph.alignment = NSTextAlignmentCenter;
    whisperParagraph.lineSpacing = 8.0;
    titleWhisper.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"もっと出会える、\nもっと好きになれる。", nil) attributes:@{
        NSFontAttributeName: whisperFont,
        NSForegroundColorAttributeName: UIColor.whiteColor,
        NSParagraphStyleAttributeName: whisperParagraph
    }];

    UIStackView *perkRow = [[UIStackView alloc] initWithArrangedSubviews:@[
        [self premiumPerkCardWithTone:[UIColor colorWithRed:0x7A / 255.0 green:0xF4 / 255.0 blue:0xFF / 255.0 alpha:1.0]
                            glyphName:@"twilight-premium-perk-intro"
                                title:NSLocalizedString(@"無制限の\n紹介リクエスト", nil)
                               whisper:NSLocalizedString(@"気になる人に どんどんアプローチ できる！", nil)],
        [self premiumPerkCardWithTone:[UIColor colorWithRed:0xC9 / 255.0 green:0xA7 / 255.0 blue:0xFF / 255.0 alpha:1.0]
                            glyphName:@"twilight-premium-perk-video"
                                title:NSLocalizedString(@"ビデオ通話が\n使い放題", nil)
                               whisper:NSLocalizedString(@"距離を超えてもっと深く話せる♡", nil)],
        [self premiumPerkCardWithTone:[UIColor colorWithRed:0xFF / 255.0 green:0x63 / 255.0 blue:0xE0 / 255.0 alpha:1.0]
                            glyphName:@"twilight-premium-perk-circle"
                                title:NSLocalizedString(@"もっと広い\nサークルを表示", nil)
                               whisper:NSLocalizedString(@"いままでより多くの人と出会える！", nil)],
        [self premiumPerkCardWithTone:[UIColor colorWithRed:0xFF / 255.0 green:0xDC / 255.0 blue:0x69 / 255.0 alpha:1.0]
                            glyphName:@"twilight-premium-perk-badge"
                                title:NSLocalizedString(@"プレミアム\nバッジ", nil)
                               whisper:NSLocalizedString(@"特別なバッジでみんなに見つけてもらいやすく！", nil)]
    ]];
    perkRow.translatesAutoresizingMaskIntoConstraints = NO;
    perkRow.axis = UILayoutConstraintAxisHorizontal;
    perkRow.spacing = 8.0;
    perkRow.distribution = UIStackViewDistributionFillEqually;

    self.annualPlanPlate = [self premiumPlanPlateAnnual];
    self.monthlyPlanPlate = [self premiumPlanPlateMonthly];
    [self.annualPlanPlate addTarget:self action:@selector(annualPlanTouched) forControlEvents:UIControlEventTouchUpInside];
    [self.monthlyPlanPlate addTarget:self action:@selector(monthlyPlanTouched) forControlEvents:UIControlEventTouchUpInside];

    self.upgradePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.upgradePlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.upgradePlate.backgroundColor = [self premiumPinkTone];
    self.upgradePlate.layer.cornerRadius = 8.0;
    [self.upgradePlate setTitle:NSLocalizedString(@"今すぐVIPにアップグレード", nil) forState:UIControlStateNormal];
    [self.upgradePlate setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
    self.upgradePlate.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [self.upgradePlate addTarget:self action:@selector(upgradePlateTouched) forControlEvents:UIControlEventTouchUpInside];

    self.restorePlate = [UIButton buttonWithType:UIButtonTypeSystem];
    self.restorePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.restorePlate setTitle:NSLocalizedString(@"購入を復元", nil) forState:UIControlStateNormal];
    [self.restorePlate setTitleColor:[self premiumPinkTone] forState:UIControlStateNormal];
    self.restorePlate.titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
    [self.restorePlate addTarget:self action:@selector(restorePlateTouched) forControlEvents:UIControlEventTouchUpInside];

    UIColor *subscribedInk = [UIColor colorWithRed:0x1A / 255.0 green:0x1A / 255.0 blue:0x1A / 255.0 alpha:1.0];
    self.subscribedPlate = [[UIView alloc] init];
    self.subscribedPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.subscribedPlate.backgroundColor = [UIColor colorWithRed:0xBA / 255.0 green:0xBA / 255.0 blue:0xBA / 255.0 alpha:1.0];
    self.subscribedPlate.layer.cornerRadius = 8.0;
    self.subscribedPlate.hidden = YES;

    UILabel *subscribedTitle = [[UILabel alloc] init];
    subscribedTitle.translatesAutoresizingMaskIntoConstraints = NO;
    subscribedTitle.text = NSLocalizedString(@"VIP会員登録済み", nil);
    subscribedTitle.textColor = subscribedInk;
    subscribedTitle.font = [self premiumFaceW7:15.0];
    subscribedTitle.textAlignment = NSTextAlignmentCenter;

    self.subscribedExpiryLabel = [[UILabel alloc] init];
    self.subscribedExpiryLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.subscribedExpiryLabel.textColor = subscribedInk;
    self.subscribedExpiryLabel.font = [self premiumFaceW5:11.0];
    self.subscribedExpiryLabel.textAlignment = NSTextAlignmentCenter;

    [self.subscribedPlate addSubview:subscribedTitle];
    [self.subscribedPlate addSubview:self.subscribedExpiryLabel];
    [NSLayoutConstraint activateConstraints:@[
        [subscribedTitle.centerXAnchor constraintEqualToAnchor:self.subscribedPlate.centerXAnchor],
        [subscribedTitle.centerYAnchor constraintEqualToAnchor:self.subscribedPlate.centerYAnchor constant:-8.0],
        [subscribedTitle.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.subscribedPlate.leadingAnchor constant:8.0],
        [subscribedTitle.trailingAnchor constraintLessThanOrEqualToAnchor:self.subscribedPlate.trailingAnchor constant:-8.0],
        [self.subscribedExpiryLabel.topAnchor constraintEqualToAnchor:subscribedTitle.bottomAnchor constant:2.0],
        [self.subscribedExpiryLabel.centerXAnchor constraintEqualToAnchor:self.subscribedPlate.centerXAnchor],
        [self.subscribedExpiryLabel.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.subscribedPlate.leadingAnchor constant:8.0],
        [self.subscribedExpiryLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.subscribedPlate.trailingAnchor constant:-8.0]
    ]];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:preludeRecall];
    [self.view addSubview:self.premiumScroll];
    [self.premiumScroll addSubview:self.premiumCanvas];

    [self.premiumCanvas addSubview:heroDiamond];
    [self.premiumCanvas addSubview:titleMark];
    [self.premiumCanvas addSubview:titleWhisper];
    [self.premiumCanvas addSubview:perkRow];
    [self.premiumCanvas addSubview:self.annualPlanPlate];
    UIImage *savingsBadgeImage = [UIImage imageNamed:@"twilight-premium-plan-savings-badge"];
    self.annualSavingsBadge = [[UIImageView alloc] initWithImage:savingsBadgeImage];
    self.annualSavingsBadge.translatesAutoresizingMaskIntoConstraints = NO;
    self.annualSavingsBadge.contentMode = UIViewContentModeScaleAspectFill;
    self.annualSavingsBadge.clipsToBounds = YES;
    self.annualSavingsBadge.userInteractionEnabled = NO;
    [self.premiumCanvas addSubview:self.monthlyPlanPlate];
    [self.premiumCanvas addSubview:self.upgradePlate];
    [self.premiumCanvas addSubview:self.subscribedPlate];
    [self.premiumCanvas addSubview:self.restorePlate];
    [self.premiumCanvas addSubview:self.annualSavingsBadge];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:safe.topAnchor constant:8.0],
        [preludeRecall.widthAnchor constraintEqualToConstant:28.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:28.0],

        [self.premiumScroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.premiumScroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.premiumScroll.topAnchor constraintEqualToAnchor:safe.topAnchor constant:8.0],
        [self.premiumScroll.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.premiumCanvas.leadingAnchor constraintEqualToAnchor:self.premiumScroll.contentLayoutGuide.leadingAnchor],
        [self.premiumCanvas.trailingAnchor constraintEqualToAnchor:self.premiumScroll.contentLayoutGuide.trailingAnchor],
        [self.premiumCanvas.topAnchor constraintEqualToAnchor:self.premiumScroll.contentLayoutGuide.topAnchor],
        [self.premiumCanvas.bottomAnchor constraintEqualToAnchor:self.premiumScroll.contentLayoutGuide.bottomAnchor],
        [self.premiumCanvas.widthAnchor constraintEqualToAnchor:self.premiumScroll.frameLayoutGuide.widthAnchor],

        [heroDiamond.topAnchor constraintEqualToAnchor:self.premiumCanvas.topAnchor],
        [heroDiamond.centerXAnchor constraintEqualToAnchor:self.premiumCanvas.centerXAnchor],
        [heroDiamond.widthAnchor constraintEqualToConstant:147.0],
        [heroDiamond.heightAnchor constraintEqualToConstant:147.0],

        [titleMark.topAnchor constraintEqualToAnchor:heroDiamond.bottomAnchor],
        [titleMark.leadingAnchor constraintEqualToAnchor:self.premiumCanvas.leadingAnchor constant:20.0],
        [titleMark.trailingAnchor constraintEqualToAnchor:self.premiumCanvas.trailingAnchor constant:-20.0],
        [titleMark.heightAnchor constraintEqualToConstant:26.0],

        [titleWhisper.topAnchor constraintEqualToAnchor:titleMark.bottomAnchor constant:5.0],
        [titleWhisper.leadingAnchor constraintEqualToAnchor:self.premiumCanvas.leadingAnchor constant:24.0],
        [titleWhisper.trailingAnchor constraintEqualToAnchor:self.premiumCanvas.trailingAnchor constant:-24.0],

        [perkRow.topAnchor constraintEqualToAnchor:titleWhisper.bottomAnchor constant:22.0],
        [perkRow.leadingAnchor constraintEqualToAnchor:self.premiumCanvas.leadingAnchor constant:15.0],
        [perkRow.trailingAnchor constraintEqualToAnchor:self.premiumCanvas.trailingAnchor constant:-15.0],
        [perkRow.heightAnchor constraintEqualToConstant:136.0],

        [self.annualPlanPlate.topAnchor constraintEqualToAnchor:perkRow.bottomAnchor constant:20.0],
        [self.annualPlanPlate.leadingAnchor constraintEqualToAnchor:self.premiumCanvas.leadingAnchor constant:15.0],
        [self.annualPlanPlate.trailingAnchor constraintEqualToAnchor:self.premiumCanvas.trailingAnchor constant:-15.0],
        [self.annualPlanPlate.heightAnchor constraintEqualToConstant:92.0],

        [self.annualSavingsBadge.leadingAnchor constraintEqualToAnchor:self.annualPlanPlate.leadingAnchor constant:2.0],
        [self.annualSavingsBadge.topAnchor constraintEqualToAnchor:self.annualPlanPlate.topAnchor constant:-8.0],
        [self.annualSavingsBadge.widthAnchor constraintEqualToConstant:83.0],
        [self.annualSavingsBadge.heightAnchor constraintEqualToConstant:23.0],

        [self.monthlyPlanPlate.topAnchor constraintEqualToAnchor:self.annualPlanPlate.bottomAnchor constant:16.0],
        [self.monthlyPlanPlate.leadingAnchor constraintEqualToAnchor:self.annualPlanPlate.leadingAnchor],
        [self.monthlyPlanPlate.trailingAnchor constraintEqualToAnchor:self.annualPlanPlate.trailingAnchor],
        [self.monthlyPlanPlate.heightAnchor constraintEqualToConstant:72.0],

        [self.upgradePlate.topAnchor constraintEqualToAnchor:self.monthlyPlanPlate.bottomAnchor constant:45.0],
        [self.upgradePlate.leadingAnchor constraintEqualToAnchor:self.premiumCanvas.leadingAnchor constant:24.0],
        [self.upgradePlate.trailingAnchor constraintEqualToAnchor:self.premiumCanvas.trailingAnchor constant:-24.0],
        [self.upgradePlate.heightAnchor constraintEqualToConstant:52.0],

        [self.restorePlate.topAnchor constraintEqualToAnchor:self.upgradePlate.bottomAnchor constant:8.0],
        [self.restorePlate.centerXAnchor constraintEqualToAnchor:self.upgradePlate.centerXAnchor],
        [self.restorePlate.heightAnchor constraintEqualToConstant:36.0],
        [self.restorePlate.bottomAnchor constraintEqualToAnchor:self.premiumCanvas.bottomAnchor constant:-24.0],

        [self.subscribedPlate.topAnchor constraintEqualToAnchor:self.upgradePlate.topAnchor],
        [self.subscribedPlate.leadingAnchor constraintEqualToAnchor:self.upgradePlate.leadingAnchor],
        [self.subscribedPlate.trailingAnchor constraintEqualToAnchor:self.upgradePlate.trailingAnchor],
        [self.subscribedPlate.heightAnchor constraintEqualToAnchor:self.upgradePlate.heightAnchor]
    ]];

    [self.view bringSubviewToFront:preludeRecall];
}

- (UIView *)premiumPerkCardWithTone:(UIColor *)tone
                          glyphName:(NSString *)glyphName
                              title:(NSString *)title
                             whisper:(NSString *)whisper {
    UIView *card = [[UIView alloc] init];
    card.backgroundColor = tone;
    card.layer.cornerRadius = 12.0;
    card.clipsToBounds = YES;

    UIImageView *glyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:glyphName]];
    glyph.translatesAutoresizingMaskIntoConstraints = NO;
    glyph.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *caption = [[UILabel alloc] init];
    caption.translatesAutoresizingMaskIntoConstraints = NO;
    caption.numberOfLines = 2;
    caption.lineBreakMode = NSLineBreakByWordWrapping;
    UIFont *captionFont = [self premiumFaceW7:10.0];
    NSMutableParagraphStyle *captionParagraph = [[NSMutableParagraphStyle alloc] init];
    captionParagraph.alignment = NSTextAlignmentCenter;
    captionParagraph.lineSpacing = 7.0;
    caption.attributedText = [[NSAttributedString alloc] initWithString:title attributes:@{
        NSFontAttributeName: captionFont,
        NSForegroundColorAttributeName: UIColor.whiteColor,
        NSParagraphStyleAttributeName: captionParagraph
    }];

    UILabel *whisperMark = [[UILabel alloc] init];
    whisperMark.translatesAutoresizingMaskIntoConstraints = NO;
    whisperMark.numberOfLines = 0;
    whisperMark.lineBreakMode = NSLineBreakByWordWrapping;
    UIFont *whisperFont = [self premiumFaceW5:7.0];
    UIColor *whisperTone = [UIColor colorWithRed:0x6A / 255.0 green:0x71 / 255.0 blue:0x82 / 255.0 alpha:1.0];
    if (whisper.length > 0) {
        NSMutableParagraphStyle *whisperParagraph = [[NSMutableParagraphStyle alloc] init];
        whisperParagraph.alignment = NSTextAlignmentCenter;
        whisperParagraph.lineSpacing = 3.0;
        whisperMark.attributedText = [[NSAttributedString alloc] initWithString:whisper attributes:@{
            NSFontAttributeName: whisperFont,
            NSForegroundColorAttributeName: whisperTone,
            NSParagraphStyleAttributeName: whisperParagraph
        }];
    }
    whisperMark.hidden = whisper.length == 0;

    [card addSubview:glyph];
    [card addSubview:caption];
    [card addSubview:whisperMark];

    NSMutableArray<NSLayoutConstraint *> *rules = [NSMutableArray arrayWithArray:@[
        [glyph.topAnchor constraintEqualToAnchor:card.topAnchor constant:7.0],
        [glyph.centerXAnchor constraintEqualToAnchor:card.centerXAnchor],
        [glyph.widthAnchor constraintEqualToConstant:45.0],
        [glyph.heightAnchor constraintEqualToConstant:44.0],
        [caption.topAnchor constraintEqualToAnchor:glyph.bottomAnchor constant:10.0],
        [caption.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:2.0],
        [caption.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-2.0]
    ]];
    if (whisper.length > 0) {
        [rules addObjectsFromArray:@[
            [whisperMark.topAnchor constraintEqualToAnchor:caption.bottomAnchor constant:13.0],
            [whisperMark.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:4.0],
            [whisperMark.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-4.0]
        ]];
    }
    [NSLayoutConstraint activateConstraints:rules];
    return card;
}

- (UIButton *)premiumPlanPlateAnnual {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    plate.layer.cornerRadius = 16.0;
    plate.clipsToBounds = NO;
    plate.layer.borderWidth = 1.0;
    plate.layer.borderColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0].CGColor;

    UIImage *annualFrameImage = [UIImage imageNamed:@"twilight-premium-plan-annual-frame"];
    self.annualBorderVeil = [[UIImageView alloc] initWithImage:annualFrameImage];
    self.annualBorderVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.annualBorderVeil.userInteractionEnabled = NO;
    self.annualBorderVeil.contentMode = UIViewContentModeScaleToFill;

    self.annualRadioMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-premium-radio-on"]];
    self.annualRadioMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.annualRadioMark.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *planTitle = [[UILabel alloc] init];
    planTitle.translatesAutoresizingMaskIntoConstraints = NO;
    planTitle.text = NSLocalizedString(@"年間プラン", nil);
    planTitle.textColor = [self premiumPinkTone];
    planTitle.font = [self premiumFaceW7:16.0];

    UILabel *planDetail = [[UILabel alloc] init];
    planDetail.translatesAutoresizingMaskIntoConstraints = NO;
    planDetail.text = NSLocalizedString(@"¥667/月相当", nil);
    planDetail.textColor = [UIColor colorWithWhite:1.0 alpha:0.55];
    planDetail.font = [self premiumFaceW5:12.0];

    UILabel *planPrice = [[UILabel alloc] init];
    planPrice.translatesAutoresizingMaskIntoConstraints = NO;
    planPrice.text = @"¥8,000";
    planPrice.textColor = [UIColor colorWithRed:0xF0 / 255.0 green:0x4B / 255.0 blue:0x84 / 255.0 alpha:1.0];
    planPrice.font = [self premiumFaceW7:18.0];

    [plate addSubview:self.annualBorderVeil];
    [plate addSubview:self.annualRadioMark];
    [plate addSubview:planTitle];
    [plate addSubview:planDetail];
    [plate addSubview:planPrice];

    [NSLayoutConstraint activateConstraints:@[
        [self.annualBorderVeil.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor],
        [self.annualBorderVeil.trailingAnchor constraintEqualToAnchor:plate.trailingAnchor],
        [self.annualBorderVeil.topAnchor constraintEqualToAnchor:plate.topAnchor],
        [self.annualBorderVeil.bottomAnchor constraintEqualToAnchor:plate.bottomAnchor],

        [self.annualRadioMark.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor constant:16.0],
        [self.annualRadioMark.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor constant:4.0],
        [self.annualRadioMark.widthAnchor constraintEqualToConstant:22.0],
        [self.annualRadioMark.heightAnchor constraintEqualToConstant:22.0],

        [planTitle.leadingAnchor constraintEqualToAnchor:self.annualRadioMark.trailingAnchor constant:12.0],
        [planTitle.topAnchor constraintEqualToAnchor:plate.topAnchor constant:28.0],
        [planDetail.leadingAnchor constraintEqualToAnchor:planTitle.leadingAnchor],
        [planDetail.topAnchor constraintEqualToAnchor:planTitle.bottomAnchor constant:4.0],

        [planPrice.trailingAnchor constraintEqualToAnchor:plate.trailingAnchor constant:-16.0],
        [planPrice.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor constant:4.0]
    ]];
    [plate sendSubviewToBack:self.annualBorderVeil];
    return plate;
}

- (UIButton *)premiumPlanPlateMonthly {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    plate.layer.cornerRadius = 16.0;
    plate.layer.borderWidth = 1.0;
    plate.layer.borderColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0].CGColor;

    self.monthlyRadioMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-premium-radio-off"]];
    self.monthlyRadioMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.monthlyRadioMark.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *planTitle = [[UILabel alloc] init];
    planTitle.translatesAutoresizingMaskIntoConstraints = NO;
    planTitle.text = NSLocalizedString(@"月間プラン", nil);
    planTitle.textColor = UIColor.whiteColor;
    planTitle.font = [self premiumFaceW7:16.0];

    UILabel *planPrice = [[UILabel alloc] init];
    planPrice.translatesAutoresizingMaskIntoConstraints = NO;
    planPrice.text = NSLocalizedString(@"¥1,000/月", nil);
    planPrice.textColor = [self premiumPinkTone];
    planPrice.font = [self premiumFaceW7:16.0];

    [plate addSubview:self.monthlyRadioMark];
    [plate addSubview:planTitle];
    [plate addSubview:planPrice];

    [NSLayoutConstraint activateConstraints:@[
        [self.monthlyRadioMark.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor constant:16.0],
        [self.monthlyRadioMark.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [self.monthlyRadioMark.widthAnchor constraintEqualToConstant:22.0],
        [self.monthlyRadioMark.heightAnchor constraintEqualToConstant:22.0],
        [planTitle.leadingAnchor constraintEqualToAnchor:self.monthlyRadioMark.trailingAnchor constant:12.0],
        [planTitle.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [planPrice.trailingAnchor constraintEqualToAnchor:plate.trailingAnchor constant:-16.0],
        [planPrice.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor]
    ]];
    return plate;
}

- (void)refreshPlanSelection {
    BOOL annual = self.chosenPlan == TwilightPremiumPlanKindAnnual;
    self.annualRadioMark.image = [UIImage imageNamed:annual ? @"twilight-premium-radio-on" : @"twilight-premium-radio-off"];
    self.monthlyRadioMark.image = [UIImage imageNamed:annual ? @"twilight-premium-radio-off" : @"twilight-premium-radio-on"];
    self.annualBorderVeil.hidden = !annual;
    self.annualPlanPlate.layer.borderWidth = annual ? 0.0 : 1.0;
    self.monthlyPlanPlate.layer.borderWidth = annual ? 1.0 : 2.0;
    self.monthlyPlanPlate.layer.borderColor = annual
        ? [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0].CGColor
        : [UIColor colorWithRed:0xC4 / 255.0 green:0x7A / 255.0 blue:0xFF / 255.0 alpha:1.0].CGColor;
}

#pragma mark - Premium status

- (void)reloadPremiumStatusFromFoyer {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        [self applyPremiumFooterSubscribed:NO expiryDisplay:nil];
        return;
    }
    [[TwilightParlorReach shared] fetchParlorFoyerForLedgerMark:ledgerMark completion:^(TwilightParlorFoyerRecord *foyer, NSError *error) {
        if (error || !foyer) {
            [self applyPremiumFooterSubscribed:NO expiryDisplay:nil];
            return;
        }
        NSString *expiry = [self premiumExpiryDisplayFromDay:foyer.premiumUntilDay];
        [self applyPremiumFooterSubscribed:foyer.premiumHeld expiryDisplay:expiry];
    }];
}

- (NSString *)premiumExpiryDisplayFromDay:(NSString *)day {
    if (day.length < 10) {
        return nil;
    }
    NSDateFormatter *input = [[NSDateFormatter alloc] init];
    input.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    input.dateFormat = @"yyyy-MM-dd";
    NSDate *date = [input dateFromString:day];
    if (!date) {
        return nil;
    }
    NSDateFormatter *output = [[NSDateFormatter alloc] init];
    output.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    output.dateFormat = NSLocalizedString(@"yyyy年M月d日", nil);
    return [output stringFromDate:date];
}

- (void)applyPremiumFooterSubscribed:(BOOL)subscribed expiryDisplay:(NSString *)expiryDisplay {
    self.upgradePlate.hidden = subscribed;
    self.subscribedPlate.hidden = !subscribed;
    if (subscribed) {
        NSString *expiry = expiryDisplay.length > 0 ? expiryDisplay : @"—";
        self.subscribedExpiryLabel.text = [NSString stringWithFormat:NSLocalizedString(@"有効期限：%@", nil), expiry];
    }
}

#pragma mark - Actions

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)annualPlanTouched {
    self.chosenPlan = TwilightPremiumPlanKindAnnual;
    [self refreshPlanSelection];
}

- (void)monthlyPlanTouched {
    self.chosenPlan = TwilightPremiumPlanKindMonthly;
    [self refreshPlanSelection];
}

- (void)upgradePlateTouched {
    if (self.purchaseLatch) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        [self presentPremiumAlert:NSLocalizedString(@"アカウント情報の取得に失敗しました。", nil)];
        return;
    }
    self.purchaseLatch = YES;
    self.purchaseVeilActive = YES;
    self.upgradePlate.enabled = NO;
    self.restorePlate.enabled = NO;
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
    }
    [self.moeLoadVeil coverHostView:self.view];
    BOOL annual = self.chosenPlan == TwilightPremiumPlanKindAnnual;
    [TwilightPremiumStore purchaseAnnual:annual completion:^(NSDate *expiry, NSString *errorCode) {
        self.purchaseLatch = NO;
        self.upgradePlate.enabled = YES;
        self.restorePlate.enabled = YES;
        if ([errorCode isEqualToString:@"cancelled"]) {
            [self finishPremiumPurchaseVeil];
            return;
        }
        if (errorCode.length > 0 || !expiry) {
            [self finishPremiumPurchaseVeil];
            [self presentPremiumAlert:[self premiumPurchaseMessageForCode:errorCode]];
            return;
        }
        [self grantPremiumUntilDate:expiry];
    }];
}

- (void)restorePlateTouched {
    if (self.purchaseLatch) {
        return;
    }
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        [self presentPremiumAlert:NSLocalizedString(@"アカウント情報の取得に失敗しました。", nil)];
        return;
    }
    self.purchaseLatch = YES;
    self.purchaseVeilActive = YES;
    self.upgradePlate.enabled = NO;
    self.restorePlate.enabled = NO;
    if (!self.moeLoadVeil) {
        self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
    }
    [self.moeLoadVeil coverHostView:self.view];
    [TwilightPremiumStore restorePurchasesWithCompletion:^(NSDate *expiry, NSString *errorCode) {
        self.purchaseLatch = NO;
        self.upgradePlate.enabled = YES;
        self.restorePlate.enabled = YES;
        if ([errorCode isEqualToString:@"cancelled"]) {
            [self finishPremiumPurchaseVeil];
            return;
        }
        if (errorCode.length > 0 || !expiry) {
            [self finishPremiumPurchaseVeil];
            [self presentPremiumAlert:[self premiumPurchaseMessageForCode:errorCode]];
            return;
        }
        [self grantPremiumUntilDate:expiry];
    }];
}

- (void)syncPremiumFromStore {
    [TwilightPremiumStore currentExpiryWithCompletion:^(NSDate *expiry) {
        if (!expiry) {
            [self reloadPremiumStatusFromFoyer];
            return;
        }
        [self grantPremiumUntilDate:expiry];
    }];
}

- (void)grantPremiumUntilDate:(NSDate *)expiry {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0 || !expiry) {
        if (self.purchaseVeilActive) {
            [self finishPremiumPurchaseVeil];
        }
        [self reloadPremiumStatusFromFoyer];
        return;
    }
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    formatter.timeZone = [NSTimeZone localTimeZone];
    formatter.dateFormat = @"yyyy-MM-dd";
    NSString *untilDay = [formatter stringFromDate:expiry];
    [[TwilightParlorReach shared] grantParlorPremiumForLedgerMark:ledgerMark untilDay:untilDay completion:^(TwilightParlorFoyerRecord *foyer, NSError *error) {
        if (self.purchaseVeilActive) {
            [self finishPremiumPurchaseVeil];
        }
        if (error || !foyer) {
            [self reloadPremiumStatusFromFoyer];
            return;
        }
        NSString *display = [self premiumExpiryDisplayFromDay:foyer.premiumUntilDay];
        [self applyPremiumFooterSubscribed:foyer.premiumHeld expiryDisplay:display];
    }];
}

- (void)finishPremiumPurchaseVeil {
    self.purchaseVeilActive = NO;
    [self.moeLoadVeil liftCover];
}

- (NSString *)premiumPurchaseMessageForCode:(NSString *)code {
    if ([code isEqualToString:@"product_missing"]) {
        return NSLocalizedString(@"サブスクリプションを読み込めませんでした。", nil);
    }
    if ([code isEqualToString:@"pending"]) {
        return NSLocalizedString(@"購入の承認を待っています。", nil);
    }
    if ([code isEqualToString:@"restore_empty"]) {
        return NSLocalizedString(@"復元できる購入が見つかりませんでした。", nil);
    }
    if ([code isEqualToString:@"restore_failed"]) {
        return NSLocalizedString(@"購入を復元できませんでした。しばらくしてからお試しください。", nil);
    }
    return NSLocalizedString(@"購入に失敗しました。しばらくしてからお試しください。", nil);
}

- (void)presentPremiumAlert:(NSString *)message {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

@end
