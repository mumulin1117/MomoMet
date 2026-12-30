#import "TwilightParlorReach.h"
#import "TwilightParlorLedgerRecord.h"
#import "TwilightAtriumSignalRecord.h"
#import "TwilightAtriumMurmurRecord.h"
#import "TwilightForgeEnrollmentDraft.h"
#import "TwilightCircleAllyRecord.h"
#import "TwilightRelayThreadRecord.h"
#import "TwilightRelayLineRecord.h"
#import "TwilightParlorFoyerRecord.h"
#import "TwilightParlorAboutRecord.h"
#import "TwilightAtriumFeedCandidateRecord.h"

NSString * const TwilightParlorActiveLedgerVaultKey = @"TwilightParlorActiveLedgerMark";
NSString * const TwilightParlorReachErrorDomain = @"TwilightParlorReachErrorDomain";

NSString *TwilightParlorReachLocalizedError(NSString *code) {
    if (code.length == 0) {
        return NSLocalizedString(@"通信に失敗しました。しばらくしてからお試しください。", nil);
    }
    NSDictionary<NSString *, NSString *> *catalog = @{
        @"parlor_exists": NSLocalizedString(@"このメールアドレスは既に登録されています。", nil),
        @"relay_missing": NSLocalizedString(@"メールアドレスを入力してください。", nil),
        @"invalid_json": NSLocalizedString(@"サーバーからの応答を読み取れませんでした。", nil),
        @"ledger_missing": NSLocalizedString(@"アカウント情報の取得に失敗しました。", nil),
        @"request_failed": NSLocalizedString(@"通信に失敗しました。しばらくしてからお試しください。", nil),
        @"latch_mismatch": NSLocalizedString(@"メールアドレスまたはパスワードが正しくありません。", nil),
        @"latch_missing": NSLocalizedString(@"パスワードを入力してください。", nil),
        @"parlor_missing": NSLocalizedString(@"アカウントが見つかりません。", nil),
        @"murmur_missing": NSLocalizedString(@"コメントを入力してください。", nil),
        @"atrium_missing": NSLocalizedString(@"この投稿は見つかりません。", nil),
        @"intro_kind_missing": NSLocalizedString(@"紹介の種類を選んでください。", nil),
        @"intro_kind_invalid": NSLocalizedString(@"紹介の種類が正しくありません。", nil),
        @"ally_missing": NSLocalizedString(@"友だちが見つかりません。", nil),
        @"intro_request_duplicate": NSLocalizedString(@"すでにお願い済みです。", nil),
        @"intro_daily_limit": NSLocalizedString(@"本日の紹介リクエストは上限に達しました。", nil),
        @"mediator_missing": NSLocalizedString(@"紹介してくれる友だちを選んでください。", nil),
        @"mediator_withhold": NSLocalizedString(@"この友だちは現在、紹介を控えています。別の友だちを選んでください。", nil),
        @"target_is_ally": NSLocalizedString(@"すでに友だちになっています。", nil),
        @"target_is_self": NSLocalizedString(@"自分自身にはお願いできません。", nil),
        @"target_missing": NSLocalizedString(@"相手が見つかりません。", nil),
        @"allies_empty": NSLocalizedString(@"先に友だちを追加してください。", nil),
        @"frame_missing": NSLocalizedString(@"画像を選択してください。", nil),
        @"frame_invalid": NSLocalizedString(@"この画像形式は利用できません。", nil),
        @"frame_oversize": NSLocalizedString(@"画像は 8MB 以下にしてください。", nil),
        @"lane_invalid": NSLocalizedString(@"画像の種類が正しくありません。", nil),
        @"motion_missing": NSLocalizedString(@"動画を選択してください。", nil),
        @"motion_invalid": NSLocalizedString(@"この動画形式は利用できません。", nil),
        @"motion_oversize": NSLocalizedString(@"動画のサイズが大きすぎます。", nil),
        @"signal_kind_missing": NSLocalizedString(@"投稿の種類が正しくありません。", nil),
        @"signal_kind_invalid": NSLocalizedString(@"投稿の種類が正しくありません。", nil),
        @"signal_title_missing": NSLocalizedString(@"タイトルを入力してください。", nil),
        @"signal_body_missing": NSLocalizedString(@"本文を入力してください。", nil),
        @"signal_cover_missing": NSLocalizedString(@"画像を追加してください。", nil),
        @"signal_motion_missing": NSLocalizedString(@"動画を追加してください。", nil),
        @"favor_missing": NSLocalizedString(@"おすすめの相手が見つかりません。", nil),
        @"thread_missing": NSLocalizedString(@"会話が見つかりません。", nil),
        @"thread_forbidden": NSLocalizedString(@"この会話を開けません。", nil),
        @"line_body_missing": NSLocalizedString(@"メッセージを入力してください。", nil),
        @"frame_url_missing": NSLocalizedString(@"画像の送信に失敗しました。", nil),
        @"line_kind_invalid": NSLocalizedString(@"メッセージの種類が正しくありません。", nil),
        @"portrait_missing": NSLocalizedString(@"画像を選択してください。", nil),
        @"portrait_limit": NSLocalizedString(@"写真は9枚まで追加できます。", nil),
        @"parlor_name_missing": NSLocalizedString(@"名前を入力してください。", nil),
        @"origin_day_invalid": NSLocalizedString(@"生年月日が正しくありません。", nil),
        @"origin_years_invalid": NSLocalizedString(@"年齢は18〜99の範囲で入力してください。", nil),
        @"kinship_invalid": NSLocalizedString(@"性別が正しくありません。", nil),
        @"affinity_invalid": NSLocalizedString(@"興味のある相手が正しくありません。", nil),
        @"creed_invalid": NSLocalizedString(@"宗教が正しくありません。", nil),
        @"lane_missing": NSLocalizedString(@"表示モードが指定されていません。", nil),
        @"feed_lane_invalid": NSLocalizedString(@"表示モードが正しくありません。", nil),
        @"parlor_protected": NSLocalizedString(@"このアカウントは削除できません。", nil),
        @"purge_forbidden": NSLocalizedString(@"アカウントを削除できません。", nil),
        @"block_duplicate": NSLocalizedString(@"すでにブロックしています。", nil),
        @"block_missing": NSLocalizedString(@"ブロックが見つかりません。", nil),
        @"premium_until_invalid": NSLocalizedString(@"会員期限を保存できませんでした。", nil),
        @"murmur_missing": NSLocalizedString(@"コメントが見つかりません。", nil),
    };
    NSString *localized = catalog[code];
    return localized.length > 0 ? localized : code;
}

@interface TwilightParlorReach ()
@property (nonatomic, copy) NSString *parlorOrigin;
@end

