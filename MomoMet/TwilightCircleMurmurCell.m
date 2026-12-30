#import "TwilightCircleMurmurCell.h"
#import "TwilightAtriumMurmurRecord.h"
#import "TwilightRemotePortrait.h"

static UIColor *TwilightCircleMurmurMutedTone(void) {
    return [UIColor colorWithRed:0x8E / 255.0 green:0x8E / 255.0 blue:0x9F / 255.0 alpha:1.0];
}

static UIColor *TwilightCircleMurmurPinkTone(void) {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

@interface TwilightCircleMurmurCell ()

@property (nonatomic, strong) UIImageView *portraitMark;
@property (nonatomic, strong) UILabel *parlorNameLabel;
@property (nonatomic, strong) UILabel *timeLabel;
@property (nonatomic, strong) UILabel *bodyLabel;
@property (nonatomic, strong) UIImageView *acclaimGlyph;
@property (nonatomic, strong) UILabel *acclaimCountLabel;
@property (nonatomic, strong) UIButton *acclaimSummonPlate;

@end

@implementation TwilightCircleMurmurCell

- (UIFont *)murmurFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)murmurFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = UIColor.clearColor;
        self.contentView.backgroundColor = UIColor.clearColor;

        self.portraitMark = [[UIImageView alloc] init];
        self.portraitMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.portraitMark.layer.cornerRadius = 18.0;
        self.portraitMark.clipsToBounds = YES;
        self.portraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];

        self.parlorNameLabel = [[UILabel alloc] init];
        self.parlorNameLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.parlorNameLabel.textColor = UIColor.whiteColor;
        self.parlorNameLabel.font = [self murmurFaceW7:14.0];

        self.timeLabel = [[UILabel alloc] init];
        self.timeLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.timeLabel.textColor = TwilightCircleMurmurMutedTone();
        self.timeLabel.font = [self murmurFaceW5:12.0];

        self.bodyLabel = [[UILabel alloc] init];
        self.bodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.bodyLabel.textColor = [UIColor colorWithRed:0xC8 / 255.0 green:0xC6 / 255.0 blue:0xCE / 255.0 alpha:1.0];
        self.bodyLabel.font = [self murmurFaceW5:13.0];
        self.bodyLabel.numberOfLines = 0;

        self.acclaimGlyph = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-moments-acclaim-dim-glyph"]];
        self.acclaimGlyph.translatesAutoresizingMaskIntoConstraints = NO;
        self.acclaimGlyph.contentMode = UIViewContentModeScaleAspectFit;

        self.acclaimCountLabel = [[UILabel alloc] init];
        self.acclaimCountLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.acclaimCountLabel.textColor = TwilightCircleMurmurMutedTone();
        self.acclaimCountLabel.font = [self murmurFaceW5:12.0];
        self.acclaimCountLabel.userInteractionEnabled = NO;

        self.acclaimSummonPlate = [UIButton buttonWithType:UIButtonTypeCustom];
        self.acclaimSummonPlate.translatesAutoresizingMaskIntoConstraints = NO;
        [self.acclaimSummonPlate addTarget:self action:@selector(acclaimSummonPlateTouched) forControlEvents:UIControlEventTouchUpInside];

        [self.contentView addSubview:self.portraitMark];
        [self.contentView addSubview:self.parlorNameLabel];
        [self.contentView addSubview:self.timeLabel];
        [self.contentView addSubview:self.bodyLabel];
        [self.contentView addSubview:self.acclaimGlyph];
        [self.contentView addSubview:self.acclaimCountLabel];
        [self.contentView addSubview:self.acclaimSummonPlate];

        [NSLayoutConstraint activateConstraints:@[
            [self.portraitMark.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:15.0],
            [self.portraitMark.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:14.0],
            [self.portraitMark.widthAnchor constraintEqualToConstant:36.0],
            [self.portraitMark.heightAnchor constraintEqualToConstant:36.0],

            [self.parlorNameLabel.leadingAnchor constraintEqualToAnchor:self.portraitMark.trailingAnchor constant:10.0],
            [self.parlorNameLabel.topAnchor constraintEqualToAnchor:self.portraitMark.topAnchor constant:1.0],

            [self.timeLabel.leadingAnchor constraintEqualToAnchor:self.parlorNameLabel.trailingAnchor constant:8.0],
            [self.timeLabel.centerYAnchor constraintEqualToAnchor:self.parlorNameLabel.centerYAnchor],
            [self.timeLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.contentView.trailingAnchor constant:-15.0],

            [self.bodyLabel.leadingAnchor constraintEqualToAnchor:self.parlorNameLabel.leadingAnchor],
            [self.bodyLabel.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-15.0],
            [self.bodyLabel.topAnchor constraintEqualToAnchor:self.parlorNameLabel.bottomAnchor constant:6.0],

            [self.acclaimGlyph.leadingAnchor constraintEqualToAnchor:self.bodyLabel.leadingAnchor],
            [self.acclaimGlyph.topAnchor constraintEqualToAnchor:self.bodyLabel.bottomAnchor constant:8.0],
            [self.acclaimGlyph.widthAnchor constraintEqualToConstant:17.0],
            [self.acclaimGlyph.heightAnchor constraintEqualToConstant:17.0],
            [self.acclaimGlyph.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-14.0],

            [self.acclaimCountLabel.leadingAnchor constraintEqualToAnchor:self.acclaimGlyph.trailingAnchor constant:4.0],
            [self.acclaimCountLabel.centerYAnchor constraintEqualToAnchor:self.acclaimGlyph.centerYAnchor],

            [self.acclaimSummonPlate.leadingAnchor constraintEqualToAnchor:self.acclaimGlyph.leadingAnchor constant:-4.0],
            [self.acclaimSummonPlate.trailingAnchor constraintEqualToAnchor:self.acclaimCountLabel.trailingAnchor constant:8.0],
            [self.acclaimSummonPlate.topAnchor constraintEqualToAnchor:self.acclaimGlyph.topAnchor constant:-6.0],
            [self.acclaimSummonPlate.bottomAnchor constraintEqualToAnchor:self.acclaimGlyph.bottomAnchor constant:6.0]
        ]];
    }
    return self;
}

