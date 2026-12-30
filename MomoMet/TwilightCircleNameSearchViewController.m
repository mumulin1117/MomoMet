#import "TwilightCircleNameSearchViewController.h"
#import "TwilightAtriumFeedCandidateRecord.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightExploreSignalDetailViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightRemotePortrait.h"
#import "TwilightBlankEditing.h"

static const CGFloat kCircleSearchPlateInset = 16.0;
static const CGFloat kCircleSearchFieldInset = 24.0;
static const CGFloat kCircleSearchFieldHeight = 50.0;
static const CGFloat kCircleSearchFieldTopGap = 24.0;
static const CGFloat kCircleSearchColumnGap = 10.0;
static const CGFloat kCircleSearchRowGap = 10.0;
static const CGFloat kCircleSearchCardAspect = 1.32;
static const CGFloat kCircleSearchCardCorner = 12.0;
static const CGFloat kCircleSearchCaptionInset = 8.0;

@interface TwilightCircleSearchCandidateCell : UICollectionViewCell

@property (nonatomic, strong) UIImageView *coverMark;
@property (nonatomic, strong) UIView *captionPlate;
@property (nonatomic, strong) UIImageView *favorPortraitMark;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) NSLayoutConstraint *nameLeadingToFavorConstraint;
@property (nonatomic, strong) NSLayoutConstraint *nameLeadingToCaptionConstraint;

@end

@implementation TwilightCircleSearchCandidateCell

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.contentView.layer.cornerRadius = kCircleSearchCardCorner;
        self.contentView.clipsToBounds = YES;

        self.coverMark = [[UIImageView alloc] init];
        self.coverMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.coverMark.contentMode = UIViewContentModeScaleAspectFill;
        self.coverMark.clipsToBounds = YES;
        self.coverMark.backgroundColor = [UIColor colorWithRed:0x1A / 255.0 green:0x18 / 255.0 blue:0x22 / 255.0 alpha:1.0];

        self.captionPlate = [[UIView alloc] init];
        self.captionPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.captionPlate.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.55];
        self.captionPlate.layer.cornerRadius = kCircleSearchCardCorner;
        self.captionPlate.clipsToBounds = YES;

        self.favorPortraitMark = [[UIImageView alloc] init];
        self.favorPortraitMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.favorPortraitMark.layer.cornerRadius = 13.0;
        self.favorPortraitMark.clipsToBounds = YES;
        self.favorPortraitMark.contentMode = UIViewContentModeScaleAspectFill;
        self.favorPortraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.12];
        self.favorPortraitMark.layer.borderWidth = 1.0;
        self.favorPortraitMark.layer.borderColor = UIColor.whiteColor.CGColor;

        self.nameLabel = [[UILabel alloc] init];
        self.nameLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.nameLabel.textColor = UIColor.whiteColor;
        self.nameLabel.font = [UIFont fontWithName:@"HiraginoSans-W6" size:13.0] ?: [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];

        self.subtitleLabel = [[UILabel alloc] init];
        self.subtitleLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.subtitleLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.82];
        self.subtitleLabel.font = [UIFont fontWithName:@"HiraginoSans-W3" size:10.0] ?: [UIFont systemFontOfSize:10 weight:UIFontWeightLight];

        [self.contentView addSubview:self.coverMark];
        [self.contentView addSubview:self.captionPlate];
        [self.captionPlate addSubview:self.favorPortraitMark];
        [self.captionPlate addSubview:self.nameLabel];
        [self.captionPlate addSubview:self.subtitleLabel];

        self.nameLeadingToFavorConstraint = [self.nameLabel.leadingAnchor constraintEqualToAnchor:self.favorPortraitMark.trailingAnchor constant:8.0];
        self.nameLeadingToCaptionConstraint = [self.nameLabel.leadingAnchor constraintEqualToAnchor:self.captionPlate.leadingAnchor constant:10.0];
        self.nameLeadingToFavorConstraint.active = YES;

        [NSLayoutConstraint activateConstraints:@[
            [self.coverMark.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor],
            [self.coverMark.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor],
            [self.coverMark.topAnchor constraintEqualToAnchor:self.contentView.topAnchor],
            [self.coverMark.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor],

            [self.captionPlate.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:kCircleSearchCaptionInset],
            [self.captionPlate.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-kCircleSearchCaptionInset],
            [self.captionPlate.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-kCircleSearchCaptionInset],
            [self.captionPlate.heightAnchor constraintEqualToConstant:52.0],

            [self.favorPortraitMark.leadingAnchor constraintEqualToAnchor:self.captionPlate.leadingAnchor constant:8.0],
            [self.favorPortraitMark.centerYAnchor constraintEqualToAnchor:self.captionPlate.centerYAnchor],
            [self.favorPortraitMark.widthAnchor constraintEqualToConstant:26.0],
            [self.favorPortraitMark.heightAnchor constraintEqualToConstant:26.0],

            self.nameLeadingToFavorConstraint,
            [self.nameLabel.trailingAnchor constraintEqualToAnchor:self.captionPlate.trailingAnchor constant:-8.0],
            [self.nameLabel.topAnchor constraintEqualToAnchor:self.captionPlate.topAnchor constant:10.0],

            [self.subtitleLabel.leadingAnchor constraintEqualToAnchor:self.nameLabel.leadingAnchor],
            [self.subtitleLabel.trailingAnchor constraintEqualToAnchor:self.nameLabel.trailingAnchor],
            [self.subtitleLabel.topAnchor constraintEqualToAnchor:self.nameLabel.bottomAnchor constant:6.0]
        ]];
    }
    return self;
}

