#import <UIKit/UIKit.h>

@class TwilightCircleAllyRecord;

NS_ASSUME_NONNULL_BEGIN

@interface TwilightCircleAllyIntroKindSheetViewController : UIViewController

@property (nonatomic, strong) TwilightCircleAllyRecord *ally;
@property (nonatomic, copy, nullable) void (^introKindChosenHandler)(NSString *introKind);

@end

NS_ASSUME_NONNULL_END