@implementation TwilightParlorReach

+ (instancetype)shared {
    static TwilightParlorReach *reach = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        reach = [[TwilightParlorReach alloc] init];
    });
    return reach;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _parlorOrigin = @"https://app.momometglow.store";
    }
    return self;
}

- (nullable NSString *)activeLedgerMark {
    NSString *mark = [[NSUserDefaults standardUserDefaults] stringForKey:TwilightParlorActiveLedgerVaultKey];
    if (mark.length == 0) {
        return nil;
    }
    return mark;
}

- (void)persistActiveLedgerMark:(NSString *)ledgerMark {
    NSString *trimmed = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0) {
        [self clearActiveLedgerSession];
        return;
    }
    [[NSUserDefaults standardUserDefaults] setObject:trimmed forKey:TwilightParlorActiveLedgerVaultKey];
}

- (void)clearActiveLedgerSession {
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:TwilightParlorActiveLedgerVaultKey];
}

- (BOOL)hasActiveLedgerSession {
    return self.activeLedgerMark.length > 0;
}

- (void)purgeParlorAccountForLedgerMark:(NSString *)ledgerMark
                             completion:(void (^)(NSError * _Nullable))completion {
    NSString *mark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion([NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing")}]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/purge", mark];
    [self postJSONAtPath:path body:@{ @"ledgerMark": mark } completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(error);
            return;
        }
        completion(nil);
    }];
}

- (NSURL *)urlForPath:(NSString *)path {
    NSString *trimmed = [path hasPrefix:@"/"] ? path : [NSString stringWithFormat:@"/%@", path];
    return [NSURL URLWithString:[NSString stringWithFormat:@"%@%@", self.parlorOrigin, trimmed]];
}

- (void)postJSONAtPath:(NSString *)path
                  body:(NSDictionary *)body
            completion:(void (^)(NSDictionary * _Nullable payload, NSError * _Nullable error))completion {
    NSURL *url = [self urlForPath:path];
    if (!url) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:1 userInfo:@{NSLocalizedDescriptionKey: @"invalid_url"}]);
        return;
    }
    NSError *encodeError = nil;
    NSData *data = [NSJSONSerialization dataWithJSONObject:body options:0 error:&encodeError];
    if (encodeError || !data) {
        completion(nil, encodeError ?: [NSError errorWithDomain:TwilightParlorReachErrorDomain code:6 userInfo:@{NSLocalizedDescriptionKey: @"invalid_body"}]);
        return;
    }
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
    request.HTTPMethod = @"POST";
    [request setValue:@"application/json" forHTTPHeaderField:@"Content-Type"];
    request.HTTPBody = data;
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData *responseData, NSURLResponse *response, NSError *error) {
        if (error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, error);
            });
            return;
        }
        NSHTTPURLResponse *http = [response isKindOfClass:[NSHTTPURLResponse class]] ? (NSHTTPURLResponse *)response : nil;
        NSInteger status = http.statusCode;
        if (status < 200 || status >= 300) {
            NSString *message = @"request_failed";
            if (responseData.length > 0) {
                id json = [NSJSONSerialization JSONObjectWithData:responseData options:0 error:nil];
                if ([json isKindOfClass:[NSDictionary class]] && [json[@"error"] isKindOfClass:[NSString class]]) {
                    message = json[@"error"];
                }
            }
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:status userInfo:@{
                    NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(message),
                    @"TwilightParlorErrorCode": message
                }]);
            });
            return;
        }
        if (responseData.length == 0) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(@{}, nil);
            });
            return;
        }
        NSError *parseError = nil;
        id json = [NSJSONSerialization JSONObjectWithData:responseData options:0 error:&parseError];
        if (parseError || ![json isKindOfClass:[NSDictionary class]]) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, parseError ?: [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{NSLocalizedDescriptionKey: @"invalid_json"}]);
            });
            return;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(json, nil);
        });
    }];
    [task resume];
}

- (void)patchJSONAtPath:(NSString *)path
                   body:(NSDictionary *)body
             completion:(void (^)(NSDictionary * _Nullable payload, NSError * _Nullable error))completion {
    NSURL *url = [self urlForPath:path];
    if (!url) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:1 userInfo:@{NSLocalizedDescriptionKey: @"invalid_url"}]);
        return;
    }
    NSError *encodeError = nil;
    NSData *data = [NSJSONSerialization dataWithJSONObject:body options:0 error:&encodeError];
    if (encodeError || !data) {
        completion(nil, encodeError ?: [NSError errorWithDomain:TwilightParlorReachErrorDomain code:6 userInfo:@{NSLocalizedDescriptionKey: @"invalid_body"}]);
        return;
    }
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
    request.HTTPMethod = @"PATCH";
    [request setValue:@"application/json" forHTTPHeaderField:@"Content-Type"];
    request.HTTPBody = data;
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData *responseData, NSURLResponse *response, NSError *error) {
        if (error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, error);
            });
            return;
        }
        NSHTTPURLResponse *http = [response isKindOfClass:[NSHTTPURLResponse class]] ? (NSHTTPURLResponse *)response : nil;
        NSInteger status = http.statusCode;
        if (status < 200 || status >= 300) {
            NSString *message = @"request_failed";
            if (responseData.length > 0) {
                id json = [NSJSONSerialization JSONObjectWithData:responseData options:0 error:nil];
                if ([json isKindOfClass:[NSDictionary class]] && [json[@"error"] isKindOfClass:[NSString class]]) {
                    message = json[@"error"];
                }
            }
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:status userInfo:@{
                    NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(message),
                    @"TwilightParlorErrorCode": message
                }]);
            });
            return;
        }
        if (responseData.length == 0) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(@{}, nil);
            });
            return;
        }
        NSError *parseError = nil;
        id json = [NSJSONSerialization JSONObjectWithData:responseData options:0 error:&parseError];
        if (parseError || ![json isKindOfClass:[NSDictionary class]]) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, parseError ?: [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{NSLocalizedDescriptionKey: @"invalid_json"}]);
            });
            return;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(json, nil);
        });
    }];
    [task resume];
}

