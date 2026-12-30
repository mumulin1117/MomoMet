#import "TwilightParlorLedgerViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorAboutRecord.h"
#import "TwilightParlorLedgerCopy.h"
#import "TwilightBlankEditing.h"

typedef NS_ENUM(NSInteger, TwilightParlorLedgerChoiceField) {
    TwilightParlorLedgerChoiceFieldHaven,
    TwilightParlorLedgerChoiceFieldKinship,
    TwilightParlorLedgerChoiceFieldAffinity,
    TwilightParlorLedgerChoiceFieldRhythm,
    TwilightParlorLedgerChoiceFieldCreed
};

@interface TwilightParlorLedgerViewController () <UITextViewDelegate, UITextFieldDelegate, UITableViewDelegate, UITableViewDataSource>

@property (nonatomic, strong) UIScrollView *ledgerScroll;
@property (nonatomic, strong) UIView *ledgerCanvas;
@property (nonatomic, strong) UITextView *echoDraft;
@property (nonatomic, strong) UILabel *echoPlaceholderMark;
@property (nonatomic, strong) UITextField *parlorNameDraft;
@property (nonatomic, strong) UITextField *ageDraft;
@property (nonatomic, strong) UILabel *havenValueLabel;
@property (nonatomic, strong) UIView *havenLanePlate;
@property (nonatomic, strong) UIView *kinshipLanePlate;
@property (nonatomic, strong) UIView *affinityLanePlate;
@property (nonatomic, strong) UIView *rhythmLanePlate;
@property (nonatomic, strong) UIView *creedLanePlate;
@property (nonatomic, strong) UIView *ledgerPickerVeil;
@property (nonatomic, strong) UIView *ledgerPickerPlate;
@property (nonatomic, strong) UILabel *ledgerPickerTitleLabel;
@property (nonatomic, strong) UITableView *ledgerPickerTable;
@property (nonatomic, strong) NSLayoutConstraint *ledgerPickerHeightConstraint;
@property (nonatomic, assign) TwilightParlorLedgerChoiceField activeLedgerChoiceField;
@property (nonatomic, strong) UILabel *kinshipValueLabel;
@property (nonatomic, strong) UILabel *affinityValueLabel;
@property (nonatomic, strong) UILabel *rhythmValueLabel;
@property (nonatomic, strong) UILabel *creedValueLabel;
@property (nonatomic, strong) TwilightParlorAboutRecord *activeAboutRecord;
@property (nonatomic, assign) BOOL aboutBindingLatch;

@end

@implementation TwilightParlorLedgerViewController

- (UIColor *)ledgerMutedTone {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
}

- (UIColor *)ledgerCardTone {
    return [UIColor colorWithRed:0x0D / 255.0 green:0x0C / 255.0 blue:0x13 / 255.0 alpha:1.0];
}

