#import "TwilightBlankEditing.h"
#import <objc/runtime.h>

@interface TwilightBlankEditingTapProxy : NSObject <UIGestureRecognizerDelegate>
@end

@implementation TwilightBlankEditingTapProxy

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    UIView *view = touch.view;
    while (view && view != gestureRecognizer.view) {
        if ([view isKindOfClass:[UIControl class]] || [view isKindOfClass:[UITextView class]]) {
            return NO;
        }
        view = view.superview;
    }
    return YES;
}

@end

@implementation UIViewController (TwilightBlankEditing)

- (void)installTwilightBlankDismissEditing {
    [self installTwilightBlankDismissEditingOnView:self.view];
}

- (void)installTwilightBlankDismissEditingOnView:(UIView *)host {
    if (!host) {
        return;
    }
    TwilightBlankEditingTapProxy *proxy = [[TwilightBlankEditingTapProxy alloc] init];
    NSMutableArray *proxies = objc_getAssociatedObject(self, @selector(installTwilightBlankDismissEditing));
    if (!proxies) {
        proxies = [NSMutableArray array];
        objc_setAssociatedObject(self, @selector(installTwilightBlankDismissEditing), proxies, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    [proxies addObject:proxy];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(twilightBlankDismissEditing)];
    tap.cancelsTouchesInView = NO;
    tap.delegate = proxy;
    [host addGestureRecognizer:tap];
}

- (void)twilightBlankDismissEditing {
    [self.view endEditing:YES];
}

@end
