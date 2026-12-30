#import "TwilightKeelBar.h"

static const CGFloat kTwilightKeelGlyphSide = 28.0;
static const CGFloat kTwilightKeelHaloSide = 56.0;
static const CGFloat kTwilightKeelIconBand = 52.0;
static const CGFloat kTwilightKeelTopRadius = 20.0;
static NSString * const kTwilightKeelBreathScaleKey = @"twilightKeelBreathScale";
static NSString * const kTwilightKeelBreathOpacityKey = @"twilightKeelBreathOpacity";
static const CFTimeInterval kTwilightKeelBreathDuration = 1.35;

@interface TwilightKeelBar ()

@property (nonatomic, strong) UIView *keelPlate;
@property (nonatomic, copy) NSArray<NSString *> *dimMarkNames;
@property (nonatomic, copy) NSArray<NSString *> *litMarkNames;
@property (nonatomic, strong) NSMutableArray<UIImageView *> *glyphMarks;
@property (nonatomic, strong) NSMutableArray<UIImageView *> *haloMarks;
@property (nonatomic, strong) NSMutableArray<UIButton *> *slotPlates;
@property (nonatomic, strong) NSLayoutConstraint *keelHeightConstraint;

@end

@implementation TwilightKeelBar

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        _selectedIndex = 0;
        _dimMarkNames = @[
            @"twilight-keel-home-dim",
            @"twilight-keel-explore-dim",
            @"twilight-keel-circle-dim",
            @"twilight-keel-chat-dim",
            @"twilight-keel-profile-dim"
        ];
        _litMarkNames = @[
            @"twilight-keel-home-lit",
            @"twilight-keel-explore-lit",
            @"twilight-keel-circle-lit",
            @"twilight-keel-chat-lit",
            @"twilight-keel-profile-lit"
        ];
        _glyphMarks = [NSMutableArray array];
        _haloMarks = [NSMutableArray array];
        _slotPlates = [NSMutableArray array];
        [self stageTwilightKeel];
    }
    return self;
}

- (CGSize)intrinsicContentSize {
    return CGSizeMake(UIViewNoIntrinsicMetric, kTwilightKeelIconBand);
}

#pragma mark - Composition