- (UIColor *)ledgerBorderTone {
    return [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
}

- (BOOL)ledgerUsesLatinFace {
    NSString *language = NSLocale.preferredLanguages.firstObject ?: @"";
    return [language hasPrefix:@"en"];
}

- (UIFont *)ledgerFaceW7:(CGFloat)size {
    if ([self ledgerUsesLatinFace]) {
        return [UIFont systemFontOfSize:size weight:UIFontWeightBold];
    }
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)ledgerFaceW5:(CGFloat)size {
    if ([self ledgerUsesLatinFace]) {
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
    [self stageTwilightParlorLedger];
    [self stageLedgerChoicePicker];
    [self installTwilightBlankDismissEditing];
    [self installTwilightBlankDismissEditingOnView:self.ledgerScroll];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self reloadParlorAboutFromReach];
}

#pragma mark - Composition

- (void)stageTwilightParlorLedger {
    CGFloat plateInset = 15.0;
    UIColor *muted = [self ledgerMutedTone];

    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    UILabel *ledgerBanner = [[UILabel alloc] init];
    ledgerBanner.translatesAutoresizingMaskIntoConstraints = NO;
    ledgerBanner.text = NSLocalizedString(@"あなたについて", nil);
    ledgerBanner.textColor = UIColor.whiteColor;
    ledgerBanner.font = [self ledgerFaceW7:17.0];
    ledgerBanner.textAlignment = NSTextAlignmentCenter;

    UILabel *ledgerWhisper = [[UILabel alloc] init];
    ledgerWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    ledgerWhisper.numberOfLines = 0;
    ledgerWhisper.textColor = muted;
    ledgerWhisper.font = [self ledgerFaceW5:14.0];
    NSMutableParagraphStyle *whisperParagraph = [[NSMutableParagraphStyle alloc] init];
    whisperParagraph.lineSpacing = 4.0;
    ledgerWhisper.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"MomoMetがあなたに合う相手を表示するために使います。変更内容は自動で保存されます。", nil) attributes:@{
        NSFontAttributeName: [self ledgerFaceW5:14.0],
        NSForegroundColorAttributeName: muted,
        NSParagraphStyleAttributeName: whisperParagraph
    }];

    UILabel *basicHeading = [self ledgerSectionHeading:NSLocalizedString(@"基本情報", nil)];
    UIView *basicCard = [self ledgerOutlinedPlate];
    UITextField *nameField = nil;
    UIView *nameLane = [self ledgerValueLaneWithCaption:NSLocalizedString(@"名前", nil)
                                                 value:@""
                                          showsChevron:NO
                                         valueEditable:YES
                                    editableValueField:&nameField
                                          keyboardType:UIKeyboardTypeDefault];
    self.parlorNameDraft = nameField;
    self.parlorNameDraft.delegate = self;
    UIView *nameRule = [self ledgerHorizontalRule];
    UITextField *ageField = nil;
    UIView *ageLane = [self ledgerValueLaneWithCaption:NSLocalizedString(@"年齢", nil)
                                                 value:@""
                                          showsChevron:NO
                                         valueEditable:YES
                                    editableValueField:&ageField
                                          keyboardType:UIKeyboardTypeNumberPad];
    self.ageDraft = ageField;
    self.ageDraft.delegate = self;
    UILabel *havenLabel = nil;
    UIView *havenLane = [self ledgerValueLaneWithCaption:NSLocalizedString(@"都市", nil)
                                                   value:@""
                                            showsChevron:YES
                                           valueEditable:NO
                                              valueLabel:&havenLabel];
    self.havenValueLabel = havenLabel;
    self.havenLanePlate = havenLane;
    [self ledgerArmLaneTap:self.havenLanePlate action:@selector(havenLaneTouched)];
    UIView *ageCityLane = [self ledgerSplitLaneWithLeft:ageLane right:havenLane leftWidthFraction:0.44];
    UIView *ageCityRule = [self ledgerHorizontalRule];
    UILabel *kinshipLabel = nil;
    UILabel *affinityLabel = nil;
    UIView *kinshipHalf = [self ledgerValueLaneWithCaption:NSLocalizedString(@"性別", nil)
                                                     value:@""
                                              showsChevron:YES
                                             valueEditable:NO
                                                valueLabel:&kinshipLabel];
    UIView *affinityHalf = [self ledgerValueLaneWithCaption:NSLocalizedString(@"興味のある相手", nil)
                                                      value:@""
                                               showsChevron:YES
                                              valueEditable:NO
                                                 valueLabel:&affinityLabel];
    self.kinshipValueLabel = kinshipLabel;
    self.affinityValueLabel = affinityLabel;
    self.kinshipLanePlate = kinshipHalf;
    self.affinityLanePlate = affinityHalf;
    [self ledgerArmLaneTap:self.kinshipLanePlate action:@selector(kinshipLaneTouched)];
    [self ledgerArmLaneTap:self.affinityLanePlate action:@selector(affinityLaneTouched)];
    UIView *kinshipLane = [self ledgerSplitLaneWithLeft:kinshipHalf right:affinityHalf leftWidthFraction:0.57];
    UIView *kinshipRule = [self ledgerHorizontalRule];
    UILabel *rhythmLabel = nil;
    UIView *rhythmLane = [self ledgerValueLaneWithCaption:NSLocalizedString(@"普段していること", nil)
                                                    value:@""
                                             showsChevron:YES
                                            valueEditable:NO
                                               valueLabel:&rhythmLabel];
    self.rhythmValueLabel = rhythmLabel;
    self.rhythmLanePlate = rhythmLane;
    [self ledgerArmLaneTap:self.rhythmLanePlate action:@selector(rhythmLaneTouched)];

    for (UIView *piece in @[nameLane, nameRule, ageCityLane, ageCityRule, kinshipLane, kinshipRule, rhythmLane]) {
        [basicCard addSubview:piece];
    }
    [NSLayoutConstraint activateConstraints:@[
        [nameLane.leadingAnchor constraintEqualToAnchor:basicCard.leadingAnchor],
        [nameLane.trailingAnchor constraintEqualToAnchor:basicCard.trailingAnchor],
        [nameLane.topAnchor constraintEqualToAnchor:basicCard.topAnchor],
        [nameLane.heightAnchor constraintEqualToConstant:78.0],

        [nameRule.leadingAnchor constraintEqualToAnchor:basicCard.leadingAnchor],
        [nameRule.trailingAnchor constraintEqualToAnchor:basicCard.trailingAnchor],
        [nameRule.topAnchor constraintEqualToAnchor:nameLane.bottomAnchor],
        [nameRule.heightAnchor constraintEqualToConstant:1.0],

        [ageCityLane.leadingAnchor constraintEqualToAnchor:basicCard.leadingAnchor],
        [ageCityLane.trailingAnchor constraintEqualToAnchor:basicCard.trailingAnchor],
        [ageCityLane.topAnchor constraintEqualToAnchor:nameRule.bottomAnchor],
        [ageCityLane.heightAnchor constraintEqualToConstant:78.0],

        [ageCityRule.leadingAnchor constraintEqualToAnchor:basicCard.leadingAnchor],
        [ageCityRule.trailingAnchor constraintEqualToAnchor:basicCard.trailingAnchor],
        [ageCityRule.topAnchor constraintEqualToAnchor:ageCityLane.bottomAnchor],
        [ageCityRule.heightAnchor constraintEqualToConstant:1.0],

        [kinshipLane.leadingAnchor constraintEqualToAnchor:basicCard.leadingAnchor],
        [kinshipLane.trailingAnchor constraintEqualToAnchor:basicCard.trailingAnchor],
        [kinshipLane.topAnchor constraintEqualToAnchor:ageCityRule.bottomAnchor],
        [kinshipLane.heightAnchor constraintEqualToConstant:78.0],

        [kinshipRule.leadingAnchor constraintEqualToAnchor:basicCard.leadingAnchor],
        [kinshipRule.trailingAnchor constraintEqualToAnchor:basicCard.trailingAnchor],
        [kinshipRule.topAnchor constraintEqualToAnchor:kinshipLane.bottomAnchor],
        [kinshipRule.heightAnchor constraintEqualToConstant:1.0],

        [rhythmLane.leadingAnchor constraintEqualToAnchor:basicCard.leadingAnchor],
        [rhythmLane.trailingAnchor constraintEqualToAnchor:basicCard.trailingAnchor],
        [rhythmLane.topAnchor constraintEqualToAnchor:kinshipRule.bottomAnchor],
        [rhythmLane.heightAnchor constraintEqualToConstant:78.0],
        [rhythmLane.bottomAnchor constraintEqualToAnchor:basicCard.bottomAnchor]
    ]];

    UILabel *echoHeading = [self ledgerSectionHeading:NSLocalizedString(@"自己紹介", nil)];
    UIView *echoCard = [self ledgerOutlinedPlate];
    self.echoDraft = [[UITextView alloc] init];
    self.echoDraft.translatesAutoresizingMaskIntoConstraints = NO;
    self.echoDraft.backgroundColor = UIColor.clearColor;
    self.echoDraft.textColor = UIColor.whiteColor;
    self.echoDraft.font = [self ledgerFaceW5:12.0];
    self.echoDraft.tintColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    self.echoDraft.delegate = self;
    self.echoDraft.scrollEnabled = NO;
    self.echoDraft.textContainerInset = UIEdgeInsetsMake(17.0, 0.0, 16.0, 0.0);
    self.echoDraft.textContainer.lineFragmentPadding = 0.0;
    self.echoDraft.keyboardAppearance = UIKeyboardAppearanceDark;

    self.echoPlaceholderMark = [[UILabel alloc] init];
    self.echoPlaceholderMark.translatesAutoresizingMaskIntoConstraints = NO;
    self.echoPlaceholderMark.numberOfLines = 0;
    self.echoPlaceholderMark.userInteractionEnabled = NO;
    NSMutableParagraphStyle *echoParagraph = [[NSMutableParagraphStyle alloc] init];
    echoParagraph.lineSpacing = 5.0;
    self.echoPlaceholderMark.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"任意：好きなこと、笑ってしまうこと、どんな出会いを求めているかなど…", nil) attributes:@{
        NSFontAttributeName: [self ledgerFaceW5:12.0],
        NSForegroundColorAttributeName: muted,
        NSParagraphStyleAttributeName: echoParagraph
    }];
    [echoCard addSubview:self.echoDraft];
    [echoCard addSubview:self.echoPlaceholderMark];

    UILabel *creedHeading = [self ledgerSectionHeading:NSLocalizedString(@"宗教", nil)];
    UIView *creedCard = [self ledgerOutlinedPlate];
    UILabel *creedLabel = nil;
    UIView *creedLane = [self ledgerValueLaneWithCaption:NSLocalizedString(@"宗教的アイデンティティ", nil)
                                                   value:@""
                                            showsChevron:YES
                                           valueEditable:NO
                                              valueLabel:&creedLabel];
    self.creedValueLabel = creedLabel;
    self.creedLanePlate = creedLane;
    [self ledgerArmLaneTap:self.creedLanePlate action:@selector(creedLaneTouched)];
    [creedCard addSubview:creedLane];
    [NSLayoutConstraint activateConstraints:@[
        [creedLane.leadingAnchor constraintEqualToAnchor:creedCard.leadingAnchor],
        [creedLane.trailingAnchor constraintEqualToAnchor:creedCard.trailingAnchor],
        [creedLane.topAnchor constraintEqualToAnchor:creedCard.topAnchor],
        [creedLane.heightAnchor constraintEqualToConstant:78.0],
        [creedLane.bottomAnchor constraintEqualToAnchor:creedCard.bottomAnchor]
    ]];

    UILabel *creedWhisper = [[UILabel alloc] init];
    creedWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    creedWhisper.numberOfLines = 0;
    creedWhisper.text = NSLocalizedString(@"宗教的アイデンティティは他の人には表示されません。", nil);
    creedWhisper.textColor = muted;
    creedWhisper.font = [self ledgerFaceW7:12.0];

    UIButton *ledgerSealPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    ledgerSealPlate.translatesAutoresizingMaskIntoConstraints = NO;
    ledgerSealPlate.backgroundColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    ledgerSealPlate.layer.cornerRadius = 8.0;
    [ledgerSealPlate setTitle:NSLocalizedString(@"保存", nil) forState:UIControlStateNormal];
    [ledgerSealPlate setTitleColor:[UIColor colorWithWhite:0.04 alpha:1.0] forState:UIControlStateNormal];
    ledgerSealPlate.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [ledgerSealPlate addTarget:self action:@selector(ledgerSealTouched) forControlEvents:UIControlEventTouchUpInside];

    self.ledgerScroll = [[UIScrollView alloc] init];
    self.ledgerScroll.translatesAutoresizingMaskIntoConstraints = NO;
    self.ledgerScroll.showsVerticalScrollIndicator = NO;
    self.ledgerScroll.alwaysBounceVertical = YES;
    self.ledgerScroll.backgroundColor = UIColor.clearColor;

    self.ledgerCanvas = [[UIView alloc] init];
    self.ledgerCanvas.translatesAutoresizingMaskIntoConstraints = NO;
    self.ledgerCanvas.backgroundColor = UIColor.clearColor;

    [self.view addSubview:twilightVeil];
    [self.view addSubview:preludeRecall];
    [self.view addSubview:ledgerBanner];
    [self.view addSubview:self.ledgerScroll];
    [self.ledgerScroll addSubview:self.ledgerCanvas];

    [self.ledgerCanvas addSubview:ledgerWhisper];
    [self.ledgerCanvas addSubview:basicHeading];
    [self.ledgerCanvas addSubview:basicCard];
    [self.ledgerCanvas addSubview:echoHeading];
    [self.ledgerCanvas addSubview:echoCard];
    [self.ledgerCanvas addSubview:creedHeading];
    [self.ledgerCanvas addSubview:creedCard];
    [self.ledgerCanvas addSubview:creedWhisper];
    [self.ledgerCanvas addSubview:ledgerSealPlate];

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

        [ledgerBanner.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [ledgerBanner.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],
        [ledgerBanner.leadingAnchor constraintGreaterThanOrEqualToAnchor:preludeRecall.trailingAnchor constant:8.0],
        [ledgerBanner.trailingAnchor constraintLessThanOrEqualToAnchor:self.view.trailingAnchor constant:-plateInset],

        [self.ledgerScroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.ledgerScroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.ledgerScroll.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:14.0],
        [self.ledgerScroll.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.ledgerCanvas.leadingAnchor constraintEqualToAnchor:self.ledgerScroll.contentLayoutGuide.leadingAnchor],
        [self.ledgerCanvas.trailingAnchor constraintEqualToAnchor:self.ledgerScroll.contentLayoutGuide.trailingAnchor],
        [self.ledgerCanvas.topAnchor constraintEqualToAnchor:self.ledgerScroll.contentLayoutGuide.topAnchor],
        [self.ledgerCanvas.bottomAnchor constraintEqualToAnchor:self.ledgerScroll.contentLayoutGuide.bottomAnchor],
        [self.ledgerCanvas.widthAnchor constraintEqualToAnchor:self.ledgerScroll.frameLayoutGuide.widthAnchor],

        [ledgerWhisper.leadingAnchor constraintEqualToAnchor:self.ledgerCanvas.leadingAnchor constant:plateInset],
        [ledgerWhisper.trailingAnchor constraintEqualToAnchor:self.ledgerCanvas.trailingAnchor constant:-plateInset],
        [ledgerWhisper.topAnchor constraintEqualToAnchor:self.ledgerCanvas.topAnchor],

        [basicHeading.leadingAnchor constraintEqualToAnchor:self.ledgerCanvas.leadingAnchor constant:plateInset],
        [basicHeading.trailingAnchor constraintEqualToAnchor:self.ledgerCanvas.trailingAnchor constant:-plateInset],
        [basicHeading.topAnchor constraintEqualToAnchor:ledgerWhisper.bottomAnchor constant:18.0],

        [basicCard.leadingAnchor constraintEqualToAnchor:self.ledgerCanvas.leadingAnchor constant:plateInset],
        [basicCard.trailingAnchor constraintEqualToAnchor:self.ledgerCanvas.trailingAnchor constant:-plateInset],
        [basicCard.topAnchor constraintEqualToAnchor:basicHeading.bottomAnchor constant:14.0],

        [echoHeading.leadingAnchor constraintEqualToAnchor:self.ledgerCanvas.leadingAnchor constant:plateInset],
        [echoHeading.trailingAnchor constraintEqualToAnchor:self.ledgerCanvas.trailingAnchor constant:-plateInset],
        [echoHeading.topAnchor constraintEqualToAnchor:basicCard.bottomAnchor constant:24.0],

        [echoCard.leadingAnchor constraintEqualToAnchor:self.ledgerCanvas.leadingAnchor constant:plateInset],
        [echoCard.trailingAnchor constraintEqualToAnchor:self.ledgerCanvas.trailingAnchor constant:-plateInset],
        [echoCard.topAnchor constraintEqualToAnchor:echoHeading.bottomAnchor constant:10.0],
        [self.echoDraft.leadingAnchor constraintEqualToAnchor:echoCard.leadingAnchor constant:16.0],
        [self.echoDraft.trailingAnchor constraintEqualToAnchor:echoCard.trailingAnchor constant:-16.0],
        [self.echoDraft.topAnchor constraintEqualToAnchor:echoCard.topAnchor],
        [self.echoDraft.bottomAnchor constraintEqualToAnchor:echoCard.bottomAnchor],
        [self.echoPlaceholderMark.leadingAnchor constraintEqualToAnchor:self.echoDraft.leadingAnchor],
        [self.echoPlaceholderMark.trailingAnchor constraintEqualToAnchor:self.echoDraft.trailingAnchor],
        [self.echoPlaceholderMark.topAnchor constraintEqualToAnchor:echoCard.topAnchor constant:17.0],
        [echoCard.heightAnchor constraintGreaterThanOrEqualToConstant:120.0],

        [creedHeading.leadingAnchor constraintEqualToAnchor:self.ledgerCanvas.leadingAnchor constant:plateInset],
        [creedHeading.trailingAnchor constraintEqualToAnchor:self.ledgerCanvas.trailingAnchor constant:-plateInset],
        [creedHeading.topAnchor constraintEqualToAnchor:echoCard.bottomAnchor constant:24.0],

        [creedCard.leadingAnchor constraintEqualToAnchor:self.ledgerCanvas.leadingAnchor constant:plateInset],
        [creedCard.trailingAnchor constraintEqualToAnchor:self.ledgerCanvas.trailingAnchor constant:-plateInset],
        [creedCard.topAnchor constraintEqualToAnchor:creedHeading.bottomAnchor constant:10.0],

        [creedWhisper.leadingAnchor constraintEqualToAnchor:self.ledgerCanvas.leadingAnchor constant:plateInset],
        [creedWhisper.trailingAnchor constraintEqualToAnchor:self.ledgerCanvas.trailingAnchor constant:-plateInset],
        [creedWhisper.topAnchor constraintEqualToAnchor:creedCard.bottomAnchor constant:13.0],

        [ledgerSealPlate.leadingAnchor constraintEqualToAnchor:self.ledgerCanvas.leadingAnchor constant:plateInset],
        [ledgerSealPlate.trailingAnchor constraintEqualToAnchor:self.ledgerCanvas.trailingAnchor constant:-plateInset],
        [ledgerSealPlate.topAnchor constraintEqualToAnchor:creedWhisper.bottomAnchor constant:32.0],
        [ledgerSealPlate.heightAnchor constraintEqualToConstant:50.0],
        [ledgerSealPlate.bottomAnchor constraintEqualToAnchor:self.ledgerCanvas.bottomAnchor constant:-32.0]
    ]];
}

