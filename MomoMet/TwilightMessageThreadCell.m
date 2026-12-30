#import "TwilightMessageThreadCell.h"
#import "TwilightRelayThreadRecord.h"
#import "TwilightRemotePortrait.h"

static CGFloat const kTwilightMessageThreadPortraitSide = 84.0;
static CGFloat const kTwilightMessageThreadPortraitCorner = 10.0;
static CGFloat const kTwilightMessageThreadBubbleHeight = 41.0;
static CGFloat const kTwilightMessageThreadBubbleCorner = 10.0;
static CGFloat const kTwilightMessageThreadNameFontSize = 15.0;
static CGFloat const kTwilightMessageThreadNameHeight = 18.0;
static CGFloat const kTwilightMessageThreadTimeFontSize = 9.0;
static CGFloat const kTwilightMessageThreadTimeHeight = 14.0;
static CGFloat const kTwilightMessageThreadTimeTrailingInset = 20.0;
static CGFloat const kTwilightMessageThreadTimeTopInset = 18.0;

static UIColor *TwilightMessageThreadBubbleFillTone(void) {
    return [UIColor colorWithRed:0x4A / 255.0 green:0x10 / 255.0 blue:0x5C / 255.0 alpha:0.62];
}

static UIColor *TwilightMessageThreadRimTone(void) {
    return [UIColor colorWithRed:0x69 / 255.0 green:0x3E / 255.0 blue:0x74 / 255.0 alpha:1.0];
}

@interface TwilightMessageThreadCell ()

@property (nonatomic, strong) UIImageView *portraitMark;
@property (nonatomic, strong) UILabel *parlorNameLabel;
@property (nonatomic, strong) UIImageView *vipSeal;
@property (nonatomic, strong) UILabel *relayTimeLabel;
@property (nonatomic, strong) UIView *relayBubblePlate;
@property (nonatomic, strong) UIImageView *relayFrameMark;
@property (nonatomic, strong) UILabel *relayBodyLabel;

@end

@implementation TwilightMessageThreadCell

- (UIFont *)threadFaceW7:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W7" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightBold];
}

