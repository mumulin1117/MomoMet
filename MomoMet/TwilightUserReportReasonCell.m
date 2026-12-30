#import "TwilightUserReportReasonCell.h"

static UIColor *TwilightUserReportRowFillTone(void) {
    return [UIColor colorWithRed:0x23 / 255.0 green:0x23 / 255.0 blue:0x30 / 255.0 alpha:0.62];
}

static UIColor *TwilightUserReportAccentTone(void) {
    return [UIColor colorWithRed:0xF4 / 255.0 green:0x4F / 255.0 blue:0x87 / 255.0 alpha:1.0];
}

static UIColor *TwilightUserReportIdleBorderTone(void) {
    return [UIColor colorWithRed:0x45 / 255.0 green:0x45 / 255.0 blue:0x55 / 255.0 alpha:1.0];
}

@interface TwilightUserReportReasonCell ()

@property (nonatomic, strong) UIView *optionPlate;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIView *radioRing;
@property (nonatomic, strong) UIView *radioDot;

@end

@implementation TwilightUserReportReasonCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = UIColor.clearColor;
        self.contentView.backgroundColor = UIColor.clearColor;

        self.optionPlate = [[UIView alloc] init];
        self.optionPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.optionPlate.backgroundColor = TwilightUserReportRowFillTone();
        self.optionPlate.layer.cornerRadius = 16.0;
        self.optionPlate.layer.borderWidth = 1.0;
        self.optionPlate.clipsToBounds = YES;

        self.titleLabel = [[UILabel alloc] init];
        self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.titleLabel.textColor = UIColor.whiteColor;
        UIFont *titleFont = [UIFont fontWithName:@"HiraginoSans-W5" size:14.0];
        self.titleLabel.font = titleFont ?: [UIFont systemFontOfSize:14.0 weight:UIFontWeightMedium];
        self.titleLabel.numberOfLines = 2;

        self.radioRing = [[UIView alloc] init];
        self.radioRing.translatesAutoresizingMaskIntoConstraints = NO;
        self.radioRing.layer.cornerRadius = 10.0;
        self.radioRing.layer.borderWidth = 1.5;

        self.radioDot = [[UIView alloc] init];
        self.radioDot.translatesAutoresizingMaskIntoConstraints = NO;
        self.radioDot.layer.cornerRadius = 5.0;
        self.radioDot.backgroundColor = TwilightUserReportAccentTone();

        [self.contentView addSubview:self.optionPlate];
        [self.optionPlate addSubview:self.titleLabel];
        [self.optionPlate addSubview:self.radioRing];
        [self.radioRing addSubview:self.radioDot];

        [NSLayoutConstraint activateConstraints:@[
            [self.optionPlate.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:16.0],
            [self.optionPlate.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-16.0],
            [self.optionPlate.topAnchor constraintEqualToAnchor:self.contentView.topAnchor],
            [self.optionPlate.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-10.0],
            [self.optionPlate.heightAnchor constraintEqualToConstant:52.0],

            [self.titleLabel.leadingAnchor constraintEqualToAnchor:self.optionPlate.leadingAnchor constant:18.0],
            [self.titleLabel.centerYAnchor constraintEqualToAnchor:self.optionPlate.centerYAnchor],
            [self.titleLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.radioRing.leadingAnchor constant:-12.0],

            [self.radioRing.trailingAnchor constraintEqualToAnchor:self.optionPlate.trailingAnchor constant:-18.0],
            [self.radioRing.centerYAnchor constraintEqualToAnchor:self.optionPlate.centerYAnchor],
            [self.radioRing.widthAnchor constraintEqualToConstant:20.0],
            [self.radioRing.heightAnchor constraintEqualToConstant:20.0],

            [self.radioDot.centerXAnchor constraintEqualToAnchor:self.radioRing.centerXAnchor],
            [self.radioDot.centerYAnchor constraintEqualToAnchor:self.radioRing.centerYAnchor],
            [self.radioDot.widthAnchor constraintEqualToConstant:10.0],
            [self.radioDot.heightAnchor constraintEqualToConstant:10.0]
        ]];
    }
    return self;
}

- (void)applyTitle:(NSString *)title selected:(BOOL)selected {
    self.titleLabel.text = title;
    if (selected) {
        self.optionPlate.layer.borderColor = TwilightUserReportAccentTone().CGColor;
        self.optionPlate.layer.borderWidth = 1.5;
        self.radioRing.layer.borderColor = TwilightUserReportAccentTone().CGColor;
        self.radioDot.hidden = NO;
    } else {
        self.optionPlate.layer.borderColor = TwilightUserReportIdleBorderTone().CGColor;
        self.optionPlate.layer.borderWidth = 1.0;
        self.radioRing.layer.borderColor = TwilightUserReportIdleBorderTone().CGColor;
        self.radioDot.hidden = YES;
    }
}

@end
