#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwilightChoiceSheetOption : NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy, nullable) NSString *glyphName;
@property (nonatomic, copy, nullable) void (^handler)(void);

+ (instancetype)optionWithTitle:(NSString *)title
                      glyphName:(nullable NSString *)glyphName
                        handler:(nullable void (^)(void))handler;

@end

NS_ASSUME_NONNULL_END
