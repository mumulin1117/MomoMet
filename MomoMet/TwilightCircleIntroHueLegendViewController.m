#import "TwilightCircleIntroHueLegendViewController.h"

static UIColor *HueLegendCardTone(void) {
    return [UIColor colorWithRed:0x16 / 255.0 green:0x14 / 255.0 blue:0x1F / 255.0 alpha:1.0];
}

static UIColor *HueLegendMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
}

static UIColor *HueLegendPinkTone(void) {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

static UIColor *HueLegendGreenTone(void) {
    return [UIColor colorWithRed:0x17 / 255.0 green:0xC5 / 255.0 blue:0x96 / 255.0 alpha:1.0];
}

static UIColor *HueLegendYellowTone(void) {
    return [UIColor colorWithRed:0xFF / 255.0 green:0xC4 / 255.0 blue:0x00 / 255.0 alpha:1.0];
}

static UIColor *HueLegendRedTone(void) {
    return [UIColor colorWithRed:0xFF / 255.0 green:0x4B / 255.0 blue:0x55 / 255.0 alpha:1.0];
}

@implementation TwilightCircleIntroHueLegendViewController

+ (void)presentOverViewController:(UIViewController *)host {
    if (!host || host.presentedViewController) {
        return;
    }
    TwilightCircleIntroHueLegendViewController *sheet = [[TwilightCircleIntroHueLegendViewController alloc] init];
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    sheet.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [host presentViewController:sheet animated:YES completion:nil];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)faceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)faceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;

    UIView *veil = [[UIView alloc] init];
    veil.translatesAutoresizingMaskIntoConstraints = NO;
    veil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];

    UIView *card = [[UIView alloc] init];
    card.translatesAutoresizingMaskIntoConstraints = NO;
    card.backgroundColor = HueLegendCardTone();
    card.layer.cornerRadius = 24.0;
    card.clipsToBounds = YES;

    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    titleLabel.text = NSLocalizedString(@"友だちの色分け", nil);
    titleLabel.textColor = UIColor.whiteColor;
    titleLabel.font = [self faceW7:22.0];

    UIStackView *hueStack = [[UIStackView alloc] init];
    hueStack.translatesAutoresizingMaskIntoConstraints = NO;
    hueStack.axis = UILayoutConstraintAxisVertical;
    hueStack.spacing = 18.0;
    [hueStack addArrangedSubview:[self hueRowWithTitle:NSLocalizedString(@"緑", nil)
                                                 color:HueLegendGreenTone()
                                                  body:NSLocalizedString(@"あなたを通じて他の友だちにつながれます。\n優先的に紹介されます。", nil)]];
    [hueStack addArrangedSubview:[self hueRowWithTitle:NSLocalizedString(@"黄", nil)
                                                 color:HueLegendYellowTone()
                                                  body:NSLocalizedString(@"あなたを通じて友だちにつながれますが、\nほかのつながりがある場合はそちらが優先されます。", nil)]];
    [hueStack addArrangedSubview:[self hueRowWithTitle:NSLocalizedString(@"赤", nil)
                                                 color:HueLegendRedTone()
                                                  body:NSLocalizedString(@"あなたを通じて友だちにはつながれません。", nil)]];

    UIView *divider = [[UIView alloc] init];
    divider.translatesAutoresizingMaskIntoConstraints = NO;
    divider.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.12];

    UILabel *footnote = [[UILabel alloc] init];
    footnote.translatesAutoresizingMaskIntoConstraints = NO;
    footnote.text = NSLocalizedString(@"選んだ色は友だちには表示されません。", nil);
    footnote.textColor = HueLegendMutedTone();
    footnote.font = [self faceW5:13.0];
    footnote.textAlignment = NSTextAlignmentCenter;
    footnote.numberOfLines = 0;

    UIButton *confirmPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    confirmPlate.translatesAutoresizingMaskIntoConstraints = NO;
    confirmPlate.backgroundColor = HueLegendPinkTone();
    confirmPlate.layer.cornerRadius = 14.0;
    [confirmPlate setTitle:NSLocalizedString(@"わかりました", nil) forState:UIControlStateNormal];
    [confirmPlate setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
    confirmPlate.titleLabel.font = [self faceW7:16.0];
    [confirmPlate addTarget:self action:@selector(dismissLegend) forControlEvents:UIControlEventTouchUpInside];

    UIButton *closePlate = [UIButton buttonWithType:UIButtonTypeCustom];
    closePlate.translatesAutoresizingMaskIntoConstraints = NO;
    [closePlate setImage:[UIImage imageNamed:@"twilight-intro-quota-close"] forState:UIControlStateNormal];
    closePlate.accessibilityLabel = NSLocalizedString(@"閉じる", nil);
    [closePlate addTarget:self action:@selector(dismissLegend) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:veil];
    [self.view addSubview:card];
    [self attachOrnamentClusterToCard:card];
    [card addSubview:titleLabel];
    [card addSubview:hueStack];
    [card addSubview:divider];
    [card addSubview:footnote];
    [card addSubview:confirmPlate];
    [self.view addSubview:closePlate];

    [NSLayoutConstraint activateConstraints:@[
        [veil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [veil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [veil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [veil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [card.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:28.0],
        [card.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-28.0],
        [card.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor constant:-28.0],

        [titleLabel.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:22.0],
        [titleLabel.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-22.0],
        [titleLabel.topAnchor constraintEqualToAnchor:card.topAnchor constant:28.0],

        [hueStack.leadingAnchor constraintEqualToAnchor:titleLabel.leadingAnchor],
        [hueStack.trailingAnchor constraintEqualToAnchor:titleLabel.trailingAnchor],
        [hueStack.topAnchor constraintEqualToAnchor:titleLabel.bottomAnchor constant:22.0],

        [divider.leadingAnchor constraintEqualToAnchor:titleLabel.leadingAnchor],
        [divider.trailingAnchor constraintEqualToAnchor:titleLabel.trailingAnchor],
        [divider.topAnchor constraintEqualToAnchor:hueStack.bottomAnchor constant:18.0],
        [divider.heightAnchor constraintEqualToConstant:1.0],

        [footnote.leadingAnchor constraintEqualToAnchor:titleLabel.leadingAnchor],
        [footnote.trailingAnchor constraintEqualToAnchor:titleLabel.trailingAnchor],
        [footnote.topAnchor constraintEqualToAnchor:divider.bottomAnchor constant:16.0],

        [confirmPlate.leadingAnchor constraintEqualToAnchor:titleLabel.leadingAnchor],
        [confirmPlate.trailingAnchor constraintEqualToAnchor:titleLabel.trailingAnchor],
        [confirmPlate.topAnchor constraintEqualToAnchor:footnote.bottomAnchor constant:18.0],
        [confirmPlate.bottomAnchor constraintEqualToAnchor:card.bottomAnchor constant:-22.0],
        [confirmPlate.heightAnchor constraintEqualToConstant:50.0],

        [closePlate.topAnchor constraintEqualToAnchor:card.bottomAnchor constant:18.0],
        [closePlate.centerXAnchor constraintEqualToAnchor:card.centerXAnchor],
        [closePlate.widthAnchor constraintEqualToConstant:30.0],
        [closePlate.heightAnchor constraintEqualToConstant:30.0]
    ]];
}

- (void)attachOrnamentClusterToCard:(UIView *)card {
    UIView *cluster = [[UIView alloc] init];
    cluster.translatesAutoresizingMaskIntoConstraints = NO;
    cluster.userInteractionEnabled = NO;
    [self.view addSubview:cluster];

    UIImageView *heart = [self symbolNamed:@"heart.fill" pointSize:28.0 color:HueLegendPinkTone()];
    UIImageView *cyanStar = [self symbolNamed:@"star" pointSize:20.0 color:[UIColor colorWithRed:0x3D / 255.0 green:0xE0 / 255.0 blue:0xFF / 255.0 alpha:1.0]];
    UIImageView *yellowStar = [self symbolNamed:@"star.fill" pointSize:14.0 color:HueLegendYellowTone()];
    UIImageView *violetStar = [self symbolNamed:@"star.fill" pointSize:10.0 color:[UIColor colorWithRed:0xB7 / 255.0 green:0x7D / 255.0 blue:0xFF / 255.0 alpha:1.0]];

    [cluster addSubview:heart];
    [cluster addSubview:cyanStar];
    [cluster addSubview:yellowStar];
    [cluster addSubview:violetStar];

    [NSLayoutConstraint activateConstraints:@[
        [cluster.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:8.0],
        [cluster.bottomAnchor constraintEqualToAnchor:card.topAnchor constant:10.0],
        [cluster.widthAnchor constraintEqualToConstant:92.0],
        [cluster.heightAnchor constraintEqualToConstant:56.0],

        [heart.leadingAnchor constraintEqualToAnchor:cluster.leadingAnchor],
        [heart.bottomAnchor constraintEqualToAnchor:cluster.bottomAnchor constant:-2.0],

        [cyanStar.leadingAnchor constraintEqualToAnchor:heart.trailingAnchor constant:2.0],
        [cyanStar.topAnchor constraintEqualToAnchor:cluster.topAnchor],

        [yellowStar.leadingAnchor constraintEqualToAnchor:cyanStar.trailingAnchor constant:-2.0],
        [yellowStar.topAnchor constraintEqualToAnchor:cyanStar.bottomAnchor constant:-2.0],

        [violetStar.leadingAnchor constraintEqualToAnchor:heart.leadingAnchor constant:22.0],
        [violetStar.bottomAnchor constraintEqualToAnchor:heart.topAnchor constant:4.0]
    ]];
}

- (UIImageView *)symbolNamed:(NSString *)name pointSize:(CGFloat)pointSize color:(UIColor *)color {
    UIImageSymbolConfiguration *config = [UIImageSymbolConfiguration configurationWithPointSize:pointSize weight:UIImageSymbolWeightRegular];
    UIImageView *mark = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:name withConfiguration:config]];
    mark.translatesAutoresizingMaskIntoConstraints = NO;
    mark.tintColor = color;
    mark.contentMode = UIViewContentModeScaleAspectFit;
    return mark;
}

- (UIView *)hueRowWithTitle:(NSString *)title color:(UIColor *)color body:(NSString *)body {
    UIView *row = [[UIView alloc] init];
    row.translatesAutoresizingMaskIntoConstraints = NO;

    UIView *dot = [[UIView alloc] init];
    dot.translatesAutoresizingMaskIntoConstraints = NO;
    dot.backgroundColor = color;
    dot.layer.cornerRadius = 5.0;

    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    titleLabel.text = title;
    titleLabel.textColor = color;
    titleLabel.font = [self faceW7:16.0];

    UILabel *bodyLabel = [[UILabel alloc] init];
    bodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
    bodyLabel.numberOfLines = 0;
    bodyLabel.textColor = HueLegendMutedTone();
    NSMutableParagraphStyle *paragraph = [[NSMutableParagraphStyle alloc] init];
    paragraph.lineSpacing = 4.0;
    bodyLabel.attributedText = [[NSAttributedString alloc] initWithString:body attributes:@{
        NSFontAttributeName: [self faceW5:13.0],
        NSForegroundColorAttributeName: HueLegendMutedTone(),
        NSParagraphStyleAttributeName: paragraph
    }];

    [row addSubview:dot];
    [row addSubview:titleLabel];
    [row addSubview:bodyLabel];

    [NSLayoutConstraint activateConstraints:@[
        [dot.leadingAnchor constraintEqualToAnchor:row.leadingAnchor],
        [dot.topAnchor constraintEqualToAnchor:row.topAnchor constant:5.0],
        [dot.widthAnchor constraintEqualToConstant:10.0],
        [dot.heightAnchor constraintEqualToConstant:10.0],

        [titleLabel.leadingAnchor constraintEqualToAnchor:dot.trailingAnchor constant:10.0],
        [titleLabel.trailingAnchor constraintEqualToAnchor:row.trailingAnchor],
        [titleLabel.centerYAnchor constraintEqualToAnchor:dot.centerYAnchor],

        [bodyLabel.leadingAnchor constraintEqualToAnchor:titleLabel.leadingAnchor],
        [bodyLabel.trailingAnchor constraintEqualToAnchor:row.trailingAnchor],
        [bodyLabel.topAnchor constraintEqualToAnchor:titleLabel.bottomAnchor constant:6.0],
        [bodyLabel.bottomAnchor constraintEqualToAnchor:row.bottomAnchor]
    ]];
    return row;
}

- (void)dismissLegend {
    [self dismissViewControllerAnimated:YES completion:nil];
}

@end
