#import "TwilightCovenantDocumentViewController.h"

@interface TwilightCovenantDocumentViewController ()

@property (nonatomic, assign) TwilightCovenantDocumentKind covenantKind;

@end

@implementation TwilightCovenantDocumentViewController

- (instancetype)initWithCovenantKind:(TwilightCovenantDocumentKind)kind {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _covenantKind = kind;
    }
    return self;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)covenantFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)covenantFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    [self stageTwilightCovenantCanvas];
}

- (NSAttributedString *)covenantAttributedBodyForKind:(TwilightCovenantDocumentKind)kind {
    NSString *plain = [TwilightCovenantCorpus covenantBodyForKind:kind];
    UIColor *bodyColor = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
    UIFont *bodyFont = [self covenantFaceW5:13.0];
    UIFont *emphasisFont = [self covenantFaceW7:13.0];
    NSMutableParagraphStyle *bodyParagraph = [[NSMutableParagraphStyle alloc] init];
    bodyParagraph.lineSpacing = 6.0;
    bodyParagraph.paragraphSpacing = 10.0;

    NSMutableAttributedString *composed = [[NSMutableAttributedString alloc] initWithString:plain attributes:@{
        NSFontAttributeName: bodyFont,
        NSForegroundColorAttributeName: bodyColor,
        NSParagraphStyleAttributeName: bodyParagraph
    }];

    if (kind == TwilightCovenantDocumentKindTerms) {
        NSString *emphasisLine = NSLocalizedString(@"【重要】不適切なコンテンツおよび迷惑・攻撃的なユーザーへの寛容なし", nil);
        NSRange emphasisRange = [plain rangeOfString:emphasisLine];
        if (emphasisRange.location != NSNotFound) {
            [composed addAttribute:NSFontAttributeName value:emphasisFont range:emphasisRange];
        }
    }
    return composed;
}

- (void)stageTwilightCovenantCanvas {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    UILabel *covenantBanner = [[UILabel alloc] init];
    covenantBanner.translatesAutoresizingMaskIntoConstraints = NO;
    covenantBanner.text = [TwilightCovenantCorpus covenantBannerForKind:self.covenantKind];
    covenantBanner.textColor = UIColor.whiteColor;
    covenantBanner.font = [self covenantFaceW7:17.0];
    covenantBanner.textAlignment = NSTextAlignmentCenter;
    covenantBanner.numberOfLines = 1;
    covenantBanner.adjustsFontSizeToFitWidth = YES;
    covenantBanner.minimumScaleFactor = 0.85;

    UIScrollView *covenantScroll = [[UIScrollView alloc] init];
    covenantScroll.translatesAutoresizingMaskIntoConstraints = NO;
    covenantScroll.showsVerticalScrollIndicator = YES;
    covenantScroll.alwaysBounceVertical = YES;

    UILabel *covenantBody = [[UILabel alloc] init];
    covenantBody.translatesAutoresizingMaskIntoConstraints = NO;
    covenantBody.numberOfLines = 0;
    covenantBody.textColor = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
    covenantBody.font = [self covenantFaceW5:13.0];
    covenantBody.attributedText = [self covenantAttributedBodyForKind:self.covenantKind];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:preludeRecall];
    [self.view addSubview:covenantBanner];
    [self.view addSubview:covenantScroll];
    [covenantScroll addSubview:covenantBody];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    NSMutableArray<NSLayoutConstraint *> *rules = [NSMutableArray arrayWithArray:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:safe.topAnchor constant:4.0],

        [covenantBanner.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [covenantBanner.leadingAnchor constraintGreaterThanOrEqualToAnchor:preludeRecall.trailingAnchor constant:12.0],
        [covenantBanner.trailingAnchor constraintLessThanOrEqualToAnchor:self.view.trailingAnchor constant:-16.0],
        [covenantBanner.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],

        [covenantScroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [covenantScroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [covenantScroll.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:16.0],
        [covenantScroll.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [covenantBody.topAnchor constraintEqualToAnchor:covenantScroll.contentLayoutGuide.topAnchor constant:8.0],
        [covenantBody.leadingAnchor constraintEqualToAnchor:covenantScroll.contentLayoutGuide.leadingAnchor constant:16.0],
        [covenantBody.trailingAnchor constraintEqualToAnchor:covenantScroll.contentLayoutGuide.trailingAnchor constant:-16.0],
        [covenantBody.bottomAnchor constraintEqualToAnchor:covenantScroll.contentLayoutGuide.bottomAnchor constant:-32.0],
        [covenantBody.widthAnchor constraintEqualToAnchor:covenantScroll.frameLayoutGuide.widthAnchor constant:-32.0]
    ]];
    [NSLayoutConstraint activateConstraints:rules];
}

- (void)preludeRecallTouched:(UIButton *)sender {
    if (self.navigationController.viewControllers.count > 1) {
        [self.navigationController popViewControllerAnimated:YES];
        return;
    }
    [self dismissViewControllerAnimated:YES completion:nil];
}

@end
