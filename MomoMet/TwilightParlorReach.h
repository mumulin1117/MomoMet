#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT NSString * const TwilightParlorActiveLedgerVaultKey;
FOUNDATION_EXPORT NSString * const TwilightParlorReachErrorDomain;
FOUNDATION_EXPORT NSString *TwilightParlorReachLocalizedError(NSString *code);

@class TwilightParlorLedgerRecord;
@class TwilightAtriumSignalRecord;
@class TwilightAtriumMurmurRecord;
@class TwilightForgeEnrollmentDraft;
@class TwilightCircleAllyRecord;
@class TwilightRelayThreadRecord;
@class TwilightRelayLineRecord;
@class TwilightParlorFoyerRecord;
@class TwilightParlorAboutRecord;
@class TwilightAtriumFeedCandidateRecord;

@interface TwilightParlorReach : NSObject

+ (instancetype)shared;

/// Persisted login identity (`ledgerMark` from enrollment). Same key as `TwilightParlorActiveLedgerVaultKey`.
- (nullable NSString *)activeLedgerMark;
- (void)persistActiveLedgerMark:(NSString *)ledgerMark;
- (void)clearActiveLedgerSession;
- (BOOL)hasActiveLedgerSession;

- (void)purgeParlorAccountForLedgerMark:(NSString *)ledgerMark
                             completion:(void (^)(NSError * _Nullable error))completion;

- (void)fetchLedgerWithMark:(NSString *)ledgerMark
                 completion:(void (^)(TwilightParlorLedgerRecord * _Nullable ledger, NSError * _Nullable error))completion;
- (void)fetchParlorFoyerForLedgerMark:(NSString *)ledgerMark
                            completion:(void (^)(TwilightParlorFoyerRecord * _Nullable foyer, NSError * _Nullable error))completion;
- (void)grantParlorPremiumForLedgerMark:(NSString *)ledgerMark
                               untilDay:(NSString *)untilDay
                             completion:(void (^)(TwilightParlorFoyerRecord * _Nullable foyer, NSError * _Nullable error))completion;
- (void)addParlorFoyerPortraitForLedgerMark:(NSString *)ledgerMark
                                   frameURL:(NSString *)frameURL
                                 completion:(void (^)(TwilightParlorFoyerRecord * _Nullable foyer, NSError * _Nullable error))completion;
- (void)fetchParlorAboutForLedgerMark:(NSString *)ledgerMark
                           completion:(void (^)(TwilightParlorAboutRecord * _Nullable about, NSError * _Nullable error))completion;
- (void)patchParlorAboutForLedgerMark:(NSString *)ledgerMark
                                 patch:(NSDictionary *)patch
                            completion:(void (^)(TwilightParlorAboutRecord * _Nullable about, NSError * _Nullable error))completion;
- (void)fetchAtriumFeedForViewerMark:(NSString *)viewerMark
                                lane:(NSString *)lane
                          completion:(void (^)(NSString * _Nullable lane, NSArray<TwilightAtriumFeedCandidateRecord *> * _Nullable candidates, NSError * _Nullable error))completion;
- (void)fetchCircleSearchForViewerMark:(NSString *)viewerMark
                                 query:(NSString *)query
                            completion:(void (^)(NSArray<TwilightAtriumFeedCandidateRecord *> * _Nullable candidates, NSError * _Nullable error))completion;
- (void)fetchAtriumAllyRequestsWithCompletion:(void (^)(NSArray<NSDictionary *> * _Nullable requests, BOOL approved, NSError * _Nullable error))completion;
- (void)dismissAtriumAllyRequestsWithMarks:(NSArray<NSString *> *)requestMarks
                                  decision:(NSString *)decision
                                completion:(void (^)(NSArray<NSDictionary *> * _Nullable requests, NSError * _Nullable error))completion;
- (void)fetchAtriumSignalsWithCompletion:(void (^)(NSArray<TwilightAtriumSignalRecord *> * _Nullable signals, NSError * _Nullable error))completion;
/// scope: @"discover" (default) or @"friends". Ignored when ledgerMark is nil.
- (void)fetchAtriumSignalsWithLedgerMark:(nullable NSString *)ledgerMark
                                   scope:(nullable NSString *)scope
                              completion:(void (^)(NSArray<TwilightAtriumSignalRecord *> * _Nullable signals, NSError * _Nullable error))completion;
- (void)fetchAtriumSignalsWithLedgerMark:(nullable NSString *)ledgerMark
                              completion:(void (^)(NSArray<TwilightAtriumSignalRecord *> * _Nullable signals, NSError * _Nullable error))completion;
- (void)fetchAtriumSignalsForParlorMark:(NSString *)parlorMark
                          viewerLedgerMark:(nullable NSString *)viewerLedgerMark
                                completion:(void (^)(NSArray<TwilightAtriumSignalRecord *> * _Nullable signals, NSError * _Nullable error))completion;
- (void)toggleAtriumSignalAcclaimForSignalMark:(NSString *)signalMark
                                    ledgerMark:(NSString *)ledgerMark
                                    completion:(void (^)(TwilightAtriumSignalRecord * _Nullable signal, NSError * _Nullable error))completion;
- (void)fetchAtriumSignalWithMark:(NSString *)signalMark
                        ledgerMark:(nullable NSString *)ledgerMark
                        completion:(void (^)(TwilightAtriumSignalRecord * _Nullable signal, NSError * _Nullable error))completion;