- (void)deleteJSONAtPath:(NSString *)path
              completion:(void (^)(NSDictionary * _Nullable payload, NSError * _Nullable error))completion {
    NSURL *url = [self urlForPath:path];
    if (!url) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:1 userInfo:@{NSLocalizedDescriptionKey: @"invalid_url"}]);
        return;
    }
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
    request.HTTPMethod = @"DELETE";
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData *responseData, NSURLResponse *response, NSError *error) {
        if (error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, error);
            });
            return;
        }
        NSHTTPURLResponse *http = [response isKindOfClass:[NSHTTPURLResponse class]] ? (NSHTTPURLResponse *)response : nil;
        NSInteger status = http.statusCode;
        if (status < 200 || status >= 300) {
            NSString *message = @"request_failed";
            if (responseData.length > 0) {
                id json = [NSJSONSerialization JSONObjectWithData:responseData options:0 error:nil];
                if ([json isKindOfClass:[NSDictionary class]] && [json[@"error"] isKindOfClass:[NSString class]]) {
                    message = json[@"error"];
                }
            }
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:status userInfo:@{
                    NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(message),
                    @"TwilightParlorErrorCode": message
                }]);
            });
            return;
        }
        if (responseData.length == 0) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(@{}, nil);
            });
            return;
        }
        NSError *parseError = nil;
        id json = [NSJSONSerialization JSONObjectWithData:responseData options:0 error:&parseError];
        if (parseError || ![json isKindOfClass:[NSDictionary class]]) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, parseError ?: [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{NSLocalizedDescriptionKey: @"invalid_json"}]);
            });
            return;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(json, nil);
        });
    }];
    [task resume];
}

- (TwilightParlorAboutRecord *)aboutRecordFromPayload:(NSDictionary *)payload error:(NSError * _Nullable * _Nullable)errorOut {
    NSDictionary *raw = payload[@"about"];
    if (![raw isKindOfClass:[NSDictionary class]]) {
        if (errorOut) {
            *errorOut = [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{
                NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"invalid_json"),
                @"TwilightParlorErrorCode": @"invalid_json"
            }];
        }
        return nil;
    }
    return [TwilightParlorAboutRecord recordWithDictionary:raw];
}

- (TwilightParlorFoyerRecord *)foyerRecordFromPayload:(NSDictionary *)payload error:(NSError * _Nullable * _Nullable)errorOut {
    NSDictionary *raw = payload[@"foyer"];
    if (![raw isKindOfClass:[NSDictionary class]]) {
        if (errorOut) {
            *errorOut = [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{
                NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"invalid_json"),
                @"TwilightParlorErrorCode": @"invalid_json"
            }];
        }
        return nil;
    }
    return [TwilightParlorFoyerRecord recordWithDictionary:raw];
}

- (void)fetchJSONAtPath:(NSString *)path
                  query:(nullable NSDictionary<NSString *, NSString *> *)query
             completion:(void (^)(NSDictionary * _Nullable payload, NSError * _Nullable error))completion {
    NSURL *url = [self urlForPath:path];
    if (!url) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:1 userInfo:@{NSLocalizedDescriptionKey: @"invalid_url"}]);
        return;
    }
    if (query.count > 0) {
        NSURLComponents *components = [NSURLComponents componentsWithURL:url resolvingAgainstBaseURL:NO];
        NSMutableArray<NSURLQueryItem *> *items = [NSMutableArray array];
        [query enumerateKeysAndObjectsUsingBlock:^(NSString *key, NSString *value, BOOL *stop) {
            if (key.length > 0 && value.length > 0) {
                [items addObject:[NSURLQueryItem queryItemWithName:key value:value]];
            }
        }];
        components.queryItems = items;
        url = components.URL;
        if (!url) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:1 userInfo:@{NSLocalizedDescriptionKey: @"invalid_url"}]);
            return;
        }
    }
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithURL:url completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        if (error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, error);
            });
            return;
        }
        NSHTTPURLResponse *http = [response isKindOfClass:[NSHTTPURLResponse class]] ? (NSHTTPURLResponse *)response : nil;
        NSInteger status = http.statusCode;
        if (status < 200 || status >= 300) {
            NSString *message = @"request_failed";
            if (data.length > 0) {
                id json = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
                if ([json isKindOfClass:[NSDictionary class]] && [json[@"error"] isKindOfClass:[NSString class]]) {
                    message = json[@"error"];
                }
            }
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:status userInfo:@{
                    NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(message),
                    @"TwilightParlorErrorCode": message
                }]);
            });
            return;
        }
        if (data.length == 0) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:2 userInfo:@{NSLocalizedDescriptionKey: @"empty_body"}]);
            });
            return;
        }
        NSError *parseError = nil;
        id json = [NSJSONSerialization JSONObjectWithData:data options:0 error:&parseError];
        if (parseError || ![json isKindOfClass:[NSDictionary class]]) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, parseError ?: [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{NSLocalizedDescriptionKey: @"invalid_json"}]);
            });
            return;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(json, nil);
        });
    }];
    [task resume];
}

- (void)fetchJSONAtPath:(NSString *)path
             completion:(void (^)(NSDictionary * _Nullable payload, NSError * _Nullable error))completion {
    [self fetchJSONAtPath:path query:nil completion:completion];
}

- (void)fetchLedgerWithMark:(NSString *)ledgerMark completion:(void (^)(TwilightParlorLedgerRecord * _Nullable, NSError * _Nullable))completion {
    NSString *path = [NSString stringWithFormat:@"/parlor/%@", ledgerMark ?: @""];
    [self fetchJSONAtPath:path completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSDictionary *raw = payload[@"ledger"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:4 userInfo:@{NSLocalizedDescriptionKey: @"ledger_missing"}]);
            return;
        }
        completion([TwilightParlorLedgerRecord recordWithDictionary:raw], nil);
    }];
}

- (void)fetchParlorFoyerForLedgerMark:(NSString *)ledgerMark
                            completion:(void (^)(TwilightParlorFoyerRecord * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/foyer", mark];
    [self fetchJSONAtPath:path completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSDictionary *raw = payload[@"foyer"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{
                NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"invalid_json"),
                @"TwilightParlorErrorCode": @"invalid_json"
            }]);
            return;
        }
        completion([TwilightParlorFoyerRecord recordWithDictionary:raw], nil);
    }];
}

- (void)grantParlorPremiumForLedgerMark:(NSString *)ledgerMark
                               untilDay:(NSString *)untilDay
                             completion:(void (^)(TwilightParlorFoyerRecord * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *day = [untilDay stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0 || day.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *encoded = [mark stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: mark;
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/premium", encoded];
    [self postJSONAtPath:path body:@{ @"untilDay": day } completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        TwilightParlorFoyerRecord *foyer = [self foyerRecordFromPayload:payload error:nil];
        completion(foyer, foyer ? nil : [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"invalid_json"),
            @"TwilightParlorErrorCode": @"invalid_json"
        }]);
    }];
}

