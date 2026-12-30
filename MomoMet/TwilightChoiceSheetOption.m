#import "TwilightChoiceSheetOption.h"

@implementation TwilightChoiceSheetOption

+ (instancetype)optionWithTitle:(NSString *)title
                      glyphName:(nullable NSString *)glyphName
                        handler:(nullable void (^)(void))handler {
    TwilightChoiceSheetOption *option = [[TwilightChoiceSheetOption alloc] init];
    option.title = title;
    option.glyphName = glyphName;
    option.handler = handler;
    return option;
}

@end