- (void)stageTwilightKeel {
    self.backgroundColor = UIColor.clearColor;

    self.keelPlate = [[UIView alloc] init];
    self.keelPlate.translatesAutoresizingMaskIntoConstraints = NO;
    self.keelPlate.backgroundColor = [UIColor colorWithRed:0x21 / 255.0 green:0x18 / 255.0 blue:0x2B / 255.0 alpha:1.0];
    self.keelPlate.layer.cornerRadius = kTwilightKeelTopRadius;
    self.keelPlate.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    self.keelPlate.clipsToBounds = NO;

    UIStackView *slotRow = [[UIStackView alloc] init];
    slotRow.translatesAutoresizingMaskIntoConstraints = NO;
    slotRow.axis = UILayoutConstraintAxisHorizontal;
    slotRow.distribution = UIStackViewDistributionFillEqually;
    slotRow.alignment = UIStackViewAlignmentCenter;

    UIImage *haloImage = [UIImage imageNamed:@"twilight-keel-glow-halo"];

    for (NSInteger index = 0; index < self.dimMarkNames.count; index++) {
        UIButton *slotPlate = [UIButton buttonWithType:UIButtonTypeCustom];
        slotPlate.translatesAutoresizingMaskIntoConstraints = NO;
        slotPlate.tag = index;
        [slotPlate addTarget:self action:@selector(keelSlotTouched:) forControlEvents:UIControlEventTouchUpInside];

        UIImageView *haloMark = [[UIImageView alloc] initWithImage:haloImage];
        haloMark.translatesAutoresizingMaskIntoConstraints = NO;
        haloMark.contentMode = UIViewContentModeScaleAspectFit;
        haloMark.userInteractionEnabled = NO;

        UIImageView *glyphMark = [[UIImageView alloc] init];
        glyphMark.translatesAutoresizingMaskIntoConstraints = NO;
        glyphMark.contentMode = UIViewContentModeScaleAspectFit;
        glyphMark.userInteractionEnabled = NO;

        [slotPlate addSubview:haloMark];
        [slotPlate addSubview:glyphMark];
        [slotRow addArrangedSubview:slotPlate];
        [self.slotPlates addObject:slotPlate];
        [self.haloMarks addObject:haloMark];
        [self.glyphMarks addObject:glyphMark];

        [NSLayoutConstraint activateConstraints:@[
            [slotPlate.heightAnchor constraintEqualToConstant:kTwilightKeelIconBand],

            [haloMark.centerXAnchor constraintEqualToAnchor:slotPlate.centerXAnchor],
            [haloMark.centerYAnchor constraintEqualToAnchor:slotPlate.centerYAnchor],
            [haloMark.widthAnchor constraintEqualToConstant:kTwilightKeelHaloSide],
            [haloMark.heightAnchor constraintEqualToConstant:kTwilightKeelHaloSide],

            [glyphMark.centerXAnchor constraintEqualToAnchor:slotPlate.centerXAnchor],
            [glyphMark.centerYAnchor constraintEqualToAnchor:slotPlate.centerYAnchor],
            [glyphMark.widthAnchor constraintEqualToConstant:kTwilightKeelGlyphSide],
            [glyphMark.heightAnchor constraintEqualToConstant:kTwilightKeelGlyphSide]
        ]];
    }

    [self.keelPlate addSubview:slotRow];
    [self addSubview:self.keelPlate];

    self.keelHeightConstraint = [self.heightAnchor constraintEqualToConstant:kTwilightKeelIconBand];
    self.keelHeightConstraint.active = YES;

    [NSLayoutConstraint activateConstraints:@[
        [self.keelPlate.leadingAnchor constraintEqualToAnchor:self.leadingAnchor],
        [self.keelPlate.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
        [self.keelPlate.topAnchor constraintEqualToAnchor:self.topAnchor],
        [self.keelPlate.bottomAnchor constraintEqualToAnchor:self.bottomAnchor],

        [slotRow.leadingAnchor constraintEqualToAnchor:self.keelPlate.leadingAnchor constant:8.0],
        [slotRow.trailingAnchor constraintEqualToAnchor:self.keelPlate.trailingAnchor constant:-8.0],
        [slotRow.topAnchor constraintEqualToAnchor:self.keelPlate.topAnchor],
        [slotRow.heightAnchor constraintEqualToConstant:kTwilightKeelIconBand]
    ]];

    [self refreshKeelGlyphs];
}

- (void)safeAreaInsetsDidChange {
    [super safeAreaInsetsDidChange];
    self.keelHeightConstraint.constant = kTwilightKeelIconBand + self.safeAreaInsets.bottom;
}

- (CGFloat)twilightKeelOccupiedHeight {
    return kTwilightKeelIconBand + self.safeAreaInsets.bottom;
}

- (void)setSelectedIndex:(NSInteger)selectedIndex {
    NSInteger clamped = MAX(0, MIN(selectedIndex, (NSInteger)self.dimMarkNames.count - 1));
    _selectedIndex = clamped;
    [self refreshKeelGlyphs];
}

#pragma mark - State

- (void)refreshKeelGlyphs {
    for (NSInteger index = 0; index < self.glyphMarks.count; index++) {
        BOOL lit = index == self.selectedIndex;
        NSString *markName = lit ? self.litMarkNames[index] : self.dimMarkNames[index];
        self.glyphMarks[index].image = [UIImage imageNamed:markName];

        UIImageView *haloMark = self.haloMarks[index];
        if (lit) {
            haloMark.hidden = NO;
            [self beginKeelBreathOnHalo:haloMark];
        } else {
            [self endKeelBreathOnHalo:haloMark];
            haloMark.hidden = YES;
        }
    }
}

- (void)beginKeelBreathOnHalo:(UIImageView *)haloMark {
    if ([haloMark.layer animationForKey:kTwilightKeelBreathScaleKey] != nil) {
        return;
    }
    [self endKeelBreathOnHalo:haloMark];

    CABasicAnimation *scalePulse = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    scalePulse.fromValue = @1.0;
    scalePulse.toValue = @1.06;
    scalePulse.duration = kTwilightKeelBreathDuration;
    scalePulse.autoreverses = YES;
    scalePulse.repeatCount = HUGE_VALF;
    scalePulse.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];

    CABasicAnimation *opacityPulse = [CABasicAnimation animationWithKeyPath:@"opacity"];
    opacityPulse.fromValue = @0.82;
    opacityPulse.toValue = @1.0;
    opacityPulse.duration = kTwilightKeelBreathDuration;
    opacityPulse.autoreverses = YES;
    opacityPulse.repeatCount = HUGE_VALF;
    opacityPulse.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];

    [haloMark.layer addAnimation:scalePulse forKey:kTwilightKeelBreathScaleKey];
    [haloMark.layer addAnimation:opacityPulse forKey:kTwilightKeelBreathOpacityKey];
}

- (void)endKeelBreathOnHalo:(UIImageView *)haloMark {
    [haloMark.layer removeAnimationForKey:kTwilightKeelBreathScaleKey];
    [haloMark.layer removeAnimationForKey:kTwilightKeelBreathOpacityKey];
    haloMark.layer.transform = CATransform3DIdentity;
    haloMark.alpha = 1.0;
}

#pragma mark - Interaction

- (void)keelSlotTouched:(UIButton *)sender {
    NSInteger index = sender.tag;
    if (index == self.selectedIndex) {
        return;
    }
    self.selectedIndex = index;
    if ([self.keelDelegate respondsToSelector:@selector(twilightKeelBar:didSelectIndex:)]) {
        [self.keelDelegate twilightKeelBar:self didSelectIndex:index];
    }
}

@end
