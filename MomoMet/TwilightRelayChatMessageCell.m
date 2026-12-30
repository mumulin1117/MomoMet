#import "TwilightRelayChatMessageCell.h"
#import "TwilightRelayLineRecord.h"
#import "TwilightRemotePortrait.h"

static CGFloat const kTwilightRelayChatFrameSide = 200.0;

static UIColor *TwilightRelayChatTimeTone(void) {
    return [UIColor colorWithRed:0x7B / 255.0 green:0x83 / 255.0 blue:0x96 / 255.0 alpha:1.0];
}

static UIColor *TwilightRelayChatOutgoingTone(void) {
    return [UIColor colorWithRed:0xFF / 255.0 green:0x8E / 255.0 blue:0xB2 / 255.0 alpha:1.0];
}

static UIColor *TwilightRelayChatOutgoingBodyTone(void) {
    return [UIColor colorWithRed:0x37 / 255.0 green:0x37 / 255.0 blue:0x37 / 255.0 alpha:1.0];
}

@interface TwilightRelayChatMessageCell ()

@property (nonatomic, strong) UIImageView *portraitMark;
@property (nonatomic, strong) UIView *bubblePlate;
@property (nonatomic, strong) UIImageView *frameMark;
@property (nonatomic, strong) UILabel *bodyLabel;
@property (nonatomic, strong) UILabel *timeLabel;

@property (nonatomic, strong) NSLayoutConstraint *bubbleLeadingToPortrait;
@property (nonatomic, strong) NSLayoutConstraint *bubbleTrailingToPortrait;
@property (nonatomic, strong) NSLayoutConstraint *bubbleLeadingToEdge;
@property (nonatomic, strong) NSLayoutConstraint *bubbleTrailingToEdge;
@property (nonatomic, strong) NSLayoutConstraint *portraitLeading;
@property (nonatomic, strong) NSLayoutConstraint *portraitTrailing;
@property (nonatomic, strong) NSLayoutConstraint *timeLeadingToBubble;
@property (nonatomic, strong) NSLayoutConstraint *timeTrailingToBubble;
@property (nonatomic, strong) NSLayoutConstraint *bodyTopToBubble;
@property (nonatomic, strong) NSLayoutConstraint *bodyTopToFrame;
@property (nonatomic, strong) NSLayoutConstraint *frameHeight;
@property (nonatomic, strong) NSLayoutConstraint *frameBottomToBubble;

@end

@implementation TwilightRelayChatMessageCell

- (UIFont *)chatFaceW5:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W5" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightMedium];
}

- (UIFont *)chatFaceW6:(CGFloat)size {
    UIFont *face = [UIFont fontWithName:@"HiraginoSans-W6" size:size];
    return face ?: [UIFont systemFontOfSize:size weight:UIFontWeightSemibold];
}