- (void)addParlorFoyerPortraitForLedgerMark:(NSString *)ledgerMark
                                   frameURL:(NSString *)frameURL
                                 completion:(void (^)(TwilightParlorFoyerRecord * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *url = [frameURL stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    if (url.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"portrait_missing"),
            @"TwilightParlorErrorCode": @"portrait_missing"
        }]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/foyer/portraits", mark];
    [self postJSONAtPath:path body:@{ @"frameURL": url } completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSError *parseError = nil;
        TwilightParlorFoyerRecord *foyer = [self foyerRecordFromPayload:payload error:&parseError];
        completion(foyer, parseError);
    }];
}

- (void)fetchParlorAboutForLedgerMark:(NSString *)ledgerMark
                           completion:(void (^)(TwilightParlorAboutRecord * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/about", mark];
    [self fetchJSONAtPath:path completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSError *parseError = nil;
        TwilightParlorAboutRecord *about = [self aboutRecordFromPayload:payload error:&parseError];
        completion(about, parseError);
    }];
}

- (void)patchParlorAboutForLedgerMark:(NSString *)ledgerMark
                                 patch:(NSDictionary *)patch
                            completion:(void (^)(TwilightParlorAboutRecord * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    if (![patch isKindOfClass:[NSDictionary class]] || patch.count == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:6 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"invalid_json"),
            @"TwilightParlorErrorCode": @"invalid_json"
        }]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/about", mark];
    [self patchJSONAtPath:path body:patch completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSError *parseError = nil;
        TwilightParlorAboutRecord *about = [self aboutRecordFromPayload:payload error:&parseError];
        completion(about, parseError);
    }];
}

- (void)fetchAtriumFeedForViewerMark:(NSString *)viewerMark
                                lane:(NSString *)lane
                          completion:(void (^)(NSString * _Nullable, NSArray<TwilightAtriumFeedCandidateRecord *> * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [viewerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *laneKind = [lane stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    if (laneKind.length == 0) {
        completion(nil, nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:6 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"lane_missing"),
            @"TwilightParlorErrorCode": @"lane_missing"
        }]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/atrium/feed", mark];
    NSDictionary<NSString *, NSString *> *query = @{ @"lane": laneKind };
    [self fetchJSONAtPath:path query:query completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, nil, error);
            return;
        }
        NSString *responseLane = [payload[@"lane"] isKindOfClass:[NSString class]] ? payload[@"lane"] : laneKind;
        NSArray *raw = payload[@"candidates"];
        if (![raw isKindOfClass:[NSArray class]]) {
            completion(responseLane, @[], nil);
            return;
        }
        NSMutableArray<TwilightAtriumFeedCandidateRecord *> *candidates = [NSMutableArray array];
        for (id item in raw) {
            if ([item isKindOfClass:[NSDictionary class]]) {
                [candidates addObject:[TwilightAtriumFeedCandidateRecord recordWithDictionary:item]];
            }
        }
        completion(responseLane, candidates, nil);
    }];
}

- (void)fetchCircleSearchForViewerMark:(NSString *)viewerMark
                                 query:(NSString *)query
                            completion:(void (^)(NSArray<TwilightAtriumFeedCandidateRecord *> * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [viewerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *trimmedQuery = [query stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/circle/search", mark];
    NSDictionary<NSString *, NSString *> *queryItems = trimmedQuery.length > 0 ? @{ @"q": trimmedQuery } : @{};
    [self fetchJSONAtPath:path query:queryItems completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSArray *raw = payload[@"candidates"];
        if (![raw isKindOfClass:[NSArray class]]) {
            completion(@[], nil);
            return;
        }
        NSMutableArray<TwilightAtriumFeedCandidateRecord *> *candidates = [NSMutableArray array];
        for (id item in raw) {
            if ([item isKindOfClass:[NSDictionary class]]) {
                [candidates addObject:[TwilightAtriumFeedCandidateRecord recordWithDictionary:item]];
            }
        }
        completion(candidates, nil);
    }];
}

- (NSArray<NSDictionary *> *)allyRequestsFromPayload:(NSDictionary *)payload {
    NSArray *raw = payload[@"requests"];
    if (![raw isKindOfClass:[NSArray class]]) {
        return @[];
    }
    NSMutableArray<NSDictionary *> *requests = [NSMutableArray array];
    for (id item in raw) {
        if ([item isKindOfClass:[NSDictionary class]]) {
            [requests addObject:item];
        }
    }
    return requests;
}

- (void)fetchAtriumAllyRequestsWithCompletion:(void (^)(NSArray<NSDictionary *> * _Nullable, BOOL, NSError * _Nullable))completion {
    NSString *ledgerMark = [self activeLedgerMark];
    if (ledgerMark.length == 0) {
        completion(@[], NO, nil);
        return;
    }
    [self fetchJSONAtPath:@"/atrium/ally-requests" query:@{ @"ledgerMark": ledgerMark } completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, NO, error);
            return;
        }
        BOOL approved = [payload[@"approved"] isKindOfClass:[NSNumber class]] && [payload[@"approved"] boolValue];
        completion([self allyRequestsFromPayload:payload], approved, nil);
    }];
}

- (void)dismissAtriumAllyRequestsWithMarks:(NSArray<NSString *> *)requestMarks
                                  decision:(NSString *)decision
                                completion:(void (^)(NSArray<NSDictionary *> * _Nullable, NSError * _Nullable))completion {
    NSArray<NSString *> *marks = requestMarks ?: @[];
    NSString *choice = decision.length > 0 ? decision : @"reject";
    NSString *ledgerMark = [self activeLedgerMark] ?: @"";
    [self postJSONAtPath:@"/atrium/ally-requests/dismiss" body:@{ @"ledgerMark": ledgerMark, @"requestMarks": marks, @"decision": choice } completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        completion([self allyRequestsFromPayload:payload], nil);
    }];
}

- (void)fetchAtriumSignalsWithCompletion:(void (^)(NSArray<TwilightAtriumSignalRecord *> * _Nullable, NSError * _Nullable))completion {
    NSString *ledgerMark = nil;
    if ([self hasActiveLedgerSession]) {
        ledgerMark = [self activeLedgerMark];
    }
    [self fetchAtriumSignalsWithLedgerMark:ledgerMark scope:@"discover" completion:completion];
}

- (void)fetchAtriumSignalsWithLedgerMark:(NSString *)ledgerMark
                              completion:(void (^)(NSArray<TwilightAtriumSignalRecord *> * _Nullable, NSError * _Nullable))completion {
    [self fetchAtriumSignalsWithLedgerMark:ledgerMark scope:@"friends" completion:completion];
}

