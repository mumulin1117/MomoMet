#import "TwilightWorldLaneViewController.h"
#import "TwilightParlorReach.h"
#import "TwilightParlorLedgerRecord.h"
#import "MoeLoadGifVeil.h"
#import <WebKit/WebKit.h>

@interface TwilightWorldLaneViewController () <WKNavigationDelegate, WKScriptMessageHandler>

@property (nonatomic, strong) WKWebView *worldWeb;
@property (nonatomic, strong) UIView *worldPaintCover;
@property (nonatomic, strong) MoeLoadGifVeil *moeLoadVeil;
@property (nonatomic, assign) BOOL worldJSScriptReady;
@property (nonatomic, assign) BOOL worldMapPayloadRequested;
@property (nonatomic, assign) BOOL worldFirstPaintRevealed;

@end

@implementation TwilightWorldLaneViewController

/// Matches WorldLane `world.css` --world-chrome (sampled from map image edges).
static UIColor *TwilightWorldLaneChromeColor(void) {
    return [UIColor colorWithRed:187.0 / 255.0 green:215.0 / 255.0 blue:94.0 / 255.0 alpha:1.0];
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    return UIStatusBarStyleDarkContent;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.edgesForExtendedLayout = UIRectEdgeAll;
    self.view.backgroundColor = TwilightWorldLaneChromeColor();
    [self mountWorldWeb];
    [self mountWorldPaintCover];
    [self loadWorldLanePage];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(4.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self revealWorldWebAfterFirstPaint];
    });
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.navigationController setNavigationBarHidden:YES animated:animated];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    if (self.isMovingFromParentViewController) {
        [self.navigationController setNavigationBarHidden:YES animated:animated];
    }
}

