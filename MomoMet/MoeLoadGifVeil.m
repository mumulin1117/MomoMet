#import "MoeLoadGifVeil.h"
#import <ImageIO/ImageIO.h>

@interface MoeLoadGifVeil ()

@property (nonatomic, strong) UIImageView *moeGifPlate;
@property (nonatomic, assign) NSTimeInterval coveredAt;
@property (nonatomic, assign) NSUInteger liftToken;
@property (nonatomic, assign) BOOL liftPending;

@end

@implementation MoeLoadGifVeil

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = UIColor.clearColor;
        self.moeGifPlate = [[UIImageView alloc] init];
        self.moeGifPlate.translatesAutoresizingMaskIntoConstraints = NO;
        self.moeGifPlate.contentMode = UIViewContentModeScaleAspectFit;
        [self addSubview:self.moeGifPlate];
        [NSLayoutConstraint activateConstraints:@[
            [self.moeGifPlate.centerXAnchor constraintEqualToAnchor:self.centerXAnchor],
            [self.moeGifPlate.centerYAnchor constraintEqualToAnchor:self.centerYAnchor],
            [self.moeGifPlate.widthAnchor constraintEqualToConstant:120.0],
            [self.moeGifPlate.heightAnchor constraintEqualToConstant:120.0]
        ]];
    }
    return self;
}

- (UIImage *)moeAnimatedGifNamed:(NSString *)name {
    NSURL *gifURL = [[NSBundle mainBundle] URLForResource:name withExtension:@"gif"];
    if (!gifURL) {
        return nil;
    }
    NSData *gifData = [NSData dataWithContentsOfURL:gifURL];
    if (gifData.length == 0) {
        return nil;
    }

    CGImageSourceRef source = CGImageSourceCreateWithData((__bridge CFDataRef)gifData, NULL);
    if (!source) {
        return nil;
    }

    size_t frameCount = CGImageSourceGetCount(source);
    if (frameCount == 0) {
        CFRelease(source);
        return nil;
    }

    NSMutableArray<UIImage *> *frames = [NSMutableArray arrayWithCapacity:frameCount];
    NSTimeInterval duration = 0.0;
    for (size_t index = 0; index < frameCount; index++) {
        CGImageRef frameImage = CGImageSourceCreateImageAtIndex(source, index, NULL);
        if (!frameImage) {
            continue;
        }
        [frames addObject:[UIImage imageWithCGImage:frameImage scale:UIScreen.mainScreen.scale orientation:UIImageOrientationUp]];
        CGImageRelease(frameImage);

        CFDictionaryRef frameProps = CGImageSourceCopyPropertiesAtIndex(source, index, NULL);
        if (frameProps) {
            CFDictionaryRef gifProps = CFDictionaryGetValue(frameProps, kCGImagePropertyGIFDictionary);
            NSNumber *delay = (__bridge NSNumber *)CFDictionaryGetValue(gifProps, kCGImagePropertyGIFUnclampedDelayTime);
            if (!delay || delay.doubleValue == 0) {
                delay = (__bridge NSNumber *)CFDictionaryGetValue(gifProps, kCGImagePropertyGIFDelayTime);
            }
            duration += delay.doubleValue > 0 ? delay.doubleValue : 0.08;
            CFRelease(frameProps);
        } else {
            duration += 0.08;
        }
    }
    CFRelease(source);

    if (frames.count == 0) {
        return nil;
    }
    if (duration <= 0) {
        duration = frames.count * 0.08;
    }
    return [UIImage animatedImageWithImages:frames duration:duration];
}

- (void)beginMoeLoadCycle {
    UIImage *animatedGif = [self moeAnimatedGifNamed:@"moeload"];
    if (animatedGif.images.count == 0) {
        self.moeGifPlate.image = animatedGif;
        return;
    }
    self.moeGifPlate.animationImages = animatedGif.images;
    self.moeGifPlate.animationDuration = animatedGif.duration * 0.5;
    self.moeGifPlate.animationRepeatCount = 0;
    [self.moeGifPlate startAnimating];
}

- (void)endMoeLoadCycle {
    [self.moeGifPlate stopAnimating];
    self.moeGifPlate.animationImages = nil;
    self.moeGifPlate.image = nil;
}

- (void)coverHostView:(UIView *)host {
    if (!host) {
        return;
    }
    if (self.liftPending) {
        self.liftToken += 1;
        self.liftPending = NO;
    }
    if (self.superview != host) {
        self.translatesAutoresizingMaskIntoConstraints = NO;
        [host addSubview:self];
        [NSLayoutConstraint activateConstraints:@[
            [self.leadingAnchor constraintEqualToAnchor:host.leadingAnchor],
            [self.trailingAnchor constraintEqualToAnchor:host.trailingAnchor],
            [self.topAnchor constraintEqualToAnchor:host.topAnchor],
            [self.bottomAnchor constraintEqualToAnchor:host.bottomAnchor]
        ]];
        self.coveredAt = [NSDate timeIntervalSinceReferenceDate];
    }
    [host bringSubviewToFront:self];
    [self beginMoeLoadCycle];
}

- (void)liftCover {
    self.liftToken += 1;
    self.liftPending = NO;
    if (!self.superview) {
        return;
    }
    [self endMoeLoadCycle];
    [self removeFromSuperview];
}

- (void)performAfterMinimumCoverInterval:(NSTimeInterval)minimum continuation:(void (^)(void))continuation {
    if (!self.superview) {
        if (continuation) {
            continuation();
        }
        return;
    }
    NSTimeInterval elapsed = [NSDate timeIntervalSinceReferenceDate] - self.coveredAt;
    NSTimeInterval wait = minimum - elapsed;
    NSUInteger token = self.liftToken;
    self.liftPending = YES;
    dispatch_block_t finish = ^{
        if (token != self.liftToken) {
            return;
        }
        self.liftPending = NO;
        if (continuation) {
            continuation();
        }
    };
    if (wait <= 0.0) {
        finish();
        return;
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(wait * NSEC_PER_SEC)), dispatch_get_main_queue(), finish);
}

@end