- (void)fetchAtriumSignalsWithLedgerMark:(NSString *)ledgerMark
                                   scope:(NSString *)scope
                              completion:(void (^)(NSArray<TwilightAtriumSignalRecord *> * _Nullable, NSError * _Nullable))completion {
    NSMutableDictionary<NSString *, NSString *> *query = [NSMutableDictionary dictionary];
    if (ledgerMark.length > 0) {
        query[@"ledgerMark"] = ledgerMark;
        NSString *lane = scope.length > 0 ? scope : @"discover";
        if ([lane isEqualToString:@"friends"] || [lane isEqualToString:@"discover"]) {
            query[@"scope"] = lane;
        }
    }
    NSDictionary<NSString *, NSString *> *queryOut = query.count > 0 ? query : nil;
    [self fetchJSONAtPath:@"/atrium" query:queryOut completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSArray *raw = payload[@"signals"];
        if (![raw isKindOfClass:[NSArray class]]) {
            completion(@[], nil);
            return;
        }
        NSMutableArray<TwilightAtriumSignalRecord *> *signals = [NSMutableArray array];
        for (id item in raw) {
            if ([item isKindOfClass:[NSDictionary class]]) {
                [signals addObject:[TwilightAtriumSignalRecord recordWithDictionary:item]];
            }
        }
        completion(signals, nil);
    }];
}

- (void)fetchAtriumSignalsForParlorMark:(NSString *)parlorMark
                        viewerLedgerMark:(NSString *)viewerLedgerMark
                              completion:(void (^)(NSArray<TwilightAtriumSignalRecord *> * _Nullable, NSError * _Nullable))completion {
    NSString *author = [parlorMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (author.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{NSLocalizedDescriptionKey: @"parlor_missing"}]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/atrium", author];
    NSDictionary<NSString *, NSString *> *query = nil;
    NSString *viewer = [viewerLedgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (viewer.length > 0) {
        query = @{ @"ledgerMark": viewer };
    }
    [self fetchJSONAtPath:path query:query completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSArray *raw = payload[@"signals"];
        if (![raw isKindOfClass:[NSArray class]]) {
            completion(@[], nil);
            return;
        }
        NSMutableArray<TwilightAtriumSignalRecord *> *signals = [NSMutableArray array];
        for (id item in raw) {
            if ([item isKindOfClass:[NSDictionary class]]) {
                [signals addObject:[TwilightAtriumSignalRecord recordWithDictionary:item]];
            }
        }
        [signals sortUsingComparator:^NSComparisonResult(TwilightAtriumSignalRecord *a, TwilightAtriumSignalRecord *b) {
            if (a.signalAt == b.signalAt) {
                return NSOrderedSame;
            }
            return a.signalAt > b.signalAt ? NSOrderedAscending : NSOrderedDescending;
        }];
        completion(signals, nil);
    }];
}

- (void)toggleAtriumSignalAcclaimForSignalMark:(NSString *)signalMark
                                    ledgerMark:(NSString *)ledgerMark
                                    completion:(void (^)(TwilightAtriumSignalRecord * _Nullable, NSError * _Nullable))completion {
    NSString *trimmedMark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmedMark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{NSLocalizedDescriptionKey: @"ledger_missing"}]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/atrium/%@/acclaim", signalMark ?: @""];
    [self postJSONAtPath:path body:@{ @"ledgerMark": trimmedMark } completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSDictionary *raw = payload[@"signal"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:5 userInfo:@{NSLocalizedDescriptionKey: @"atrium_missing"}]);
            return;
        }
        completion([TwilightAtriumSignalRecord recordWithDictionary:raw], nil);
    }];
}

- (void)fetchAtriumSignalWithMark:(NSString *)signalMark
                        ledgerMark:(NSString *)ledgerMark
                        completion:(void (^)(TwilightAtriumSignalRecord * _Nullable, NSError * _Nullable))completion {
    NSString *path = [NSString stringWithFormat:@"/atrium/%@", signalMark ?: @""];
    NSDictionary<NSString *, NSString *> *query = nil;
    if (ledgerMark.length > 0) {
        query = @{ @"ledgerMark": ledgerMark };
    }
    [self fetchJSONAtPath:path query:query completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSDictionary *raw = payload[@"signal"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:5 userInfo:@{NSLocalizedDescriptionKey: @"atrium_missing"}]);
            return;
        }
        completion([TwilightAtriumSignalRecord recordWithDictionary:raw], nil);
    }];
}

- (void)fetchAtriumMurmursForSignalMark:(NSString *)signalMark
                             ledgerMark:(NSString *)ledgerMark
                             completion:(void (^)(NSArray<TwilightAtriumMurmurRecord *> * _Nullable, NSError * _Nullable))completion {
    NSString *path = [NSString stringWithFormat:@"/atrium/%@/murmurs", signalMark ?: @""];
    NSDictionary<NSString *, NSString *> *query = nil;
    NSString *trimmedLedger = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmedLedger.length > 0) {
        query = @{ @"ledgerMark": trimmedLedger };
    }
    [self fetchJSONAtPath:path query:query completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSArray *raw = payload[@"murmurs"];
        if (![raw isKindOfClass:[NSArray class]]) {
            completion(@[], nil);
            return;
        }
        NSMutableArray<TwilightAtriumMurmurRecord *> *murmurs = [NSMutableArray array];
        for (id item in raw) {
            if ([item isKindOfClass:[NSDictionary class]]) {
                [murmurs addObject:[TwilightAtriumMurmurRecord recordWithDictionary:item]];
            }
        }
        completion(murmurs, nil);
    }];
}

- (void)toggleAtriumMurmurAcclaimForMurmurMark:(NSString *)murmurMark
                                    ledgerMark:(NSString *)ledgerMark
                                    completion:(void (^)(TwilightAtriumMurmurRecord * _Nullable, NSError * _Nullable))completion {
    NSString *trimmedMurmur = [murmurMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *trimmedLedger = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmedMurmur.length == 0 || trimmedLedger.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *encodedMurmur = [trimmedMurmur stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: trimmedMurmur;
    NSString *path = [NSString stringWithFormat:@"/atrium/murmur/%@/acclaim", encodedMurmur];
    [self postJSONAtPath:path body:@{ @"ledgerMark": trimmedLedger } completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSDictionary *raw = payload[@"murmur"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:5 userInfo:@{
                NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"murmur_missing"),
                @"TwilightParlorErrorCode": @"murmur_missing"
            }]);
            return;
        }
        completion([TwilightAtriumMurmurRecord recordWithDictionary:raw], nil);
    }];
}

