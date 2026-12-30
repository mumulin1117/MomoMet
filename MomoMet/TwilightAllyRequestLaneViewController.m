#import "TwilightAllyRequestLaneViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightRemotePortrait.h"

@interface TwilightAllyRequestEntry : NSObject
@property (nonatomic, copy) NSString *requestMark;
@property (nonatomic, copy) NSString *parlorName;
@property (nonatomic, copy) NSString *portrait;
@property (nonatomic, copy) NSString *whisper;
@end

@implementation TwilightAllyRequestEntry
@end

@interface TwilightAllyRequestPlate : UIView
@property (nonatomic, copy) NSString *requestMark;
@end

@implementation TwilightAllyRequestPlate
@end

@interface TwilightAllyRequestLaneViewController ()
@property (nonatomic, copy) NSArray<TwilightAllyRequestEntry *> *entries;
@property (nonatomic, strong) UIStackView *requestStack;
@property (nonatomic, strong) UIButton *acceptAllPlate;
@property (nonatomic, strong) NSLayoutConstraint *requestScrollAboveAcceptConstraint;
@property (nonatomic, strong) NSLayoutConstraint *requestScrollToBottomConstraint;
@property (nonatomic, assign) BOOL resolveLatch;
@end

@implementation TwilightAllyRequestLaneViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)laneFaceNamed:(NSString *)name size:(CGFloat)size weight:(UIFontWeight)weight {
    UIFont *face = [UIFont fontWithName:name size:size];
    return face ?: [UIFont systemFontOfSize:size weight:weight];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    self.entries = @[];
    [self stageAllyRequestLane];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.navigationController.navigationBarHidden = YES;
    [self reloadAllyRequests];
}

