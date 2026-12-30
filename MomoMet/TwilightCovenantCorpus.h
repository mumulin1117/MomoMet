#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, TwilightCovenantDocumentKind) {
    TwilightCovenantDocumentKindTerms = 0,
    TwilightCovenantDocumentKindPrivacy = 1
};

NS_ASSUME_NONNULL_BEGIN

@interface TwilightCovenantCorpus : NSObject

+ (NSString *)covenantBannerForKind:(TwilightCovenantDocumentKind)kind;
+ (NSString *)covenantBodyForKind:(TwilightCovenantDocumentKind)kind;
+ (NSString *)twilightEULABody;

@end

NS_ASSUME_NONNULL_END