- (void)uploadMultipartAtPath:(NSString *)path
                        query:(nullable NSDictionary<NSString *, NSString *> *)query
                    fieldName:(NSString *)fieldName
                     fileData:(NSData *)fileData
                     fileName:(NSString *)fileName
                     mimeType:(NSString *)mimeType
                   completion:(void (^)(NSDictionary * _Nullable payload, NSError * _Nullable error))completion {
    NSURLComponents *components = [NSURLComponents componentsWithURL:[self urlForPath:path] resolvingAgainstBaseURL:NO];
    if (query.count > 0) {
        NSMutableArray<NSURLQueryItem *> *items = [NSMutableArray array];
        for (NSString *key in query) {
            NSString *value = query[key];
            if (value.length > 0) {
                [items addObject:[NSURLQueryItem queryItemWithName:key value:value]];
            }
        }
        if (items.count > 0) {
            components.queryItems = items;
        }
    }
    NSURL *url = components.URL;
    if (!url || fileData.length == 0 || fieldName.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:6 userInfo:@{NSLocalizedDescriptionKey: @"invalid_body"}]);
        return;
    }
    NSString *boundary = [NSString stringWithFormat:@"TwilightParlor-%@", [[NSUUID UUID] UUIDString]];
    NSMutableData *body = [NSMutableData data];
    NSString *safeName = fileName.length > 0 ? fileName : @"upload.bin";
    NSString *safeMime = mimeType.length > 0 ? mimeType : @"application/octet-stream";
    NSString *header = [NSString stringWithFormat:@"--%@\r\nContent-Disposition: form-data; name=\"%@\"; filename=\"%@\"\r\nContent-Type: %@\r\n\r\n",
                        boundary, fieldName, safeName, safeMime];
    [body appendData:[header dataUsingEncoding:NSUTF8StringEncoding]];
    [body appendData:fileData];
    [body appendData:[[NSString stringWithFormat:@"\r\n--%@--\r\n", boundary] dataUsingEncoding:NSUTF8StringEncoding]];

    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
    request.HTTPMethod = @"POST";
    [request setValue:[NSString stringWithFormat:@"multipart/form-data; boundary=%@", boundary] forHTTPHeaderField:@"Content-Type"];
    request.HTTPBody = body;

    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData *responseData, NSURLResponse *response, NSError *error) {
        if (error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, error);
            });
            return;
        }
        NSHTTPURLResponse *http = [response isKindOfClass:[NSHTTPURLResponse class]] ? (NSHTTPURLResponse *)response : nil;
        NSInteger status = http.statusCode;
        if (status < 200 || status >= 300) {
            NSString *message = @"request_failed";
            if (responseData.length > 0) {
                id json = [NSJSONSerialization JSONObjectWithData:responseData options:0 error:nil];
                if ([json isKindOfClass:[NSDictionary class]] && [json[@"error"] isKindOfClass:[NSString class]]) {
                    message = json[@"error"];
                }
            }
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:status userInfo:@{
                    NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(message),
                    @"TwilightParlorErrorCode": message
                }]);
            });
            return;
        }
        if (responseData.length == 0) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(@{}, nil);
            });
            return;
        }
        NSError *parseError = nil;
        id json = [NSJSONSerialization JSONObjectWithData:responseData options:0 error:&parseError];
        if (parseError || ![json isKindOfClass:[NSDictionary class]]) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, parseError ?: [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{NSLocalizedDescriptionKey: @"invalid_json"}]);
            });
            return;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(json, nil);
        });
    }];
    [task resume];
}

- (void)uploadVintageFrameWithLane:(NSString *)lane
                            fileData:(NSData *)fileData
                            fileName:(NSString *)fileName
                            mimeType:(NSString *)mimeType
                          completion:(void (^)(NSString * _Nullable, NSString * _Nullable, NSError * _Nullable))completion {
    NSString *laneKind = lane.length > 0 ? lane : @"cover";
    [self uploadMultipartAtPath:@"/vintage/frame"
                          query:@{ @"lane": laneKind }
                      fieldName:@"frame"
                       fileData:fileData
                       fileName:fileName
                       mimeType:mimeType
                     completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, nil, error);
            return;
        }
        NSString *frameURL = [payload[@"frameURL"] isKindOfClass:[NSString class]] ? payload[@"frameURL"] : nil;
        NSString *framePath = [payload[@"framePath"] isKindOfClass:[NSString class]] ? payload[@"framePath"] : nil;
        if (frameURL.length == 0 && framePath.length == 0) {
            completion(nil, nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{
                NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"invalid_json"),
                @"TwilightParlorErrorCode": @"invalid_json"
            }]);
            return;
        }
        completion(frameURL, framePath, nil);
    }];
}

- (void)uploadVintageMotionWithFileData:(NSData *)fileData
                               fileName:(NSString *)fileName
                             completion:(void (^)(NSString * _Nullable, NSString * _Nullable, NSError * _Nullable))completion {
    [self uploadMultipartAtPath:@"/vintage/motion"
                          query:nil
                      fieldName:@"motion"
                       fileData:fileData
                       fileName:fileName
                       mimeType:@"video/mp4"
                     completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, nil, error);
            return;
        }
        NSString *motionURL = [payload[@"motionURL"] isKindOfClass:[NSString class]] ? payload[@"motionURL"] : nil;
        NSString *motionPath = [payload[@"motionPath"] isKindOfClass:[NSString class]] ? payload[@"motionPath"] : nil;
        if (motionPath.length == 0) {
            completion(nil, nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{
                NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"invalid_json"),
                @"TwilightParlorErrorCode": @"invalid_json"
            }]);
            return;
        }
        completion(motionURL, motionPath, nil);
    }];
}

- (void)postAtriumSignalWithLedgerMark:(NSString *)ledgerMark
                            signalKind:(NSString *)signalKind
                           signalTitle:(NSString *)signalTitle
                            signalBody:(NSString *)signalBody
                           signalCover:(NSString *)signalCover
                          signalMotion:(NSString *)signalMotion
                             favorMark:(NSString *)favorMark
                            completion:(void (^)(TwilightAtriumSignalRecord * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *kind = [signalKind stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *title = [signalTitle stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *body = [signalBody stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSMutableDictionary *payload = [@{
        @"ledgerMark": mark,
        @"signalKind": kind.length > 0 ? kind : @"whisper",
        @"signalTitle": title,
        @"signalBody": body
    } mutableCopy];
    if (signalCover.length > 0) {
        payload[@"signalCover"] = signalCover;
    }
    if (signalMotion.length > 0) {
        payload[@"signalMotion"] = signalMotion;
    }
    if (favorMark.length > 0) {
        payload[@"favorMark"] = favorMark;
    }
    [self postJSONAtPath:@"/atrium" body:payload completion:^(NSDictionary *responsePayload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSDictionary *raw = responsePayload[@"signal"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{
                NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"invalid_json"),
                @"TwilightParlorErrorCode": @"invalid_json"
            }]);
            return;
        }
        completion([TwilightAtriumSignalRecord recordWithDictionary:raw], nil);
    }];
}

- (void)postAtriumMurmurForSignalMark:(NSString *)signalMark
                             ledgerMark:(NSString *)ledgerMark
                             murmurBody:(NSString *)murmurBody
                             completion:(void (^)(TwilightAtriumMurmurRecord * _Nullable, NSError * _Nullable))completion {
    NSString *trimmedMark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *trimmedBody = [murmurBody stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmedMark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    if (trimmedBody.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"murmur_missing"),
            @"TwilightParlorErrorCode": @"murmur_missing"
        }]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/atrium/%@/murmurs", signalMark ?: @""];
    [self postJSONAtPath:path body:@{ @"ledgerMark": trimmedMark, @"murmurBody": trimmedBody } completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSDictionary *raw = payload[@"murmur"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:5 userInfo:@{
                NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"invalid_json"),
                @"TwilightParlorErrorCode": @"invalid_json"
            }]);
            return;
        }
        completion([TwilightAtriumMurmurRecord recordWithDictionary:raw], nil);
    }];
}