- (void)mountWorldWeb {
    WKUserContentController *content = [[WKUserContentController alloc] init];
    [content addScriptMessageHandler:self name:@"twilightWorld"];

    WKWebViewConfiguration *config = [[WKWebViewConfiguration alloc] init];
    config.userContentController = content;
    [config.preferences setValue:@YES forKey:@"allowFileAccessFromFileURLs"];
    [config setValue:@YES forKey:@"allowUniversalAccessFromFileURLs"];

    self.worldWeb = [[WKWebView alloc] initWithFrame:CGRectZero configuration:config];
    self.worldWeb.translatesAutoresizingMaskIntoConstraints = NO;
    self.worldWeb.navigationDelegate = self;
    self.worldWeb.scrollView.scrollEnabled = NO;
    self.worldWeb.scrollView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    self.worldWeb.scrollView.contentInset = UIEdgeInsetsZero;
    self.worldWeb.scrollView.scrollIndicatorInsets = UIEdgeInsetsZero;
    UIColor *chrome = TwilightWorldLaneChromeColor();
    self.worldWeb.backgroundColor = chrome;
    self.worldWeb.scrollView.backgroundColor = chrome;
    self.worldWeb.underPageBackgroundColor = chrome;
    self.worldWeb.opaque = YES;
    [self.view addSubview:self.worldWeb];

    [NSLayoutConstraint activateConstraints:@[
        [self.worldWeb.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.worldWeb.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.worldWeb.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.worldWeb.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
    ]];
}

- (void)mountWorldPaintCover {
    UIColor *chrome = TwilightWorldLaneChromeColor();
    self.worldPaintCover = [[UIView alloc] init];
    self.worldPaintCover.translatesAutoresizingMaskIntoConstraints = NO;
    self.worldPaintCover.backgroundColor = chrome;
    [self.view addSubview:self.worldPaintCover];
    [NSLayoutConstraint activateConstraints:@[
        [self.worldPaintCover.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.worldPaintCover.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.worldPaintCover.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.worldPaintCover.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
    ]];

    self.moeLoadVeil = [[MoeLoadGifVeil alloc] initWithFrame:CGRectZero];
    [self.moeLoadVeil coverHostView:self.view];
}

- (void)revealWorldWebAfterFirstPaint {
    if (self.worldFirstPaintRevealed) {
        return;
    }
    self.worldFirstPaintRevealed = YES;
    self.worldPaintCover.hidden = YES;
    [self.moeLoadVeil liftCover];
}

- (NSURL *)worldLaneBundleFolderURL {
    NSURL *folderURL = [[NSBundle mainBundle] URLForResource:@"WorldLane" withExtension:nil];
    if (folderURL) {
        return folderURL;
    }
    NSString *folderPath = [[NSBundle mainBundle] pathForResource:@"WorldLane" ofType:nil];
    if (folderPath.length > 0) {
        return [NSURL fileURLWithPath:folderPath isDirectory:YES];
    }
    return nil;
}

- (void)loadWorldLanePage {
    NSBundle *bundle = [NSBundle mainBundle];
    NSURL *folderURL = [self worldLaneBundleFolderURL];
    NSURL *htmlURL = folderURL ? [folderURL URLByAppendingPathComponent:@"index.html"] : nil;
    if (!htmlURL || ![[NSFileManager defaultManager] fileExistsAtPath:htmlURL.path]) {
        htmlURL = [bundle URLForResource:@"index" withExtension:@"html" subdirectory:@"WorldLane"];
        if (!htmlURL) {
            htmlURL = [bundle URLForResource:@"index" withExtension:@"html"];
        }
        if (htmlURL) {
            folderURL = [htmlURL URLByDeletingLastPathComponent];
        }
    }
    if (!htmlURL) {
        NSLog(@"[WorldLane] missing index.html (expected MomoMet.app/WorldLane/index.html)");
        return;
    }
    NSURL *readAccessURL = folderURL ?: [htmlURL URLByDeletingLastPathComponent];
    [self.worldWeb loadFileURL:htmlURL allowingReadAccessToURL:readAccessURL];
}

- (BOOL)payloadIncludesViewerPortrait:(NSDictionary *)payload {
    NSString *topLevel = [payload[@"viewerPortrait"] isKindOfClass:[NSString class]] ? payload[@"viewerPortrait"] : @"";
    if (topLevel.length > 0) {
        return YES;
    }
    NSArray *nodes = [payload[@"nodes"] isKindOfClass:[NSArray class]] ? payload[@"nodes"] : nil;
    for (NSDictionary *node in nodes) {
        if (![node isKindOfClass:[NSDictionary class]]) {
            continue;
        }
        if (![node[@"isViewer"] boolValue]) {
            continue;
        }
        NSString *portrait = [node[@"portrait"] isKindOfClass:[NSString class]] ? node[@"portrait"] : @"";
        if (portrait.length > 0) {
            return YES;
        }
    }
    return NO;
}

- (void)patchViewerPortraitInPayload:(NSMutableDictionary *)payload portrait:(NSString *)portrait {
    if (portrait.length == 0) {
        return;
    }
    payload[@"viewerPortrait"] = portrait;
    NSArray *nodes = [payload[@"nodes"] isKindOfClass:[NSArray class]] ? payload[@"nodes"] : nil;
    if (!nodes) {
        return;
    }
    NSMutableArray *patchedNodes = [NSMutableArray arrayWithCapacity:nodes.count];
    for (NSDictionary *node in nodes) {
        if (![node isKindOfClass:[NSDictionary class]]) {
            [patchedNodes addObject:node];
            continue;
        }
        if (![node[@"isViewer"] boolValue]) {
            [patchedNodes addObject:node];
            continue;
        }
        NSString *existing = [node[@"portrait"] isKindOfClass:[NSString class]] ? node[@"portrait"] : @"";
        if (existing.length > 0) {
            [patchedNodes addObject:node];
            continue;
        }
        NSMutableDictionary *mutableNode = [node mutableCopy];
        mutableNode[@"portrait"] = portrait;
        [patchedNodes addObject:mutableNode];
    }
    payload[@"nodes"] = patchedNodes;
}

- (void)injectWorldMapDictionary:(NSDictionary *)payload {
    if (![payload isKindOfClass:[NSDictionary class]]) {
        return;
    }
    NSArray *nodes = payload[@"nodes"];
    if (![nodes isKindOfClass:[NSArray class]]) {
        nodes = @[];
    }
    NSLog(@"[WorldLane] injecting %lu nodes", (unsigned long)nodes.count);

    NSError *jsonError = nil;
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:payload options:0 error:&jsonError];
    if (!jsonData || jsonError) {
        NSLog(@"[WorldLane] json error: %@", jsonError.localizedDescription);
        return;
    }
    NSString *json = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
    if (json.length == 0) {
        return;
    }
    NSString *script = [[@"window.twilightWorld && window.twilightWorld.bootstrap(" stringByAppendingString:json] stringByAppendingString:@");"];
    [self.worldWeb evaluateJavaScript:script completionHandler:^(id result, NSError *evalError) {
        if (evalError) {
            NSLog(@"[WorldLane] inject error: %@", evalError.localizedDescription);
        }
    }];
}

- (void)prepareAndInjectWorldMapPayload:(NSDictionary *)payload forViewerMark:(NSString *)viewerMark {
    if ([self payloadIncludesViewerPortrait:payload]) {
        [self injectWorldMapDictionary:payload];
        return;
    }
    [[TwilightParlorReach shared] fetchLedgerWithMark:viewerMark completion:^(TwilightParlorLedgerRecord *ledger, NSError *error) {
        NSMutableDictionary *merged = [payload mutableCopy] ?: [NSMutableDictionary dictionary];
        if (ledger.portrait.length > 0) {
            [self patchViewerPortraitInPayload:merged portrait:ledger.portrait];
        } else {
            NSLog(@"[WorldLane] viewer portrait missing on ledger %@", viewerMark);
        }
        [self injectWorldMapDictionary:merged];
    }];
}

- (void)deliverWorldMapFallbackForViewerMark:(NSString *)viewerMark {
    [[TwilightParlorReach shared] fetchCircleAlliesForLedgerMark:viewerMark completion:^(NSDictionary *circlePayload, NSError *circleError) {
        if (circleError || !circlePayload) {
            NSLog(@"[WorldLane] circle fallback error: %@", circleError.localizedDescription);
            return;
        }
        NSArray *allies = [circlePayload[@"allies"] isKindOfClass:[NSArray class]] ? circlePayload[@"allies"] : @[];
        NSDictionary *fallback = @{
            @"title": NSLocalizedString(@"あなたの世界", nil),
            @"viewerMark": viewerMark,
            @"allies": allies,
            @"layoutMode": @"circle"
        };
        [self prepareAndInjectWorldMapPayload:fallback forViewerMark:viewerMark];
    }];
}

- (void)deliverWorldMapPayload {
    NSString *viewerMark = [[TwilightParlorReach shared] activeLedgerMark];
    if (viewerMark.length == 0) {
        NSLog(@"[WorldLane] missing active ledger mark");
        return;
    }
    [[TwilightParlorReach shared] fetchWorldMapForLedgerMark:viewerMark completion:^(NSDictionary *payload, NSError *error) {
        if (error || !payload) {
            NSLog(@"[WorldLane] map error: %@ — trying circle fallback", error.localizedDescription);
            [self deliverWorldMapFallbackForViewerMark:viewerMark];
            return;
        }
        NSArray *nodes = [payload[@"nodes"] isKindOfClass:[NSArray class]] ? payload[@"nodes"] : nil;
        if (nodes.count == 0) {
            NSLog(@"[WorldLane] empty nodes — trying circle fallback");
            [self deliverWorldMapFallbackForViewerMark:viewerMark];
            return;
        }
        [self prepareAndInjectWorldMapPayload:payload forViewerMark:viewerMark];
    }];
}

- (void)probeWorldJavaScriptBridge {
    [self.worldWeb evaluateJavaScript:@"(function(){ return Boolean(window.twilightWorld && window.twilightWorld.bootstrap); })()"
                    completionHandler:^(id result, NSError *error) {
        if ([result boolValue]) {
            self.worldJSScriptReady = YES;
            [self requestWorldMapPayloadIfNeeded];
        }
    }];
}

- (void)requestWorldMapPayloadIfNeeded {
    if (!self.worldJSScriptReady) {
        return;
    }
    if (self.worldMapPayloadRequested) {
        return;
    }
    self.worldMapPayloadRequested = YES;
    [self deliverWorldMapPayload];
}

#pragma mark - WKNavigationDelegate

- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
    [self probeWorldJavaScriptBridge];
}

