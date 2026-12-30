#import "TwilightSystemNoticeCell.h"

static CGFloat const kNoticeBellSide = 48.0;
static CGFloat const kNoticeBubbleCorner = 12.0;
static CGFloat const kNoticeRowGap = 8.0;

static UIColor *TwilightSystemNoticeBubbleTone(void) {
    return [UIColor colorWithRed:0x1F / 255.0 green:0x1F / 255.0 blue:0x1F / 255.0 alpha:1.0];
}

@interface TwilightSystemNoticeCell ()

@property (nonatomic, strong) UIImageView *bellMark;
@property (nonatomic, strong) UIView *messageBubble;
@property (nonatomic, strong) UILabel *bodyLabel;
@property (nonatomic, strong) UILabel *timeLabel;

@end

@implementation TwilightSystemNoticeCell

- (UIFont *)noticeFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightRegular];
}

- (UIFont *)noticeFaceW6:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W6" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightSemibold];
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = UIColor.clearColor;
        self.contentView.backgroundColor = UIColor.clearColor;

        self.bellMark = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"twilight-system-notice-bell"]];
        self.bellMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.bellMark.contentMode = UIViewContentModeScaleAspectFit;

        self.messageBubble = [[UIView alloc] init];
        self.messageBubble.translatesAutoresizingMaskIntoConstraints = NO;
        self.messageBubble.backgroundColor = TwilightSystemNoticeBubbleTone();
        self.messageBubble.layer.cornerRadius = kNoticeBubbleCorner;
        self.messageBubble.clipsToBounds = YES;

        self.bodyLabel = [[UILabel alloc] init];
        self.bodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.bodyLabel.textColor = UIColor.whiteColor;
        self.bodyLabel.font = [self noticeFaceW6:14.0];
        self.bodyLabel.numberOfLines = 0;

        self.timeLabel = [[UILabel alloc] init];
        self.timeLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.timeLabel.textColor = [UIColor colorWithRed:0x8E / 255.0 green:0x8A / 255.0 blue:0x9A / 255.0 alpha:1.0];
        self.timeLabel.font = [self noticeFaceW5:11.0];

        [self.contentView addSubview:self.bellMark];
        [self.contentView addSubview:self.messageBubble];
        [self.messageBubble addSubview:self.bodyLabel];
        [self.messageBubble addSubview:self.timeLabel];

        [NSLayoutConstraint activateConstraints:@[
            [self.bellMark.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor],
            [self.bellMark.topAnchor constraintEqualToAnchor:self.contentView.topAnchor],
            [self.bellMark.widthAnchor constraintEqualToConstant:kNoticeBellSide],
            [self.bellMark.heightAnchor constraintEqualToConstant:kNoticeBellSide],

            [self.messageBubble.leadingAnchor constraintEqualToAnchor:self.bellMark.trailingAnchor constant:kNoticeRowGap],
            [self.messageBubble.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor],
            [self.messageBubble.topAnchor constraintEqualToAnchor:self.contentView.topAnchor],
            [self.messageBubble.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-16.0],

            [self.bodyLabel.leadingAnchor constraintEqualToAnchor:self.messageBubble.leadingAnchor constant:14.0],
            [self.bodyLabel.trailingAnchor constraintEqualToAnchor:self.messageBubble.trailingAnchor constant:-14.0],
            [self.bodyLabel.topAnchor constraintEqualToAnchor:self.messageBubble.topAnchor constant:12.0],

            [self.timeLabel.leadingAnchor constraintEqualToAnchor:self.messageBubble.leadingAnchor constant:14.0],
            [self.timeLabel.topAnchor constraintEqualToAnchor:self.bodyLabel.bottomAnchor constant:8.0],
            [self.timeLabel.bottomAnchor constraintEqualToAnchor:self.messageBubble.bottomAnchor constant:-10.0]
        ]];
    }
    return self;
}

- (void)applyBody:(NSString *)body timeCaption:(NSString *)timeCaption {
    NSString *copy = body ?: @"";
    NSMutableParagraphStyle *paragraph = [[NSMutableParagraphStyle alloc] init];
    paragraph.lineSpacing = 6.0;
    self.bodyLabel.attributedText = [[NSAttributedString alloc] initWithString:copy attributes:@{
        NSFontAttributeName: [self noticeFaceW6:14.0],
        NSForegroundColorAttributeName: UIColor.whiteColor,
        NSParagraphStyleAttributeName: paragraph
    }];
    self.timeLabel.text = timeCaption;
}

@end
