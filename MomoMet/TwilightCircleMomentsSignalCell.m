#import "TwilightCircleMomentsSignalCell.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightRemotePortrait.h"

static UIColor *TwilightCircleMomentsMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
}

static UIColor *TwilightCircleMomentsPinkTone(void) {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

static UIColor *TwilightCircleMomentsMetricPlateTone(void) {
    return [UIColor colorWithRed:0x17 / 255.0 green:0x15 / 255.0 blue:0x1D / 255.0 alpha:1.0];
}

static CGFloat const kTwilightCircleMomentsMetricPlateHeight = 32.0;
static CGFloat const kTwilightCircleMomentsMetricGlyphLeading = 10.0;
static CGFloat const kTwilightCircleMomentsMetricLabelTrailing = 12.0;
static CGFloat const kTwilightCircleMomentsMetricGlyphLabelGap = 8.0;
static CGFloat const kTwilightCircleMomentsMetricGlyphSize = 17.0;
static CGFloat const kTwilightCircleMomentsMetricPlateHorizontalPadding =
    kTwilightCircleMomentsMetricGlyphLeading + kTwilightCircleMomentsMetricGlyphSize + kTwilightCircleMomentsMetricGlyphLabelGap + kTwilightCircleMomentsMetricLabelTrailing;
static CGFloat const kTwilightCircleMomentsMetricPlateSpacing = 15.0;

static NSString *TwilightCircleMomentsCountCaption(NSInteger count) {
    if (count >= 10000) {
        return [NSString stringWithFormat:@"%.1fK", count / 1000.0];
    }
    if (count >= 1000) {
        CGFloat thousands = count / 1000.0;
        return [NSString stringWithFormat:@"%.1fK", thousands];
    }
    return [NSString stringWithFormat:@"%ld", (long)count];
}

@interface TwilightCircleMomentsSignalCell ()

@property (nonatomic, strong) NSLayoutConstraint *titleTopToMediaConstraint;
@property (nonatomic, strong) NSLayoutConstraint *titleTopToHeaderConstraint;
@property (nonatomic, strong) NSLayoutConstraint *mediaHeightConstraint;
@property (nonatomic, strong) NSLayoutConstraint *acclaimWidthConstraint;
@property (nonatomic, strong) NSLayoutConstraint *murmurWidthConstraint;
@property (nonatomic, strong) UIImageView *portraitMark;
@property (nonatomic, strong) UILabel *parlorNameLabel;
@property (nonatomic, strong) UILabel *signalTimeLabel;
@property (nonatomic, strong) UIButton *morePlate;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *bodyLabel;
@property (nonatomic, strong) UIView *mediaPlate;
@property (nonatomic, strong) UIImageView *coverMark;
@property (nonatomic, strong) UIImageView *playMark;
@property (nonatomic, strong) UIButton *motionPlate;
@property (nonatomic, strong) UIView *acclaimPlate;
@property (nonatomic, strong) UIButton *acclaimSummonPlate;
@property (nonatomic, strong) UIImageView *acclaimGlyph;
@property (nonatomic, strong) UILabel *acclaimCountLabel;
@property (nonatomic, strong) UIView *murmurPlate;
@property (nonatomic, strong) UIImageView *murmurGlyph;
@property (nonatomic, strong) UILabel *murmurCountLabel;

@end

@implementation TwilightCircleMomentsSignalCell

- (UIFont *)momentsFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)momentsFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = UIColor.clearColor;
        self.contentView.backgroundColor = UIColor.clearColor;
        self.contentView.layoutMargins = UIEdgeInsetsMake(0, 15.0, 0, 15.0);

        self.portraitMark = [[UIImageView alloc] init];
        self.portraitMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.portraitMark.layer.cornerRadius = 13.0;
        self.portraitMark.layer.borderWidth = 1.0;
        self.portraitMark.layer.borderColor = UIColor.whiteColor.CGColor;
        self.portraitMark.clipsToBounds = YES;
        self.portraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];

        self.parlorNameLabel = [[UILabel alloc] init];
        self.parlorNameLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.parlorNameLabel.textColor = UIColor.whiteColor;
        self.parlorNameLabel.font = [self momentsFaceW7:15.0];

        self.signalTimeLabel = [[UILabel alloc] init];
        self.signalTimeLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.signalTimeLabel.textColor = TwilightCircleMomentsMutedTone();
        self.signalTimeLabel.font = [self momentsFaceW5:12.0];

        self.morePlate = [UIButton buttonWithType:UIButtonTypeCustom];
        self.morePlate.translatesAutoresizingMaskIntoConstraints = NO;
        [self.morePlate setImage:[UIImage imageNamed:@"twilight-discover-more-glyph"] forState:UIControlStateNormal];
        [self.morePlate addTarget:self action:@selector(morePlateTouched) forControlEvents:UIControlEventTouchUpInside];

        self.titleLabel = [[UILabel alloc] init];
        self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.titleLabel.textColor = UIColor.whiteColor;
        self.titleLabel.font = [self momentsFaceW7:16.0];
        self.titleLabel.numberOfLines = 0;

        self.bodyLabel = [[UILabel alloc] init];
        self.bodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.bodyLabel.textColor = UIColor.whiteColor;
        self.bodyLabel.font = [self momentsFaceW5:12.0];
        self.bodyLabel.numberOfLines = 2;
        self.bodyLabel.lineBreakMode = NSLineBreakByTruncatingTail;

        self.mediaPlate = [[UIView alloc] init];
        self.mediaPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.mediaPlate.layer.cornerRadius = 16.0;
        self.mediaPlate.clipsToBounds = YES;
        self.mediaPlate.hidden = YES;

        self.coverMark = [[UIImageView alloc] init];
        self.coverMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.coverMark.contentMode = UIViewContentModeScaleAspectFill;
        self.coverMark.clipsToBounds = YES;

        self.playMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-discover-play-glyph"]];
        self.playMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.playMark.contentMode = UIViewContentModeScaleAspectFit;
        self.playMark.hidden = YES;

        self.motionPlate = [UIButton buttonWithType:UIButtonTypeCustom];
        self.motionPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.motionPlate.hidden = YES;
        [self.motionPlate addTarget:self action:@selector(motionPlateTouched) forControlEvents:UIControlEventTouchUpInside];

        self.acclaimPlate = [[UIView alloc] init];
        self.acclaimPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.acclaimPlate.backgroundColor = TwilightCircleMomentsMetricPlateTone();
        self.acclaimPlate.layer.cornerRadius = kTwilightCircleMomentsMetricPlateHeight * 0.5;

        self.acclaimGlyph = [[UIImageView alloc] init];
        self.acclaimGlyph.translatesAutoresizingMaskIntoConstraints = NO;
        self.acclaimGlyph.contentMode = UIViewContentModeScaleAspectFit;

        self.acclaimCountLabel = [[UILabel alloc] init];
        self.acclaimCountLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.acclaimCountLabel.font = [self momentsFaceW5:12.0];
        self.acclaimCountLabel.userInteractionEnabled = NO;

        self.acclaimSummonPlate = [UIButton buttonWithType:UIButtonTypeCustom];
        self.acclaimSummonPlate.translatesAutoresizingMaskIntoConstraints = NO;
        [self.acclaimSummonPlate addTarget:self action:@selector(acclaimSummonPlateTouched) forControlEvents:UIControlEventTouchUpInside];

        self.murmurPlate = [[UIView alloc] init];
        self.murmurPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.murmurPlate.backgroundColor = TwilightCircleMomentsMetricPlateTone();
        self.murmurPlate.layer.cornerRadius = kTwilightCircleMomentsMetricPlateHeight * 0.5;

        self.murmurGlyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-moments-murmur-glyph"]];
        self.murmurGlyph.translatesAutoresizingMaskIntoConstraints = NO;
        self.murmurGlyph.contentMode = UIViewContentModeScaleAspectFit;

        self.murmurCountLabel = [[UILabel alloc] init];
        self.murmurCountLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.murmurCountLabel.font = [self momentsFaceW5:12.0];
        self.murmurCountLabel.textColor = TwilightCircleMomentsMutedTone();

        [self.contentView addSubview:self.portraitMark];
        [self.contentView addSubview:self.parlorNameLabel];
        [self.contentView addSubview:self.signalTimeLabel];
        [self.contentView addSubview:self.morePlate];
        [self.contentView addSubview:self.mediaPlate];
        [self.mediaPlate addSubview:self.coverMark];
        [self.mediaPlate addSubview:self.playMark];
        [self.mediaPlate addSubview:self.motionPlate];
        [self.contentView addSubview:self.titleLabel];
        [self.contentView addSubview:self.bodyLabel];
        [self.contentView addSubview:self.acclaimPlate];
        [self.acclaimPlate addSubview:self.acclaimGlyph];
        [self.acclaimPlate addSubview:self.acclaimCountLabel];
        [self.acclaimPlate addSubview:self.acclaimSummonPlate];
        [self.contentView addSubview:self.murmurPlate];
        [self.murmurPlate addSubview:self.murmurGlyph];
        [self.murmurPlate addSubview:self.murmurCountLabel];

        UILayoutGuide *margins = self.contentView.layoutMarginsGuide;
        [NSLayoutConstraint activateConstraints:@[
            [self.portraitMark.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.portraitMark.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:15.0],
            [self.portraitMark.widthAnchor constraintEqualToConstant:26.0],
            [self.portraitMark.heightAnchor constraintEqualToConstant:26.0],

            [self.morePlate.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-6.0],
            [self.morePlate.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:15.0],
            [self.morePlate.widthAnchor constraintEqualToConstant:20.0],
            [self.morePlate.heightAnchor constraintEqualToConstant:20.0],

            [self.parlorNameLabel.leadingAnchor constraintEqualToAnchor:self.portraitMark.trailingAnchor constant:8.0],
            [self.parlorNameLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.morePlate.leadingAnchor constant:-8.0],
            [self.parlorNameLabel.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:10.0],
            [self.parlorNameLabel.heightAnchor constraintEqualToConstant:20.0],

            [self.signalTimeLabel.leadingAnchor constraintEqualToAnchor:self.portraitMark.trailingAnchor constant:8.0],
            [self.signalTimeLabel.topAnchor constraintEqualToAnchor:self.parlorNameLabel.bottomAnchor constant:2.0],
            [self.signalTimeLabel.heightAnchor constraintEqualToConstant:14.0],

            [self.mediaPlate.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.mediaPlate.trailingAnchor constraintEqualToAnchor:margins.trailingAnchor],
            [self.mediaPlate.topAnchor constraintEqualToAnchor:self.portraitMark.bottomAnchor constant:14.0],

            [self.titleLabel.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.titleLabel.trailingAnchor constraintEqualToAnchor:margins.trailingAnchor],

            [self.bodyLabel.leadingAnchor constraintEqualToAnchor:self.titleLabel.leadingAnchor],
            [self.bodyLabel.trailingAnchor constraintEqualToAnchor:self.titleLabel.trailingAnchor],
            [self.bodyLabel.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:7.0],

            [self.coverMark.leadingAnchor constraintEqualToAnchor:self.mediaPlate.leadingAnchor],
            [self.coverMark.trailingAnchor constraintEqualToAnchor:self.mediaPlate.trailingAnchor],
            [self.coverMark.topAnchor constraintEqualToAnchor:self.mediaPlate.topAnchor],
            [self.coverMark.bottomAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor],

            [self.playMark.centerXAnchor constraintEqualToAnchor:self.mediaPlate.centerXAnchor],
            [self.playMark.centerYAnchor constraintEqualToAnchor:self.mediaPlate.centerYAnchor],
            [self.playMark.widthAnchor constraintEqualToConstant:56.0],
            [self.playMark.heightAnchor constraintEqualToConstant:56.0],

            [self.motionPlate.leadingAnchor constraintEqualToAnchor:self.mediaPlate.leadingAnchor],
            [self.motionPlate.trailingAnchor constraintEqualToAnchor:self.mediaPlate.trailingAnchor],
            [self.motionPlate.topAnchor constraintEqualToAnchor:self.mediaPlate.topAnchor],
            [self.motionPlate.bottomAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor],

            [self.acclaimPlate.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.acclaimPlate.heightAnchor constraintEqualToConstant:kTwilightCircleMomentsMetricPlateHeight],
            [self.acclaimPlate.topAnchor constraintEqualToAnchor:self.bodyLabel.bottomAnchor constant:10.0],
            [self.acclaimPlate.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-15.0],

            [self.acclaimGlyph.leadingAnchor constraintEqualToAnchor:self.acclaimPlate.leadingAnchor constant:kTwilightCircleMomentsMetricGlyphLeading],
            [self.acclaimGlyph.centerYAnchor constraintEqualToAnchor:self.acclaimPlate.centerYAnchor],
            [self.acclaimGlyph.widthAnchor constraintEqualToConstant:kTwilightCircleMomentsMetricGlyphSize],
            [self.acclaimGlyph.heightAnchor constraintEqualToConstant:kTwilightCircleMomentsMetricGlyphSize],

            [self.acclaimCountLabel.leadingAnchor constraintEqualToAnchor:self.acclaimGlyph.trailingAnchor constant:kTwilightCircleMomentsMetricGlyphLabelGap],
            [self.acclaimCountLabel.trailingAnchor constraintEqualToAnchor:self.acclaimPlate.trailingAnchor constant:-kTwilightCircleMomentsMetricLabelTrailing],
            [self.acclaimCountLabel.centerYAnchor constraintEqualToAnchor:self.acclaimPlate.centerYAnchor],

            [self.acclaimSummonPlate.leadingAnchor constraintEqualToAnchor:self.acclaimPlate.leadingAnchor],
            [self.acclaimSummonPlate.trailingAnchor constraintEqualToAnchor:self.acclaimPlate.trailingAnchor],
            [self.acclaimSummonPlate.topAnchor constraintEqualToAnchor:self.acclaimPlate.topAnchor],
            [self.acclaimSummonPlate.bottomAnchor constraintEqualToAnchor:self.acclaimPlate.bottomAnchor],

            [self.murmurPlate.leadingAnchor constraintEqualToAnchor:self.acclaimPlate.trailingAnchor constant:kTwilightCircleMomentsMetricPlateSpacing],
            [self.murmurPlate.heightAnchor constraintEqualToConstant:kTwilightCircleMomentsMetricPlateHeight],
            [self.murmurPlate.centerYAnchor constraintEqualToAnchor:self.acclaimPlate.centerYAnchor],

            [self.murmurGlyph.leadingAnchor constraintEqualToAnchor:self.murmurPlate.leadingAnchor constant:kTwilightCircleMomentsMetricGlyphLeading],
            [self.murmurGlyph.centerYAnchor constraintEqualToAnchor:self.murmurPlate.centerYAnchor],
            [self.murmurGlyph.widthAnchor constraintEqualToConstant:kTwilightCircleMomentsMetricGlyphSize],
            [self.murmurGlyph.heightAnchor constraintEqualToConstant:kTwilightCircleMomentsMetricGlyphSize],

            [self.murmurCountLabel.leadingAnchor constraintEqualToAnchor:self.murmurGlyph.trailingAnchor constant:kTwilightCircleMomentsMetricGlyphLabelGap],
            [self.murmurCountLabel.trailingAnchor constraintEqualToAnchor:self.murmurPlate.trailingAnchor constant:-kTwilightCircleMomentsMetricLabelTrailing],
            [self.murmurCountLabel.centerYAnchor constraintEqualToAnchor:self.murmurPlate.centerYAnchor]
        ]];

        self.mediaHeightConstraint = [self.mediaPlate.heightAnchor constraintEqualToConstant:178.0];
        self.mediaHeightConstraint.active = YES;

        self.acclaimWidthConstraint = [self.acclaimPlate.widthAnchor constraintEqualToConstant:72.0];
        self.acclaimWidthConstraint.active = YES;
        self.murmurWidthConstraint = [self.murmurPlate.widthAnchor constraintEqualToConstant:72.0];
        self.murmurWidthConstraint.active = YES;

        self.titleTopToMediaConstraint = [self.titleLabel.topAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor constant:12.0];
        self.titleTopToHeaderConstraint = [self.titleLabel.topAnchor constraintEqualToAnchor:self.portraitMark.bottomAnchor constant:14.0];
        self.titleTopToHeaderConstraint.active = YES;
    }
    return self;
}