- (void)applyCandidate:(TwilightAtriumFeedCandidateRecord *)candidate {
    BOOL hasFavor = candidate.favorMark.length > 0;
    self.favorPortraitMark.hidden = !hasFavor;
    self.nameLeadingToFavorConstraint.active = hasFavor;
    self.nameLeadingToCaptionConstraint.active = !hasFavor;
    self.nameLabel.text = candidate.parlorName.length > 0 ? candidate.parlorName : candidate.ledgerMark;
    self.subtitleLabel.text = [candidate circleSearchSubtitle];
    NSString *coverURL = candidate.portrait.length > 0 ? candidate.portrait : candidate.spotlightCover;
    [TwilightRemotePortrait applyPortraitURL:coverURL toImageView:self.coverMark];
    if (hasFavor) {
        [TwilightRemotePortrait applyPortraitURL:candidate.favorPortrait toImageView:self.favorPortraitMark];
    } else {
        self.favorPortraitMark.image = nil;
    }
}

- (void)prepareForReuse {
    [super prepareForReuse];
    self.coverMark.image = nil;
    self.favorPortraitMark.image = nil;
    self.nameLabel.text = @"";
    self.subtitleLabel.text = @"";
}

@end

static const CGFloat kCircleSearchDefaultSheetTopInset = 91.0;

@interface TwilightCircleNameSearchViewController () <UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UITextFieldDelegate>

@property (nonatomic, copy) NSString *initialQuery;
@property (nonatomic, assign) CGFloat sheetTopInset;
@property (nonatomic, weak) UIViewController *navigationHost;
@property (nonatomic, strong) UIView *twilightDimVeil;
@property (nonatomic, strong) UIView *topDismissPlate;
@property (nonatomic, strong) UIView *resultsPanel;
@property (nonatomic, strong) UITextField *searchDraft;
@property (nonatomic, strong) UIButton *searchClearPlate;
@property (nonatomic, strong) UICollectionView *resultsGrid;
@property (nonatomic, copy) NSArray<TwilightAtriumFeedCandidateRecord *> *searchCandidates;
@property (nonatomic, strong) NSTimer *searchPulseTimer;
@property (nonatomic, copy) NSString *searchPulseQuery;

