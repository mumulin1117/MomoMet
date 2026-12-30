#import <UIKit/UIKit.h>

@protocol SparkOfferingSheetDelegate <NSObject>
- (void)sparkOfferingSheetDidChoosePrompt;
- (void)sparkOfferingSheetDidChooseAlternate;
@end

@interface SparkOfferingSheetViewController : UIViewController

@property (nonatomic, weak) id<SparkOfferingSheetDelegate> offeringDelegate;

@end
