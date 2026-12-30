#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol SparkPromptPickerSheetDelegate <NSObject>
- (void)sparkPromptPickerSheet:(UIViewController *)sheet didSelectPromptAtIndex:(NSInteger)index;
@end

@interface SparkPromptPickerSheetViewController : UIViewController

@property (nonatomic, weak, nullable) id<SparkPromptPickerSheetDelegate> pickerDelegate;
@property (nonatomic, assign) NSInteger selectedPromptIndex;

+ (NSArray<NSString *> *)sparkPromptChoices;

@end

NS_ASSUME_NONNULL_END
