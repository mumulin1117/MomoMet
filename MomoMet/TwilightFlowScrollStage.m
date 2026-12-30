#import "TwilightFlowScrollStage.h"

@interface TwilightFlowScrollView : UIScrollView

@property (nonatomic, strong) NSLayoutConstraint *safeTopConstraint;
@property (nonatomic, strong) NSLayoutConstraint *safeBottomConstraint;

- (void)applyHostSafeInsets;

@end

@implementation TwilightFlowScrollView

- (void)safeAreaInsetsDidChange {
    [super safeAreaInsetsDidChange];
    [self applyHostSafeInsets];
}

- (void)layoutSubviews {
    [self applyHostSafeInsets];
    [super layoutSubviews];
}

- (void)applyHostSafeInsets {
    UIEdgeInsets insets = self.safeAreaInsets;
    CGFloat top = insets.top;
    CGFloat bottom = -insets.bottom;
    if (self.safeTopConstraint.constant == top && self.safeBottomConstraint.constant == bottom) {
        return;
    }
    self.safeTopConstraint.constant = top;
    self.safeBottomConstraint.constant = bottom;
}

@end

@implementation TwilightFlowScrollStage

- (void)installInHostView:(UIView *)hostView {
    TwilightFlowScrollView *scrollView = [[TwilightFlowScrollView alloc] init];
    scrollView.translatesAutoresizingMaskIntoConstraints = NO;
    scrollView.alwaysBounceVertical = NO;
    scrollView.showsVerticalScrollIndicator = NO;
    scrollView.backgroundColor = UIColor.clearColor;
    scrollView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    scrollView.keyboardDismissMode = UIScrollViewKeyboardDismissModeInteractive;
    _scrollView = scrollView;

    UIView *canvas = [[UIView alloc] init];
    canvas.translatesAutoresizingMaskIntoConstraints = NO;
    canvas.backgroundColor = UIColor.clearColor;
    _canvas = canvas;

    UILayoutGuide *safeGuide = [[UILayoutGuide alloc] init];
    _safeGuide = safeGuide;
    [canvas addLayoutGuide:safeGuide];

    NSLayoutConstraint *safeTop = [safeGuide.topAnchor constraintEqualToAnchor:canvas.topAnchor];
    NSLayoutConstraint *safeBottom = [safeGuide.bottomAnchor constraintEqualToAnchor:canvas.bottomAnchor];
    scrollView.safeTopConstraint = safeTop;
    scrollView.safeBottomConstraint = safeBottom;

    NSLayoutConstraint *minimumHeight = [canvas.heightAnchor constraintGreaterThanOrEqualToAnchor:scrollView.frameLayoutGuide.heightAnchor];
    minimumHeight.priority = UILayoutPriorityRequired;

    [hostView addSubview:scrollView];
    [scrollView addSubview:canvas];
    [NSLayoutConstraint activateConstraints:@[
        [scrollView.leadingAnchor constraintEqualToAnchor:hostView.leadingAnchor],
        [scrollView.trailingAnchor constraintEqualToAnchor:hostView.trailingAnchor],
        [scrollView.topAnchor constraintEqualToAnchor:hostView.topAnchor],
        [scrollView.bottomAnchor constraintEqualToAnchor:hostView.bottomAnchor],

        [canvas.leadingAnchor constraintEqualToAnchor:scrollView.contentLayoutGuide.leadingAnchor],
        [canvas.trailingAnchor constraintEqualToAnchor:scrollView.contentLayoutGuide.trailingAnchor],
        [canvas.topAnchor constraintEqualToAnchor:scrollView.contentLayoutGuide.topAnchor],
        [canvas.bottomAnchor constraintEqualToAnchor:scrollView.contentLayoutGuide.bottomAnchor],
        [canvas.widthAnchor constraintEqualToAnchor:scrollView.frameLayoutGuide.widthAnchor],
        minimumHeight,

        safeTop,
        safeBottom,
        [safeGuide.leadingAnchor constraintEqualToAnchor:canvas.leadingAnchor],
        [safeGuide.trailingAnchor constraintEqualToAnchor:canvas.trailingAnchor]
    ]];
    [scrollView applyHostSafeInsets];
}

@end
