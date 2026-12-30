#import "TwilightForgeEnrollmentOrbit.h"
#import "TwilightForgeEnrollmentDraft.h"
#import <objc/runtime.h>

static const void *kTwilightForgeEnrollmentDraftKey = &kTwilightForgeEnrollmentDraftKey;

@implementation UINavigationController (TwilightForgeEnrollmentOrbit)

- (TwilightForgeEnrollmentDraft *)forgeEnrollmentDraft {
    return objc_getAssociatedObject(self, kTwilightForgeEnrollmentDraftKey);
}

- (void)setForgeEnrollmentDraft:(TwilightForgeEnrollmentDraft *)forgeEnrollmentDraft {
    objc_setAssociatedObject(self, kTwilightForgeEnrollmentDraftKey, forgeEnrollmentDraft, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

@end
