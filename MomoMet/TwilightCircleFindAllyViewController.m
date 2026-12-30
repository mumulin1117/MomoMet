#import "TwilightCircleFindAllyViewController.h"
#import "TwilightCircleContactsLaneViewController.h"
#import "TwilightCircleNameSearchViewController.h"
#import <Contacts/Contacts.h>

static UIColor *TwilightFindPinkTone(void) {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

static UIColor *TwilightFindMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
}

@implementation TwilightCircleFindAllyViewController

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (UIFont *)findFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)findFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    [self stageTwilightFindAllyCanvas];
}

- (UIButton *)findLaneCardWithIcon:(NSString *)iconName
                             title:(NSString *)title
                          subtitle:(NSString *)subtitle
                        singleLine:(BOOL)singleLine {
    UIButton *card = [UIButton buttonWithType:UIButtonTypeCustom];
    card.translatesAutoresizingMaskIntoConstraints = NO;
    UIColor *findLanePlateTone = TwilightFindPinkTone();
    if (singleLine) {
        card.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x10 / 255.0 blue:0x1A / 255.0 alpha:1.0];
    } else {
        card.backgroundColor = [findLanePlateTone colorWithAlphaComponent:0.19];
    }
    card.layer.cornerRadius = 12.0;
    card.layer.borderWidth = 1.5;
    card.layer.borderColor = findLanePlateTone.CGColor;
    card.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeading;

    UIImageView *glyphMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:iconName]];
    glyphMark.translatesAutoresizingMaskIntoConstraints = NO;
    glyphMark.contentMode = UIViewContentModeScaleAspectFit;

    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    titleLabel.text = title;
    titleLabel.textColor = UIColor.whiteColor;
    titleLabel.font = [self findFaceW7:15.0];

    UIImageView *chevronMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"spark-lane-chevron"]];
    chevronMark.translatesAutoresizingMaskIntoConstraints = NO;
    chevronMark.contentMode = UIViewContentModeScaleAspectFit;

    [card addSubview:glyphMark];
    [card addSubview:titleLabel];
    [card addSubview:chevronMark];

    NSMutableArray<NSLayoutConstraint *> *constraints = [NSMutableArray array];
    [constraints addObjectsFromArray:@[
        [glyphMark.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:17.0],
        [glyphMark.centerYAnchor constraintEqualToAnchor:card.centerYAnchor],
        [glyphMark.widthAnchor constraintEqualToConstant:21.0],
        [glyphMark.heightAnchor constraintEqualToConstant:21.0],

        [chevronMark.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16.0],
        [chevronMark.centerYAnchor constraintEqualToAnchor:card.centerYAnchor],
        [chevronMark.widthAnchor constraintEqualToConstant:20.0],
        [chevronMark.heightAnchor constraintEqualToConstant:20.0]
    ]];

    if (singleLine) {
        titleLabel.font = [self findFaceW5:14.0];
        [constraints addObjectsFromArray:@[
            [titleLabel.leadingAnchor constraintEqualToAnchor:glyphMark.trailingAnchor constant:12.0],
            [titleLabel.trailingAnchor constraintLessThanOrEqualToAnchor:chevronMark.leadingAnchor constant:-8.0],
            [titleLabel.centerYAnchor constraintEqualToAnchor:card.centerYAnchor]
        ]];
    } else {
        titleLabel.font = [self findFaceW7:16.0];
        titleLabel.textColor = [UIColor colorWithRed:0xF7 / 255.0 green:0xF7 / 255.0 blue:0xF9 / 255.0 alpha:1.0];

        UILabel *subtitleLabel = [[UILabel alloc] init];
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = NO;
        subtitleLabel.text = subtitle;
        subtitleLabel.textColor = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
        subtitleLabel.font = [self findFaceW5:12.0];
        subtitleLabel.numberOfLines = 1;
        [card addSubview:subtitleLabel];
        [constraints addObjectsFromArray:@[
            [titleLabel.leadingAnchor constraintEqualToAnchor:glyphMark.trailingAnchor constant:12.0],
            [titleLabel.trailingAnchor constraintLessThanOrEqualToAnchor:chevronMark.leadingAnchor constant:-8.0],
            [titleLabel.topAnchor constraintEqualToAnchor:card.topAnchor constant:20.0],
            [titleLabel.heightAnchor constraintEqualToConstant:24.0],

            [subtitleLabel.leadingAnchor constraintEqualToAnchor:titleLabel.leadingAnchor],
            [subtitleLabel.trailingAnchor constraintEqualToAnchor:titleLabel.trailingAnchor],
            [subtitleLabel.bottomAnchor constraintEqualToAnchor:card.bottomAnchor constant:-19.0],
            [subtitleLabel.heightAnchor constraintEqualToConstant:18.0]
        ]];
    }

    [NSLayoutConstraint activateConstraints:constraints];
    return card;
}

