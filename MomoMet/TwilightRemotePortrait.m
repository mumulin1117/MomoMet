#import "TwilightRemotePortrait.h"
#import <SDWebImage/SDWebImage.h>

@implementation TwilightRemotePortrait

+ (void)applyPortraitURL:(NSString *)urlString toImageView:(UIImageView *)imageView {
    if (urlString.length == 0) {
        [imageView sd_cancelCurrentImageLoad];
        imageView.image = nil;
        return;
    }
    NSURL *url = [NSURL URLWithString:urlString];
    if (!url) {
        [imageView sd_cancelCurrentImageLoad];
        imageView.image = nil;
        return;
    }
    [imageView sd_setImageWithURL:url];
}

@end