@end

@implementation TwilightCircleNameSearchViewController

+ (void)presentOverViewController:(UIViewController *)host initialQuery:(NSString *)initialQuery {
    [self presentOverViewController:host initialQuery:initialQuery sheetTopInset:kCircleSearchDefaultSheetTopInset];
}

+ (void)presentOverViewController:(UIViewController *)host
                    initialQuery:(NSString *)initialQuery
                   sheetTopInset:(CGFloat)sheetTopInset {
    if (!host) {
        return;
    }
    NSString *trimmed = [initialQuery stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    TwilightCircleNameSearchViewController *sheet = [[TwilightCircleNameSearchViewController alloc] initWithInitialQuery:trimmed sheetTopInset:sheetTopInset];
    sheet.navigationHost = host;
    sheet.modalPresentationStyle = UIModalPresentationOverFullScreen;
    sheet.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    [host presentViewController:sheet animated:NO completion:^{
        [sheet animateCircleSearchPresentation];
    }];
}

- (instancetype)initWithInitialQuery:(NSString *)initialQuery sheetTopInset:(CGFloat)sheetTopInset {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _initialQuery = [initialQuery stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        _sheetTopInset = sheetTopInset;
        _searchCandidates = @[];
    }
    return self;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleLightContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    [self stageCircleNameSearchCanvas];
    self.searchDraft.text = self.initialQuery;
    [self refreshCircleSearchClearVisibility];
    [self scheduleCircleSearchPulse];
    self.twilightDimVeil.alpha = 0.0;
    self.resultsPanel.transform = CGAffineTransformMakeTranslation(0, self.view.bounds.size.height);
    [self installTwilightBlankDismissEditing];
    [self installTwilightBlankDismissEditingOnView:self.resultsGrid];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self.searchDraft becomeFirstResponder];
}

- (void)animateCircleSearchPresentation {
    [UIView animateWithDuration:0.34 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        self.twilightDimVeil.alpha = 1.0;
        self.resultsPanel.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)dismissCircleSearchSheetWithCompletion:(void (^)(void))completion {
    [self.searchDraft resignFirstResponder];
    [UIView animateWithDuration:0.28 delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
        self.twilightDimVeil.alpha = 0.0;
        self.resultsPanel.transform = CGAffineTransformMakeTranslation(0, self.view.bounds.size.height);
    } completion:^(BOOL finished) {
        [self dismissViewControllerAnimated:NO completion:completion];
    }];
}

- (void)dealloc {
    [self.searchPulseTimer invalidate];
}