- (UIFont *)threadFaceW5:(CGFloat)size {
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
        self.portraitMark.contentMode = UIViewContentModeScaleAspectFill;
        self.portraitMark.clipsToBounds = YES;
        self.portraitMark.layer.cornerRadius = kTwilightMessageThreadPortraitCorner;
        self.portraitMark.layer.borderWidth = 1.0;
        self.portraitMark.layer.borderColor = TwilightMessageThreadRimTone().CGColor;
        self.portraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];

        self.parlorNameLabel = [[UILabel alloc] init];
        self.parlorNameLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.parlorNameLabel.textColor = UIColor.whiteColor;
        self.parlorNameLabel.font = [self threadFaceW7:kTwilightMessageThreadNameFontSize];
        self.parlorNameLabel.lineBreakMode = NSLineBreakByTruncatingTail;

        self.vipSeal = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-circle-ally-vip-seal"]];
        self.vipSeal.translatesAutoresizingMaskIntoConstraints = NO;
        self.vipSeal.contentMode = UIViewContentModeScaleAspectFit;
        self.vipSeal.hidden = YES;

        self.relayTimeLabel = [[UILabel alloc] init];
        self.relayTimeLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.relayTimeLabel.textColor = [UIColor colorWithRed:1.0 green:1.0 blue:1.0 alpha:0.6];
        self.relayTimeLabel.font = [self threadFaceW5:kTwilightMessageThreadTimeFontSize];
        self.relayTimeLabel.textAlignment = NSTextAlignmentRight;
        [self.relayTimeLabel setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
        [self.relayTimeLabel setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];

        self.relayBubblePlate = [[UIView alloc] init];
        self.relayBubblePlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.relayBubblePlate.opaque = NO;
        self.relayBubblePlate.backgroundColor = TwilightMessageThreadBubbleFillTone();
        self.relayBubblePlate.layer.cornerRadius = kTwilightMessageThreadBubbleCorner;
        self.relayBubblePlate.layer.maskedCorners = kCALayerMaxXMinYCorner | kCALayerMaxXMaxYCorner;
        self.relayBubblePlate.layer.borderWidth = 1.0;
        self.relayBubblePlate.layer.borderColor = TwilightMessageThreadRimTone().CGColor;
        self.relayBubblePlate.clipsToBounds = YES;

        self.relayFrameMark = [[UIImageView alloc] init];
        self.relayFrameMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.relayFrameMark.contentMode = UIViewContentModeScaleAspectFill;
        self.relayFrameMark.clipsToBounds = YES;
        self.relayFrameMark.hidden = YES;

        self.relayBodyLabel = [[UILabel alloc] init];
        self.relayBodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.relayBodyLabel.textColor = UIColor.whiteColor;
        self.relayBodyLabel.font = [self threadFaceW5:12.0];
        self.relayBodyLabel.numberOfLines = 1;
        self.relayBodyLabel.lineBreakMode = NSLineBreakByTruncatingTail;
        self.relayBodyLabel.adjustsFontSizeToFitWidth = NO;

        [self.contentView addSubview:self.portraitMark];
        [self.contentView addSubview:self.parlorNameLabel];
        [self.contentView addSubview:self.vipSeal];
        [self.contentView addSubview:self.relayTimeLabel];
        [self.contentView addSubview:self.relayBubblePlate];
        [self.relayBubblePlate addSubview:self.relayFrameMark];
        [self.relayBubblePlate addSubview:self.relayBodyLabel];

        [NSLayoutConstraint activateConstraints:@[
            [self.portraitMark.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:15.0],
            [self.portraitMark.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:10.0],
            [self.portraitMark.widthAnchor constraintEqualToConstant:kTwilightMessageThreadPortraitSide],
            [self.portraitMark.heightAnchor constraintEqualToConstant:kTwilightMessageThreadPortraitSide],

            [self.parlorNameLabel.leadingAnchor constraintEqualToAnchor:self.portraitMark.trailingAnchor constant:15.0],
            [self.parlorNameLabel.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:16.0],
            [self.parlorNameLabel.heightAnchor constraintEqualToConstant:kTwilightMessageThreadNameHeight],
            [self.parlorNameLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.contentView.trailingAnchor constant:-kTwilightMessageThreadTimeTrailingInset],

            [self.vipSeal.leadingAnchor constraintEqualToAnchor:self.parlorNameLabel.trailingAnchor constant:6.0],
            [self.vipSeal.centerYAnchor constraintEqualToAnchor:self.parlorNameLabel.centerYAnchor],
            [self.vipSeal.widthAnchor constraintEqualToConstant:46.0],
            [self.vipSeal.heightAnchor constraintEqualToConstant:20.0],

            [self.relayTimeLabel.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-kTwilightMessageThreadTimeTrailingInset],
            [self.relayTimeLabel.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:kTwilightMessageThreadTimeTopInset],
            [self.relayTimeLabel.heightAnchor constraintEqualToConstant:kTwilightMessageThreadTimeHeight],

            [self.relayBubblePlate.leadingAnchor constraintEqualToAnchor:self.portraitMark.trailingAnchor constant:-1.0],
            [self.relayBubblePlate.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-15.0],
            [self.relayBubblePlate.topAnchor constraintEqualToAnchor:self.parlorNameLabel.bottomAnchor constant:10.0],
            [self.relayBubblePlate.heightAnchor constraintEqualToConstant:kTwilightMessageThreadBubbleHeight],
            [self.relayBubblePlate.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-12.0],

            [self.relayFrameMark.leadingAnchor constraintEqualToAnchor:self.relayBubblePlate.leadingAnchor],
            [self.relayFrameMark.trailingAnchor constraintEqualToAnchor:self.relayBubblePlate.trailingAnchor],
            [self.relayFrameMark.topAnchor constraintEqualToAnchor:self.relayBubblePlate.topAnchor],
            [self.relayFrameMark.bottomAnchor constraintEqualToAnchor:self.relayBubblePlate.bottomAnchor],

            [self.relayBodyLabel.leadingAnchor constraintEqualToAnchor:self.relayBubblePlate.leadingAnchor constant:16.0],
            [self.relayBodyLabel.trailingAnchor constraintEqualToAnchor:self.relayBubblePlate.trailingAnchor constant:-14.0],
            [self.relayBodyLabel.centerYAnchor constraintEqualToAnchor:self.relayBubblePlate.centerYAnchor]
        ]];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat textWidth = self.relayBubblePlate.bounds.size.width - 30.0;
    if (textWidth > 0.0) {
        self.relayBodyLabel.preferredMaxLayoutWidth = textWidth;
    }
}

- (NSString *)normalizedRelayPreview:(NSString *)body {
    if (body.length == 0) {
        return @"";
    }
    NSString *flattened = [[body componentsSeparatedByCharactersInSet:[NSCharacterSet newlineCharacterSet]] componentsJoinedByString:@" "];
    return [flattened stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
}

- (void)applyThreadRecord:(TwilightRelayThreadRecord *)record timeCaption:(NSString *)timeCaption {
    self.parlorNameLabel.text = record.parlorName.length > 0 ? record.parlorName : record.ledgerMark;
    self.relayTimeLabel.text = timeCaption;
    BOOL framePreview = [record.relayLineKind isEqualToString:@"frame"];
    self.relayFrameMark.hidden = YES;
    self.relayBodyLabel.hidden = NO;
    if (framePreview) {
        self.relayBodyLabel.text = NSLocalizedString(@"[画像]", nil);
    } else {
        self.relayBodyLabel.text = [self normalizedRelayPreview:record.relayBody];
    }

    [TwilightRemotePortrait applyPortraitURL:record.portrait toImageView:self.portraitMark];
}

@end