- (void)prepareForReuse {
    [super prepareForReuse];
    self.acclaimPlateTouchedHandler = nil;
    self.morePlateTouchedHandler = nil;
    self.motionPlateTouchedHandler = nil;
}

- (void)motionPlateTouched {
    if (self.motionPlateTouchedHandler) {
        self.motionPlateTouchedHandler();
    }
}

- (void)morePlateTouched {
    if (self.morePlateTouchedHandler) {
        self.morePlateTouchedHandler();
    }
}

- (void)acclaimSummonPlateTouched {
    if (self.acclaimPlateTouchedHandler) {
        self.acclaimPlateTouchedHandler();
    }
}

- (void)applyAcclaimMetricsForRecord:(TwilightAtriumSignalRecord *)record {
    NSString *acclaimCaption = TwilightCircleMomentsCountCaption(record.acclaimCount);
    self.acclaimCountLabel.text = acclaimCaption;
    self.acclaimCountLabel.textColor = record.acclaimHeld ? TwilightCircleMomentsPinkTone() : TwilightCircleMomentsMutedTone();
    NSString *acclaimAsset = record.acclaimHeld ? @"twilight-circle-moments-acclaim-lit-glyph" : @"twilight-circle-moments-acclaim-dim-glyph";
    self.acclaimGlyph.image = [UIImage imageNamed:acclaimAsset];

    UIFont *metricFont = [self momentsFaceW5:12.0];
    CGFloat acclaimWidth = ceil([acclaimCaption boundingRectWithSize:CGSizeMake(CGFLOAT_MAX, kTwilightCircleMomentsMetricPlateHeight)
                                                           options:NSStringDrawingUsesLineFragmentOrigin
                                                        attributes:@{NSFontAttributeName: metricFont}
                                                           context:nil].size.width) + kTwilightCircleMomentsMetricPlateHorizontalPadding;
    self.acclaimWidthConstraint.constant = acclaimWidth;
}