- (void)stageCircleNameSearchCanvas {
    self.topDismissPlate = [[UIView alloc] init];
    self.topDismissPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.topDismissPlate.backgroundColor = UIColor.clearColor;
    UITapGestureRecognizer *topTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(circleSearchVeilTouched)];
    [self.topDismissPlate addGestureRecognizer:topTap];

    self.twilightDimVeil = [[UIView alloc] init];
    self.twilightDimVeil.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightDimVeil.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.45];
    UITapGestureRecognizer *veilTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(circleSearchVeilTouched)];
    [self.twilightDimVeil addGestureRecognizer:veilTap];

    UIColor *sheetRimTone = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:1.0];
    self.resultsPanel = [[UIView alloc] init];
    self.resultsPanel.translatesAutoresizingMaskIntoConstraints = NO;
    self.resultsPanel.backgroundColor = [UIColor colorWithRed:0x0D / 255.0 green:0x0C / 255.0 blue:0x12 / 255.0 alpha:1.0];
    self.resultsPanel.layer.cornerRadius = 20.0;
    self.resultsPanel.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    self.resultsPanel.layer.borderWidth = 1.5;
    self.resultsPanel.layer.borderColor = sheetRimTone.CGColor;
    self.resultsPanel.clipsToBounds = YES;

    UIView *sheetDragLatch = [[UIView alloc] init];
    sheetDragLatch.translatesAutoresizingMaskIntoConstraints = NO;
    sheetDragLatch.backgroundColor = sheetRimTone;
    sheetDragLatch.layer.cornerRadius = 2.0;
    sheetDragLatch.accessibilityLabel = NSLocalizedString(@"閉じる", nil);
    sheetDragLatch.isAccessibilityElement = YES;
    sheetDragLatch.accessibilityTraits = UIAccessibilityTraitButton;
    UITapGestureRecognizer *latchTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(circleSearchVeilTouched)];
    [sheetDragLatch addGestureRecognizer:latchTap];

    UIView *searchFieldPlate = [[UIView alloc] init];
    searchFieldPlate.translatesAutoresizingMaskIntoConstraints = NO;
    searchFieldPlate.backgroundColor = [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:0.62];
    searchFieldPlate.layer.cornerRadius = 25.0;

    UIImageView *searchGlyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-find-search-row-glyph"]];
    searchGlyph.translatesAutoresizingMaskIntoConstraints = NO;
    searchGlyph.contentMode = UIViewContentModeScaleAspectFit;

    self.searchDraft = [[UITextField alloc] init];
    self.searchDraft.translatesAutoresizingMaskIntoConstraints = NO;
    self.searchDraft.textColor = UIColor.whiteColor;
    self.searchDraft.font = [UIFont fontWithName:@"HiraginoSans-W5" size:15.0] ?: [UIFont systemFontOfSize:15 weight:UIFontWeightMedium];
    self.searchDraft.returnKeyType = UIReturnKeySearch;
    self.searchDraft.autocorrectionType = UITextAutocorrectionTypeNo;
    self.searchDraft.autocapitalizationType = UITextAutocapitalizationTypeNone;
    self.searchDraft.delegate = self;
    self.searchDraft.tintColor = [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
    UIColor *hintTone = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
    self.searchDraft.attributedPlaceholder = [[NSAttributedString alloc] initWithString:NSLocalizedString(@"追加する人を検索…", nil) attributes:@{
        NSForegroundColorAttributeName: hintTone,
        NSFontAttributeName: self.searchDraft.font
    }];
    [self.searchDraft addTarget:self action:@selector(circleSearchDraftChanged) forControlEvents:UIControlEventEditingChanged];

    self.searchClearPlate = [UIButton buttonWithType:UIButtonTypeCustom];
    self.searchClearPlate.translatesAutoresizingMaskIntoConstraints = NO;
    [self.searchClearPlate setImage:[UIImage imageNamed:@"twilight-circle-search-clear-plate"] forState:UIControlStateNormal];
    self.searchClearPlate.hidden = YES;
    [self.searchClearPlate addTarget:self action:@selector(circleSearchClearTouched) forControlEvents:UIControlEventTouchUpInside];

    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.minimumInteritemSpacing = kCircleSearchColumnGap;
    layout.minimumLineSpacing = kCircleSearchRowGap;
    self.resultsGrid = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    self.resultsGrid.translatesAutoresizingMaskIntoConstraints = NO;
    self.resultsGrid.backgroundColor = UIColor.clearColor;
    self.resultsGrid.alwaysBounceVertical = YES;
    self.resultsGrid.delegate = self;
    self.resultsGrid.dataSource = self;
    self.resultsGrid.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    [self.resultsGrid registerClass:[TwilightCircleSearchCandidateCell class] forCellWithReuseIdentifier:@"TwilightCircleSearchCandidateCell"];

    [searchFieldPlate addSubview:searchGlyph];
    [searchFieldPlate addSubview:self.searchDraft];
    [searchFieldPlate addSubview:self.searchClearPlate];
    [self.resultsPanel addSubview:sheetDragLatch];
    [self.resultsPanel addSubview:searchFieldPlate];
    [self.resultsPanel addSubview:self.resultsGrid];
    [self.view addSubview:self.topDismissPlate];
    [self.view addSubview:self.twilightDimVeil];
    [self.view addSubview:self.resultsPanel];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [self.topDismissPlate.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.topDismissPlate.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.topDismissPlate.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [self.topDismissPlate.heightAnchor constraintEqualToConstant:self.sheetTopInset],

        [self.twilightDimVeil.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.twilightDimVeil.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.twilightDimVeil.topAnchor constraintEqualToAnchor:self.resultsPanel.topAnchor],
        [self.twilightDimVeil.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [self.resultsPanel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.resultsPanel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.resultsPanel.topAnchor constraintEqualToAnchor:safe.topAnchor constant:self.sheetTopInset],
        [self.resultsPanel.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],

        [sheetDragLatch.centerXAnchor constraintEqualToAnchor:self.resultsPanel.centerXAnchor],
        [sheetDragLatch.topAnchor constraintEqualToAnchor:self.resultsPanel.topAnchor constant:22.0],
        [sheetDragLatch.widthAnchor constraintEqualToConstant:40.0],
        [sheetDragLatch.heightAnchor constraintEqualToConstant:4.0],

        [searchFieldPlate.leadingAnchor constraintEqualToAnchor:self.resultsPanel.leadingAnchor constant:kCircleSearchFieldInset],
        [searchFieldPlate.trailingAnchor constraintEqualToAnchor:self.resultsPanel.trailingAnchor constant:-kCircleSearchFieldInset],
        [searchFieldPlate.topAnchor constraintEqualToAnchor:sheetDragLatch.bottomAnchor constant:kCircleSearchFieldTopGap],
        [searchFieldPlate.heightAnchor constraintEqualToConstant:kCircleSearchFieldHeight],

        [searchGlyph.leadingAnchor constraintEqualToAnchor:searchFieldPlate.leadingAnchor constant:14.0],
        [searchGlyph.centerYAnchor constraintEqualToAnchor:searchFieldPlate.centerYAnchor],
        [searchGlyph.widthAnchor constraintEqualToConstant:20.0],
        [searchGlyph.heightAnchor constraintEqualToConstant:20.0],

        [self.searchClearPlate.trailingAnchor constraintEqualToAnchor:searchFieldPlate.trailingAnchor constant:-10.0],
        [self.searchClearPlate.centerYAnchor constraintEqualToAnchor:searchFieldPlate.centerYAnchor],
        [self.searchClearPlate.widthAnchor constraintEqualToConstant:28.0],
        [self.searchClearPlate.heightAnchor constraintEqualToConstant:28.0],

        [self.searchDraft.leadingAnchor constraintEqualToAnchor:searchGlyph.trailingAnchor constant:10.0],
        [self.searchDraft.trailingAnchor constraintEqualToAnchor:self.searchClearPlate.leadingAnchor constant:-8.0],
        [self.searchDraft.centerYAnchor constraintEqualToAnchor:searchFieldPlate.centerYAnchor],

        [self.resultsGrid.leadingAnchor constraintEqualToAnchor:self.resultsPanel.leadingAnchor constant:kCircleSearchPlateInset],
        [self.resultsGrid.trailingAnchor constraintEqualToAnchor:self.resultsPanel.trailingAnchor constant:-kCircleSearchPlateInset],
        [self.resultsGrid.topAnchor constraintEqualToAnchor:searchFieldPlate.bottomAnchor constant:16.0],
        [self.resultsGrid.bottomAnchor constraintEqualToAnchor:self.resultsPanel.bottomAnchor]
    ]];
}