#pragma mark - Building blocks

- (UILabel *)ledgerSectionHeading:(NSString *)title {
    UILabel *heading = [[UILabel alloc] init];
    heading.translatesAutoresizingMaskIntoConstraints = NO;
    heading.text = title;
    heading.textColor = [self ledgerMutedTone];
    heading.font = [self ledgerFaceW7:13.0];
    return heading;
}

- (UIView *)ledgerOutlinedPlate {
    UIView *plate = [[UIView alloc] init];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = [self ledgerCardTone];
    plate.layer.cornerRadius = 16.0;
    plate.layer.borderWidth = 1.0;
    plate.layer.borderColor = [self ledgerBorderTone].CGColor;
    plate.clipsToBounds = YES;
    return plate;
}

- (UIView *)ledgerHorizontalRule {
    UIView *rule = [[UIView alloc] init];
    rule.translatesAutoresizingMaskIntoConstraints = NO;
    rule.backgroundColor = [self ledgerBorderTone];
    return rule;
}

- (UIView *)ledgerSplitLaneWithLeft:(UIView *)left
                              right:(UIView *)right
                  leftWidthFraction:(CGFloat)leftWidthFraction {
    UIView *lane = [[UIView alloc] init];
    lane.translatesAutoresizingMaskIntoConstraints = NO;
    UIView *midRule = [[UIView alloc] init];
    midRule.translatesAutoresizingMaskIntoConstraints = NO;
    midRule.backgroundColor = [self ledgerBorderTone];
    [lane addSubview:left];
    [lane addSubview:midRule];
    [lane addSubview:right];
    [NSLayoutConstraint activateConstraints:@[
        [left.leadingAnchor constraintEqualToAnchor:lane.leadingAnchor],
        [left.topAnchor constraintEqualToAnchor:lane.topAnchor],
        [left.bottomAnchor constraintEqualToAnchor:lane.bottomAnchor],
        [left.trailingAnchor constraintEqualToAnchor:midRule.leadingAnchor],
        [left.widthAnchor constraintEqualToAnchor:lane.widthAnchor multiplier:leftWidthFraction],

        [midRule.widthAnchor constraintEqualToConstant:1.0],
        [midRule.topAnchor constraintEqualToAnchor:lane.topAnchor],
        [midRule.bottomAnchor constraintEqualToAnchor:lane.bottomAnchor],

        [right.leadingAnchor constraintEqualToAnchor:midRule.trailingAnchor],
        [right.trailingAnchor constraintEqualToAnchor:lane.trailingAnchor],
        [right.topAnchor constraintEqualToAnchor:lane.topAnchor],
        [right.bottomAnchor constraintEqualToAnchor:lane.bottomAnchor]
    ]];
    return lane;
}