- (NSAttributedString *)attributedBodyForText:(NSString *)text color:(UIColor *)color {
    NSString *body = text ?: @"";
    NSMutableParagraphStyle *paragraph = [[NSMutableParagraphStyle alloc] init];
    paragraph.lineSpacing = 5.0;
    return [[NSAttributedString alloc] initWithString:body attributes:@{
        NSFontAttributeName: [self chatFaceW6:14.0],
        NSForegroundColorAttributeName: color,
        NSParagraphStyleAttributeName: paragraph
    }];
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = UIColor.clearColor;
        self.contentView.backgroundColor = UIColor.clearColor;

        self.portraitMark = [[UIImageView alloc] init];
        self.portraitMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.portraitMark.layer.cornerRadius = 16.0;
        self.portraitMark.clipsToBounds = YES;
        self.portraitMark.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.08];

        self.bubblePlate = [[UIView alloc] init];
        self.bubblePlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.bubblePlate.layer.cornerRadius = 10.0;
        self.bubblePlate.clipsToBounds = YES;

        self.frameMark = [[UIImageView alloc] init];
        self.frameMark.translatesAutoresizingMaskIntoConstraints = NO;
        self.frameMark.contentMode = UIViewContentModeScaleAspectFill;
        self.frameMark.clipsToBounds = YES;
        self.frameMark.layer.cornerRadius = 10.0;

        self.bodyLabel = [[UILabel alloc] init];
        self.bodyLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.bodyLabel.font = [self chatFaceW6:14.0];
        self.bodyLabel.numberOfLines = 0;

        self.timeLabel = [[UILabel alloc] init];
        self.timeLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.timeLabel.font = [self chatFaceW5:9.0];
        self.timeLabel.textColor = TwilightRelayChatTimeTone();

        [self.contentView addSubview:self.portraitMark];
        [self.contentView addSubview:self.bubblePlate];
        [self.bubblePlate addSubview:self.frameMark];
        [self.bubblePlate addSubview:self.bodyLabel];
        [self.contentView addSubview:self.timeLabel];

        self.portraitLeading = [self.portraitMark.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:15.0];
        self.portraitTrailing = [self.portraitMark.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-15.0];

        self.bubbleLeadingToPortrait = [self.bubblePlate.leadingAnchor constraintEqualToAnchor:self.portraitMark.trailingAnchor constant:12.0];
        self.bubbleTrailingToPortrait = [self.bubblePlate.trailingAnchor constraintEqualToAnchor:self.portraitMark.leadingAnchor constant:-12.0];
        self.bubbleLeadingToEdge = [self.bubblePlate.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.contentView.leadingAnchor constant:56.0];
        self.bubbleTrailingToEdge = [self.bubblePlate.trailingAnchor constraintLessThanOrEqualToAnchor:self.contentView.trailingAnchor constant:-56.0];

        self.timeLeadingToBubble = [self.timeLabel.leadingAnchor constraintEqualToAnchor:self.bubblePlate.leadingAnchor];
        self.timeTrailingToBubble = [self.timeLabel.trailingAnchor constraintEqualToAnchor:self.bubblePlate.trailingAnchor];

        self.bodyTopToBubble = [self.bodyLabel.topAnchor constraintEqualToAnchor:self.bubblePlate.topAnchor constant:10.0];
        self.bodyTopToFrame = [self.bodyLabel.topAnchor constraintEqualToAnchor:self.frameMark.bottomAnchor constant:8.0];
        self.frameHeight = [self.frameMark.heightAnchor constraintEqualToConstant:kTwilightRelayChatFrameSide];
        self.frameBottomToBubble = [self.frameMark.bottomAnchor constraintEqualToAnchor:self.bubblePlate.bottomAnchor];

        [NSLayoutConstraint activateConstraints:@[
            self.portraitLeading,
            [self.portraitMark.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:6.0],
            [self.portraitMark.widthAnchor constraintEqualToConstant:32.0],
            [self.portraitMark.heightAnchor constraintEqualToConstant:32.0],

            [self.bubblePlate.topAnchor constraintEqualToAnchor:self.portraitMark.topAnchor],
            self.bubbleLeadingToEdge,
            self.bubbleTrailingToEdge,
            [self.bubblePlate.widthAnchor constraintLessThanOrEqualToConstant:280.0],

            [self.frameMark.leadingAnchor constraintEqualToAnchor:self.bubblePlate.leadingAnchor],
            [self.frameMark.trailingAnchor constraintEqualToAnchor:self.bubblePlate.trailingAnchor],
            [self.frameMark.topAnchor constraintEqualToAnchor:self.bubblePlate.topAnchor],
            self.frameHeight,
            [self.frameMark.widthAnchor constraintEqualToConstant:kTwilightRelayChatFrameSide],

            self.bodyTopToBubble,
            [self.bodyLabel.leadingAnchor constraintEqualToAnchor:self.bubblePlate.leadingAnchor constant:14.0],
            [self.bodyLabel.trailingAnchor constraintEqualToAnchor:self.bubblePlate.trailingAnchor constant:-14.0],
            [self.bodyLabel.bottomAnchor constraintEqualToAnchor:self.bubblePlate.bottomAnchor constant:-10.0],

            [self.timeLabel.topAnchor constraintEqualToAnchor:self.bubblePlate.bottomAnchor constant:7.0],
            [self.timeLabel.heightAnchor constraintEqualToConstant:13.0],
            [self.timeLabel.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-14.0]
        ]];
        self.bodyTopToFrame.active = NO;
        self.frameMark.hidden = YES;
        self.frameHeight.constant = 0.0;
    }
    return self;
}

