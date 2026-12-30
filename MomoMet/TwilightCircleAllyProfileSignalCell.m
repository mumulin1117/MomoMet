#import "TwilightCircleAllyProfileSignalCell.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightRemotePortrait.h"

static UIColor *AllyProfileMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
}

static UIColor *AllyProfilePinkTone(void) {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

static UIColor *AllyProfileMetricPlateTone(void) {
    return [UIColor colorWithRed:0x17 / 255.0 green:0x15 / 255.0 blue:0x1D / 255.0 alpha:1.0];
}

static CGFloat const kMetricPlateHeight = 32.0;
static CGFloat const kMetricGlyphLeading = 10.0;
static CGFloat const kMetricLabelTrailing = 12.0;
static CGFloat const kMetricGlyphLabelGap = 8.0;
static CGFloat const kMetricGlyphSize = 17.0;
static CGFloat const kMetricPlateHorizontalPadding = kMetricGlyphLeading + kMetricGlyphSize + kMetricGlyphLabelGap + kMetricLabelTrailing;
static CGFloat const kMetricPlateSpacing = 15.0;

static NSString *AllyProfileCountCaption(NSInteger count) {
    if (count >= 10000) {
        return [NSString stringWithFormat:@"%.1fK", count / 1000.0];
    }
    if (count >= 1000) {
        return [NSString stringWithFormat:@"%.1fK", count / 1000.0];
    }
    return [NSString stringWithFormat:@"%ld", (long)count];
}

@interface TwilightCircleAllyProfileSignalCell ()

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
@property (nonatomic, strong) UILabel *signalTimeLabel;

@property (nonatomic, strong) NSLayoutConstraint *mediaHeightConstraint;
@property (nonatomic, strong) NSLayoutConstraint *titleTopToMediaConstraint;
@property (nonatomic, strong) NSLayoutConstraint *titleTopToContentConstraint;
@property (nonatomic, strong) NSLayoutConstraint *acclaimWidthConstraint;
@property (nonatomic, strong) NSLayoutConstraint *murmurWidthConstraint;

@end

@implementation TwilightCircleAllyProfileSignalCell

- (UIFont *)faceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)faceW5:(CGFloat)size {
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

        self.titleLabel = [[UILabel alloc] init];
        self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.titleLabel.textColor = UIColor.whiteColor;
        self.titleLabel.font = [self faceW7:16.0];
        self.titleLabel.numberOfLines = 0;

        self.bodyLabel = [[UILabel alloc] init];
        self.bodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.bodyLabel.textColor = UIColor.whiteColor;
        self.bodyLabel.font = [self faceW5:12.0];
        self.bodyLabel.numberOfLines = 2;
        self.bodyLabel.lineBreakMode = NSLineBreakByTruncatingTail;

        self.acclaimPlate = [[UIView alloc] init];
        self.acclaimPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.acclaimPlate.backgroundColor = AllyProfileMetricPlateTone();
        self.acclaimPlate.layer.cornerRadius = kMetricPlateHeight * 0.5;

        self.acclaimGlyph = [[UIImageView alloc] init];
        self.acclaimGlyph.translatesAutoresizingMaskIntoConstraints = NO;
        self.acclaimGlyph.contentMode = UIViewContentModeScaleAspectFit;

        self.acclaimCountLabel = [[UILabel alloc] init];
        self.acclaimCountLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.acclaimCountLabel.font = [self faceW5:12.0];

        self.acclaimSummonPlate = [UIButton buttonWithType:UIButtonTypeCustom];
        self.acclaimSummonPlate.translatesAutoresizingMaskIntoConstraints = NO;
        [self.acclaimSummonPlate addTarget:self action:@selector(acclaimSummonPlateTouched) forControlEvents:UIControlEventTouchUpInside];

        self.murmurPlate = [[UIView alloc] init];
        self.murmurPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.murmurPlate.backgroundColor = AllyProfileMetricPlateTone();
        self.murmurPlate.layer.cornerRadius = kMetricPlateHeight * 0.5;

        self.murmurGlyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-moments-murmur-glyph"]];
        self.murmurGlyph.translatesAutoresizingMaskIntoConstraints = NO;
        self.murmurGlyph.contentMode = UIViewContentModeScaleAspectFit;

        self.murmurCountLabel = [[UILabel alloc] init];
        self.murmurCountLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.murmurCountLabel.font = [self faceW5:12.0];
        self.murmurCountLabel.textColor = AllyProfileMutedTone();

        self.signalTimeLabel = [[UILabel alloc] init];
        self.signalTimeLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.signalTimeLabel.textColor = AllyProfileMutedTone();
        self.signalTimeLabel.font = [self faceW5:12.0];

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
        [self.contentView addSubview:self.signalTimeLabel];

        UILayoutGuide *margins = self.contentView.layoutMarginsGuide;
        [NSLayoutConstraint activateConstraints:@[
            [self.mediaPlate.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.mediaPlate.trailingAnchor constraintEqualToAnchor:margins.trailingAnchor],
            [self.mediaPlate.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:16.0],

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

            [self.titleLabel.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.titleLabel.trailingAnchor constraintEqualToAnchor:margins.trailingAnchor],

            [self.bodyLabel.leadingAnchor constraintEqualToAnchor:self.titleLabel.leadingAnchor],
            [self.bodyLabel.trailingAnchor constraintEqualToAnchor:self.titleLabel.trailingAnchor],
            [self.bodyLabel.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:7.0],

            [self.acclaimPlate.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.acclaimPlate.heightAnchor constraintEqualToConstant:kMetricPlateHeight],
            [self.acclaimPlate.topAnchor constraintEqualToAnchor:self.bodyLabel.bottomAnchor constant:10.0],

            [self.acclaimGlyph.leadingAnchor constraintEqualToAnchor:self.acclaimPlate.leadingAnchor constant:kMetricGlyphLeading],
            [self.acclaimGlyph.centerYAnchor constraintEqualToAnchor:self.acclaimPlate.centerYAnchor],
            [self.acclaimGlyph.widthAnchor constraintEqualToConstant:kMetricGlyphSize],
            [self.acclaimGlyph.heightAnchor constraintEqualToConstant:kMetricGlyphSize],

            [self.acclaimCountLabel.leadingAnchor constraintEqualToAnchor:self.acclaimGlyph.trailingAnchor constant:kMetricGlyphLabelGap],
            [self.acclaimCountLabel.trailingAnchor constraintEqualToAnchor:self.acclaimPlate.trailingAnchor constant:-kMetricLabelTrailing],
            [self.acclaimCountLabel.centerYAnchor constraintEqualToAnchor:self.acclaimPlate.centerYAnchor],

            [self.acclaimSummonPlate.leadingAnchor constraintEqualToAnchor:self.acclaimPlate.leadingAnchor],
            [self.acclaimSummonPlate.trailingAnchor constraintEqualToAnchor:self.acclaimPlate.trailingAnchor],
            [self.acclaimSummonPlate.topAnchor constraintEqualToAnchor:self.acclaimPlate.topAnchor],
            [self.acclaimSummonPlate.bottomAnchor constraintEqualToAnchor:self.acclaimPlate.bottomAnchor],

            [self.murmurPlate.leadingAnchor constraintEqualToAnchor:self.acclaimPlate.trailingAnchor constant:kMetricPlateSpacing],
            [self.murmurPlate.heightAnchor constraintEqualToConstant:kMetricPlateHeight],
            [self.murmurPlate.centerYAnchor constraintEqualToAnchor:self.acclaimPlate.centerYAnchor],

            [self.murmurGlyph.leadingAnchor constraintEqualToAnchor:self.murmurPlate.leadingAnchor constant:kMetricGlyphLeading],
            [self.murmurGlyph.centerYAnchor constraintEqualToAnchor:self.murmurPlate.centerYAnchor],
            [self.murmurGlyph.widthAnchor constraintEqualToConstant:kMetricGlyphSize],
            [self.murmurGlyph.heightAnchor constraintEqualToConstant:kMetricGlyphSize],

            [self.murmurCountLabel.leadingAnchor constraintEqualToAnchor:self.murmurGlyph.trailingAnchor constant:kMetricGlyphLabelGap],
            [self.murmurCountLabel.trailingAnchor constraintEqualToAnchor:self.murmurPlate.trailingAnchor constant:-kMetricLabelTrailing],
            [self.murmurCountLabel.centerYAnchor constraintEqualToAnchor:self.murmurPlate.centerYAnchor],

            [self.signalTimeLabel.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
            [self.signalTimeLabel.topAnchor constraintEqualToAnchor:self.acclaimPlate.bottomAnchor constant:10.0],
            [self.signalTimeLabel.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-16.0]
        ]];

        self.mediaHeightConstraint = [self.mediaPlate.heightAnchor constraintEqualToConstant:220.0];
        self.mediaHeightConstraint.active = YES;
        self.acclaimWidthConstraint = [self.acclaimPlate.widthAnchor constraintEqualToConstant:72.0];
        self.acclaimWidthConstraint.active = YES;
        self.murmurWidthConstraint = [self.murmurPlate.widthAnchor constraintEqualToConstant:72.0];
        self.murmurWidthConstraint.active = YES;

        self.titleTopToMediaConstraint = [self.titleLabel.topAnchor constraintEqualToAnchor:self.mediaPlate.bottomAnchor constant:12.0];
        self.titleTopToContentConstraint = [self.titleLabel.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:16.0];
        self.titleTopToContentConstraint.active = YES;
    }
    return self;
}

