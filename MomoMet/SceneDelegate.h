//
//  SceneDelegate.h
//  MomoMet
//
//  Created by MomoMet on 2026/9/22.
//

#import <UIKit/UIKit.h>

@interface SceneDelegate : UIResponder <UIWindowSceneDelegate>

@property (strong, nonatomic) UIWindow * window;

/// Swaps the window root between main tabs (signed in) and the prelude login stack (signed out).
+ (void)applyTwilightRootForCurrentSessionInWindow:(nullable UIWindow *)window;

@end