- (UIView *)ledgerValueLaneWithCaption:(NSString *)caption
                                 value:(NSString *)value
                          showsChevron:(BOOL)showsChevron
                         valueEditable:(BOOL)valueEditable {
    return [self ledgerValueLaneWithCaption:caption
                                      value:value
                               showsChevron:showsChevron
                              valueEditable:valueEditable
                         editableValueField:NULL
                               keyboardType:UIKeyboardTypeDefault
                                 valueLabel:NULL];
}

- (UIView *)ledgerValueLaneWithCaption:(NSString *)caption
                                 value:(NSString *)value
                          showsChevron:(BOOL)showsChevron
                         valueEditable:(BOOL)valueEditable
                            valueLabel:(UILabel * _Nullable * _Nullable)valueLabelOut {
    return [self ledgerValueLaneWithCaption:caption
                                      value:value
                               showsChevron:showsChevron
                              valueEditable:valueEditable
                         editableValueField:NULL
                               keyboardType:UIKeyboardTypeDefault
                                 valueLabel:valueLabelOut];
}

- (UIView *)ledgerValueLaneWithCaption:(NSString *)caption
                                 value:(NSString *)value
                          showsChevron:(BOOL)showsChevron
                         valueEditable:(BOOL)valueEditable
                    editableValueField:(UITextField * _Nullable * _Nullable)editableValueFieldOut
                          keyboardType:(UIKeyboardType)keyboardType {
    return [self ledgerValueLaneWithCaption:caption
                                      value:value
                               showsChevron:showsChevron
                              valueEditable:valueEditable
                         editableValueField:editableValueFieldOut
                               keyboardType:keyboardType
                                 valueLabel:NULL];
}