- (void)prepareForReuse {
    [super prepareForReuse];
    self.acclaimPlateTouchedHandler = nil;
    self.motionPlateTouchedHandler = nil;
}

- (void)motionPlateTouched {
    if (self.motionPlateTouchedHandler) {
        self.motionPlateTouchedHandler();
    }
}

- (void)acclaimSummonPlateTouched {
    if (self.acclaimPlateTouchedHandler) {
        self.acclaimPlateTouchedHandler();
    }
}

- (CGFloat)metricWidthForCaption:(NSString *)caption {
    UIFont *font = [self faceW5:12.0];
    CGFloat textWidth = [caption boundingRectWithSize:CGSizeMake(CGFLOAT_MAX, kMetricPlateHeight)
                                              options:NSStringDrawingUsesLineFragmentOrigin
                                           attributes:@{NSFontAttributeName: font}
                                              context:nil].size.width;
    return ceil(textWidth) + kMetricPlateHorizontalPadding;
}

- (void)applyAcclaimMetricsForRecord:(TwilightAtriumSignalRecord *)record {
    NSString *acclaimCaption = AllyProfileCountCaption(record.acclaimCount);
    self.acclaimCountLabel.text = acclaimCaption;
    self.acclaimCountLabel.textColor = record.acclaimHeld ? AllyProfilePinkTone() : AllyProfileMutedTone();
    NSString *acclaimAsset = record.acclaimHeld ? @"twilight-circle-moments-acclaim-lit-glyph" : @"twilight-circle-moments-acclaim-dim-glyph";
    self.acclaimGlyph.image = [UIImage imageNamed:acclaimAsset];
    self.acclaimWidthConstraint.constant = [self metricWidthForCaption:acclaimCaption];

    NSString *murmurCaption = AllyProfileCountCaption(record.murmurCount);
    self.murmurCountLabel.text = murmurCaption;
    self.murmurWidthConstraint.constant = [self metricWidthForCaption:murmurCaption];
}

