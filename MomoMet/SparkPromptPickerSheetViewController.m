#import "SparkPromptPickerSheetViewController.h"

@interface SparkPromptPickerSheetViewController ()

@property (nonatomic, strong) UIView *twilightVeil;
@property (nonatomic, strong) UIView *pickerPanel;
@property (nonatomic, strong) NSMutableArray<UIImageView *> *choiceMarks;
@property (nonatomic, assign) CGFloat panelDismissOffset;

@end

@implementation SparkPromptPickerSheetViewController

+ (NSArray<NSString *> *)sparkPromptChoices {
    return @[
        NSLocalizedString(@"休日の過ごし方は？", nil),
        NSLocalizedString(@"一番好きな旅行先は？", nil),
        NSLocalizedString(@"最近ハマっていることは？", nil),
        NSLocalizedString(@"理想のデートプランは？", nil),
        NSLocalizedString(@"自分を動物に例えると？", nil),
        NSLocalizedString(@"人生で一番笑った瞬間は？", nil),
        NSLocalizedString(@"友達があなたを紹介するとしたら？", nil),
        NSLocalizedString(@"週末の朝、何してる？", nil)
    ];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    [self stagePromptPickerSheet];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self animatePickerPresentation];
}

#pragma mark - Composition

- (void)stagePromptPickerSheet {
    UIColor *rimTone = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    UIColor *panelTone = [UIColor colorWithRed:0x12 / 255.0 green:0x12 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    UIColor *pinkTone = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    CGFloat plateInset = 23.5;
    CGFloat rowHeight = 52.0;
    CGFloat rowSpacing = 12.0;

    self.twilightVeil = [[UIView alloc] init];
    self.twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
    UITapGestureRecognizer *veilTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(pickerVeilTouched)];
    [self.twilightVeil addGestureRecognizer:veilTap];

    self.pickerPanel = [[UIView alloc] init];
    self.pickerPanel.translatesAutoresizingMaskIntoConstraints = NO;
    self.pickerPanel.backgroundColor = panelTone;
    self.pickerPanel.layer.cornerRadius = 20.0;
    self.pickerPanel.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    self.pickerPanel.clipsToBounds = YES;

    UIView *topRim = [[UIView alloc] init];
    topRim.translatesAutoresizingMaskIntoConstraints = NO;
    topRim.backgroundColor = rimTone;

    UIView *latch = [[UIView alloc] init];
    latch.translatesAutoresizingMaskIntoConstraints = NO;
    latch.backgroundColor = rimTone;
    latch.layer.cornerRadius = 2.0;

    UIView *pickerHeader = [[UIView alloc] init];
    pickerHeader.translatesAutoresizingMaskIntoConstraints = NO;
    pickerHeader.backgroundColor = UIColor.clearColor;

    UIButton *confirmPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    confirmPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [confirmPlate setTitle:NSLocalizedString(@"選択", nil) forState:UIControlStateNormal];
    [confirmPlate setTitleColor:pinkTone forState:UIControlStateNormal];
    confirmPlate.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    confirmPlate.contentHorizontalAlignment = UIControlContentHorizontalAlignmentTrailing;
    [confirmPlate addTarget:self action:@selector(pickerConfirmTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIScrollView *choiceScroll = [[UIScrollView alloc] init];
    choiceScroll.translatesAutoresizingMaskIntoConstraints = NO;
    choiceScroll.showsVerticalScrollIndicator = YES;
    choiceScroll.alwaysBounceVertical = YES;

    UIStackView *choiceStack = [[UIStackView alloc] init];
    choiceStack.translatesAutoresizingMaskIntoConstraints = NO;
    choiceStack.axis = UILayoutConstraintAxisVertical;
    choiceStack.spacing = rowSpacing;
    choiceStack.alignment = UIStackViewAlignmentFill;

    NSArray<NSString *> *choices = [SparkPromptPickerSheetViewController sparkPromptChoices];
    self.choiceMarks = [NSMutableArray array];
    NSInteger clampedIndex = MAX(0, MIN(self.selectedPromptIndex, (NSInteger)choices.count - 1));
    self.selectedPromptIndex = clampedIndex;

    for (NSInteger index = 0; index < choices.count; index++) {
        UIButton *row = [self promptRowWithTitle:choices[index] tag:index];
        [choiceStack addArrangedSubview:row];
        [row.heightAnchor constraintEqualToConstant:rowHeight].active = YES;

        UIImageView *choiceMark = (UIImageView *)[row viewWithTag:9001];
        if (choiceMark) {
            [self.choiceMarks addObject:choiceMark];
        }
    }
    [self refreshChoiceMarks];

    [choiceScroll addSubview:choiceStack];
    [pickerHeader addSubview:confirmPlate];
    [self.pickerPanel addSubview:topRim];
    [self.pickerPanel addSubview:latch];
    [self.pickerPanel addSubview:pickerHeader];
    [self.pickerPanel addSubview:choiceScroll];
    [self.view addSubview:self.twilightVeil];
    [self.view addSubview:self.pickerPanel];

    UILayoutGuide *twilightSafe = self.view.safeAreaLayoutGuide;
    CGFloat listHeight = choices.count * rowHeight + (choices.count - 1) * rowSpacing;
    CGFloat headerBand = 44.0;
    self.panelDismissOffset = 13.0 + headerBand + 20.0 + listHeight + 72.0;

    [NSLayoutConstraint activateConstraints:@[
        [self.twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.pickerPanel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.pickerPanel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.pickerPanel.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [topRim.leadingAnchor constraintEqualToAnchor:self.pickerPanel.leadingAnchor],
        [topRim.trailingAnchor constraintEqualToAnchor:self.pickerPanel.trailingAnchor],
        [topRim.topAnchor constraintEqualToAnchor:self.pickerPanel.topAnchor],
        [topRim.heightAnchor constraintEqualToConstant:1.0],

        [latch.centerXAnchor constraintEqualToAnchor:self.pickerPanel.centerXAnchor],
        [latch.topAnchor constraintEqualToAnchor:topRim.bottomAnchor constant:8.0],
        [latch.widthAnchor constraintEqualToConstant:36.0],
        [latch.heightAnchor constraintEqualToConstant:4.0],

        [pickerHeader.leadingAnchor constraintEqualToAnchor:self.pickerPanel.leadingAnchor],
        [pickerHeader.trailingAnchor constraintEqualToAnchor:self.pickerPanel.trailingAnchor],
        [pickerHeader.topAnchor constraintEqualToAnchor:latch.bottomAnchor constant:12.0],
        [pickerHeader.heightAnchor constraintEqualToConstant:headerBand],

        [confirmPlate.trailingAnchor constraintEqualToAnchor:pickerHeader.trailingAnchor constant:-plateInset],
        [confirmPlate.leadingAnchor constraintGreaterThanOrEqualToAnchor:pickerHeader.leadingAnchor constant:plateInset],
        [confirmPlate.topAnchor constraintEqualToAnchor:pickerHeader.topAnchor],
        [confirmPlate.bottomAnchor constraintEqualToAnchor:pickerHeader.bottomAnchor],

        [choiceScroll.leadingAnchor constraintEqualToAnchor:self.pickerPanel.leadingAnchor constant:plateInset],
        [choiceScroll.trailingAnchor constraintEqualToAnchor:self.pickerPanel.trailingAnchor constant:-plateInset],
        [choiceScroll.topAnchor constraintEqualToAnchor:pickerHeader.bottomAnchor constant:8.0],
        [choiceScroll.heightAnchor constraintEqualToConstant:listHeight],
        [choiceScroll.bottomAnchor constraintEqualToAnchor:twilightSafe.bottomAnchor constant:-16.0],

        [choiceStack.leadingAnchor constraintEqualToAnchor:choiceScroll.contentLayoutGuide.leadingAnchor],
        [choiceStack.trailingAnchor constraintEqualToAnchor:choiceScroll.contentLayoutGuide.trailingAnchor],
        [choiceStack.topAnchor constraintEqualToAnchor:choiceScroll.contentLayoutGuide.topAnchor],
        [choiceStack.bottomAnchor constraintEqualToAnchor:choiceScroll.contentLayoutGuide.bottomAnchor],
        [choiceStack.widthAnchor constraintEqualToAnchor:choiceScroll.frameLayoutGuide.widthAnchor]
    ]];

    self.pickerPanel.transform = CGAffineTransformMakeTranslation(0, self.panelDismissOffset);
    self.twilightVeil.alpha = 0.0;
}

- (UIButton *)promptRowWithTitle:(NSString *)title tag:(NSInteger)tag {
    UIColor *rimTone = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    UIColor *rowTone = [UIColor colorWithRed:0x0A / 255.0 green:0x0A / 255.0 blue:0x0F / 255.0 alpha:1.0];
    UIColor *captionTone = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];
    UIFont *captionFont = [UIFont fontWithName:@"HiraginoSans-W6" size:14.0];
    if (!captionFont) {
        captionFont = [UIFont systemFontOfSize:14.0 weight:UIFontWeightMedium];
    }

    UIButton *row = [UIButton buttonWithType:UIButtonTypeCustom];
    row.translatesAutoresizingMaskIntoConstraints = NO;
    row.tag = tag;
    row.backgroundColor = rowTone;
    row.layer.cornerRadius = 8.0;
    row.layer.borderWidth = 1.5;
    row.layer.borderColor = rimTone.CGColor;
    row.clipsToBounds = YES;
    [row addTarget:self action:@selector(promptRowTouched:) forControlEvents:UIControlEventTouchUpInside];

    UILabel *caption = [[UILabel alloc] init];
    caption.translatesAutoresizingMaskIntoConstraints = NO;
    caption.text = title;
    caption.textColor = captionTone;
    caption.font = captionFont;
    caption.numberOfLines = 2;
    caption.userInteractionEnabled = NO;

    UIImageView *choiceMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"affinity-choice-mark"]];
    choiceMark.translatesAutoresizingMaskIntoConstraints = NO;
    choiceMark.contentMode = UIViewContentModeScaleAspectFit;
    choiceMark.tag = 9001;
    choiceMark.userInteractionEnabled = NO;

    [row addSubview:caption];
    [row addSubview:choiceMark];
    [NSLayoutConstraint activateConstraints:@[
        [caption.leadingAnchor constraintEqualToAnchor:row.leadingAnchor constant:14.0],
        [caption.centerYAnchor constraintEqualToAnchor:row.centerYAnchor],
        [caption.trailingAnchor constraintLessThanOrEqualToAnchor:choiceMark.leadingAnchor constant:-8.0],

        [choiceMark.trailingAnchor constraintEqualToAnchor:row.trailingAnchor constant:-14.0],
        [choiceMark.centerYAnchor constraintEqualToAnchor:row.centerYAnchor],
        [choiceMark.widthAnchor constraintEqualToConstant:20.0],
        [choiceMark.heightAnchor constraintEqualToConstant:20.0]
    ]];
    return row;
}