- (UIView *)ledgerValueLaneWithCaption:(NSString *)caption
                                 value:(NSString *)value
                          showsChevron:(BOOL)showsChevron
                         valueEditable:(BOOL)valueEditable
                    editableValueField:(UITextField * _Nullable * _Nullable)editableValueFieldOut
                          keyboardType:(UIKeyboardType)keyboardType
                            valueLabel:(UILabel * _Nullable * _Nullable)valueLabelOut {
    static const CGFloat ledgerCaptionTop = 19.0;
    static const CGFloat ledgerValueTop = 43.0;

    UIView *lane = [[UIView alloc] init];
    lane.translatesAutoresizingMaskIntoConstraints = NO;

    UILabel *captionLabel = [[UILabel alloc] init];
    captionLabel.translatesAutoresizingMaskIntoConstraints = NO;
    captionLabel.text = caption;
    captionLabel.textColor = [self ledgerMutedTone];
    captionLabel.font = [self ledgerFaceW5:12.0];
    captionLabel.numberOfLines = 1;
    captionLabel.lineBreakMode = NSLineBreakByTruncatingTail;

    UIView *valuePlate = nil;
    if (valueEditable) {
        UITextField *valueField = [[UITextField alloc] init];
        valueField.translatesAutoresizingMaskIntoConstraints = NO;
        valueField.text = value;
        valueField.textColor = UIColor.whiteColor;
        valueField.font = [self ledgerFaceW7:16.0];
        valueField.backgroundColor = UIColor.clearColor;
        valueField.borderStyle = UITextBorderStyleNone;
        valueField.autocorrectionType = UITextAutocorrectionTypeNo;
        valueField.returnKeyType = UIReturnKeyDone;
        valueField.keyboardType = keyboardType;
        valueField.keyboardAppearance = UIKeyboardAppearanceDark;
        valueField.tintColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
        if (editableValueFieldOut) {
            *editableValueFieldOut = valueField;
        }
        valuePlate = valueField;
    } else {
        UILabel *valueLabel = [[UILabel alloc] init];
        valueLabel.translatesAutoresizingMaskIntoConstraints = NO;
        valueLabel.text = value;
        valueLabel.textColor = UIColor.whiteColor;
        valueLabel.font = [self ledgerFaceW7:16.0];
        valueLabel.numberOfLines = 2;
        if (valueLabelOut) {
            *valueLabelOut = valueLabel;
        }
        valuePlate = valueLabel;
    }

    [lane addSubview:captionLabel];
    [lane addSubview:valuePlate];

    UIImageView *chevron = nil;
    if (showsChevron) {
        chevron = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"spark-lane-chevron"]];
        chevron.translatesAutoresizingMaskIntoConstraints = NO;
        chevron.contentMode = UIViewContentModeScaleAspectFit;
        [lane addSubview:chevron];
    }

    NSMutableArray<NSLayoutConstraint *> *laneRules = [NSMutableArray arrayWithArray:@[
        [captionLabel.leadingAnchor constraintEqualToAnchor:lane.leadingAnchor constant:16.0],
        [captionLabel.trailingAnchor constraintLessThanOrEqualToAnchor:lane.trailingAnchor constant:-16.0],
        [captionLabel.topAnchor constraintEqualToAnchor:lane.topAnchor constant:ledgerCaptionTop],

        [valuePlate.leadingAnchor constraintEqualToAnchor:lane.leadingAnchor constant:16.0],
        [valuePlate.topAnchor constraintEqualToAnchor:lane.topAnchor constant:(valueEditable ? ledgerValueTop - 2.0 : ledgerValueTop)]
    ]];

    if (chevron) {
        [laneRules addObjectsFromArray:@[
            [chevron.trailingAnchor constraintEqualToAnchor:lane.trailingAnchor constant:-14.0],
            [chevron.centerYAnchor constraintEqualToAnchor:valuePlate.centerYAnchor],
            [chevron.widthAnchor constraintEqualToConstant:20.0],
            [chevron.heightAnchor constraintEqualToConstant:20.0],
            [captionLabel.trailingAnchor constraintLessThanOrEqualToAnchor:chevron.leadingAnchor constant:-8.0],
            [valuePlate.trailingAnchor constraintLessThanOrEqualToAnchor:chevron.leadingAnchor constant:-8.0]
        ]];
    } else {
        [laneRules addObject:[valuePlate.trailingAnchor constraintEqualToAnchor:lane.trailingAnchor constant:-16.0]];
    }

    [NSLayoutConstraint activateConstraints:laneRules];
    return lane;
}

#pragma mark - About

- (void)reloadParlorAboutFromReach {
    NSString *ledgerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (ledgerMark.length == 0) {
        return;
    }
    [[TwilightParlorReach shared] fetchParlorAboutForLedgerMark:ledgerMark completion:^(TwilightParlorAboutRecord *about, NSError *error) {
        if (error || !about) {
            NSLog(@"[ParlorAbout] load error: %@", error.localizedDescription);
            return;
        }
        [self applyParlorAboutRecord:about];
    }];
}

- (void)applyParlorAboutRecord:(TwilightParlorAboutRecord *)about {
    self.aboutBindingLatch = YES;
    self.activeAboutRecord = about;
    self.parlorNameDraft.text = about.parlorName ?: @"";
    if (about.hasOriginYears) {
        self.ageDraft.text = [NSString stringWithFormat:@"%ld", (long)about.originYears];
    } else {
        NSString *fallbackAge = [TwilightParlorLedgerCopy displayAgeFromOriginDay:about.originDay];
        self.ageDraft.text = fallbackAge.length > 0 ? fallbackAge : @"";
    }
    self.havenValueLabel.text = about.haven.length > 0 ? NSLocalizedString(about.haven, nil) : @"—";
    NSString *kinshipText = [TwilightParlorLedgerCopy displayKinship:about.kinship];
    NSString *affinityText = [TwilightParlorLedgerCopy displayAffinity:about.affinity];
    self.kinshipValueLabel.text = kinshipText.length > 0 ? kinshipText : @"—";
    self.affinityValueLabel.text = affinityText.length > 0 ? affinityText : @"—";
    self.rhythmValueLabel.text = about.rhythm.length > 0 ? NSLocalizedString(about.rhythm, nil) : @"—";
    NSString *creedText = [TwilightParlorLedgerCopy displayCreed:about.creed];
    self.creedValueLabel.text = creedText.length > 0 ? creedText : @"—";
    self.echoDraft.text = about.echo ?: @"";
    [self refreshEchoPlaceholderMark];
    self.aboutBindingLatch = NO;
}