- (void)stageAllyRequestLane {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;
    twilightVeil.clipsToBounds = YES;

    UIView *navPlate = [[UIView alloc] init];
    navPlate.translatesAutoresizingMaskIntoConstraints = NO;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched) forControlEvents:UIControlEventTouchUpInside];

    UILabel *navTitle = [[UILabel alloc] init];
    navTitle.translatesAutoresizingMaskIntoConstraints = NO;
    navTitle.text = NSLocalizedString(@"友達リクエスト", nil);
    navTitle.textColor = UIColor.whiteColor;
    navTitle.font = [self laneFaceNamed:@"HiraginoSans-W7" size:17.0 weight:UIFontWeightBold];
    navTitle.textAlignment = NSTextAlignmentCenter;

    UIScrollView *scroll = [[UIScrollView alloc] init];
    scroll.translatesAutoresizingMaskIntoConstraints = NO;
    scroll.alwaysBounceVertical = YES;
    scroll.showsVerticalScrollIndicator = NO;

    self.requestStack = [[UIStackView alloc] init];
    self.requestStack.translatesAutoresizingMaskIntoConstraints = NO;
    self.requestStack.axis = UILayoutConstraintAxisVertical;
    self.requestStack.spacing = 15.0;

    self.acceptAllPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.acceptAllPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.acceptAllPlate.backgroundColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    self.acceptAllPlate.layer.cornerRadius = 8.0;
    self.acceptAllPlate.clipsToBounds = YES;
    [self.acceptAllPlate setTitle:NSLocalizedString(@"すべて承認", nil) forState:UIControlStateNormal];
    [self.acceptAllPlate setTitleColor:[UIColor colorWithRed:0x0A / 255.0 green:0x0A / 255.0 blue:0x0F / 255.0 alpha:1.0] forState:UIControlStateNormal];
    self.acceptAllPlate.titleLabel.font = [self laneFaceNamed:@"HiraginoSans-W7" size:15.0 weight:UIFontWeightBold];
    [self.acceptAllPlate addTarget:self action:@selector(acceptAllTouched) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:navPlate];
    [navPlate addSubview:preludeRecall];
    [navPlate addSubview:navTitle];
    [self.view addSubview:scroll];
    [scroll addSubview:self.requestStack];
    [self.view addSubview:self.acceptAllPlate];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    self.requestScrollAboveAcceptConstraint = [scroll.bottomAnchor constraintEqualToAnchor:self.acceptAllPlate.topAnchor constant:-12.0];
    self.requestScrollToBottomConstraint = [scroll.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor];
    self.requestScrollToBottomConstraint.active = NO;

    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [navPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [navPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [navPlate.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [navPlate.heightAnchor constraintEqualToConstant:44.0],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:navPlate.leadingAnchor constant:8.0],
        [preludeRecall.centerYAnchor constraintEqualToAnchor:navPlate.centerYAnchor],
        [preludeRecall.widthAnchor constraintEqualToConstant:44.0],
        [preludeRecall.heightAnchor constraintEqualToConstant:44.0],

        [navTitle.centerXAnchor constraintEqualToAnchor:navPlate.centerXAnchor],
        [navTitle.centerYAnchor constraintEqualToAnchor:navPlate.centerYAnchor],

        [scroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [scroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [scroll.topAnchor constraintEqualToAnchor:navPlate.bottomAnchor constant:8.0],
        self.requestScrollAboveAcceptConstraint,

        [self.requestStack.leadingAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.leadingAnchor constant:16.0],
        [self.requestStack.trailingAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.trailingAnchor constant:-16.0],
        [self.requestStack.topAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.topAnchor constant:8.0],
        [self.requestStack.bottomAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.bottomAnchor constant:-8.0],
        [self.requestStack.widthAnchor constraintEqualToAnchor:scroll.frameLayoutGuide.widthAnchor constant:-32.0],

        [self.acceptAllPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:24.0],
        [self.acceptAllPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24.0],
        [self.acceptAllPlate.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-12.0],
        [self.acceptAllPlate.heightAnchor constraintEqualToConstant:50.0]
    ]];
}

- (TwilightAllyRequestEntry *)entryFromDictionary:(NSDictionary *)item {
    NSString *requestMark = [item[@"requestMark"] isKindOfClass:[NSString class]] ? item[@"requestMark"] : @"";
    NSString *whisper = [item[@"whisper"] isKindOfClass:[NSString class]] ? item[@"whisper"] : @"";
    if (requestMark.length == 0 || whisper.length == 0) {
        return nil;
    }
    TwilightAllyRequestEntry *entry = [[TwilightAllyRequestEntry alloc] init];
    entry.requestMark = requestMark;
    entry.parlorName = [item[@"parlorName"] isKindOfClass:[NSString class]] ? item[@"parlorName"] : @"";
    entry.portrait = [item[@"portrait"] isKindOfClass:[NSString class]] ? item[@"portrait"] : @"";
    entry.whisper = whisper;
    return entry;
}

- (void)applyEntries:(NSArray<TwilightAllyRequestEntry *> *)entries {
    self.entries = entries ?: @[];
    for (UIView *row in self.requestStack.arrangedSubviews) {
        [self.requestStack removeArrangedSubview:row];
        [row removeFromSuperview];
    }
    for (TwilightAllyRequestEntry *entry in self.entries) {
        [self.requestStack addArrangedSubview:[self requestPlateForEntry:entry]];
    }
    BOOL hasRequests = self.entries.count > 0;
    self.acceptAllPlate.hidden = !hasRequests;
    self.requestScrollAboveAcceptConstraint.active = hasRequests;
    self.requestScrollToBottomConstraint.active = !hasRequests;
}

- (UIView *)requestPlateForEntry:(TwilightAllyRequestEntry *)entry {
    TwilightAllyRequestPlate *plate = [[TwilightAllyRequestPlate alloc] init];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.requestMark = entry.requestMark;
    plate.backgroundColor = [UIColor colorWithRed:0x3F / 255.0 green:0x09 / 255.0 blue:0x1B / 255.0 alpha:1.0];
    plate.layer.cornerRadius = 18.0;
    plate.clipsToBounds = YES;

    UIImageView *portrait = [[UIImageView alloc] init];
    portrait.translatesAutoresizingMaskIntoConstraints = NO;
    portrait.contentMode = UIViewContentModeScaleAspectFill;
    portrait.clipsToBounds = YES;
    portrait.layer.cornerRadius = 27.5;
    portrait.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];
    [TwilightRemotePortrait applyPortraitURL:entry.portrait toImageView:portrait];

    UILabel *nameLabel = [[UILabel alloc] init];
    nameLabel.translatesAutoresizingMaskIntoConstraints = NO;
    nameLabel.text = entry.parlorName;
    nameLabel.textColor = UIColor.whiteColor;
    nameLabel.font = [self laneFaceNamed:@"HiraginoSans-W7" size:15.0 weight:UIFontWeightBold];
    nameLabel.numberOfLines = 1;
    nameLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    [nameLabel setContentCompressionResistancePriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];

    UILabel *whisperLabel = [[UILabel alloc] init];
    whisperLabel.translatesAutoresizingMaskIntoConstraints = NO;
    whisperLabel.numberOfLines = 2;
    whisperLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    NSMutableParagraphStyle *whisperStyle = [[NSMutableParagraphStyle alloc] init];
    whisperStyle.lineSpacing = 4.0;
    whisperStyle.lineBreakMode = NSLineBreakByTruncatingTail;
    whisperLabel.attributedText = [[NSAttributedString alloc] initWithString:entry.whisper ?: @"" attributes:@{
        NSFontAttributeName: [self laneFaceNamed:@"HiraginoSans-W3" size:12.0 weight:UIFontWeightLight],
        NSForegroundColorAttributeName: [UIColor colorWithWhite:1.0 alpha:0.72],
        NSParagraphStyleAttributeName: whisperStyle
    }];
    [whisperLabel setContentCompressionResistancePriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];

    UIColor *decisionTitleColor = [UIColor colorWithRed:0x0B / 255.0 green:0x0B / 255.0 blue:0x0B / 255.0 alpha:1.0];
    UIButton *acceptPlate = [self decisionPlateWithTitle:NSLocalizedString(@"承認する", nil)
                                         backgroundColor:[UIColor colorWithRed:0xFF / 255.0 green:0xE1 / 255.0 blue:0x4A / 255.0 alpha:1.0]
                                              titleColor:decisionTitleColor
                                                  action:@selector(acceptTouched:)];
    UIButton *rejectPlate = [self decisionPlateWithTitle:NSLocalizedString(@"拒否する", nil)
                                         backgroundColor:[UIColor colorWithRed:0x54 / 255.0 green:0x54 / 255.0 blue:0x54 / 255.0 alpha:1.0]
                                              titleColor:UIColor.whiteColor
                                                  action:@selector(rejectTouched:)];

    UIStackView *decisionLane = [[UIStackView alloc] initWithArrangedSubviews:@[acceptPlate, rejectPlate]];
    decisionLane.translatesAutoresizingMaskIntoConstraints = NO;
    decisionLane.axis = UILayoutConstraintAxisVertical;
    decisionLane.spacing = 14.0;
    decisionLane.alignment = UIStackViewAlignmentFill;

    UIStackView *copyLane = [[UIStackView alloc] initWithArrangedSubviews:@[nameLabel, whisperLabel]];
    copyLane.translatesAutoresizingMaskIntoConstraints = NO;
    copyLane.axis = UILayoutConstraintAxisVertical;
    copyLane.spacing = 10.0;
    copyLane.alignment = UIStackViewAlignmentFill;

    [plate addSubview:portrait];
    [plate addSubview:copyLane];
    [plate addSubview:decisionLane];

    [NSLayoutConstraint activateConstraints:@[
        [plate.heightAnchor constraintEqualToConstant:87.0],

        [portrait.leadingAnchor constraintEqualToAnchor:plate.leadingAnchor constant:13.0],
        [portrait.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],
        [portrait.widthAnchor constraintEqualToConstant:55.0],
        [portrait.heightAnchor constraintEqualToConstant:55.0],

        [acceptPlate.widthAnchor constraintEqualToConstant:60.0],
        [acceptPlate.heightAnchor constraintEqualToConstant:24.0],
        [rejectPlate.widthAnchor constraintEqualToConstant:60.0],
        [rejectPlate.heightAnchor constraintEqualToConstant:24.0],
        [decisionLane.trailingAnchor constraintEqualToAnchor:plate.trailingAnchor constant:-13.0],
        [decisionLane.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor],

        [copyLane.leadingAnchor constraintEqualToAnchor:portrait.trailingAnchor constant:10.0],
        [copyLane.trailingAnchor constraintEqualToAnchor:decisionLane.leadingAnchor constant:-18.0],
        [copyLane.centerYAnchor constraintEqualToAnchor:plate.centerYAnchor]
    ]];
    return plate;
}