#pragma mark - Interaction

- (void)circleSearchVeilTouched {
    [self dismissCircleSearchSheetWithCompletion:nil];
}

#pragma mark - Search

- (void)scheduleCircleSearchPulse {
    [self.searchPulseTimer invalidate];
    NSString *query = [self.searchDraft.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    self.searchPulseQuery = query;
    if (query.length == 0) {
        self.searchCandidates = @[];
        [self.resultsGrid reloadData];
        return;
    }
    self.searchPulseTimer = [NSTimer scheduledTimerWithTimeInterval:0.32
                                                           target:self
                                                         selector:@selector(circleSearchPulseFired)
                                                         userInfo:nil
                                                          repeats:NO];
}

- (void)circleSearchPulseFired {
    NSString *query = [self.searchDraft.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (![query isEqualToString:self.searchPulseQuery]) {
        return;
    }
    [self performCircleSearchWithQuery:query];
}

- (void)performCircleSearchWithQuery:(NSString *)query {
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (viewerMark.length == 0) {
        return;
    }
    [[TwilightParlorReach shared] fetchCircleSearchForViewerMark:viewerMark query:query completion:^(NSArray<TwilightAtriumFeedCandidateRecord *> *candidates, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            NSString *liveQuery = [self.searchDraft.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
            if (![liveQuery isEqualToString:query]) {
                return;
            }
            if (error) {
                self.searchCandidates = @[];
            } else {
                self.searchCandidates = candidates ?: @[];
            }
            [self.resultsGrid reloadData];
        });
    }];
}

- (void)circleSearchDraftChanged {
    [self refreshCircleSearchClearVisibility];
    [self scheduleCircleSearchPulse];
}

- (void)refreshCircleSearchClearVisibility {
    self.searchClearPlate.hidden = self.searchDraft.text.length == 0;
}

- (void)circleSearchClearTouched {
    self.searchDraft.text = @"";
    [self refreshCircleSearchClearVisibility];
    self.searchCandidates = @[];
    [self.resultsGrid reloadData];
    [self.searchDraft becomeFirstResponder];
}

#pragma mark - UITextFieldDelegate

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [self performCircleSearchWithQuery:[textField.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]]];
    return YES;
}