- (NSString *)activeLedgerMarkForAbout {
    return [[TwilightParlorReach shared] activeLedgerMark] ?: @"";
}

- (void)patchAboutFields:(NSDictionary *)patch revertOnFailure:(BOOL)revertOnFailure {
    if (self.aboutBindingLatch || patch.count == 0) {
        return;
    }
    NSString *ledgerMark = [self activeLedgerMarkForAbout];
    if (ledgerMark.length == 0) {
        return;
    }
    TwilightParlorAboutRecord *snapshot = self.activeAboutRecord;
    [[TwilightParlorReach shared] patchParlorAboutForLedgerMark:ledgerMark patch:patch completion:^(TwilightParlorAboutRecord *about, NSError *error) {
        if (error) {
            NSLog(@"[ParlorAbout] patch error: %@", error.localizedDescription);
            if (revertOnFailure && snapshot) {
                [self applyParlorAboutRecord:snapshot];
            }
            return;
        }
        if (about) {
            [self applyParlorAboutRecord:about];
        }
    }];
}

- (void)commitParlorNameAboutPatch {
    if (self.aboutBindingLatch) {
        return;
    }
    NSString *trimmed = [self.parlorNameDraft.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *current = [self.activeAboutRecord.parlorName stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if ([trimmed isEqualToString:current ?: @""]) {
        return;
    }
    if (trimmed.length == 0) {
        self.parlorNameDraft.text = self.activeAboutRecord.parlorName ?: @"";
        return;
    }
    [self patchAboutFields:@{ @"parlorName": trimmed } revertOnFailure:YES];
}

- (void)commitOriginYearsAboutPatch {
    if (self.aboutBindingLatch) {
        return;
    }
    NSString *trimmed = [self.ageDraft.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0) {
        return;
    }
    NSInteger years = trimmed.integerValue;
    if (years < 18 || years > 99) {
        if (self.activeAboutRecord.hasOriginYears) {
            self.ageDraft.text = [NSString stringWithFormat:@"%ld", (long)self.activeAboutRecord.originYears];
        }
        return;
    }
    if (self.activeAboutRecord.hasOriginYears && years == self.activeAboutRecord.originYears) {
        return;
    }
    [self patchAboutFields:@{ @"originYears": @(years) } revertOnFailure:YES];
}

- (void)scheduleEchoAboutPatch {
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(commitEchoAboutPatch) object:nil];
    [self performSelector:@selector(commitEchoAboutPatch) withObject:nil afterDelay:0.6];
}

- (void)commitEchoAboutPatch {
    if (self.aboutBindingLatch) {
        return;
    }
    NSString *trimmed = [self.echoDraft.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *current = [self.activeAboutRecord.echo stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if ([trimmed isEqualToString:current ?: @""]) {
        return;
    }
    [self patchAboutFields:@{ @"echo": trimmed } revertOnFailure:YES];
}

#pragma mark - Interaction

- (void)ledgerArmLaneTap:(UIView *)lane action:(SEL)action {
    lane.userInteractionEnabled = YES;
    for (UIView *child in lane.subviews) {
        child.userInteractionEnabled = NO;
    }
    [lane addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:action]];
}

- (void)stageLedgerChoicePicker {
    self.ledgerPickerVeil = [[UIView alloc] init];
    self.ledgerPickerVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.ledgerPickerVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.45];
    self.ledgerPickerVeil.alpha = 0.0;
    self.ledgerPickerVeil.hidden = YES;
    [self.ledgerPickerVeil addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(concealLedgerChoicePicker)]];

    self.ledgerPickerPlate = [[UIView alloc] init];
    self.ledgerPickerPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.ledgerPickerPlate.backgroundColor = [UIColor colorWithRed:18.0 / 255.0 green:18.0 / 255.0 blue:26.0 / 255.0 alpha:1.0];
    self.ledgerPickerPlate.layer.cornerRadius = 16.0;
    self.ledgerPickerPlate.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    self.ledgerPickerPlate.hidden = YES;
    self.ledgerPickerPlate.alpha = 0.0;

    self.ledgerPickerTitleLabel = [[UILabel alloc] init];
    self.ledgerPickerTitleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.ledgerPickerTitleLabel.textColor = UIColor.whiteColor;
    self.ledgerPickerTitleLabel.font = [self ledgerFaceW7:16.0];

    UIButton *pickerDismiss = [UIButton buttonWithType:UIButtonTypeSystem];
    pickerDismiss.translatesAutoresizingMaskIntoConstraints = NO;
    [pickerDismiss setTitle:NSLocalizedString(@"閉じる", nil) forState:UIControlStateNormal];
    [pickerDismiss setTitleColor:[UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0] forState:UIControlStateNormal];
    pickerDismiss.titleLabel.font = [self ledgerFaceW7:15.0];
    [pickerDismiss addTarget:self action:@selector(concealLedgerChoicePicker) forControlEvents:UIControlEventTouchUpInside];

    self.ledgerPickerTable = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.ledgerPickerTable.translatesAutoresizingMaskIntoConstraints = NO;
    self.ledgerPickerTable.backgroundColor = UIColor.clearColor;
    self.ledgerPickerTable.separatorColor = [self ledgerBorderTone];
    self.ledgerPickerTable.delegate = self;
    self.ledgerPickerTable.dataSource = self;
    self.ledgerPickerTable.rowHeight = 48.0;
    self.ledgerPickerTable.tableFooterView = [[UIView alloc] init];

    [self.ledgerPickerPlate addSubview:self.ledgerPickerTitleLabel];
    [self.ledgerPickerPlate addSubview:pickerDismiss];
    [self.ledgerPickerPlate addSubview:self.ledgerPickerTable];
    [self.view addSubview:self.ledgerPickerVeil];
    [self.view addSubview:self.ledgerPickerPlate];

    self.ledgerPickerHeightConstraint = [self.ledgerPickerPlate.heightAnchor constraintEqualToConstant:420.0];
    UILayoutGuide *pickerSafe = self.ledgerPickerPlate.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [self.ledgerPickerVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.ledgerPickerVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.ledgerPickerVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.ledgerPickerVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.ledgerPickerPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.ledgerPickerPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.ledgerPickerPlate.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        self.ledgerPickerHeightConstraint,

        [self.ledgerPickerTitleLabel.leadingAnchor constraintEqualToAnchor:self.ledgerPickerPlate.leadingAnchor constant:20.0],
        [self.ledgerPickerTitleLabel.topAnchor constraintEqualToAnchor:self.ledgerPickerPlate.topAnchor constant:16.0],

        [pickerDismiss.trailingAnchor constraintEqualToAnchor:self.ledgerPickerPlate.trailingAnchor constant:-16.0],
        [pickerDismiss.centerYAnchor constraintEqualToAnchor:self.ledgerPickerTitleLabel.centerYAnchor],

        [self.ledgerPickerTable.leadingAnchor constraintEqualToAnchor:self.ledgerPickerPlate.leadingAnchor],
        [self.ledgerPickerTable.trailingAnchor constraintEqualToAnchor:self.ledgerPickerPlate.trailingAnchor],
        [self.ledgerPickerTable.topAnchor constraintEqualToAnchor:self.ledgerPickerTitleLabel.bottomAnchor constant:12.0],
        [self.ledgerPickerTable.bottomAnchor constraintEqualToAnchor:pickerSafe.bottomAnchor constant:-8.0]
    ]];
}