- (void)refreshChoiceMarks {
    for (NSInteger index = 0; index < self.choiceMarks.count; index++) {
        self.choiceMarks[index].hidden = index != self.selectedPromptIndex;
    }
}

#pragma mark - Animation

- (void)animatePickerPresentation {
    [UIView animateWithDuration:0.32 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        self.twilightVeil.alpha = 1.0;
        self.pickerPanel.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)animatePickerDismissalWithCompletion:(void (^)(void))completion {
    [UIView animateWithDuration:0.26 delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
        self.twilightVeil.alpha = 0.0;
        self.pickerPanel.transform = CGAffineTransformMakeTranslation(0, self.panelDismissOffset);
    } completion:^(BOOL finished) {
        if (completion) {
            completion();
        }
    }];
}

#pragma mark - Interaction

- (void)pickerVeilTouched {
    [self dismissPickerSheet];
}

- (void)pickerConfirmTouched:(UIButton *)sender {
    NSInteger index = self.selectedPromptIndex;
    id<SparkPromptPickerSheetDelegate> delegate = self.pickerDelegate;
    [self animatePickerDismissalWithCompletion:^{
        [self dismissViewControllerAnimated:NO completion:^{
            if ([delegate respondsToSelector:@selector(sparkPromptPickerSheet:didSelectPromptAtIndex:)]) {
                [delegate sparkPromptPickerSheet:self didSelectPromptAtIndex:index];
            }
        }];
    }];
}

- (void)dismissPickerSheet {
    [self animatePickerDismissalWithCompletion:^{
        [self dismissViewControllerAnimated:NO completion:nil];
    }];
}

- (void)promptRowTouched:(UIButton *)sender {
    self.selectedPromptIndex = sender.tag;
    [self refreshChoiceMarks];
}

@end
