#import "TwilightPivotViewController.h"
#import "TwilightKeelBar.h"
#import "TwilightAtriumViewController.h"
#import "TwilightExploreViewController.h"
#import "TwilightCircleViewController.h"
#import "TwilightParlorViewController.h"
#import "TwilightMessageViewController.h"

@interface TwilightPivotViewController () <TwilightKeelBarDelegate, UINavigationControllerDelegate>

@property (nonatomic, strong) TwilightKeelBar *twilightKeel;

@end

@implementation TwilightPivotViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0x11 / 255.0 green:0x11 / 255.0 blue:0x11 / 255.0 alpha:1.0];
    self.viewControllers = [self twilightPlaceholderStacks];
    [self wireTwilightNavigationDelegates];
    [self concealSystemKeel];
    [self mountTwilightKeel];
    [self refreshTwilightKeelVisibility];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    [self tuckSystemKeelAway];
    [self syncTwilightKeelInset];
    [self.view bringSubviewToFront:self.twilightKeel];
}

#pragma mark - Tabs

- (NSArray<UIViewController *> *)twilightPlaceholderStacks {
    NSMutableArray<UIViewController *> *stacks = [NSMutableArray array];

    TwilightAtriumViewController *atrium = [[TwilightAtriumViewController alloc] init];
    UINavigationController *atriumStack = [[UINavigationController alloc] initWithRootViewController:atrium];
    atriumStack.navigationBarHidden = YES;
    [stacks addObject:atriumStack];

    TwilightExploreViewController *explore = [[TwilightExploreViewController alloc] init];
    UINavigationController *exploreStack = [[UINavigationController alloc] initWithRootViewController:explore];
    exploreStack.navigationBarHidden = YES;
    [stacks addObject:exploreStack];

    TwilightCircleViewController *circle = [[TwilightCircleViewController alloc] init];
    UINavigationController *circleStack = [[UINavigationController alloc] initWithRootViewController:circle];
    circleStack.navigationBarHidden = YES;
    [stacks addObject:circleStack];

    TwilightMessageViewController *message = [[TwilightMessageViewController alloc] init];
    UINavigationController *chatStack = [[UINavigationController alloc] initWithRootViewController:message];
    chatStack.navigationBarHidden = YES;
    [stacks addObject:chatStack];

    TwilightParlorViewController *parlor = [[TwilightParlorViewController alloc] init];
    UINavigationController *parlorStack = [[UINavigationController alloc] initWithRootViewController:parlor];
    parlorStack.navigationBarHidden = YES;
    [stacks addObject:parlorStack];

    return stacks;
}

#pragma mark - Keel

- (void)concealSystemKeel {
    self.tabBar.hidden = YES;
    self.tabBar.alpha = 0.0;
    self.tabBar.userInteractionEnabled = NO;
}

- (void)tuckSystemKeelAway {
    CGRect tuckedFrame = self.tabBar.frame;
    tuckedFrame.origin.y = self.view.bounds.size.height;
    tuckedFrame.size.height = 0.0;
    self.tabBar.frame = tuckedFrame;
}

- (void)mountTwilightKeel {
    self.twilightKeel = [[TwilightKeelBar alloc] init];
    self.twilightKeel.translatesAutoresizingMaskIntoConstraints = NO;
    self.twilightKeel.keelDelegate = self;
    self.twilightKeel.selectedIndex = self.selectedIndex;
    [self.view addSubview:self.twilightKeel];

    [NSLayoutConstraint activateConstraints:@[
        [self.twilightKeel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.twilightKeel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.twilightKeel.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
    ]];
}

- (void)wireTwilightNavigationDelegates {
    for (UIViewController *stack in self.viewControllers) {
        if (![stack isKindOfClass:[UINavigationController class]]) {
            continue;
        }
        UINavigationController *navigationStack = (UINavigationController *)stack;
        navigationStack.delegate = self;
    }
}

- (void)setTwilightKeelVisible:(BOOL)visible {
    self.twilightKeel.hidden = !visible;
    self.twilightKeel.userInteractionEnabled = visible;
    self.twilightKeel.alpha = visible ? 1.0 : 0.0;
    [self syncTwilightKeelInset];
}

- (void)refreshTwilightKeelVisibility {
    UINavigationController *activeStack = nil;
    if ([self.selectedViewController isKindOfClass:[UINavigationController class]]) {
        activeStack = (UINavigationController *)self.selectedViewController;
    }
    BOOL showKeel = activeStack.viewControllers.count <= 1;
    [self setTwilightKeelVisible:showKeel];
}

- (void)syncTwilightKeelInset {
    CGFloat occupied = self.twilightKeel.hidden ? 0.0 : [self.twilightKeel twilightKeelOccupiedHeight];
    CGFloat systemBottom = self.view.safeAreaInsets.bottom;
    CGFloat additionalBottom = self.twilightKeel.hidden ? 0.0 : MAX(0.0, occupied - systemBottom);
    UIEdgeInsets keelInset = UIEdgeInsetsMake(0.0, 0.0, additionalBottom, 0.0);
    for (UIViewController *stack in self.viewControllers) {
        stack.additionalSafeAreaInsets = keelInset;
    }
}

#pragma mark - TwilightKeelBarDelegate

- (void)twilightKeelBar:(UIView *)keelBar didSelectIndex:(NSInteger)index {
    self.selectedIndex = index;
}

- (void)setSelectedIndex:(NSUInteger)selectedIndex {
    [super setSelectedIndex:selectedIndex];
    self.twilightKeel.selectedIndex = selectedIndex;
    [self refreshTwilightKeelVisibility];
}

#pragma mark - UINavigationControllerDelegate

- (void)navigationController:(UINavigationController *)navigationController
      willShowViewController:(UIViewController *)viewController
                    animated:(BOOL)animated {
    if (navigationController != self.selectedViewController) {
        return;
    }
    BOOL showKeel = (viewController == navigationController.viewControllers.firstObject);
    [self setTwilightKeelVisible:showKeel];
}

@end
