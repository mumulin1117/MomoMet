#import "TwilightCircleMediaSheetViewController.h"
#import "TwilightChoiceSheetViewController.h"
#import "TwilightChoiceSheetOption.h"

@implementation TwilightCircleMediaSheetViewController

+ (void)presentOverViewController:(UIViewController *)host
                     cameraChosen:(nullable void (^)(void))cameraChosen
                      albumChosen:(nullable void (^)(void))albumChosen {
    if (!host) {
        return;
    }
    TwilightChoiceSheetOption *camera = [TwilightChoiceSheetOption optionWithTitle:NSLocalizedString(@"写真を撮る", nil)
                                                                        glyphName:@"twilight-circle-compose-media-camera-glyph"
                                                                          handler:cameraChosen];
    TwilightChoiceSheetOption *album = [TwilightChoiceSheetOption optionWithTitle:NSLocalizedString(@"アルバムから選ぶ", nil)
                                                                        glyphName:@"twilight-circle-compose-media-album-glyph"
                                                                          handler:albumChosen];
    [TwilightChoiceSheetViewController presentOverViewController:host options:@[camera, album]];
}

@end