- (void)summonForgeEnrollmentWithDraft:(TwilightForgeEnrollmentDraft *)draft
                             completion:(void (^)(NSString * _Nullable, TwilightParlorLedgerRecord * _Nullable, NSError * _Nullable))completion {
    NSString *validation = [draft validationMessageBeforeSummon];
    if (validation.length > 0) {
        completion(nil, nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{NSLocalizedDescriptionKey: validation}]);
        return;
    }
    [self postJSONAtPath:@"/forge/enrollment" body:[draft parlorSummonPayload] completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, nil, error);
            return;
        }
        NSDictionary *raw = payload[@"ledger"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:8 userInfo:@{NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing")}]);
            return;
        }
        TwilightParlorLedgerRecord *ledgerRecord = [TwilightParlorLedgerRecord recordWithDictionary:raw];
        NSString *sessionMark = [payload[@"sessionMark"] isKindOfClass:[NSString class]] ? payload[@"sessionMark"] : nil;
        if (sessionMark.length == 0) {
            sessionMark = ledgerRecord.relayChannel.length > 0 ? ledgerRecord.relayChannel : ledgerRecord.ledgerMark;
        }
        completion(sessionMark, ledgerRecord, nil);
    }];
}

- (void)patchCircleAllyIntroKindForOwnerMark:(NSString *)ownerMark
                                    allyMark:(NSString *)allyMark
                                   introKind:(NSString *)introKind
                                  completion:(void (^)(TwilightCircleAllyRecord * _Nullable, NSError * _Nullable))completion {
    NSString *owner = [ownerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *ally = [allyMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *kind = [introKind stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (owner.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    if (ally.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ally_missing"),
            @"TwilightParlorErrorCode": @"ally_missing"
        }]);
        return;
    }
    if (kind.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"intro_kind_missing"),
            @"TwilightParlorErrorCode": @"intro_kind_missing"
        }]);
        return;
    }
    NSString *encodedOwner = [owner stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: owner;
    NSString *encodedAlly = [ally stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: ally;
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/circle/%@", encodedOwner, encodedAlly];
    [self patchJSONAtPath:path body:@{ @"introKind": kind } completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSDictionary *raw = payload[@"ally"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:5 userInfo:@{
                NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ally_missing"),
                @"TwilightParlorErrorCode": @"ally_missing"
            }]);
            return;
        }
        completion([TwilightCircleAllyRecord recordWithDictionary:raw], nil);
    }];
}