#pragma mark - UICollectionView

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.searchCandidates.count;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    TwilightCircleSearchCandidateCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TwilightCircleSearchCandidateCell" forIndexPath:indexPath];
    [cell applyCandidate:self.searchCandidates[(NSUInteger)indexPath.item]];
    return cell;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    CGFloat width = floor((collectionView.bounds.size.width - kCircleSearchColumnGap) / 2.0);
    CGFloat height = floor(width * kCircleSearchCardAspect);
    return CGSizeMake(width, height);
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    [collectionView deselectItemAtIndexPath:indexPath animated:YES];
    TwilightAtriumFeedCandidateRecord *candidate = self.searchCandidates[(NSUInteger)indexPath.item];
    if (candidate.ledgerMark.length == 0) {
        return;
    }
    NSString *viewer = [[TwilightParlorReach shared] activeLedgerMark];
    [[TwilightParlorReach shared] fetchAtriumSignalsForParlorMark:candidate.ledgerMark
                                                 viewerLedgerMark:viewer
                                                       completion:^(NSArray<TwilightAtriumSignalRecord *> *signals, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (error) {
                [self presentCircleSearchAlert:error.localizedDescription ?: NSLocalizedString(@"投稿を読み込めませんでした。", nil)];
                return;
            }
            TwilightAtriumSignalRecord *signal = [TwilightAtriumFeedCandidateRecord preferredIcebreakSignalFromSignals:signals];
            if (!signal) {
                [self presentCircleSearchAlert:NSLocalizedString(@"まだ投稿がありません。", nil)];
                return;
            }
            [candidate applyFeedRecommendationContextToSignal:signal];
            TwilightExploreSignalDetailViewController *detail = [[TwilightExploreSignalDetailViewController alloc] initWithSignalRecord:signal];
            UIViewController *host = self.navigationHost ?: self.presentingViewController;
            UINavigationController *navigation = host.navigationController;
            [self dismissCircleSearchSheetWithCompletion:^{
                [navigation pushViewController:detail animated:YES];
            }];
        });
    }];
}

- (void)presentCircleSearchAlert:(NSString *)message {
    if (message.length == 0) {
        return;
    }
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

@end
