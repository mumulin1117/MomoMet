#import "ForgePhotoWell.h"

@interface ForgePhotoWell ()
@property (nonatomic, strong) CAShapeLayer *dashOutline;
@end

@implementation ForgePhotoWell

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = UIColor.clearColor;
        self.dashOutline = [CAShapeLayer layer];
        self.dashOutline.fillColor = UIColor.clearColor.CGColor;
        self.dashOutline.strokeColor = [UIColor colorWithRed:92.0 / 255.0 green:90.0 / 255.0 blue:102.0 / 255.0 alpha:0.55].CGColor;
        self.dashOutline.lineWidth = 1.0;
        self.dashOutline.lineDashPattern = @[@8, @5];
        [self.layer addSublayer:self.dashOutline];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    UIBezierPath *path = [UIBezierPath bezierPathWithRoundedRect:self.bounds cornerRadius:16.0];
    self.dashOutline.path = path.CGPath;
    self.dashOutline.frame = self.bounds;
}

@end