- (void)fetchParlorBlocksForLedgerMark:(NSString *)ledgerMark
                            completion:(void (^)(NSArray<NSDictionary *> * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *encoded = [mark stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: mark;
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/blocks", encoded];
    [self fetchJSONAtPath:path query:nil completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        id raw = payload[@"blocks"];
        if (![raw isKindOfClass:[NSArray class]]) {
            completion(@[], nil);
            return;
        }
        NSMutableArray<NSDictionary *> *blocks = [NSMutableArray array];
        for (id item in raw) {
            if ([item isKindOfClass:[NSDictionary class]]) {
                [blocks addObject:item];
            }
        }
        completion(blocks, nil);
    }];
}

- (void)blockParlorUserForViewerMark:(NSString *)viewerMark
                          targetMark:(NSString *)targetMark
                          completion:(void (^)(NSError * _Nullable))completion {
    NSString *viewer = [viewerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *target = [targetMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (viewer.length == 0 || target.length == 0) {
        completion([NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *encodedViewer = [viewer stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: viewer;
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/blocks", encodedViewer];
    [self postJSONAtPath:path body:@{ @"targetMark": target } completion:^(NSDictionary *payload, NSError *error) {
        completion(error);
    }];
}

- (void)unblockParlorUserForViewerMark:(NSString *)viewerMark
                            targetMark:(NSString *)targetMark
                            completion:(void (^)(NSError * _Nullable))completion {
    NSString *viewer = [viewerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *target = [targetMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (viewer.length == 0 || target.length == 0) {
        completion([NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *encodedViewer = [viewer stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: viewer;
    NSString *encodedTarget = [target stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: target;
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/blocks/%@", encodedViewer, encodedTarget];
    [self deleteJSONAtPath:path completion:^(NSDictionary *payload, NSError *error) {
        completion(error);
    }];
}

- (void)fetchIntroQuotaForLedgerMark:(NSString *)ledgerMark
                          completion:(void (^)(BOOL, NSInteger, NSError *))completion {
    NSString *mark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(NO, 0, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *encoded = [mark stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: mark;
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/intro-quota", encoded];
    [self fetchJSONAtPath:path completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(NO, 0, error);
            return;
        }
        BOOL premiumHeld = [payload[@"premiumHeld"] boolValue];
        NSInteger remaining = [payload[@"remaining"] integerValue];
        completion(premiumHeld, remaining, nil);
    }];
}

- (void)submitIntroRequestForRequesterMark:(NSString *)requesterMark
                                targetMark:(NSString *)targetMark
                              mediatorMark:(NSString *)mediatorMark
                                signalMark:(NSString *)signalMark
                                completion:(void (^)(NSError * _Nullable))completion {
    NSString *requester = [requesterMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *target = [targetMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *mediator = [mediatorMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (requester.length == 0 || target.length == 0 || mediator.length == 0) {
        completion([NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *encodedRequester = [requester stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: requester;
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/intro-requests", encodedRequester];
    NSMutableDictionary *body = [@{
        @"targetMark": target,
        @"mediatorMark": mediator
    } mutableCopy];
    NSString *trimmedSignal = [signalMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmedSignal.length > 0) {
        body[@"signalMark"] = trimmedSignal;
    }
    [self postJSONAtPath:path body:body completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(error);
            return;
        }
        completion(nil);
    }];
}

- (void)fetchRelayThreadsForLedgerMark:(NSString *)ledgerMark
                              completion:(void (^)(NSArray<TwilightRelayThreadRecord *> * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/relay", mark];
    [self fetchJSONAtPath:path completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSArray *raw = payload[@"threads"];
        if (![raw isKindOfClass:[NSArray class]]) {
            completion(@[], nil);
            return;
        }
        NSMutableArray<TwilightRelayThreadRecord *> *threads = [NSMutableArray array];
        for (id item in raw) {
            if ([item isKindOfClass:[NSDictionary class]]) {
                [threads addObject:[TwilightRelayThreadRecord recordWithDictionary:item]];
            }
        }
        completion(threads, nil);
    }];
}

- (void)fetchRelayLinesForThreadMark:(NSString *)threadMark
                          ledgerMark:(NSString *)ledgerMark
                          completion:(void (^)(NSArray<TwilightRelayLineRecord *> * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [threadMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *viewer = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"thread_missing"),
            @"TwilightParlorErrorCode": @"thread_missing"
        }]);
        return;
    }
    if (viewer.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *path = [NSString stringWithFormat:@"/relay/%@", mark];
    NSDictionary *query = @{ @"ledgerMark": viewer };
    [self fetchJSONAtPath:path query:query completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSArray *raw = payload[@"lines"];
        if (![raw isKindOfClass:[NSArray class]]) {
            completion(@[], nil);
            return;
        }
        NSMutableArray<TwilightRelayLineRecord *> *lines = [NSMutableArray array];
        for (id item in raw) {
            if ([item isKindOfClass:[NSDictionary class]]) {
                [lines addObject:[TwilightRelayLineRecord recordWithDictionary:item]];
            }
        }
        completion(lines, nil);
    }];
}

- (void)postRelayPayloadForThreadMark:(NSString *)threadMark
                             ledgerMark:(NSString *)ledgerMark
                                  body:(NSDictionary *)body
                            completion:(void (^)(TwilightRelayLineRecord * _Nullable, NSError * _Nullable))completion {
    NSString *mark = [threadMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *viewer = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (mark.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"thread_missing"),
            @"TwilightParlorErrorCode": @"thread_missing"
        }]);
        return;
    }
    if (viewer.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSMutableDictionary *payload = [NSMutableDictionary dictionaryWithDictionary:body ?: @{}];
    payload[@"ledgerMark"] = viewer;
    NSString *path = [NSString stringWithFormat:@"/relay/%@", mark];
    [self postJSONAtPath:path body:payload completion:^(NSDictionary *response, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSDictionary *raw = response[@"line"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:3 userInfo:@{
                NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"invalid_json"),
                @"TwilightParlorErrorCode": @"invalid_json"
            }]);
            return;
        }
        completion([TwilightRelayLineRecord recordWithDictionary:raw], nil);
    }];
}

- (void)postRelayWhisperForThreadMark:(NSString *)threadMark
                           ledgerMark:(NSString *)ledgerMark
                             lineBody:(NSString *)lineBody
                           completion:(void (^)(TwilightRelayLineRecord * _Nullable, NSError * _Nullable))completion {
    NSString *body = [lineBody stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (body.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"line_body_missing"),
            @"TwilightParlorErrorCode": @"line_body_missing"
        }]);
        return;
    }
    [self postRelayPayloadForThreadMark:threadMark ledgerMark:ledgerMark body:@{
        @"lineKind": @"whisper",
        @"lineBody": body
    } completion:completion];
}

- (void)postRelayFrameForThreadMark:(NSString *)threadMark
                         ledgerMark:(NSString *)ledgerMark
                           frameURL:(NSString *)frameURL
                           lineBody:(nullable NSString *)lineBody
                         completion:(void (^)(TwilightRelayLineRecord * _Nullable, NSError * _Nullable))completion {
    NSString *url = [frameURL stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (url.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"frame_url_missing"),
            @"TwilightParlorErrorCode": @"frame_url_missing"
        }]);
        return;
    }
    NSString *caption = [lineBody stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] ?: @"";
    [self postRelayPayloadForThreadMark:threadMark ledgerMark:ledgerMark body:@{
        @"lineKind": @"frame",
        @"frameURL": url,
        @"lineBody": caption
    } completion:completion];
}

- (void)fetchWorldMapForLedgerMark:(NSString *)ledgerMark
                        completion:(void (^)(NSDictionary * _Nullable, NSError * _Nullable))completion {
    NSString *trimmed = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{
            NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing"),
            @"TwilightParlorErrorCode": @"ledger_missing"
        }]);
        return;
    }
    NSString *encoded = [trimmed stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: trimmed;
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/world", encoded];
    [self fetchJSONAtPath:path completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        completion(payload, nil);
    }];
}

- (void)fetchCircleAlliesForLedgerMark:(NSString *)ledgerMark
                            completion:(void (^)(NSDictionary * _Nullable, NSError * _Nullable))completion {
    NSString *trimmed = [ledgerMark stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{NSLocalizedDescriptionKey: @"ledger_missing"}]);
        return;
    }
    NSString *encoded = [trimmed stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLPathAllowedCharacterSet]] ?: trimmed;
    NSString *path = [NSString stringWithFormat:@"/parlor/%@/circle", encoded];
    [self fetchJSONAtPath:path completion:completion];
}

- (void)returnPreludeWithRelayChannel:(NSString *)relayChannel
                           innerLatch:(NSString *)innerLatch
                           completion:(void (^)(TwilightParlorLedgerRecord * _Nullable, NSError * _Nullable))completion {
    NSString *mail = [relayChannel stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]].lowercaseString;
    if (mail.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"relay_missing")}]);
        return;
    }
    if (innerLatch.length == 0) {
        completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:7 userInfo:@{NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"latch_missing")}]);
        return;
    }
    NSDictionary *body = @{
        @"relayChannel": mail,
        @"innerLatch": innerLatch
    };
    [self postJSONAtPath:@"/prelude/return" body:body completion:^(NSDictionary *payload, NSError *error) {
        if (error) {
            completion(nil, error);
            return;
        }
        NSDictionary *raw = payload[@"ledger"];
        if (![raw isKindOfClass:[NSDictionary class]]) {
            completion(nil, [NSError errorWithDomain:TwilightParlorReachErrorDomain code:8 userInfo:@{NSLocalizedDescriptionKey: TwilightParlorReachLocalizedError(@"ledger_missing")}]);
            return;
        }
        completion([TwilightParlorLedgerRecord recordWithDictionary:raw], nil);
    }];
}

@end