- (void)stageTwilightFindAllyCanvas {
    UIImageView *twilightVeil = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-veil"]];
    twilightVeil.translatesAutoresizingMaskIntoConstraints = NO;
    twilightVeil.contentMode = UIViewContentModeScaleAspectFill;

    UIButton *preludeRecall = [UIButton buttonWithType:UIButtonTypeSystem];
    preludeRecall.translatesAutoresizingMaskIntoConstraints = NO;
    [preludeRecall setImage:[UIImage imageNamed:@"prelude-recall"] forState:UIControlStateNormal];
    [preludeRecall addTarget:self action:@selector(preludeRecallTouched:) forControlEvents:UIControlEventTouchUpInside];

    UILabel *findBanner = [[UILabel alloc] init];
    findBanner.translatesAutoresizingMaskIntoConstraints = NO;
    findBanner.text = NSLocalizedString(@"友だちを探す", nil);
    findBanner.textColor = UIColor.whiteColor;
    findBanner.font = [self findFaceW7:17.0];
    findBanner.textAlignment = NSTextAlignmentCenter;

    UILabel *findWhisper = [[UILabel alloc] init];
    findWhisper.translatesAutoresizingMaskIntoConstraints = NO;
    findWhisper.numberOfLines = 0;
    findWhisper.textColor = TwilightFindMutedTone();
    findWhisper.font = [self findFaceW5:13.0];
    NSMutableParagraphStyle *whisperParagraph = [[NSMutableParagraphStyle alloc] init];
    whisperParagraph.lineSpacing = 6.0;
    findWhisper.attributedText = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"知っている人を名前で検索して、\nあなたのネットワークに追加できます。", nil) attributes:@{
        NSFontAttributeName: [self findFaceW5:13.0],
        NSForegroundColorAttributeName: TwilightFindMutedTone(),
        NSParagraphStyleAttributeName: whisperParagraph
    }];

    UIButton *contactsLaneCard = [self findLaneCardWithIcon:@"twilight-circle-find-contacts-glyph"
                                                     title:NSLocalizedString(@"連絡先から探す", nil)
                                                  subtitle:NSLocalizedString(@"Momolinkを使っている知り合いを確認", nil)
                                                singleLine:NO];
    [contactsLaneCard addTarget:self action:@selector(contactsLaneCardTouched:) forControlEvents:UIControlEventTouchUpInside];

    UIButton *nameSearchLaneCard = [self findLaneCardWithIcon:@"twilight-circle-find-search-row-glyph"
                                                        title:NSLocalizedString(@"名前で検索...", nil)
                                                     subtitle:nil
                                                   singleLine:YES];
    [nameSearchLaneCard addTarget:self action:@selector(nameSearchLaneCardTouched:) forControlEvents:UIControlEventTouchUpInside];

    [self.view addSubview:twilightVeil];
    [self.view addSubview:preludeRecall];
    [self.view addSubview:findBanner];
    [self.view addSubview:findWhisper];
    [self.view addSubview:contactsLaneCard];
    [self.view addSubview:nameSearchLaneCard];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [twilightVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [twilightVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [twilightVeil.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [twilightVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [preludeRecall.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:15.0],
        [preludeRecall.topAnchor constraintEqualToAnchor:safe.topAnchor constant:4.0],

        [findBanner.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [findBanner.centerYAnchor constraintEqualToAnchor:preludeRecall.centerYAnchor],

        [findWhisper.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:16.0],
        [findWhisper.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-24.0],
        [findWhisper.topAnchor constraintEqualToAnchor:preludeRecall.bottomAnchor constant:25.0],

        [contactsLaneCard.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:16.0],
        [contactsLaneCard.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-16.0],
        [contactsLaneCard.topAnchor constraintEqualToAnchor:findWhisper.bottomAnchor constant:37.0],
        [contactsLaneCard.heightAnchor constraintEqualToConstant:86.0],

        [nameSearchLaneCard.leadingAnchor constraintEqualToAnchor:contactsLaneCard.leadingAnchor],
        [nameSearchLaneCard.trailingAnchor constraintEqualToAnchor:contactsLaneCard.trailingAnchor],
        [nameSearchLaneCard.topAnchor constraintEqualToAnchor:contactsLaneCard.bottomAnchor constant:19.0],
        [nameSearchLaneCard.heightAnchor constraintEqualToConstant:54.0]
    ]];
}

- (void)preludeRecallTouched:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (BOOL)twilightContactsAccessGranted {
    CNAuthorizationStatus status = [CNContactStore authorizationStatusForEntityType:CNEntityTypeContacts];
    if (@available(iOS 18.0, *)) {
        return status == CNAuthorizationStatusAuthorized || status == CNAuthorizationStatusLimited;
    }
    return status == CNAuthorizationStatusAuthorized;
}

- (void)pushTwilightContactsLane {
    TwilightCircleContactsLaneViewController *contactsLane = [[TwilightCircleContactsLaneViewController alloc] init];
    [self.navigationController pushViewController:contactsLane animated:YES];
}

- (void)nameSearchLaneCardTouched:(UIButton *)sender {
    [TwilightCircleNameSearchViewController presentOverViewController:self initialQuery:@"" sheetTopInset:56.0];
}

- (void)contactsLaneCardTouched:(UIButton *)sender {
    if ([self twilightContactsAccessGranted]) {
        [self pushTwilightContactsLane];
        return;
    }

    CNAuthorizationStatus status = [CNContactStore authorizationStatusForEntityType:CNEntityTypeContacts];
    if (status != CNAuthorizationStatusNotDetermined) {
        return;
    }

    CNContactStore *contactStore = [[CNContactStore alloc] init];
    [contactStore requestAccessForEntityType:CNEntityTypeContacts completionHandler:^(BOOL granted, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (granted) {
                [self pushTwilightContactsLane];
            }
        });
    }];
}

@end