- (void)fetchAtriumMurmursForSignalMark:(NSString *)signalMark
                             ledgerMark:(nullable NSString *)ledgerMark
                             completion:(void (^)(NSArray<TwilightAtriumMurmurRecord *> * _Nullable murmurs, NSError * _Nullable error))completion;

- (void)toggleAtriumMurmurAcclaimForMurmurMark:(NSString *)murmurMark
                                    ledgerMark:(NSString *)ledgerMark
                                    completion:(void (^)(TwilightAtriumMurmurRecord * _Nullable murmur, NSError * _Nullable error))completion;
- (void)postAtriumMurmurForSignalMark:(NSString *)signalMark
                             ledgerMark:(NSString *)ledgerMark
                             murmurBody:(NSString *)murmurBody
                             completion:(void (^)(TwilightAtriumMurmurRecord * _Nullable murmur, NSError * _Nullable error))completion;

/// `lane`: `cover` (default) or `portrait`. Multipart field `frame`.
- (void)uploadVintageFrameWithLane:(NSString *)lane
                            fileData:(NSData *)fileData
                            fileName:(NSString *)fileName
                            mimeType:(NSString *)mimeType
                          completion:(void (^)(NSString * _Nullable frameURL, NSString * _Nullable framePath, NSError * _Nullable error))completion;

/// Multipart field `motion` (mp4/mov).
- (void)uploadVintageMotionWithFileData:(NSData *)fileData
                               fileName:(NSString *)fileName
                             completion:(void (^)(NSString * _Nullable motionURL, NSString * _Nullable motionPath, NSError * _Nullable error))completion;

- (void)postAtriumSignalWithLedgerMark:(NSString *)ledgerMark
                            signalKind:(NSString *)signalKind
                           signalTitle:(NSString *)signalTitle
                            signalBody:(NSString *)signalBody
                           signalCover:(nullable NSString *)signalCover
                          signalMotion:(nullable NSString *)signalMotion
                             favorMark:(nullable NSString *)favorMark
                            completion:(void (^)(TwilightAtriumSignalRecord * _Nullable signal, NSError * _Nullable error))completion;

- (void)summonForgeEnrollmentWithDraft:(TwilightForgeEnrollmentDraft *)draft
                             completion:(void (^)(NSString * _Nullable sessionMark, TwilightParlorLedgerRecord * _Nullable ledger, NSError * _Nullable error))completion;

- (void)returnPreludeWithRelayChannel:(NSString *)relayChannel
                           innerLatch:(NSString *)innerLatch
                           completion:(void (^)(TwilightParlorLedgerRecord * _Nullable ledger, NSError * _Nullable error))completion;

- (void)fetchRelayThreadsForLedgerMark:(NSString *)ledgerMark
                              completion:(void (^)(NSArray<TwilightRelayThreadRecord *> * _Nullable threads, NSError * _Nullable error))completion;

- (void)fetchRelayLinesForThreadMark:(NSString *)threadMark
                          ledgerMark:(NSString *)ledgerMark
                          completion:(void (^)(NSArray<TwilightRelayLineRecord *> * _Nullable lines, NSError * _Nullable error))completion;

- (void)postRelayWhisperForThreadMark:(NSString *)threadMark
                           ledgerMark:(NSString *)ledgerMark
                             lineBody:(NSString *)lineBody
                           completion:(void (^)(TwilightRelayLineRecord * _Nullable line, NSError * _Nullable error))completion;

- (void)postRelayFrameForThreadMark:(NSString *)threadMark
                         ledgerMark:(NSString *)ledgerMark
                           frameURL:(NSString *)frameURL
                           lineBody:(nullable NSString *)lineBody
                         completion:(void (^)(TwilightRelayLineRecord * _Nullable line, NSError * _Nullable error))completion;

- (void)fetchWorldMapForLedgerMark:(NSString *)ledgerMark
                        completion:(void (^)(NSDictionary * _Nullable payload, NSError * _Nullable error))completion;
- (void)fetchCircleAlliesForLedgerMark:(NSString *)ledgerMark
                            completion:(void (^)(NSDictionary * _Nullable payload, NSError * _Nullable error))completion;
- (void)patchCircleAllyIntroKindForOwnerMark:(NSString *)ownerMark
                                  allyMark:(NSString *)allyMark
                                 introKind:(NSString *)introKind
                                completion:(void (^)(TwilightCircleAllyRecord * _Nullable ally, NSError * _Nullable error))completion;

- (void)fetchIntroQuotaForLedgerMark:(NSString *)ledgerMark
                          completion:(void (^)(BOOL premiumHeld, NSInteger remaining, NSError * _Nullable error))completion;

- (void)submitIntroRequestForRequesterMark:(NSString *)requesterMark
                                targetMark:(NSString *)targetMark
                              mediatorMark:(NSString *)mediatorMark
                                signalMark:(nullable NSString *)signalMark
                                completion:(void (^)(NSError * _Nullable error))completion;

- (void)fetchParlorBlocksForLedgerMark:(NSString *)ledgerMark
                            completion:(void (^)(NSArray<NSDictionary *> * _Nullable blocks, NSError * _Nullable error))completion;

- (void)blockParlorUserForViewerMark:(NSString *)viewerMark
                          targetMark:(NSString *)targetMark
                          completion:(void (^)(NSError * _Nullable error))completion;

- (void)unblockParlorUserForViewerMark:(NSString *)viewerMark
                            targetMark:(NSString *)targetMark
                            completion:(void (^)(NSError * _Nullable error))completion;

@end

NS_ASSUME_NONNULL_END