- (void)applySignalRecord:(TwilightAtriumSignalRecord *)record timeCaption:(NSString *)timeCaption {
    self.titleLabel.text = record.signalTitle;
    NSMutableParagraphStyle *bodyParagraph = [[NSMutableParagraphStyle alloc] init];
    bodyParagraph.lineSpacing = 5.0;
    self.bodyLabel.attributedText = [[NSAttributedString alloc] initWithString:record.signalBody ?: @"" attributes:@{
        NSFontAttributeName: [self faceW5:12.0],
        NSForegroundColorAttributeName: UIColor.whiteColor,
        NSParagraphStyleAttributeName: bodyParagraph
    }];
    self.signalTimeLabel.text = timeCaption;
    [self applyAcclaimMetricsForRecord:record];

    BOOL isMotion = [record.signalKind isEqualToString:@"motion"];
    BOOL isStill = [record.signalKind isEqualToString:@"still"];
    BOOL showMedia = (isMotion || isStill) && record.signalCover.length > 0;
    self.mediaPlate.hidden = !showMedia;
    self.playMark.hidden = !isMotion;
    self.motionPlate.hidden = !isMotion || record.signalMotion.length == 0;
    self.titleTopToMediaConstraint.active = showMedia;
    self.titleTopToContentConstraint.active = !showMedia;
    if (showMedia) {
        self.mediaHeightConstraint.constant = isMotion ? 220.0 : 240.0;
        [TwilightRemotePortrait applyPortraitURL:record.signalCover toImageView:self.coverMark];
    } else {
        self.coverMark.image = nil;
    }
}

@end
