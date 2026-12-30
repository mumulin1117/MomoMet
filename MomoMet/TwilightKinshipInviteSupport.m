#import "TwilightKinshipInviteSupport.h"
#import <CoreImage/CoreImage.h>

NSString * const TwilightKinshipInviteURLScheme = @"momomet";
NSString * const TwilightKinshipInviteURLHost = @"kinship";
NSString * const TwilightKinshipInviteQueryInviter = @"inviter";

@implementation TwilightKinshipInviteSupport

+ (NSURL *)inviteURLForLedgerMark:(NSString *)ledgerMark {
    NSString *trimmed = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0) {
        return nil;
    }
    NSURLComponents *components = [[NSURLComponents alloc] init];
    components.scheme = TwilightKinshipInviteURLScheme;
    components.host = TwilightKinshipInviteURLHost;
    components.queryItems = @[
        [NSURLQueryItem queryItemWithName:TwilightKinshipInviteQueryInviter value:trimmed]
    ];
    return components.URL;
}

+ (NSString *)displayCodeForLedgerMark:(NSString *)ledgerMark {
    NSString *trimmed = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0) {
        return @"";
    }
    return trimmed.uppercaseString;
}

+ (UIImage *)qrImageForPayload:(NSString *)payload sideLength:(CGFloat)sideLength {
    if (payload.length == 0 || sideLength <= 0) {
        return nil;
    }
    NSData *payloadData = [payload dataUsingEncoding:NSUTF8StringEncoding];
    CIFilter *filter = [CIFilter filterWithName:@"CIQRCodeGenerator"];
    [filter setValue:payloadData forKey:@"inputMessage"];
    [filter setValue:@"M" forKey:@"inputCorrectionLevel"];
    CIImage *output = filter.outputImage;
    if (!output) {
        return nil;
    }
    CGRect extent = output.extent;
    if (CGRectIsEmpty(extent) || extent.size.width <= 0) {
        return nil;
    }
    CGFloat scale = sideLength / extent.size.width;
    CIImage *scaled = [output imageByApplyingTransform:CGAffineTransformMakeScale(scale, scale)];
    CIContext *context = [CIContext contextWithOptions:nil];
    CGImageRef cgImage = [context createCGImage:scaled fromRect:scaled.extent];
    if (!cgImage) {
        return nil;
    }
    UIImage *image = [UIImage imageWithCGImage:cgImage];
    CGImageRelease(cgImage);
    return image;
}

+ (NSString *)shareMessageForInviteURL:(NSURL *)inviteURL {
    NSString *absolute = inviteURL.absoluteString ?: @"";
    if (absolute.length == 0) {
        return NSLocalizedString(@"MomoMetでつながりましょう。", nil);
    }
    return [NSString stringWithFormat:NSLocalizedString(@"MomoMetでつながりましょう。\n%@", nil), absolute];
}

+ (NSString *)shareMessageForInviteURL:(NSURL *)inviteURL contactDisplayName:(NSString *)contactDisplayName {
    NSString *absolute = inviteURL.absoluteString ?: @"";
    NSString *trimmedName = [contactDisplayName stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmedName.length > 0 && absolute.length > 0) {
        return [NSString stringWithFormat:NSLocalizedString(@"%@さん、MomoMetでつながりましょう。\n%@", nil), trimmedName, absolute];
    }
    return [self shareMessageForInviteURL:inviteURL];
}

@end
