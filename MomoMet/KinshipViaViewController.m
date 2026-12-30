#import "KinshipViaViewController.h"
#import "TwilightFlowScrollStage.h"

@interface KinshipViaViewController ()
@property (nonatomic, strong) TwilightFlowScrollStage *flowStage;
@end

@implementation KinshipViaViewController

- (UIFont *)kinshipFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)kinshipFaceW5:(CGFloat)size {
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
    [self stageKinshipViaCanvas];
}

#pragma mark - Composition

- (void)stageKinshipViaCanvas {
    self.flowStage = [[TwilightFlowScrollStage alloc] init];
    [self.flowStage installInHostView:self.view];

    UIColor *pinkTone = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    UIColor *panelTone = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    UIColor *hintTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
    UIColor *bodyTone = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
    CGFloat plateInset = 24.0;

    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    UILabel *viaBanner = [[UILabel alloc] init];
    viaBanner.translatesAutoresizingMaskIntoConstraints = NO;
    viaBanner.text = NSLocalizedString(@"友だち経由", nil);
    viaBanner.textColor = UIColor.whiteColor;
    viaBanner.font = [self kinshipFaceW7:17.0];
    viaBanner.textAlignment = NSTextAlignmentCenter;

    UIView *viaBriefCard = [[UIView alloc] init];
    viaBriefCard.translatesAutoresizingMaskIntoConstraints = NO;
    viaBriefCard.backgroundColor = panelTone;
    viaBriefCard.layer.cornerRadius = 20.0;
    viaBriefCard.layer.borderWidth = 1.5;
    viaBriefCard.layer.borderColor = pinkTone.CGColor;
    viaBriefCard.clipsToBounds = YES;

    UIImageView *viaSparkSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"kinship-via-spark-seal"]];
    viaSparkSeal.translatesAutoresizingMaskIntoConstraints = NO;
    viaSparkSeal.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *viaCardHeading = [[UILabel alloc] init];
    viaCardHeading.translatesAutoresizingMaskIntoConstraints = NO;
    viaCardHeading.text = NSLocalizedString(@"友だち経由", nil);
    viaCardHeading.textColor = pinkTone;
    viaCardHeading.font = [self kinshipFaceW7:16.0];

    UILabel *viaCardBody = [[UILabel alloc] init];
    viaCardBody.translatesAutoresizingMaskIntoConstraints = NO;
    viaCardBody.numberOfLines = 0;
    NSString *viaCopy = NSLocalizedString(@"友だちはそれぞれ、あなたの違う一面を知っています。特定の友だちに紐づいたプロンプトは、その友だち経由で、あなたを見つけた人にだけ表示されます。つまり、その輪の、中だけに見せる、少し特別なあなたです。友だち１人につき、最大２件まで追加できます。", nil);
    NSMutableParagraphStyle *viaParagraph = [[NSMutableParagraphStyle alloc] init];
    viaParagraph.lineSpacing = 6.0;
    viaCardBody.attributedText = [[NSAttributedString alloc] initWithString:viaCopy attributes:@{
        NSFontAttributeName: [self kinshipFaceW5:13.0],
        NSForegroundColorAttributeName: bodyTone,
        NSParagraphStyleAttributeName: viaParagraph
    }];

    UILabel *viaEmptyHint = [[UILabel alloc] init];
    viaEmptyHint.translatesAutoresizingMaskIntoConstraints = NO;
    viaEmptyHint.numberOfLines = 0;
    viaEmptyHint.textAlignment = NSTextAlignmentCenter;
    NSString *hintCopy = NSLocalizedString(@"「友だち経由」のプロンプトを作るには、\n先に友だちを追加してください。", nil);
    NSMutableParagraphStyle *hintParagraph = [[NSMutableParagraphStyle alloc] init];
    hintParagraph.lineSpacing = 4.0;
    hintParagraph.alignment = NSTextAlignmentCenter;
    viaEmptyHint.attributedText = [[NSAttributedString alloc] initWithString:hintCopy attributes:@{
        NSFontAttributeName: [self kinshipFaceW5:13.0],
        NSForegroundColorAttributeName: hintTone,
        NSParagraphStyleAttributeName: hintParagraph
    }];

    [viaBriefCard addSubview:viaSparkSeal];
    [viaBriefCard addSubview:viaCardHeading];
    [viaBriefCard addSubview:viaCardBody];

    [self.flowStage.canvas addSubview:twilightVeil];
    [self.flowStage.canvas addSubview:preludeRecall];
    [self.flowStage.canvas addSubview:viaBanner];
    [self.flowStage.canvas addSubview:viaBriefCard];
    [self.flowStage.canvas addSubview:viaEmptyHint];

    UILayoutGuide *twilightSafe = self.flowStage.safeGuide;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.flowStage.canvas.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.flowStage.canvas.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:twilightSafe.topAnchor constant:12.0],
        [preludeRecall.widthAnchor constraintEqualToConstant:28.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:28.0],

        [viaBanner.centerXAnchor constraintEqualToAnchor:self.flowStage.canvas.centerXAnchor],
        [viaBanner.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],
        [viaBanner.leadingAnchor constraintGreaterThanOrEqualToAnchor:preludeRecall.trailingAnchor constant:8.0],
        [viaBanner.trailingAnchor constraintLessThanOrEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-15.0],

        [viaBriefCard.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [viaBriefCard.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [viaBriefCard.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:40.0],

        [viaSparkSeal.leadingAnchor constraintEqualToAnchor:viaBriefCard.leadingAnchor constant:18.0],
        [viaSparkSeal.topAnchor constraintEqualToAnchor:viaBriefCard.topAnchor constant:18.0],
        [viaSparkSeal.widthAnchor constraintEqualToConstant:48.0],
        [viaSparkSeal.heightAnchor constraintEqualToConstant:48.0],

        [viaCardHeading.leadingAnchor constraintEqualToAnchor:viaSparkSeal.trailingAnchor constant:12.0],
        [viaCardHeading.trailingAnchor constraintLessThanOrEqualToAnchor:viaBriefCard.trailingAnchor constant:-18.0],
        [viaCardHeading.centerYAnchor constraintEqualToAnchor:viaSparkSeal.centerYAnchor],

        [viaCardBody.leadingAnchor constraintEqualToAnchor:viaBriefCard.leadingAnchor constant:18.0],
        [viaCardBody.trailingAnchor constraintEqualToAnchor:viaBriefCard.trailingAnchor constant:-18.0],
        [viaCardBody.topAnchor constraintEqualToAnchor:viaSparkSeal.bottomAnchor constant:16.0],
        [viaCardBody.bottomAnchor constraintEqualToAnchor:viaBriefCard.bottomAnchor constant:-20.0],

        [viaEmptyHint.leadingAnchor constraintEqualToAnchor:self.flowStage.canvas.leadingAnchor constant:plateInset],
        [viaEmptyHint.trailingAnchor constraintEqualToAnchor:self.flowStage.canvas.trailingAnchor constant:-plateInset],
        [viaEmptyHint.topAnchor constraintEqualToAnchor:viaBriefCard.bottomAnchor constant:32.0],
        [twilightSafe.bottomAnchor constraintGreaterThanOrEqualToAnchor:viaEmptyHint.bottomAnchor constant:24.0]
    ]];
}

#pragma mark - Interaction

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

@end