- (void)applySignalRecord:(TwilightAtriumSignalRecord *)record timeCaption:(NSString *)timeCaption {
    self.parlorNameLabel.text = record.parlorName.length > 0 ? record.parlorName : @"—";
    self.signalTimeLabel.text = timeCaption;
    self.titleLabel.text = record.signalTitle;

    NSMutableParagraphStyle *bodyParagraph = [[NSMutableParagraphStyle alloc] init];
    bodyParagraph.lineSpacing = 5.0;
    NSString *bodyCopy = record.signalBody ?: @"";
    self.bodyLabel.attributedText = [[NSAttributedString alloc] initWithString:bodyCopy attributes:@{
        NSFontAttributeName: [self momentsFaceW5:12.0],
        NSForegroundColorAttributeName: UIColor.whiteColor,
        NSParagraphStyleAttributeName: bodyParagraph
    }];
    [TwilightRemotePortrait applyPortraitURL:record.portrait toImageView:self.portraitMark];

    [self applyAcclaimMetricsForRecord:record];

    self.murmurCountLabel.text = TwilightCircleMomentsCountCaption(record.murmurCount);

    UIFont *metricFont = [self momentsFaceW5:12.0];
    CGFloat murmurWidth = ceil([self.murmurCountLabel.text boundingRectWithSize:CGSizeMake(CGFLOAT_MAX, kTwilightCircleMomentsMetricPlateHeight)
                                                                       options:NSStringDrawingUsesLineFragmentOrigin
                                                                    attributes:@{NSFontAttributeName: metricFont}
                                                                       context:nil].size.width) + kTwilightCircleMomentsMetricPlateHorizontalPadding;
    self.murmurWidthConstraint.constant = murmurWidth;

    BOOL isMotion = [record.signalKind isEqualToString:@"motion"];
    BOOL isStill = [record.signalKind isEqualToString:@"still"];
    BOOL showMedia = (isMotion || isStill) && record.signalCover.length > 0;

    self.mediaPlate.hidden = !showMedia;
    self.playMark.hidden = !isMotion;
    self.motionPlate.hidden = !isMotion || record.signalMotion.length == 0;
    self.titleTopToMediaConstraint.active = showMedia;
    self.titleTopToHeaderConstraint.active = !showMedia;

    if (showMedia) {
        self.mediaHeightConstraint.constant = isMotion ? 178.0 : 227.0;
        [TwilightRemotePortrait applyPortraitURL:record.signalCover toImageView:self.coverMark];
    } else {
        self.mediaHeightConstraint.constant = 0.0;
        self.coverMark.image = nil;
    }
}

@end