- (void)applyMurmurRecord:(TwilightAtriumMurmurRecord *)murmur timeCaption:(NSString *)timeCaption {
    self.parlorNameLabel.text = murmur.parlorName.length > 0 ? murmur.parlorName : @"—";
    self.timeLabel.text = timeCaption;
    self.bodyLabel.text = murmur.murmurBody ?: @"";
    self.acclaimCountLabel.text = [NSString stringWithFormat:@"%ld", (long)murmur.acclaimCount];
    self.acclaimCountLabel.textColor = murmur.acclaimHeld ? TwilightCircleMurmurPinkTone() : TwilightCircleMurmurMutedTone();
    NSString *acclaimAsset = murmur.acclaimHeld ? @"twilight-circle-moments-acclaim-lit-glyph" : @"twilight-circle-moments-acclaim-dim-glyph";
    self.acclaimGlyph.image = [UIImage imageNamed:acclaimAsset];
    [TwilightRemotePortrait applyPortraitURL:murmur.portrait toImageView:self.portraitMark];
}

- (void)acclaimSummonPlateTouched {
    if (self.acclaimPlateTouchedHandler) {
        self.acclaimPlateTouchedHandler();
    }
}

- (void)prepareForReuse {
    [super prepareForReuse];
    self.portraitMark.image = nil;
    self.parlorNameLabel.text = @"";
    self.timeLabel.text = @"";
    self.bodyLabel.text = @"";
    self.acclaimCountLabel.text = @"";
    self.acclaimPlateTouchedHandler = nil;
}

@end
