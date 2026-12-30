#import "TwilightCovenantCorpus.h"

@implementation TwilightCovenantCorpus

+ (NSString *)covenantBannerForKind:(TwilightCovenantDocumentKind)kind {
    switch (kind) {
        case TwilightCovenantDocumentKindPrivacy:
            return NSLocalizedString(@"MomoMet プライバシーポリシー", nil);
        case TwilightCovenantDocumentKindTerms:
        default:
            return NSLocalizedString(@"MomoMet 利用規約", nil);
    }
}

+ (NSString *)covenantBodyForKind:(TwilightCovenantDocumentKind)kind {
    if (kind == TwilightCovenantDocumentKindPrivacy) {
        return [self twilightPrivacyCovenantBody];
    }
    return [self twilightTermsCovenantBody];
}

+ (NSString *)twilightTermsCovenantBody {
    return [@[
    NSLocalizedString(@"施行日：[2026年8月15日]\n\n", nil),
    NSLocalizedString(@"本利用規約（以下「本規約」）は、MomoMet株式会社（以下「当社」）が提供するソーシャルネットワーキングサービス「MomoMet」（以下「本サービス」）の利用条件を定めるものです。ユーザーは、本規約の全文を読み、同意した場合にのみ本サービスを利用できます。\n\n", nil),
    NSLocalizedString(@"【重要】不適切なコンテンツおよび迷惑・攻撃的なユーザーへの寛容なし\n", nil),
    NSLocalizedString(@"当社は、不適切なコンテンツ（性的表現、暴力、ヘイト、嫌がらせ、いじめ、違法コンテンツ等）および迷惑的・攻撃的・虐待的なユーザー行為に対して、一切の寛容を持ちません（no tolerance for objectionable content or abusive users）。違反が確認された場合、当社はコンテンツの削除、機能制限、アカウントの一時停止または永久停止、デバイス・アカウントの利用禁止、必要に応じた当局への報告等を、事前の通知なく行うことがあります。\n\n", nil),
    NSLocalizedString(@"1. アカウント\n", nil),
    NSLocalizedString(@"ユーザーは正確な情報を登録し、自己の責任でアカウントを管理するものとします。第三者への譲渡・貸与は禁止します。\n\n", nil),
    NSLocalizedString(@"2. ユーザーコンテンツ\n", nil),
    NSLocalizedString(@"ユーザーが投稿するテキスト、画像、動画等のコンテンツについて、本サービスの提供・改善に必要な範囲で当社が利用できることに同意します。権利はユーザーに留保されます。\n\n", nil),
    NSLocalizedString(@"3. 禁止事項（不適切なコンテンツ・迷惑行為）\n", nil),
    NSLocalizedString(@"法令違反、他者への嫌がらせ・いじめ・脅迫、性的または暴力的な不適切コンテンツ、ヘイトスピーチ、なりすまし、著作権侵害、スパム、未成年の安全を損なう行為、その他当社が不適切または迷惑的と判断する行為を禁止します。\n\n", nil),
    NSLocalizedString(@"4. 投稿の削除、利用停止および報告\n", nil),
    NSLocalizedString(@"当社は、本規約違反、ユーザーからの報告、または安全上の理由により、事前通知なくコンテンツの削除、アカウントの利用停止・永久禁止、関係機関への情報提供を行う場合があります。ユーザーはアプリ内の報告機能等を用いて不適切なコンテンツやユーザーを報告できます。\n\n", nil),
    NSLocalizedString(@"5. 有料サービス\n", nil),
    NSLocalizedString(@"コイン、VIP機能等の有料サービスは、App Store / Google Play の決済規約に従います。返金条件は各ストアのポリシーに準じます。\n\n", nil),
    NSLocalizedString(@"6. サービスの変更および停止\n", nil),
    NSLocalizedString(@"当社は、保守・安全確保・機能改善のため、本サービスの内容を変更し、または一時停止・終了することがあります。\n\n", nil),
    NSLocalizedString(@"7. 免責\n", nil),
    NSLocalizedString(@"当社は、本サービスの利用により生じた損害について、法令で認められる範囲を超えて責任を負いません。\n\n", nil),
    NSLocalizedString(@"8. 規約の変更\n", nil),
    NSLocalizedString(@"当社は必要に応じて本規約を変更できます。変更後の利用をもって同意したものとみなす場合があります。\n\n", nil),
    NSLocalizedString(@"9. 準拠法およびお問い合わせ\n", nil),
    NSLocalizedString(@"本規約は日本法に準拠します。お問い合わせ：MomoMet株式会社 / [問い合わせメールアドレス]", nil)
] componentsJoinedByString:@""];
}