- (UIButton *)decisionPlateWithTitle:(NSString *)title
                    backgroundColor:(UIColor *)backgroundColor
                         titleColor:(UIColor *)titleColor
                             action:(SEL)action {
    UIButton *plate = [UIButton buttonWithType:UIButtonTypeCustom];
    plate.translatesAutoresizingMaskIntoConstraints = NO;
    plate.backgroundColor = backgroundColor;
    plate.layer.cornerRadius = 12.0;
    plate.clipsToBounds = YES;
    plate.contentEdgeInsets = UIEdgeInsetsZero;
    [plate setTitle:title forState:UIControlStateNormal];
    [plate setTitleColor:titleColor forState:UIControlStateNormal];
    plate.titleLabel.font = [self laneFaceNamed:@"HiraginoSans-W4" size:12.0 weight:UIFontWeightRegular];
    plate.titleLabel.adjustsFontSizeToFitWidth = NO;
    [plate setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [plate setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [plate addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    return plate;
}

- (NSString *)requestMarkForControl:(UIView *)control {
    UIView *cursor = control;
    while (cursor) {
        if ([cursor isKindOfClass:[TwilightAllyRequestPlate class]]) {
            return ((TwilightAllyRequestPlate *)cursor).requestMark ?: @"";
        }
        cursor = cursor.superview;
    }
    return @"";
}

- (void)reloadAllyRequests {
    if (![[TwilightParlorReach shared] hasActiveLedgerSession]) {
        [self applyEntries:@[]];
        return;
    }
    [[TwilightParlorReach shared] fetchAtriumAllyRequestsWithCompletion:^(NSArray<NSDictionary *> *requests, BOOL approved, NSError *error) {
        (void)approved;
        if (error) {
            return;
        }
        [self applyParsedRequests:requests ?: @[]];
    }];
}

- (void)applyParsedRequests:(NSArray<NSDictionary *> *)requests {
    NSMutableArray<TwilightAllyRequestEntry *> *entries = [NSMutableArray array];
    for (NSDictionary *item in requests) {
        TwilightAllyRequestEntry *entry = [self entryFromDictionary:item];
        if (entry) {
            [entries addObject:entry];
        }
    }
    [self applyEntries:entries];
}

- (void)resolveRequestMarks:(NSArray<NSString *> *)requestMarks decision:(NSString *)decision {
    if (self.resolveLatch || requestMarks.count == 0) {
        return;
    }
    self.resolveLatch = YES;
    self.acceptAllPlate.enabled = NO;
    [[TwilightParlorReach shared] dismissAtriumAllyRequestsWithMarks:requestMarks decision:decision completion:^(NSArray<NSDictionary *> *requests, NSError *error) {
        self.resolveLatch = NO;
        self.acceptAllPlate.enabled = YES;
        if (error) {
            return;
        }
        [self applyParsedRequests:requests ?: @[]];
    }];
}

- (void)acceptTouched:(UIButton *)sender {
    NSString *mark = [self requestMarkForControl:sender];
    if (mark.length == 0) {
        return;
    }
    [self resolveRequestMarks:@[mark] decision:@"accept"];
}

- (void)rejectTouched:(UIButton *)sender {
    NSString *mark = [self requestMarkForControl:sender];
    if (mark.length == 0) {
        return;
    }
    [self resolveRequestMarks:@[mark] decision:@"reject"];
}

- (void)acceptAllTouched {
    NSMutableArray<NSString *> *marks = [NSMutableArray array];
    for (TwilightAllyRequestEntry *entry in self.entries) {
        if (entry.requestMark.length > 0) {
            [marks addObject:entry.requestMark];
        }
    }
    [self resolveRequestMarks:marks decision:@"accept"];
}

- (void)preludeRecallTouched {
    [self.navigationController popViewControllerAnimated:YES];
}

@end