- (void)applyLineRecord:(TwilightRelayLineRecord *)record
             viewerMark:(NSString *)viewerMark
            timeCaption:(NSString *)timeCaption
          viewerPortrait:(NSString *)viewerPortraitURL
             peerPortrait:(NSString *)peerPortraitURL {
    BOOL outgoing = [record.ledgerMark isEqualToString:viewerMark];
    BOOL frameLine = [record.lineKind isEqualToString:@"frame"];
    NSString *caption = [record.lineBody stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    self.timeLabel.text = timeCaption;

    self.bubbleLeadingToPortrait.active = NO;
    self.bubbleTrailingToPortrait.active = NO;
    self.bubbleLeadingToEdge.active = YES;
    self.bubbleTrailingToEdge.active = YES;
    self.portraitLeading.active = NO;
    self.portraitTrailing.active = NO;
    self.timeLeadingToBubble.active = NO;
    self.timeTrailingToBubble.active = NO;
    self.bodyTopToBubble.active = NO;
    self.bodyTopToFrame.active = NO;
    self.frameBottomToBubble.active = NO;

    self.frameMark.hidden = !frameLine;
    self.frameHeight.constant = frameLine ? kTwilightRelayChatFrameSide : 0.0;

    if (outgoing) {
        self.portraitTrailing.active = YES;
        self.bubbleTrailingToPortrait.active = YES;
        self.timeTrailingToBubble.active = YES;
        [TwilightRemotePortrait applyPortraitURL:viewerPortraitURL toImageView:self.portraitMark];
    } else {
        self.portraitLeading.active = YES;
        self.bubbleLeadingToPortrait.active = YES;
        self.timeLeadingToBubble.active = YES;
        NSString *incomingPortrait = peerPortraitURL.length > 0 ? peerPortraitURL : record.portrait;
        [TwilightRemotePortrait applyPortraitURL:incomingPortrait toImageView:self.portraitMark];
    }

    if (frameLine) {
        self.bubblePlate.backgroundColor = UIColor.clearColor;
        self.frameMark.image = nil;
        [TwilightRemotePortrait applyPortraitURL:record.frameURL toImageView:self.frameMark];
        if (caption.length > 0) {
            self.bodyLabel.hidden = NO;
            self.bodyTopToFrame.active = YES;
            UIColor *captionTone = outgoing ? TwilightRelayChatOutgoingBodyTone() : [UIColor colorWithRed:0x2F / 255.0 green:0x36 / 255.0 blue:0x46 / 255.0 alpha:1.0];
            self.bubblePlate.backgroundColor = outgoing ? TwilightRelayChatOutgoingTone() : UIColor.whiteColor;
            self.bodyLabel.attributedText = [self attributedBodyForText:caption color:captionTone];
        } else {
            self.bodyLabel.hidden = YES;
            self.bodyLabel.attributedText = nil;
            self.frameBottomToBubble.active = YES;
        }
    } else {
        self.bodyLabel.hidden = NO;
        self.bodyTopToBubble.active = YES;
        if (outgoing) {
            self.bubblePlate.backgroundColor = TwilightRelayChatOutgoingTone();
            self.bodyLabel.attributedText = [self attributedBodyForText:record.lineBody color:TwilightRelayChatOutgoingBodyTone()];
        } else {
            self.bubblePlate.backgroundColor = UIColor.whiteColor;
            UIColor *incomingBodyTone = [UIColor colorWithRed:0x2F / 255.0 green:0x36 / 255.0 blue:0x46 / 255.0 alpha:1.0];
            self.bodyLabel.attributedText = [self attributedBodyForText:record.lineBody color:incomingBodyTone];
        }
    }
}

@end