- (void)webView:(WKWebView *)webView didFailNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    NSLog(@"[WorldLane] navigation failed: %@", error.localizedDescription);
    [self revealWorldWebAfterFirstPaint];
}

- (void)webView:(WKWebView *)webView didFailProvisionalNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    NSLog(@"[WorldLane] provisional navigation failed: %@", error.localizedDescription);
    [self revealWorldWebAfterFirstPaint];
}

#pragma mark - WKScriptMessageHandler

- (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message {
    if (![message.name isEqualToString:@"twilightWorld"]) {
        return;
    }
    NSDictionary *body = [message.body isKindOfClass:[NSDictionary class]] ? message.body : nil;
    NSString *action = [body[@"action"] isKindOfClass:[NSString class]] ? body[@"action"] : @"";
    if ([action isEqualToString:@"ready"]) {
        self.worldJSScriptReady = YES;
        [self requestWorldMapPayloadIfNeeded];
        return;
    }
    if ([action isEqualToString:@"painted"]) {
        [self revealWorldWebAfterFirstPaint];
        return;
    }
    if ([action isEqualToString:@"error"]) {
        NSLog(@"[WorldLane] script error: %@", body[@"payload"]);
        [self revealWorldWebAfterFirstPaint];
        return;
    }
    if ([action isEqualToString:@"close"]) {
        [self.navigationController popViewControllerAnimated:YES];
    }
}

- (void)dealloc {
    [self.worldWeb.configuration.userContentController removeScriptMessageHandlerForName:@"twilightWorld"];
}

@end