- (CGFloat)ledgerPickerSheetHeightForOptionCount:(NSInteger)optionCount {
    static const CGFloat kLedgerPickerRowHeight = 48.0;
    static const CGFloat kLedgerPickerHeaderBand = 50.0;
    static const CGFloat kLedgerPickerBottomPad = 8.0;
    static const CGFloat kLedgerPickerMaxHeight = 420.0;

    [self.view layoutIfNeeded];
    CGFloat safeBottom = self.view.safeAreaInsets.bottom;
    CGFloat contentHeight = kLedgerPickerHeaderBand + kLedgerPickerRowHeight * (CGFloat)optionCount + kLedgerPickerBottomPad + safeBottom;
    return MIN(kLedgerPickerMaxHeight, contentHeight);
}

- (NSString *)ledgerPatchKeyForChoiceField:(TwilightParlorLedgerChoiceField)field {
    switch (field) {
        case TwilightParlorLedgerChoiceFieldHaven:
            return @"haven";
        case TwilightParlorLedgerChoiceFieldKinship:
            return @"kinship";
        case TwilightParlorLedgerChoiceFieldAffinity:
            return @"affinity";
        case TwilightParlorLedgerChoiceFieldRhythm:
            return @"rhythm";
        case TwilightParlorLedgerChoiceFieldCreed:
            return @"creed";
    }
    return @"";
}

- (NSString *)ledgerPickerBannerForChoiceField:(TwilightParlorLedgerChoiceField)field {
    switch (field) {
        case TwilightParlorLedgerChoiceFieldHaven:
            return NSLocalizedString(@"都市を選択", nil);
        case TwilightParlorLedgerChoiceFieldKinship:
            return NSLocalizedString(@"性別を選択", nil);
        case TwilightParlorLedgerChoiceFieldAffinity:
            return NSLocalizedString(@"興味のある相手を選択", nil);
        case TwilightParlorLedgerChoiceFieldRhythm:
            return NSLocalizedString(@"普段していることを選択", nil);
        case TwilightParlorLedgerChoiceFieldCreed:
            return NSLocalizedString(@"宗教を選択", nil);
    }
    return @"";
}

- (NSArray<NSDictionary<NSString *, NSString *> *> *)ledgerChoiceOptionsForField:(TwilightParlorLedgerChoiceField)field {
    switch (field) {
        case TwilightParlorLedgerChoiceFieldHaven: {
            NSMutableArray<NSDictionary<NSString *, NSString *> *> *options = [NSMutableArray array];
            for (NSString *city in [TwilightParlorLedgerCopy majorJapaneseHavenChoices]) {
                [options addObject:@{ @"title": NSLocalizedString(city, nil), @"value": city }];
            }
            return options;
        }
        case TwilightParlorLedgerChoiceFieldKinship:
            return [TwilightParlorLedgerCopy kinshipChoiceOptions];
        case TwilightParlorLedgerChoiceFieldAffinity:
            return [TwilightParlorLedgerCopy affinityChoiceOptions];
        case TwilightParlorLedgerChoiceFieldRhythm:
            return [TwilightParlorLedgerCopy rhythmChoiceOptions];
        case TwilightParlorLedgerChoiceFieldCreed:
            return [TwilightParlorLedgerCopy creedChoiceOptions];
    }
    return @[];
}

- (NSString *)ledgerStoredValueForChoiceField:(TwilightParlorLedgerChoiceField)field {
    switch (field) {
        case TwilightParlorLedgerChoiceFieldHaven:
            return self.activeAboutRecord.haven ?: @"";
        case TwilightParlorLedgerChoiceFieldKinship:
            return self.activeAboutRecord.kinship ?: @"";
        case TwilightParlorLedgerChoiceFieldAffinity:
            return self.activeAboutRecord.affinity ?: @"";
        case TwilightParlorLedgerChoiceFieldRhythm:
            return self.activeAboutRecord.rhythm ?: @"";
        case TwilightParlorLedgerChoiceFieldCreed:
            return self.activeAboutRecord.creed ?: @"";
    }
    return @"";
}

- (UILabel *)ledgerValueLabelForChoiceField:(TwilightParlorLedgerChoiceField)field {
    switch (field) {
        case TwilightParlorLedgerChoiceFieldHaven:
            return self.havenValueLabel;
        case TwilightParlorLedgerChoiceFieldKinship:
            return self.kinshipValueLabel;
        case TwilightParlorLedgerChoiceFieldAffinity:
            return self.affinityValueLabel;
        case TwilightParlorLedgerChoiceFieldRhythm:
            return self.rhythmValueLabel;
        case TwilightParlorLedgerChoiceFieldCreed:
            return self.creedValueLabel;
    }
    return nil;
}