+ (NSString *)twilightPrivacyCovenantBody {
    return [@[
    NSLocalizedString(@"施行日：[2026年8月15日]\n\n", nil),
    NSLocalizedString(@"本プライバシーポリシー（以下「本ポリシー」）は、MomoMet株式会社（以下「当社」）が提供する「MomoMet」（以下「本サービス」）における個人情報等の取扱いを定めます。\n\n", nil),
    NSLocalizedString(@"1. 取得する情報\n", nil),
    NSLocalizedString(@"・ログイン情報（メールアドレス、電話番号、ユーザーID 等）\n", nil),
    NSLocalizedString(@"・プロフィール情報（ニックネーム、写真、自己紹介、興味 等）\n", nil),
    NSLocalizedString(@"・ユーザー生成コンテンツ（投稿、写真、動画、音声、ライブ配信 等）\n", nil),
    NSLocalizedString(@"・サポート・コミュニケーション（報告、ブロック、お問い合わせ 等）\n", nil),
    NSLocalizedString(@"・技術情報（IPアドレス、端末情報、OS、アプリバージョン、ログ 等）\n", nil),
    NSLocalizedString(@"・購入・利用履歴（コイン、VIP機能 等）\n", nil),
    NSLocalizedString(@"・権限に基づく情報（カメラ、マイク、写真、通知、位置情報 等）\n\n", nil),
    NSLocalizedString(@"2. 利用目的\n", nil),
    NSLocalizedString(@"アカウント登録、サービス提供、おすすめ表示、カスタマーサポート、不正利用防止、法令遵守のため利用します。\n\n", nil),
    NSLocalizedString(@"3. 公開される情報\n", nil),
    NSLocalizedString(@"プロフィールや投稿内容は、本サービスの他のユーザーに表示される場合があります。\n\n", nil),
    NSLocalizedString(@"4. 第三者提供および委託\n", nil),
    NSLocalizedString(@"クラウドホスティング、決済処理、分析等のため、必要な範囲で委託・提供することがあります。法令に基づく開示を行う場合があります。\n\n", nil),
    NSLocalizedString(@"5. 海外サービスの利用\n", nil),
    NSLocalizedString(@"海外のサービス提供者を利用する場合、データが当該国・地域に移転されることがあります（[サービス名] / [利用目的] / [国または地域]）。\n\n", nil),
    NSLocalizedString(@"6. Cookieおよび端末情報\n", nil),
    NSLocalizedString(@"Cookie、SDK、端末識別子等を、分析・広告・品質改善のために利用することがあります。\n\n", nil),
    NSLocalizedString(@"7. 保存および安全管理\n", nil),
    NSLocalizedString(@"目的達成に必要な期間保存し、適切な安全管理措置を講じます。\n\n", nil),
    NSLocalizedString(@"8. 利用者の請求\n", nil),
    NSLocalizedString(@"開示・訂正・削除等の請求は、MomoMet株式会社（[所在地] / [問い合わせメールアドレス]）までご連絡ください。\n\n", nil),
    NSLocalizedString(@"9. ポリシーの変更\n", nil),
    NSLocalizedString(@"本ポリシーを変更する場合、アプリ内表示等によりお知らせします。", nil)
] componentsJoinedByString:@""];
}

+ (NSString *)twilightEULABody {
    return [@[
    NSLocalizedString(@"アプリへようこそ。より良いコミュニティのため、以下のようなコンテンツや行為は本サービスでは一切許可されていません（零容忍）。\n\n", nil),
    NSLocalizedString(@"1. 子どもに危害を与えるコンテンツ、児童ポルノを含む一切の投稿\n", nil),
    NSLocalizedString(@"2. 動物や最近の出来事に関する虚偽の、または有害な情報\n", nil),
    NSLocalizedString(@"3. 暴力、いじめ、過度な性的表現を助長するコンテンツ\n\n", nil),
    NSLocalizedString(@"当社は、不適切なコンテンツ（性的表現、暴力、ヘイト、嫌がらせ、いじめ、違法コンテンツ等）および迷惑的・攻撃的・虐待的なユーザー行為に対して、一切の寛容を持ちません（no tolerance for objectionable content or abusive users）。\n\n", nil),
    NSLocalizedString(@"上記に該当する、または当社が不適切と判断するコンテンツ・行為が確認された場合、当社は事前の通知なく、投稿の削除、アカウントの一時停止または永久停止、デバイス・アカウントの利用禁止、必要に応じた関係機関への報告等の措置を行うことがあります。", nil)
] componentsJoinedByString:@""];
}

@end