- (void)revealLedgerChoicePickerForField:(TwilightParlorLedgerChoiceField)field {
    self.activeLedgerChoiceField = field;
    self.ledgerPickerTitleLabel.text = [self ledgerPickerBannerForChoiceField:field];
    NSArray<NSDictionary<NSString *, NSString *> *> *options = [self ledgerChoiceOptionsForField:field];
    self.ledgerPickerHeightConstraint.constant = [self ledgerPickerSheetHeightForOptionCount:(NSInteger)options.count];
    self.ledgerPickerTable.scrollEnabled = options.count > 6;
    [self.ledgerPickerTable reloadData];

    NSString *current = [self ledgerStoredValueForChoiceField:field];
    for (NSUInteger index = 0; index < options.count; index++) {
        if ([options[index][@"value"] isEqualToString:current]) {
            [self.ledgerPickerTable scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0]
                                          atScrollPosition:UITableViewScrollPositionMiddle
                                                  animated:NO];
            break;
        }
    }

    self.ledgerPickerVeil.hidden = NO;
    self.ledgerPickerPlate.hidden = NO;
    self.ledgerPickerVeil.alpha = 0.0;
    self.ledgerPickerPlate.alpha = 0.0;
    [self.view bringSubviewToFront:self.ledgerPickerVeil];
    [self.view bringSubviewToFront:self.ledgerPickerPlate];
    [UIView animateWithDuration:0.22 animations:^{
        self.ledgerPickerVeil.alpha = 1.0;
        self.ledgerPickerPlate.alpha = 1.0;
    }];
}

- (void)concealLedgerChoicePicker {
    [UIView animateWithDuration:0.2 animations:^{
        self.ledgerPickerVeil.alpha = 0.0;
        self.ledgerPickerPlate.alpha = 0.0;
    } completion:^(BOOL finished) {
        self.ledgerPickerVeil.hidden = YES;
        self.ledgerPickerPlate.hidden = YES;
    }];
}

- (void)havenLaneTouched {
    [self.view endEditing:YES];
    [self revealLedgerChoicePickerForField:TwilightParlorLedgerChoiceFieldHaven];
}

- (void)kinshipLaneTouched {
    [self.view endEditing:YES];
    [self revealLedgerChoicePickerForField:TwilightParlorLedgerChoiceFieldKinship];
}

- (void)affinityLaneTouched {
    [self.view endEditing:YES];
    [self revealLedgerChoicePickerForField:TwilightParlorLedgerChoiceFieldAffinity];
}

- (void)rhythmLaneTouched {
    [self.view endEditing:YES];
    [self revealLedgerChoicePickerForField:TwilightParlorLedgerChoiceFieldRhythm];
}

- (void)creedLaneTouched {
    [self.view endEditing:YES];
    [self revealLedgerChoicePickerForField:TwilightParlorLedgerChoiceFieldCreed];
}

#pragma mark - UITableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (tableView != self.ledgerPickerTable) {
        return 0;
    }
    return [self ledgerChoiceOptionsForField:self.activeLedgerChoiceField].count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *ledgerChoiceRowReuse = @"TwilightParlorLedgerChoiceRow";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:ledgerChoiceRowReuse];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:ledgerChoiceRowReuse];
        cell.backgroundColor = UIColor.clearColor;
        cell.selectionStyle = UITableViewCellSelectionStyleDefault;
        UIView *selected = [[UIView alloc] init];
        selected.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];
        cell.selectedBackgroundView = selected;
        cell.textLabel.font = [self ledgerFaceW7:16.0];
        cell.textLabel.textColor = UIColor.whiteColor;
    }
    NSArray<NSDictionary<NSString *, NSString *> *> *options = [self ledgerChoiceOptionsForField:self.activeLedgerChoiceField];
    NSDictionary<NSString *, NSString *> *option = options[indexPath.row];
    cell.textLabel.text = option[@"title"];
    NSString *current = [self ledgerStoredValueForChoiceField:self.activeLedgerChoiceField];
    if ([option[@"value"] isEqualToString:current]) {
        cell.accessoryType = UITableViewCellAccessoryCheckmark;
        cell.tintColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    } else {
        cell.accessoryType = UITableViewCellAccessoryNone;
    }
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    TwilightParlorLedgerChoiceField field = self.activeLedgerChoiceField;
    NSArray<NSDictionary<NSString *, NSString *> *> *options = [self ledgerChoiceOptionsForField:field];
    NSDictionary<NSString *, NSString *> *option = options[indexPath.row];
    NSString *value = option[@"value"] ?: @"";
    NSString *title = option[@"title"] ?: value;
    NSString *patchKey = [self ledgerPatchKeyForChoiceField:field];
    NSString *current = [self ledgerStoredValueForChoiceField:field];
    if ([value isEqualToString:current]) {
        [self concealLedgerChoicePicker];
        return;
    }
    UILabel *valueLabel = [self ledgerValueLabelForChoiceField:field];
    if (valueLabel) {
        valueLabel.text = title.length > 0 ? title : @"—";
    }
    [self patchAboutFields:@{ patchKey: value } revertOnFailure:YES];
    [self concealLedgerChoicePicker];
}

- (void)flushPendingAboutEdits {
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(commitEchoAboutPatch) object:nil];
    [self commitParlorNameAboutPatch];
    [self commitOriginYearsAboutPatch];
    [self commitEchoAboutPatch];
}

- (void)ledgerSealTouched {
    [self.view endEditing:YES];
    [self concealLedgerChoicePicker];
    [self flushPendingAboutEdits];
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.view endEditing:YES];
    [self flushPendingAboutEdits];
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)refreshEchoPlaceholderMark {
    self.echoPlaceholderMark.hidden = self.echoDraft.text.length > 0;
}

#pragma mark - UITextViewDelegate

- (void)textViewDidChange:(UITextView *)textView {
    [self refreshEchoPlaceholderMark];
    [self scheduleEchoAboutPatch];
}

- (void)textViewDidBeginEditing:(UITextView *)textView {
    [self refreshEchoPlaceholderMark];
}

- (void)textViewDidEndEditing:(UITextView *)textView {
    [self refreshEchoPlaceholderMark];
    [self commitEchoAboutPatch];
}

#pragma mark - UITextFieldDelegate

- (void)textFieldDidEndEditing:(UITextField *)textField {
    if (textField == self.parlorNameDraft) {
        [self commitParlorNameAboutPatch];
    } else if (textField == self.ageDraft) {
        [self commitOriginYearsAboutPatch];
    }
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    if (textField != self.ageDraft) {
        return YES;
    }
    if (string.length == 0) {
        return YES;
    }
    NSCharacterSet *digits = [NSCharacterSet decimalDigitCharacterSet];
    for (NSUInteger i = 0; i < string.length; i++) {
        if (![digits characterIsMember:[string characterAtIndex:i]]) {
            return NO;
        }
    }
    NSString *next = [textField.text stringByReplacingCharactersInRange:range withString:string];
    return next.length <= 2;
}

@end
