import Foundation

/// Japanese translations (same rules as `spanishStrings`). Uses Apple's ja
/// wording for Settings paths and "tap", 失効 for "revoke", and omits "you"
/// where natural (no お客様/あなた unless needed).

let japaneseStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "キャンセル",
    "Copy": "コピー",
    "Copy logs": "ログをコピー",
    "Email": "メールアドレス",
    "Password": "パスワード",
    "Install": "インストール",
    "Installing": "インストール中",
    "Cancelling": "キャンセル中",
    "Installed": "インストール済み",
    "Something went wrong": "問題が発生しました",
    "an app by iamgasgass": "iamgasgass 制作のアプリ",
    "device": "デバイス",

    // MARK: - Welcome

    "I have accepted the": "同意します：",
    "Start": "開始",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "ペアリングファイルが必要です",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. iLoader X walks you through it.":
        "この iPhone は iOS %@ で動作しています。自分自身とペアリングできるのは iOS %@ 以降のみのため、パソコンで jitterbugpair または pymobiledevice3 を使ってペアリングファイルを作成し、アプリにインポートする必要があります。手順は iLoader X が案内します。",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "iOS %@ にアップデート",
    "This iPhone can run iOS %@, where iLoader X works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "この iPhone は iOS %@ にアップデートできます。アップデートすると iPhone が自分自身とペアリングするため、iLoader X をパソコンなしで使え、ペアリングファイルを作成する必要もありません。「設定 › 一般 › ソフトウェア・アップデート」からアップデートしてください。",
    "OK": "OK",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Apple ID でサインイン",
    "Don't worry, these are stored locally":
        "ご安心ください。これらの情報は端末内にのみ保存されます",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "この iPhone のキーチェーンに保存され、サインイン時にのみ Apple に送信されます。",
    "Continue": "続ける",
    "Set this up later": "あとで設定する",
    "Add Apple ID": "Apple ID を追加",
    "Edit Apple ID": "Apple ID を編集",
    "Save": "保存",
    "Enter the password again to save this Apple ID.": "この Apple ID を保存するには、パスワードをもう一度入力してください。",
    "Account": "アカウント",
    "In use": "使用中",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "アプリのインストール中や更新中は、Apple ID を変更できません。",
    "Edit": "編集",
    "Remove": "削除",
    "No Apple ID saved yet. Add one and iLoader X will use it for every sign-in.":
        "保存された Apple ID はまだありません。追加すると、iLoader X はサインインのたびにそれを使用します。",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "この iPhone のキーチェーンに保存され、サインイン時にのみ Apple に送信されます。行を左にスワイプするとパスワードの編集や削除ができます。",
    "Remove this Apple ID?": "この Apple ID を削除しますか？",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "「%@」と保存されているパスワードがこの iPhone から削除されます。Apple アカウント自体には影響ありません。",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until iLoader X quits.":
        "この iPhone のキーチェーンがパスワードの保存を拒否したため（エラー %d）、iLoader X を終了するまでの間だけ保持されます。",
    "No Apple ID saved. Add one in Settings › Account.": "保存された Apple ID がありません。「設定 › アカウント」で追加してください。",

    "Add your Apple ID": "Apple ID を追加",
    "Open Settings with the gear at the top right.": "右上の歯車アイコンから設定を開きます。",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "「アカウント」で「Apple ID を追加」をタップし、メールアドレスとパスワードを入力します。",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "ツール",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "ペアリング",
    "Certificates": "証明書",
    "Two-Factor Code": "二段階認証コード",
    "6-digit code": "6 桁のコード",
    "Submit": "送信",
    "Enter the code Apple just sent to your trusted device.":
        "信頼できるデバイスに Apple から送信されたコードを入力してください。",
    "Enter the code Apple texted to %@.":
        "Apple が SMS で %@ に送信したコードを入力してください。",
    "Enter the code Apple texted to your phone.":
        "Apple が SMS でお使いの電話に送信したコードを入力してください。",
    "Apple is calling %@. Enter the code you hear.":
        "Apple が %@ に電話をかけています。聞こえたコードを入力してください。",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple がお使いの電話に電話をかけています。聞こえたコードを入力してください。",
    "Choose how Apple should send your verification code.":
        "Apple から確認コードを受け取る方法を選んでください。",
    "Choose How to Get a Code":
        "コードの受け取り方法",
    "Verify":
        "確認",
    "Didn't get it?":
        "届きませんか？",
    "Send a new code to my devices":
        "デバイスに新しいコードを送信",
    "Text me a new code":
        "SMS で新しいコードを受け取る",
    "Call me again":
        "もう一度電話を受ける",
    "Send a code to my Apple devices":
        "Apple デバイスにコードを送信",
    "Text %@":
        "%@ に SMS を送信",
    "Call %@":
        "%@ に電話",
    "Checking the code…":
        "コードを確認しています…",
    "Requesting a new code…":
        "新しいコードをリクエストしています…",
    "Sending a code to your devices…":
        "デバイスにコードを送信しています…",
    "Texting a code to %@…":
        "%@ に SMS でコードを送信しています…",
    "Calling %@…":
        "%@ に電話をかけています…",

    // MARK: - Install tab

    "Tunnel connected": "トンネル接続済み",
    "Update available": "アップデートがあります",
    "iLoader X %@ is available — you're on %@.":
        "iLoader X %@ が公開されています（現在お使いのバージョン：%@）。",
    "Get the latest version": "最新バージョンを取得",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "リリースノート",
    "What changed in each version, from GitHub.": "各バージョンの変更内容（GitHub から）。",
    "New": "新着",
    "No notes for this version.": "このバージョンのノートはありません。",
    "View on GitHub": "GitHub で見る",
    "Open on GitHub": "GitHub で開く",
    "Couldn't load the release notes. Check your connection and try again.":
        "リリースノートを読み込めませんでした。接続を確認してもう一度お試しください。",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub がこのネットワークからのリクエストを制限しています。数分後にもう一度お試しください。",

    "From the website": "Web サイトから",
    "Sign it with your Apple ID": "Apple ID で署名",
    "Install it in LiveContainer": "LiveContainer にインストール",
    "LiveContainer isn't installed on this iPhone.": "この iPhone には LiveContainer がインストールされていません。",
    "Release": "チャンネル",
    "Reinstall": "再インストール",
    "Install %@": "%@ をインストール",
    "Custom .ipa": "カスタム .ipa",
    "Import .ipa": ".ipa をインポート",
    "Importing…": "インポート中…",
    "Replace": "置き換え",
    "or": "または",
    "Paste a download link": "ダウンロードリンクを貼り付け",
    "iLoader X recognizes this as %@ and sets it up just like its own download.":
        "iLoader X はこれを %@ と認識し、自分でダウンロードした場合と同じように設定します。",
    "Downloading… %d%%": "ダウンロード中… %d%%",
    "Downloading… %@": "ダウンロード中… %@",
    "iOS %@ required": "iOS %@ が必要です",
    "This iPhone runs iOS %@, which iLoader X can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "この iPhone は iOS %@ で動作しており、iLoader X ではインストールできません。「設定 › 一般 › ソフトウェア・アップデート」から iOS %@ 以降に更新してください。",
    "Pairing code": "ペアリングコード",
    "Type this into the prompt in Settings.":
        "この番号を「設定」のダイアログに入力してください。",
    "Install stopped": "インストールが停止しました",
    "Close": "閉じる",
    "Yes": "はい",
    "No": "いいえ",
    "Closing this popup will end the process. Are you sure?":
        "このポップアップを閉じると処理が終了します。よろしいですか？",
    "Cancel the install?": "インストールをキャンセルしますか？",
    "Success: last steps": "完了：最後の手順",
    "Action needed": "対応が必要です",
    "Step %@ of %@": "手順 %@／%@",
    "Show all steps": "すべての手順を表示",
    "Show fewer steps": "手順を折りたたむ",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.": "LocalDevVPN が接続されていません。接続してから再度お試しください。",
    "If GitHub is blocked where you are, use a VPN that can proxy your traffic too: iOS runs one VPN at a time, so a local-only tunnel leaves nothing to download SideStore through.":
        "お住まいの地域で GitHub がブロックされている場合は、通信もプロキシできる VPN を使用してください。iOS では一度に 1 つの VPN しか動作しないため、ローカル通信専用のトンネルだけでは SideStore をダウンロードする経路がなくなってしまいます。",

    // MARK: - Install steps

    "Get pairing file": "ペアリングファイルを取得",
    "Open the device link": "デバイスへの接続を開く",
    "Sign in to Apple ID": "Apple ID でサインイン",
    "Download %@": "%@ をダウンロード",
    "Use your imported IPA": "インポート済みの IPA を使用",
    "Use a custom .ipa instead": "カスタム .ipa を使う",
    "Pick an .ipa to install.": "インストールする .ipa を選択してください。",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Apple ID で署名し、ペアリングファイルなしでそのままインストールします。",
    "Open %@.": "%@ を開きます。",
    "Sign the app": "アプリに署名",
    "Finish setup": "設定を完了",

    // MARK: - Pairing tab

    "Pairing file ready": "ペアリングファイルの準備ができました",
    "No pairing file": "ペアリングファイルがありません",
    "Pairing file": "ペアリングファイル",
    "Pairing…": "ペアリング中…",
    "Regenerate": "再生成",
    "Generate pairing file": "ペアリングファイルを生成",
    "Export pairing file": "ペアリングファイルを書き出す",
    "Pair in Settings": "「設定」でペアリング",
    "Install into an app": "アプリにインストール",
    "Scanning": "スキャン中",
    "Rescan apps": "アプリを再スキャン",
    "Scan installed apps": "インストール済みアプリをスキャン",
    "%d supported app installed": "対応アプリが %d 個インストールされています",
    "%d supported apps installed": "対応アプリが %d 個インストールされています",
    "No supported apps found": "対応アプリが見つかりません",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "先に SideStore、StikDebug、Feather などのアプリをインストールしてから、再度スキャンしてください。",
    "Install pairing": "ペアリングをインストール",
    "Pairing file ready. You can export it or install it into an app below.":
        "ペアリングファイルの準備ができました。書き出すか、以下のアプリにインストールできます。",
    "Pairing file installed into %@.": "ペアリングファイルを %@ にインストールしました。",
    "Install pairing into all apps": "ペアリングをすべてのアプリにインストール",
    "Installing into all apps": "すべてのアプリにインストール中",
    "Pairing file installed into all %d apps.": "ペアリングファイルを %d 個のアプリすべてにインストールしました。",
    "Couldn't write into %@.": "%@ に書き込めませんでした。",
    "Couldn't write into %@. The pairing file went into %@.":
        "%@ に書き込めませんでした。ペアリングファイルは %@ にインストールしました。",
    "The %@ record isn't a plist dictionary.": "%@ レコードは plist 辞書ではありません。",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "ペアリングファイルをインポート",
    "How do I make one?": "作成方法は？",
    "(Optional)": "（任意）",
    "imported pairing file": "インポート済みのペアリングファイル",
    "No pairing file yet — tap “Import pairing file” first.": "まだペアリングファイルがありません。先に「ペアリングファイルをインポート」をタップしてください。",
    "Pairing file missing — import it first.": "ペアリングファイルがありません。先にインポートしてください。",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ はペアリングファイルではありません。パソコンで作成した、この iPhone のペアリング情報を含む .mobiledevicepairing または .plist ファイルを選択してください。",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ は自分自身のペアリングファイルを作成できません。それには iOS %@ 以降が必要です。「ペアリングファイル」からパソコンで作成したファイルをインポートしてから、再度お試しください。",

    // MARK: - Pairing service status

    "not paired": "未ペアリング",
    "connected": "接続済み",
    "requesting Local Network…": "ローカルネットワークの許可を要求中…",
    "Local Network denied": "ローカルネットワークの許可が拒否されました",
    "waiting for device…": "デバイスを待機中…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "アドバタイズ中 —「設定 › プライバシーとセキュリティ › デベロッパモード」を開いてください",
    "enter PIN %@ in Settings": "「設定」で PIN コード %@ を入力してください",
    "paired: %@ (%dB)": "ペアリング済み：%@（%d バイト）",
    "failed: empty pairing file": "失敗：ペアリングファイルが空です",
    "failed: %@": "失敗：%@",
    "Pairing is already in progress.": "ペアリングは既に進行中です。",
    "Local Network permission is off. Enable it in Settings › iLoader X › Local Network, then try again.":
        "ローカルネットワークの許可がオフになっています。「設定 › iLoader X › ローカルネットワーク」で有効にしてから、再度お試しください。",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "ペアリングの結果、空のファイルが生成されました。ペアリングの要求を承認したことを確認してから、再度お試しください。",

    // MARK: - Certificates tab

    "Revoke this certificate?": "この証明書を失効させますか？",
    "Revoke": "失効させる",
    "Revoking": "失効処理中",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "「%@」が失効します。この証明書で署名済みのアプリは、すべてのデバイスで起動できなくなります。この操作は取り消せません。",
    "Refreshing": "更新中",
    "Signing in": "サインイン中",
    "Refresh": "更新",
    "Load certificates": "証明書を読み込む",
    "%d certificate(s)": "証明書 %d 件",
    "No certificates": "証明書がありません",
    "This Apple ID has no development certificates to revoke.":
        "この Apple ID には失効させる開発用証明書がありません。",
    "Expired": "期限切れ",
    "Expires %@": "%@ に期限切れ",
    "Unnamed certificate": "名前のない証明書",
    "This certificate has no serial number, so it can't be revoked.":
        "この証明書にはシリアル番号がないため、失効させることができません。",

    // Export: the certificate iLoader X signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.":
        "この証明書にはシリアル番号がないため、書き出せません。",
    "Only the certificate iLoader X signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "書き出せるのは iLoader X が署名に使っている証明書だけです。ほかの証明書の秘密鍵は、それを Apple に要求したデバイスにしかありません。",
    "Couldn't export the certificate: %@": "証明書を書き出せませんでした: %@",
    "Export certificate": "証明書を書き出す",
    "Password (optional)": "パスワード（任意）",
    "Export": "書き出す",
    "Exporting": "書き出し中",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "この証明書と秘密鍵を .p12 ファイルとして保存し、ほかの署名アプリやコンピュータで署名に使えるようにします。パスワードを決めると、ファイルを読み込むときに必要になります。空欄のままでも署名アプリは読み込めますが、Mac では読み込めません。ファイルは誰にも渡さないでください。",
    "iLoader X can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "iLoader X が書き出せるのは署名に使っている証明書だけですが、この中にはありません。証明書の秘密鍵は、それを Apple に要求したデバイスにしかありません。",
    "iLoader X signs with this one": "iLoader X はこの証明書で署名します",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller が書き出せるのは署名に使っている証明書だけですが、この中にはありません。証明書の秘密鍵は、それを Apple に要求したデバイスにしかありません。",
    "SideInstaller signs with this one": "SideInstaller はこの証明書で署名します",
    "iLoader X itself is signed with this one": "iLoader X 自体がこの証明書で署名されています",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "SideStore の証明書を使う",
    "Checking the certificate": "証明書を確認中",
    "SideStore opens and sends back its certificate. iLoader X then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore が開き、証明書を送り返します。その後は iLoader X もその証明書で署名するので、無料の Apple ID でもどちらのアプリも相手の証明書を失効させる必要がなくなります。",
    "iLoader X signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "今後 iLoader X は「%@」で署名します。何も失効していないため、この証明書で署名済みのアプリはそのまま使えます。",
    "iLoader X already signs with “%@”.": "iLoader X はすでに「%@」で署名しています。",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "この証明書はこの Apple ID のものではありません。失効しているか、別の Apple ID のものです（SideStore が別の Apple ID でサインインしている可能性があります）。何も変更されていません。",
    "Couldn't use that certificate: %@": "その証明書を使用できませんでした：%@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "この iPhone には SideStore がインストールされていないため、証明書を取得できません。",
    "Inside LiveContainer, SideStore can't send its certificate back to iLoader X, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "LiveContainer 内では SideStore が証明書を iLoader X に送り返せず、LiveContainer もまだ証明書を持っていません。LiveContainer の「Settings」で「Import Certificate From SideStore」をタップし（SideStore に証明書がない場合は先に SideStore にサインインしてください）、ここでもう一度お試しください。",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "LiveContainer が SideStore 用に保持している証明書はこの Apple ID のものではありません。失効しているか、別の Apple ID のものです。何も変更されていません。その後 SideStore が新しい証明書を作成した場合は、LiveContainer の「Settings」で「Refresh Certificate from SideStore」をタップしてから、ここでもう一度お試しください。",
    "iLoader X takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "iLoader X は LiveContainer から SideStore の証明書を取得し、その証明書でも署名するので、無料の Apple ID でもどちらのアプリも相手の証明書を失効させる必要がなくなります。",
    "Sign with this certificate?": "この証明書で署名しますか？",
    "A link sent iLoader X a signing certificate. Only use it if you asked for one: iLoader X will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "リンクから iLoader X に署名用証明書が送られてきました。自分で要求した場合のみ使ってください。今後 iLoader X は自身の証明書の代わりにこの証明書でアプリに署名します。あなたの Apple ID の証明書である場合にのみ使用されます。",
    "Use it": "使う",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "このリンクには署名用証明書が含まれているはずですが、内容を読み取れません。",

    // MARK: - Location tab

    "Location spoofing": "位置情報の偽装",
    "Not simulating": "偽装していません",
    "Simulated": "位置情報を偽装中",
    "Pick a place": "場所を選択",
    "Search for a place": "場所を検索",
    "Nothing found for “%@”.": "「%@」の検索結果はありませんでした。",
    "Set location": "位置情報を設定",
    "Downloading the developer disk image… %d%%": "Developer Disk Image をダウンロード中… %d%%",
    "Setting": "設定中",
    "Reset to real location": "実際の位置情報に戻す",
    "Location set to %@.": "位置情報を %@ に設定しました。",
    "Location reset. The device is using its own again.": "位置情報をリセットしました。デバイスは再び本来の位置情報を使用します。",
    "That isn't a valid coordinate.": "有効な座標ではありません。",
    "Location session closed — set it up again.": "位置情報のセッションが終了しました。もう一度設定してください。",
    "Downloading %@ failed (HTTP %d).": "%@ のダウンロードに失敗しました（HTTP %d）。",
    "Couldn't build the download URL for %@.": "%@ のダウンロード URL を作成できませんでした。",

    // Location › saved places and GPX routes.
    "Saved places": "保存した場所",
    "Save this place": "この場所を保存",
    "Rename this place": "この場所の名前を変更",
    "Rename": "名前を変更",
    "Name": "名前",
    "Show on map": "地図で表示",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "地図の下の「保存」をタップすると、ピンの位置を保存できます。保存した場所をタップすると、すぐにその位置に設定されます。",
    "Play a GPX route": "GPX ルートを再生",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "GPX、KML、GeoJSON ファイルや座標のリストを読み込むと、デバイスが選んだ速度でルートに沿って移動し、最後の地点で止まります。",
    "Import GPX file": "GPX ファイルを読み込む",
    "Couldn't read %@ as a GPX file.": "%@ を GPX ファイルとして読み込めませんでした。",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "%@ をルートとして読み込めませんでした。GPX、KML、GeoJSON ファイル、または各行に緯度と経度があるファイルを読み込んでください。",
    "%@ has no track, route or waypoints in it.": "%@ にはトラック、ルート、ウェイポイントがありません。",
    "As recorded": "記録どおり",
    "Walk": "徒歩",
    "Cycle": "自転車",
    "Drive": "車",
    "Speed": "速度",
    "Play route": "ルートを再生",
    "Playing route · %d%%": "ルートを再生中 · %d%%",
    "Route paused · %d%%": "ルートを一時停止中 · %d%%",
    "Pause": "一時停止",
    "Resume": "再開",
    "At the end": "終点に着いたら",
    "Stay there": "その場にとどまる",
    "Start again": "最初から繰り返す",
    "Go back to the real location": "実際の位置情報に戻す",
    "Stop here": "ここで停止",
    "%@ of %@": "%@ / %@",
    "Route finished. The device stays at its last point.": "ルートが終了しました。デバイスは最後の地点にとどまります。",
    "Route stopped. The device stays where it got to.": "ルートを停止しました。デバイスは到達した地点にとどまります。",
    "Route playback stopped: %@": "ルートの再生が停止しました: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "経由地を追加",
    "Add as stop": "経由地として追加",
    "Plan a route": "ルートを計画",
    "Travel by": "移動手段",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "OpenStreetMap の制限速度で各道路を走ります。制限速度が登録されていない道路では、その種類の道路の一般的な制限速度を使います。",
    "Rides streets and paths a bike can take, at a cycling pace.": "自転車で通れる道路や小道を、自転車のペースで進みます。",
    "Walks streets and paths at a walking pace.": "道路や小道を、歩くペースで進みます。",
    "Start where the device is": "デバイスの現在地から出発",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "ピンが場所の上に来るように地図を動かして、「経由地を追加」をタップします。いくつでも追加でき、ルートは順番にそれぞれを通ります。",
    "The device's location": "デバイスの位置",
    "Stop %d": "経由地 %d",
    "Clear stops": "経由地を消去",
    "Move up": "上へ移動",
    "Move down": "下へ移動",
    "Find route": "ルートを検索",
    "Finding route": "ルートを検索中",
    "Add one more stop to plan a route.": "ルートを計画するには、経由地をもう 1 つ追加してください。",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "ルートは OpenStreetMap から、© OpenStreetMap 協力者",
    "Speed limits are mapped for all of it.": "全区間で制限速度が登録されています。",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "%d%% の区間で制限速度が登録されています。残りは推定です。",
    "Average %@": "平均 %@",
    "Speed limit %@": "制限速度 %@",
    "No speed limit · going %@": "速度無制限 · %@ で走行中",
    "No limit mapped · going %@": "制限速度の登録なし · %@ で走行中",
    "Going %@": "%@ で移動中",
    "No street name": "名前のない道路",
    "Estimated speed limit %@": "推定制限速度 %@",
    "No speed limit": "速度無制限",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "これらの経由地を結ぶルートが見つかりません。経由地を道路や小道の上に動かすか、別の移動手段を試してください。",
    "A stop is too far from any road or path. Move it closer and try again.":
        "経由地のひとつが道路や小道から遠すぎます。近くに動かしてもう一度お試しください。",
    "Too many stops for the route server. Take some out and try again.":
        "経由地が多すぎてルートサーバで処理できません。いくつか削除してもう一度お試しください。",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "このルートはルートサーバには長すぎます。短くするか、分割してください。",
    "The route server is busy. Try again in a minute.": "ルートサーバが混み合っています。1 分ほどしてからもう一度お試しください。",
    "The route server couldn't plan this route (%@).": "ルートサーバがこのルートを計画できませんでした（%@）。",

    // MARK: - Entitlements tab

    "Entitlements": "エンタイトルメント",
    "Load apps": "アプリを読み込む",
    "%d App ID": "App ID %d 件",
    "%d App IDs": "App ID %d 件",
    "No App IDs": "App ID がありません",
    "This Apple ID hasn't registered any apps yet. Install something with iLoader X first, then come back.":
        "この Apple ID にはまだ登録されたアプリがありません。先に iLoader X で何かインストールしてから戻ってきてください。",
    "Memory and performance": "メモリとパフォーマンス",
    "Other free capabilities": "その他の無料機能",
    "Beta": "ベータ",
    "Recommended": "推奨",
    "Select all": "すべて選択",
    "None": "選択解除",
    "Enable %d selected": "選択した %d 項目を有効化",
    "Asking Apple": "Apple に問い合わせ中",
    "%d of %d enabled": "%d／%d 件が有効",
    "Install the app again for these to take effect.": "これらの変更を反映するには、アプリを再インストールしてください。",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "サイドロード済みアプリ",
    "Reading the device": "デバイスを読み取り中",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — iLoader X needs iOS %@ or later.":
        "iOS %@ はサポートされていません。iLoader X には iOS %@ 以降が必要です。",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple はこの Apple ID に署名証明書を発行しません。すでに存在すると報告されています（エラー 7460）。「ツール › 証明書」で SideStore の証明書を使うか、その証明書を失効させてから、もう一度更新してください。",
    "An install is already running. Wait for it to finish, then refresh.":
        "インストールがすでに実行中です。終わるまで待ってから更新してください。",
    "Getting ready": "準備中",
    "Stopping after this app": "このアプリの後で停止します",
    "Refreshing %@": "%@ を更新中",
    "Refreshed. Its seven days start again now.": "更新しました。7日間が今から数え直されます。",
    "Nothing was refreshed.": "何も更新されませんでした。",
    "Refreshed %d of %d apps.": "%d／%d 個のアプリを更新しました。",
    "Refresh all apps?": "すべてのアプリを更新しますか？",
    "Refresh all": "すべて更新",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ をあなたの Apple ID で署名し直し、この端末にあるコピーに上書きインストールします。データはそのまま残り、7日間が数え直されます。",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d 個のアプリをあなたの Apple ID で署名し直し、この端末にあるコピーに上書きインストールします。データはそのまま残り、7日間が数え直されます。",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ をあなたの証明書で署名し直し、この端末にあるコピーに上書きインストールします。データはそのまま残ります。",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d 個のアプリをあなたの証明書で署名し直し、この端末にあるコピーに上書きインストールします。データはそのまま残ります。",
    "Reload": "再読み込み",
    "Waiting": "待機中",
    "In progress": "実行中",
    "Failed": "失敗",
    "%d app here has no IPA in iLoader X, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "ここにある %d 個のアプリは iLoader X に IPA がないため、このページからは更新できません。インストール元のアプリで更新するか、先に .ipa を読み込んでください。",
    "%d apps here have no IPA in iLoader X, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "ここにある %d 個のアプリは iLoader X に IPA がないため、このページからは更新できません。インストール元のアプリで更新するか、先に .ipa を読み込んでください。",
    "%d app": "アプリ %d 個",
    "%d apps": "アプリ %d 個",
    "%d app needs refreshing": "%d 個のアプリに更新が必要です",
    "%d apps need refreshing": "%d 個のアプリに更新が必要です",
    "No sideloaded apps": "サイドロード済みアプリがありません",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "このデバイスにはプロビジョニングプロファイルでインストールされたアプリがありません。App Store のアプリは期限切れにならないため、ここには表示されません。",
    "No matching profile": "一致するプロファイルがありません",
    "Expires today": "本日期限切れ",
    "Expires tomorrow": "明日期限切れ",
    "Expires in %d days — %@": "あと %d 日で期限切れ — %@",
    "Expired %@": "%@ に期限切れ",
    "Unused profiles": "未使用のプロファイル",
    "Issued to App IDs no installed app is running on.":
        "インストール済みのアプリが使用していない App ID に発行されたものです。",
    "Older profiles": "古いプロファイル",
    "Bundle identifier": "バンドル識別子",
    "App ID": "App ID",
    "Version": "バージョン",
    "Profile name": "プロファイル名",
    "Team": "チーム",
    "Team ID": "チーム ID",
    "Issued": "発行日時",
    "Profile UUID": "プロファイル UUID",
    "Capabilities": "機能",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "ワイルドカード App ID：配下のあらゆるバンドル ID をカバーするため、アプリ固有の機能を持たせることはできません。",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "デバイスにこの App ID 用のプロビジョニングプロファイルがありません。アプリが既に起動できなくなっている可能性があります。再インストールすれば解決します。",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "%@ をダウンロードできませんでした：%@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "相手の iPhone には、無料 Apple ID で署名されたアプリがすでに 3 つあります（期限切れのものも含む）。これが iOS の上限です。1 つ削除してもらってから、もう一度お試しください。",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ は相手の iPhone に入りましたが、ペアリングファイルを追加できませんでした（%@）。Side by Side をもう一度実行するか、%@ でペアリングファイルを読み込んでください。",
    "Get started": "はじめる",
    "What should go on their iPhone?": "相手の iPhone に何を入れますか？",
    "Pick one. You can come back for another one later.": "1 つ選んでください。あとで戻って別のものも入れられます。",
    "Which Apple ID signs it?": "どの Apple ID で署名しますか？",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "アプリはこの Apple ID で署名され、開き続けるには 7 日ごとに再びこの Apple ID が必要です。iPhone の持ち主のものを使ってください。",
    "Their Apple ID": "相手の Apple ID",
    "Recommended: they keep their apps signed with it.": "おすすめ：相手がこれでアプリの署名を保てます。",
    "My Apple ID": "自分の Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "相手のアプリの署名を自分で保ち続ける場合だけ：相手はこの Apple ID のパスワードを知りません。",
    "Used for this install only, and never saved.": "今回のインストールにだけ使い、保存しません。",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple から相手のデバイスにコードが送られることがあります。相手の iPhone を近くに置いてください。",
    "Get their iPhone ready": "相手の iPhone を準備",
    "Do this on their iPhone, then start.": "相手の iPhone で次のことを済ませてから開始してください。",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "相手の iPhone をこの iPhone と同じ Wi-Fi ネットワークに接続します。",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "「設定 › プライバシーとセキュリティ › デベロッパモード」でデベロッパモードをオンにし、再起動後に確認します。",
    "Unlock their iPhone and keep it next to this one.": "相手の iPhone のロックを解除し、この iPhone のそばに置きます。",
    "Installing %@ on their iPhone": "%@ を相手の iPhone にインストール中",
    "Waiting for their iPhone…": "相手の iPhone を待っています…",
    "Looking for their iPhone…": "相手の iPhone を探しています…",
    "Handing over the pairing file…": "ペアリングファイルを渡しています…",
    "Change details": "内容を変更",
    "%@ is on their iPhone": "%@ を相手の iPhone に入れました",
    "Finish on their iPhone": "相手の iPhone で仕上げ",
    "This iPhone no longer keeps a pairing with theirs.":
        "この iPhone は相手の iPhone とのペアリングをもう保持していません。",
    "Install another app": "別のアプリをインストール",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "SideStore を開き、同じ Apple ID でサインインします。ペアリングファイルはすでに入っています。",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "LiveContainer を開き、「Settings」タブで「Import Certificate From SideStore」をタップします。",

    // MARK: - Settings

    "Settings": "設定",
    "Done": "完了",
    "Language": "言語",
    "App language": "アプリの言語",
    "Main color": "メインカラー",
    "Secondary color": "サブカラー",
    "Custom": "カスタム",
    "Hex code": "16進コード",
    "Blue": "ブルー",
    "Purple": "パープル",
    "Pink": "ピンク",
    "Red": "レッド",
    "Orange": "オレンジ",
    "Yellow": "イエロー",
    "Green": "グリーン",
    "Teal": "ティール",
    "Sounds": "サウンド",
    "Sound effects": "効果音",
    "Auto": "自動",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "%@:%d で接続が拒否されました。トンネルは通っていて、デバイスがペアリング用のポートで待ち受けていないだけです。このポートはデベロッパモードが有効なときだけ開き、再起動のたびに iOS が確認を求めます。「設定 › プライバシーとセキュリティ › デベロッパモード」で有効にしてから、もう一度お試しください。すでに有効な場合は、「ペアリングファイル」からこの iPhone をペアリングし直してください。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "%@:%d で接続が拒否されました。トンネルは通っていますが、デベロッパモードがオフのため、この iPhone がペアリング用のポートで待ち受けていません。「設定 › プライバシーとセキュリティ › デベロッパモード」でオンにしてから（iPhone が再起動します）、もう一度お試しください。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "%@:%d で接続が拒否されました。トンネルは通っていますが、デベロッパモードがオンなのに、この iPhone がペアリング用のポートで待ち受けていません。「ペアリングファイル」からこの iPhone をペアリングし直してから、もう一度お試しください。それでも失敗する場合は、iPhone を再起動してください。",
    "Start LocalDevVPN when needed": "必要なときに LocalDevVPN を開始",
    "Start LocalDevVPN now": "今すぐ LocalDevVPN を開始",

    "Downloaded IPAs": "ダウンロード済みの IPA",
    "%@ used": "%@ を使用中",
    "imported": "インポート済み",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "ダウンロード済みの IPA はありません。「インストール」タブからインストールしたものがここにキャッシュされます。",
    "Downloaded %@": "%@ にダウンロード",
    "Added %@": "%@ に追加",
    "Delete this download?": "このダウンロードを削除しますか？",
    "Delete": "削除",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "「%@」（%@）が削除されます。「インストール」タブからいつでも再ダウンロードできます。",
    "Couldn't delete %@: %@": "%@ を削除できませんでした：%@",
    "Server": "サーバー",
    "Custom…": "カスタム…",
    "Server URL": "サーバー URL",
    "Anisette Server": "Anisette サーバー",
    "this iPhone": "この iPhone",
    "Apple ID sign-in failed with the anisette made on this iPhone. Error: %@":
        "この iPhone で作成した anisette での Apple ID のサインインに失敗しました。エラー: %@",
    "The anisette servers weren't tried: turn off “Make anisette on this iPhone” to use them.":
        "anisette サーバーは試していません。使うには「この iPhone で anisette を作成」をオフにしてください。",
    "Make anisette on this iPhone": "この iPhone で anisette を作成",
    "The data Apple asks a Mac for at sign-in is made here, with macOS's own code, and no server sees it. The first sign-in downloads that code from Apple (2 MB) and may ask for a verification code. Another app can't take over a sign-in made this way: to have SideStore open signed in, use a server.":
        "サインイン時に Apple が Mac に求めるデータを、macOS のコードを使ってこの iPhone で作成します。サーバーには渡りません。初回のサインインではそのコードを Apple からダウンロードし (2 MB)、確認コードを求められることがあります。この方法のサインインは他の App に引き継げません。SideStore をサインイン済みで開くには、サーバーを使ってください。",
    "Anisette": "Anisette",
    "With macOS's own code, downloaded from Apple. No anisette server is used.":
        "Apple からダウンロードした macOS のコードで作成します。anisette サーバーは使いません。",
    "Anisette comes from the servers in Settings.": "anisette は設定のサーバーから取得します。",
    "Starts with %@": "%@ から開始",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "「自動」では、前回サインインできたサーバーから始め、次に他のサーバーを成功しやすい順に試します。",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have iLoader X try the others.":
        "このサーバーだけを試します。失敗するとサインインも失敗します。「自動」を選ぶと、iLoader X が他のサーバーも試します。",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let iLoader X try the others when one fails.":
        "「設定 › Anisette サーバー」で選んだサーバーだけを試しました。そこで「自動」を選ぶと、1 つが失敗したときに iLoader X が他のサーバーも試します。",
    "Device IP": "デバイス IP",
    "Advanced": "詳細設定",
    "Clear": "消去",
    "Activity Log (%d)": "アクティビティログ（%d）",
    "Verbose logging": "詳細ログ",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "iOS とやり取りするメッセージをログに追加し、接続の問題を調べられるようにします。すぐにログがいっぱいになるため、それ以外のときはオフにしておいてください。",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "デベロッパモード",
    "Show Developer Mode in Settings": "設定にデベロッパモードを表示",
    "Turn on Developer Mode": "デベロッパモードをオンにする",
    "Asking this iPhone…": "この iPhone に問い合わせ中…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "どちらも、この iPhone への接続がすでに使えることが前提です。LocalDevVPN とペアリングファイル（iOS 17.4〜26 でインポートしたものなど）が必要です。iOS 27 では接続そのものにデベロッパモードが必要なため、消えた項目を元に戻すことはできません。",
    "Turn on Developer Mode?": "デベロッパモードをオンにしますか？",
    "Turn On and Restart": "オンにして再起動",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "この iPhone はすぐに再起動します。ロックを解除したら、表示される通知で「オンにする」をタップしてください。iOS がこれを許可するのは、iPhone にパスコードが設定されていない場合だけです。",
    "Developer Mode is already on.": "デベロッパモードはすでにオンです。",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "デベロッパモードが「設定 › プライバシーとセキュリティ」の下のほうに表示されるようになりました。そこでオンにすると、iOS が再起動して完了します。",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "デベロッパモードがオンになるよう設定しました。この iPhone は今から再起動します。ロックを解除したら「オンにする」をタップしてください。",
    "An install is already running. Wait for it to finish, then try again.":
        "インストールがすでに実行中です。終わるまで待ってから、もう一度お試しください。",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "ここからデベロッパモードをオンにできるのは、この iPhone にパスコードが設定されていない場合だけです。「設定にデベロッパモードを表示」をタップして、そこでオンにしてください。",
    "This iPhone didn't take the Developer Mode request: %@":
        "この iPhone はデベロッパモードの要求を受け付けませんでした：%@",

    // MARK: - Release channels & downloads

    "Stable": "安定版",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "%@ のバージョン",
    "Latest": "最新",
    "Latest (%@)": "最新（%@）",
    "Couldn't load the other versions: %@": "他のバージョンを読み込めませんでした：%@",
    "Try again": "再試行",

    "couldn't find the IPA in the %@ %@ release":
        "%@ チャンネルの %@ リリースに IPA が見つかりませんでした",
    "%@ has no %@ release right now": "%@ には現在 %@ リリースがありません",
    "bad asset URL": "ダウンロードリソースの URL が不正です",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "このネットワークからのアクセスが GitHub によりレート制限されています。ブロックされているわけではなく、制限は自動的に解除されます。%@ 後に再度お試しください。",
    "GitHub answered HTTP %d%@": "GitHub の応答：HTTP %d%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub は現在 %@ を提供していません。リポジトリが削除、移動、または非公開にされたため、ダウンロードできるものがありません。この iPhone やネットワークに問題はありません。",
    "couldn't reach GitHub: %@": "GitHub に接続できませんでした：%@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "GitHub の応答がリリース情報ではありませんでした（%@）。このネットワーク上の何かが内容を置き換えている可能性があります。",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "%@ としてダウンロードされたものは IPA ではありません。このネットワーク上の何かがページを返したか、転送が途中で中断された可能性があります。",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "そのリンクの応答は HTTP %d でした。直接ダウンロードできるリンクではないか、サインインが必要です。",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "GitHub には今、ダウンロードできる %1$@ の %2$@ ブランチのビルドがありません。",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "GitHub のビルドを中継する nightly.link 経由で %@ をダウンロードできませんでした: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "届いた %@ のビルドは GitHub が記録したファイルではないため、インストールしません。しばらくしてからもう一度お試しください。",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "二段階認証がキャンセルされました。",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID またはパスワードが正しくありません。Apple アカウントのメールアドレスとパスワードを確認してから、再度お試しください。",
    "Apple ID sign-in failed on %@. Error: %@":
        "%@ での Apple ID サインインに失敗しました。エラー：%@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "%@ での Apple ID サインインに失敗しました。%@ 経由のエラー：%@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update iLoader X.":
        "Apple のサインインサーバーがリクエストを拒否しました（HTTP 503）。パスワードや anisette サーバーの問題ではないため、別のサーバーを試しても解決しません。しばらくしてから再度お試しいただくか、iLoader X をアップデートしてください。",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "「%@」は Apple の Android ライブラリで anisette データを作成しており、Apple は現在、パスワードとコードの入力後にこれらのサーバー経由のサインインの完了を拒否しています（エラー -80046）。「設定 › Anisette サーバー」で「自動」または「SideStore (New)」などの Mac サーバーを選んでください。",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a iLoader X update.":
        "Apple がサインインの完了を拒否しました（エラー -80046）。これまで受け付けていた Mac の anisette サーバーを経由しても同じでした。しばらくしてから再度お試しいただくか、iLoader X のアップデートを確認してください。",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple が「%@」経由のサインインの完了を拒否しました（エラー -80046）。現在は macOS ライブラリを使う anisette サーバー経由のサインインしか受け付けません。「設定 › Anisette サーバー」で「自動」または「SideStore (New)」などの Mac サーバーを選んでください。",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple はこのサインインに SMS や電話でコードを送らないため、Apple デバイスに送信しました。",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple は Apple デバイスへのコード送信を確認しませんでした。コードが届いた場合は入力し、届いていない場合は別の方法をお試しください。",
    "iLoader X can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "この iPhone はインターネットに接続されていますが、iLoader X は Apple のサインインサーバー（gsa.apple.com）に接続できません。ファイアウォール、DNS フィルタや広告ブロッカー、スクリーンタイムのコンテンツ制限、または別の VPN App が接続を妨げています。それをオフにするか別のネットワークを試してから、もう一度お試しください。",
    "iLoader X can't reach Apple: Cellular Data is turned off for it. Turn iLoader X on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "iLoader X が Apple に接続できません。この App のモバイルデータ通信がオフになっています。「設定 › モバイル通信」で iLoader X をオンにするか、インターネットに接続できる Wi-Fi に接続してから、もう一度お試しください。",
    "iLoader X can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › iLoader X › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "iLoader X が Apple に接続できません。iOS がこの App の Wi-Fi 使用を許可していません。「設定 › アプリ › iLoader X › ワイヤレスデータ」で「WLAN とモバイルデータ通信」を選んでから、もう一度お試しください。",
    "iLoader X can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "iLoader X が Apple に接続できません。すべての通信を経由させる設定の VPN が切断されているため、iOS が通信を止めています。その VPN を再接続するか、キルスイッチやオンデマンド接続をオフにしてから、もう一度お試しください。",
    "iLoader X can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "iLoader X が Apple に接続できません。この iPhone はインターネットに接続されていません。Wi-Fi に接続するかモバイルデータ通信をオンにしてから、もう一度お試しください。",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple がこの Apple ID またはネットワークからのサインインを一時的に制限しています（HTTP 429）。別のサーバーを試しても解決せず、試すたびに待ち時間が延びる可能性があるため、しばらく時間をおいてから再度サインインしてください。",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple はパスワードを確認する前にこのサインインを拒否しました（エラー -20970）。Apple ID のメールアドレスに入力ミスがないか確認してください。正しい場合、原因は Apple 側にある可能性が高く、パスワードを変更したり何度も試したりしても解決しません。試行回数が多すぎるとアカウントがロックされることがあります。しばらくしてから再度お試しください。",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "パスワードが正しいことが確かな場合は、Apple がサインインの試行を制限している可能性があります。しばらく時間をおいてから再度お試しください。",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "セキュリティ上の理由により、Apple はこの Apple アカウントをロックしました（エラー -20209）。ロックが解除されるまで、サインインはすべて失敗します。iforgot.apple.com でパスワードをリセットしてから、新しいパスワードでもう一度サインインしてください。",
    "the anisette server": "anisette サーバー",
    "all %d anisette servers": "%d 個すべての anisette サーバー",
    "%d anisette servers (%d skipped)": "%d 個の anisette サーバー（%d 個はスキップ）",
    "Not signed in.": "サインインしていません。",
    "No SideStore IPA downloaded.": "SideStore の IPA がダウンロードされていません。",
    "Signing failed: %@": "署名に失敗しました：%@",
    "No signed bundle to install.": "インストールできる署名済みのバンドルがありません。",
    "Device link dropped — reconnect.":
        "デバイスとの接続が切断されました。再接続してください。",
    "Pairing didn't finish — no pairing file yet.":
        "ペアリングが完了していません。まだペアリングファイルがありません。",
    "Pairing file missing — pairing must run first.":
        "ペアリングファイルがありません。先にペアリングを行う必要があります。",
    "Pairing file missing — generate it first.":
        "ペアリングファイルがありません。先に生成してください。",
    "No pairing file yet — tap “Generate pairing file” first.":
        "まだペアリングファイルがありません。先に「ペアリングファイルを生成」をタップしてください。",
    "%@ isn't installed yet — install must run first.":
        "%@ はまだインストールされていません。先にインストールを行う必要があります。",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ は有効な IPA ではありません。ダウンロード元がエラーページを返したか、コピーが途中で中断された可能性があります。差し替えてから、もう一度「インストール」をタップしてください。",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ は IPA ではありません。.ipa ファイル自体を選択してください。問題なさそうに見える場合は、ダウンロード時にエラーページが保存されたか、途中で中断された可能性があります。",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "まだ IPA がインポートされていません。「.ipa をインポート」をタップして選択してください。",
    "Couldn't import %@: %@": "%@ をインポートできませんでした：%@",
    "That isn't a link iLoader X can download. Paste the whole https:// address the .ipa downloads from.":
        "iLoader X がダウンロードできるリンクではありません。.ipa のダウンロード元となる https:// で始まる完全なアドレスを貼り付けてください。",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "そのリンクは IPA を返しませんでした。ファイル自体を直接ダウンロードできるリンクである必要があります。.ipa へのリンクを掲載しているだけのページや、先にサインインを求めるページは、ここでは単なる Web ページとして扱われます。",
    "Couldn't download that link: %@": "そのリンクをダウンロードできませんでした：%@",
    "there's nothing to download for a custom IPA — import one first":
        "カスタム IPA にはダウンロードする内容がありません。先にインポートしてください",
    "your app": "お使いのアプリ",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). iLoader X couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple はこの Apple ID に署名用証明書を発行しません。既に証明書が存在するか、発行のリクエストが処理中であると報告されています（エラー 7460）。iLoader X は既存の証明書を再利用できなかったため、それを置き換えずに処理を停止しました。上記の手順をご覧ください。",
    " (UDID %@)": "（UDID %@）",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "この iPhone%@ を Apple ID の Developer チームに登録できなかったため、Apple はプロビジョニングプロファイルを発行しません。%@ — 上記の手順をご覧ください。",
    "Then come back here — this continues automatically.": "その後こちらに戻ってください。続きは自動的に進みます。",
    "Import an .ipa first": "先に .ipa をインポートしてください",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "上の「.ipa をインポート」をタップしてファイルを選択してください。iCloud Drive や USB ドライブなど、「ファイル」アプリからアクセスできる場所であればどこでも構いません。",
    "Or paste a direct download link under that button, and iLoader X fetches the .ipa itself.":
        "または、そのボタンの下にダウンロードリンクを直接貼り付ければ、iLoader X が自動的に .ipa を取得します。",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick iLoader X — that hands the file over without the picker.":
        "または「ファイル」アプリを開き、.ipa を長押しして「共有」をタップし、iLoader X を選択してください。ファイル選択画面を経由せずに渡せます。",
    "Or copy it into Files › On My iPhone › iLoader X, where iLoader X also finds it.":
        "あるいは「ファイル › このiPhone内 › iLoader X」にコピーしておいても、iLoader X が見つけられます。",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "GitHub がブロックされている環境では、この方法が有効です。別のデバイスで IPA を取得し、こちらに持ってきてインストールしてください。",
    "Bring the .ipa yourself": ".ipa を自分で用意する",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "GitHub リポジトリがオフラインの間、%@ はダウンロードできません。ほかのアプリは通常どおりインストールできます。",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › iLoader X.":
        "それでもインストールするには、信頼できる入手先から .ipa を入手し、名前を %@ にして「ファイル › このiPhone内 › iLoader X」にコピーしてください。",
    "Then tap Install again — iLoader X uses your file instead of downloading one.":
        "その後、もう一度「インストール」をタップしてください。iLoader X はダウンロードの代わりにそのファイルを使います。",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "下の「.ipa を入手」をタップしてファイルを保存するか、別のデバイスでダウンロードしてこちらに移してください。",
    "Back in iLoader X, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. iLoader X recognizes %@ and sets it up just like its own download.":
        "iLoader X に戻り、「インストール」で「カスタム .ipa」を選んでから「.ipa をインポート」をタップし、ファイルを選択してください。iLoader X は %@ を認識し、自分でダウンロードした場合と同じように設定します。",
    "Get the .ipa": ".ipa を入手",
    "That code didn't match": "コードが一致しません",
    "Tap “Pair with iLoader X” again for a new code.":
        "もう一度「iLoader X とペアリング」をタップすると、新しいコードが表示されます。",
    "In Settings, tap “Pair with iLoader X” again.":
        "「設定」で、もう一度「iLoader X とペアリング」をタップしてください。",
    "Type the new 6-digit code iLoader X shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "iLoader X に表示される新しい 6 桁のコードを入力してください。iPhone のパスコードではありません。前のコードは使えなくなっています。",
    "Pair this iPhone in Settings": "「設定」でこの iPhone をペアリング",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "「設定」アプリを開き、「プライバシーとセキュリティ › デベロッパモード」に進んでください。",
    "Tap “Pair with iLoader X”.": "「iLoader X とペアリング」をタップしてください。",
    "Enter your iPhone’s passcode if it asks for it.": "パスコードの入力を求められた場合は、iPhone のパスコードを入力してください。",
    "Come back to iLoader X, read the code it shows you, then type that same code into the prompt in Settings.":
        "iLoader X に戻り、表示されているコードを確認したら、同じコードを「設定」のダイアログに入力してください。",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to iLoader X to read it.":
        "画面上部に表示されるコードを「設定」のダイアログに入力してください。表示されない場合は、iLoader X に戻ってコードを確認してください。",
    "Allow notifications when iLoader X asks: that's how the pairing code reaches you in Settings.":
        "iLoader X から求められたら通知を許可してください。ペアリングコードは通知で「設定」の上に表示されます。",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with iLoader X":
        "プライバシーとセキュリティ › デベロッパモード › iLoader X とペアリング",
    "Paired": "ペアリング完了",
    "Tap to return to iLoader X.": "タップして iLoader X に戻ります。",

    // The install's progress outside the app
    "Installing %@": "%@ をインストール中",
    "Paused": "一時停止中",
    "Open iLoader X to finish the install.":
        "インストールを完了するには iLoader X を開いてください。",
    "Check the App IDs it needs, then tap Install.":
        "必要な App ID を確認してから「インストール」をタップしてください。",
    "Tap Trust": "「信頼」をタップ",
    "Unlock this iPhone and tap Trust when it asks.":
        "この iPhone のロックを解除し、確認されたら「信頼」をタップしてください。",

    "A signing certificate already exists": "既に署名用証明書が存在します",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple からエラー 7460 が返されました。この Apple ID には既に iOS 開発用証明書が存在するか、発行のリクエストが処理中です。",
    "iLoader X couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "iLoader X はその証明書を再利用できませんでした。これは、証明書が他の場所（別のデバイスの AltStore、SideStore、Sideloadly、Xcode など）で発行された場合に起こります。必要な秘密鍵がこの iPhone にないためです。",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "上の「失効させて再試行」を使うか、「ツール」タブの「証明書」を開いて「証明書を読み込む」をタップし、そこで失効させてください。",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "証明書の失効は取り消せません。その証明書で署名済みのすべてのアプリが、すべてのデバイスで起動できなくなります。",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "または、上で別の（もしくは予備の）Apple ID でサインインしてから、もう一度「インストール」をタップしてください。",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Apple アカウントのパスワードをリセット",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "セキュリティ上の理由により、Apple はこの Apple アカウントをロックしました。多くの場合、サインインの試行回数が多すぎたことが原因です。ロックが解除されるまでサインインはすべて失敗するため、今「インストール」をもう一度タップしても解決しません。",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "iForgot を開き、この Apple アカウントのメールアドレスを入力して、Apple の手順に従ってロックを解除し、パスワードをリセットしてください。",
    "Back in iLoader X, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "iLoader X に戻り、「設定 › アカウント」を開いて、この Apple ID を左にスワイプし、「編集」をタップして新しいパスワードを入力してください。",
    "Then tap Install again.": "その後、もう一度「インストール」をタップしてください。",
    "Open iForgot": "iForgot を開く",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "所有者の年齢を理由に、Apple はこの Apple アカウントでのデベロッパサービスの利用を許可していません（エラー 1102）。代わりに成人の Apple アカウントでサインインしてください。",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "この Apple ID には使える App ID が残っていません（エラー 9120）。無料の Apple ID で登録できるのは週に 10 個までで、それぞれ 7 日間カウントされます。いくつか期限切れになるのを待つか、別の Apple ID でサインインしてください。",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "この iPhone には、無料の Apple ID で署名されたアプリがすでに iOS の上限である 3 つあります（期限切れのものも含みます）。いずれかを削除してから、もう一度お試しください。",
    "This Apple Account can't sign apps": "この Apple アカウントではアプリに署名できません",
    "Apple only lets adults use the developer services iLoader X signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "iLoader X がアプリの署名に使うデベロッパサービスを Apple は成人にしか許可しておらず、この Apple アカウントは未成年のものだと報告しています（エラー 1102）。",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "代わりに成人の Apple アカウントでサインインしてください：「設定 › アカウント」を開いて追加します。",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "メールアドレスの確認が済むまで、Apple はこの Apple アカウントでのデベロッパサービスの利用を許可しません（エラー 2160）。account.apple.com で確認してから、もう一度お試しください。",
    "Verify your Apple Account's email":
        "Apple アカウントのメールアドレスを確認",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "メールアドレスの確認が済むまで、Apple はこの Apple アカウントでのアプリへの署名を許可しません（エラー 2160）。サインインし直しても、別の anisette サーバーを使っても変わりません。",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "この Apple アカウントで account.apple.com にサインインし、Apple に求められたらメールアドレスを確認してください。確認コードまたはリンクはそのアドレスに届くので、迷惑メールフォルダも確認してください。",
    "Open Apple Account":
        "Apple アカウントを開く",
    "No App IDs left this week": "今週使える App ID がありません",
    "Every app iLoader X signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "iLoader X が署名するアプリには、それぞれ App ID が必要です（拡張機能はアプリの App ID を共有します）。無料の Apple ID で登録できるのは週に 10 個までで、それぞれ 7 日間カウントされます。",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "期限前に削除することはできません。いくつか期限切れになったら、もう一度「インストール」をタップしてください。",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "または、「設定 › アカウント」で別の（もしくは予備の）Apple ID でサインインしてから、もう一度「インストール」をタップしてください。",
    "Three sideloaded apps already": "サイドロード済みアプリがすでに 3 つあります",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS では、無料の Apple ID で署名されたアプリは 1 台の iPhone に同時に 3 つまでしかインストールできず、4 つ目が拒否されました。",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "期限切れのアプリも数に含まれます。不要になったアプリをホーム画面から削除してください。",

    // Guide: import a pairing file

    "Import a pairing file": "ペアリングファイルをインポート",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ は、iPhone が自分自身とペアリングできるようになった最初のバージョンです。それ以前のバージョンでは、ペアリングファイルをパソコンで作成する必要があります。",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Mac、Windows パソコン、または Linux マシンにこの iPhone を接続し、そのコンピュータを信頼したうえで、jitterbugpair（または「pymobiledevice3 lockdown pair」）を実行してください。",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "生成されたファイル（.mobiledevicepairing または .plist）を、AirDrop、iCloud Drive、またはケーブルでこの iPhone に転送してください。",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "こちらに戻り、「ペアリングファイルをインポート」をタップして選択してください。それ以降の流れは iOS %@ と同じです。",
    "Get jitterbugpair": "jitterbugpair を入手",
    "Get idevice_pair": "idevice_pair を入手",
    "Make a remote pairing file": "「Remote pairing」ファイルを作成",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "こちらに戻り、「ペアリングファイル」カードの「置き換え」をタップして、そのファイルを選択してください。",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Mac、Windows パソコン、または Linux マシンで idevice_pair を開き、この iPhone を接続して、求められたら「信頼」をタップしてください。この iPhone を選び、「Remote pairing」を選んで「Create」をクリックし、完了するまで iPhone のロックを解除したままにしてください。",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "「Save to file…」をクリックし、そのファイルを AirDrop、iCloud Drive、またはケーブルでこの iPhone に転送してください。iLoader から書き出したペアリングファイルも使えます。",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "既に証明書が存在します",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple はこの Apple ID に 2 つ目の署名用証明書を発行しません。既存の証明書を失効させればインストールを続行できますが、この操作は取り消せません。",
    "Loading certificates": "証明書を読み込み中",
    "Revoke and retry": "失効させて再試行",
    "Which certificate should be revoked?": "どの証明書を失効させますか？",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple はこの Apple ID に証明書があると報告していますが、一覧には表示されませんでした。発行リクエストがまだ処理中の可能性があります。数分待ってから、もう一度「インストール」をタップしてください。",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "選択した証明書で署名済みのすべてのアプリが、AltStore、SideStore、パソコンでインストールしたものも含め、すべてのデバイスで起動できなくなります。この操作は取り消せません。失効後、インストールは自動的に再試行されます。",
    " (expired)": "（期限切れ）",
    " (signed iLoader X)": "（iLoader X の署名に使用）",
    "Revoking the certificate iLoader X itself is signed with stops it from opening too, until it's installed again.":
        "iLoader X 自体の署名に使われている証明書を失効させると、再インストールするまで iLoader X も開けなくなります。",

    "Couldn't register this device": "このデバイスを登録できませんでした",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "この Apple ID は登録デバイス数の上限に達しています。無料アカウントでは年間に登録できるデバイス数がわずかで、年が切り替わるまで古いデバイスを削除することもできません。",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "最も簡単な解決方法は、上の入力欄に別の（もしくは予備の）Apple ID を入力し、もう一度「インストール」をタップすることです。",
    "iLoader X couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "iLoader X はこの iPhone を Apple ID の Developer チームに自動で追加できませんでした。もう一度「インストール」をタップすると成功することがよくあります。Apple の開発者向けサービスが一時的に利用できないことがあるためです。",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "それでも失敗する場合は、手動でデバイスを追加してください。UDID は次のとおりです：",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "それを Apple Developer サイトの「Register a Device」フォームに貼り付けてください（有料の Apple Developer アカウントが必要です）。その後、もう一度「インストール」をタップしてください。",
    "Open device list": "デバイス一覧を開く",

    "Last step: trust %@": "最後の手順：%@ を信頼",
    "Open Settings › General › VPN & Device Management.":
        "「設定 › 一般 › VPN とデバイス管理」を開いてください。",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "「デベロッパ App」の下にある自分の Apple ID をタップし、「信頼」をタップしてください。",
    "Open %@ from your Home Screen — you're done.":
        "ホーム画面から %@ を開けば完了です。",

    "Import the certificate into LiveContainer": "証明書を LiveContainer にインポート",
    "Open LiveContainer from your Home Screen.": "ホーム画面から LiveContainer を開いてください。",
    "Tap the Settings tab.": "「Settings」タブをタップしてください。",
    "Tap “Import Certificate From SideStore”.":
        "「Import Certificate From SideStore」をタップしてください。",
    "Wrong device IP": "デバイス IP が正しくありません",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "LocalDevVPN のアドレスを変更している場合は、その Device IP をここにコピーしてください。末尾に /32 が付いていれば、そのまま含めて構いません。",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Set up someone else's iPhone": "他の人の iPhone をセットアップ",
    "Same Wi-Fi network": "同じ Wi-Fi ネットワーク",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "ペアリングしたのはこの iPhone でした。相手の iPhone の「設定」からペアリングしてください。この iPhone にインストールするには「インストール」タブを使用してください。",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Wi-Fi がオフになっています。この機能を使うには、両方の iPhone が同じ Wi-Fi ネットワークに接続されている必要があります。",
    "Pair with their iPhone": "相手の iPhone とペアリング",
    "No pair record for their iPhone.": "相手の iPhone のペアリングレコードがありません。",
    "The link to their iPhone dropped. Start again.": "相手の iPhone との接続が切断されました。最初からやり直してください。",
    "Apple ID to sign with": "署名に使用する Apple ID",
    "Enter the Apple ID to sign with, and its password.": "署名に使用する Apple ID とそのパスワードを入力してください。",
    "Clear their details": "入力した情報を消去",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "この iPhone はまだ相手の iPhone とペアリングされています。消去するとこのペアリングも削除されます。",
    "Couldn't download the latest iLoader X release: %@": "iLoader X の最新リリースをダウンロードできませんでした：%@",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "ダウンロードされたファイルが IPA ではありませんでした。GitHub がエラーページを返している可能性があります。しばらくしてからもう一度お試しください。",
    "No iLoader X IPA downloaded.": "iLoader X の IPA がダウンロードされていません。",
    "Start the install": "インストールを開始",
    "Install on their iPhone": "相手の iPhone にインストール",
    "%d%% downloaded": "%d%% ダウンロード済み",
    "%d%% uploaded": "%d%% アップロード済み",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple がこの Apple ID の開発者チームに相手の iPhone を登録できなかったため、プロビジョニングプロファイルが発行されません。%@",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple がこの Apple ID の署名証明書を発行しません。すでに証明書が存在すると報告されています（エラー 7460）。まず既存の証明書を失効させる必要があります。「設定」>「アカウント」に保存されている Apple ID の場合は「証明書」ツールで、それ以外の場合は developer.apple.com にその Apple ID でサインインして失効させてください。",
    "Waiting for them to pair in Settings…":
        "相手が「設定」でペアリングするのを待っています…",
    "Waiting for them to enter the code…":
        "相手がコードを入力するのを待っています…",
    "Pair their iPhone in Settings":
        "「設定」で相手の iPhone をペアリング",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "相手の iPhone には何も表示されません。ペアリングはその iPhone の「設定」から始めます。",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "相手の iPhone で「設定 › プライバシーとセキュリティ › デベロッパモード」を開いてください。",
    "Tap “Pair with %@”.":
        "「%@ とペアリング」をタップしてください。",
    "Enter their iPhone’s passcode if it asks for it.":
        "パスコードの入力を求められた場合は、相手の iPhone のパスコードを入力してください。",
    "Type the code that appears here into the prompt on their iPhone.":
        "ここに表示されるコードを、相手の iPhone のダイアログに入力してください。",
    "Type this into the prompt on their iPhone.":
        "この番号を相手の iPhone のダイアログに入力してください。",
    "iLoader X is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen iLoader X, then try again.":
        "iLoader X はすでに iPhone とのペアリングを待っています（「インストール」タブ、「ペアリング」画面、またはここでの前回の試行によるもの）。そのペアリングを完了するか、iLoader X を閉じて開き直してから、もう一度お試しください。",
    "Pairing with their iPhone didn't finish: %@":
        "相手の iPhone とのペアリングが完了しませんでした：%@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "%@ の相手の iPhone が接続を拒否しました。デベロッパモードが有効なときだけ接続を受け付け、再起動のたびに iOS が確認を求めます。相手の iPhone で「設定 › プライバシーとセキュリティ › デベロッパモード」を有効にしてから、もう一度お試しください。",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for iLoader X in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "%@ の相手の iPhone に接続できませんでした。両方の iPhone が同じ Wi-Fi ネットワークに接続されていること、この iPhone の「設定」で iLoader X のローカルネットワークがオンになっていることを確認してください。ゲストネットワークや公共のネットワークでは、デバイス同士の通信が遮断されることがよくあります。",
    "The link to their iPhone didn't come up: %@":
        "相手の iPhone との接続を確立できませんでした：%@",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "相手の iPhone で「設定」>「一般」>「VPN とデバイス管理」を開きます。",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "「デベロッパ App」の下にある Apple ID をタップし、「信頼」をタップします。",

    // MARK: - About

    "About": "このアプリについて",
    "Version %@ (%@)": "バージョン %@（%@）",
    "iLoader X installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "iLoader X は、パソコンを使わずに SideStore と LiveContainer を iPhone に直接インストールします。",

    "Links": "リンク",
    "Source code": "ソースコード",
    "Support the project": "プロジェクトを支援",
    "Crypto": "暗号資産",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Bitcoin・Ethereum・Solana の寄付用ウォレット。",
    "Crypto donations": "暗号資産での寄付",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if iLoader X has helped you.":
        "寄付は完全に任意です。何かを購入したり、機能が解放されたり、見返りがあったりするものではありません。iLoader X が役に立ったときに感謝を伝えるための手段です。",
    "Coin": "通貨",
    "Network: %@": "ネットワーク：%@",
    "QR code for the %@ address": "%@ アドレスの QR コード",
    "Copied": "コピーしました",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "各通貨は表示されたネットワークでのみ送金してください。別のネットワークで送金した暗号資産は取り戻せません。",

    "Special thanks": "特別な感謝",
    "For idevice, the library iLoader X talks to your iPhone through. None of this exists without it.":
        "idevice に感謝します。iLoader X はこのライブラリを通じて iPhone と通信しています。これがなければ何も成り立ちません。",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "これまでのご支援と、そのおかげで発見・修正できたバグに感謝します。",
    "For the Japanese translation.": "日本語への翻訳に感謝します。",
    "For the Korean translation.": "韓国語への翻訳に感謝します。",
    "For the Turkish translation.": "トルコ語への翻訳に感謝します。",

    "Built with": "使用しているオープンソース",
    "The open source work this app is built on:": "このアプリの基盤となっているオープンソースの成果：",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "ペアリング、トンネル、インストール本体。jkcoxson 開発、MIT ライセンス。",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Apple ID サインイン、証明書、デバイス上での署名。nab138 開発、MIT ライセンス。",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "isideload が各アプリの署名に使うコード署名ツール。Dadoum 開発、LGPL-2.1 ライセンス。",
    "The sideloading app this installs for you.":
        "このアプリがインストールするサイドロード用アプリです。",
    "Runs sideloaded apps without spending an app slot on each one.":
        "アプリごとにスロットを消費することなく、サイドロードしたアプリを実行します。",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "位置情報の偽装に使用する Developer Disk Image をマウントします。doronz88 によりミラーされています。",

    "Where to get it": "入手先について",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "公式のインストールページとリポジトリにあるビルドのみが本物です。誰でもソースコードを fork し、認証情報を盗むコードを仕込んで、同じ名前とアイコンで配布することができます。そのため、他所から入手したコピーに Apple ID を入力しないでください。",
    "Install page": "インストールページ",
    "Terms": "利用規約",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ には iOS %@ 以降が必要です。この iPhone は iOS %@ です。",
    "Open Madeira from your Home Screen.": "ホーム画面から Madeira を開いてください。",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: iLoader X already put the file there, so tap “Continue”.":
        "初期設定の「Set up JIT」で「In-app with pairing file」を選んでください。ファイルは iLoader X がすでに入れてあるので、「Continue」をタップします。",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "初期設定の「Set up JIT」で、この iPhone で JIT を使う方法を選んでください。",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "署名の有効期間は7日間です。期限が切れる前に、このアプリの「ツール › サイドロード済みアプリ」で更新してください。",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "このペアリングファイルには、%@ が読み取れる唯一の形式である RPPairing レコードがありません。",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Windows 向け PC ゲームを iPhone で動かします。Will Faust 開発、GPL-3.0 ライセンス。",

    // MARK: - App ID cost

    "App IDs for this app": "このアプリの App ID",
    "Cost": "使用数",
    "Left now": "現在の残り",
    "Left after": "インストール後",
    "New App IDs": "新しい App ID",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "この Apple ID には App ID が足りません。このアプリには %d 個必要ですが、残りは %d 個です。それぞれ 7 日間カウントされるので、期限切れを待つか、別の Apple ID でサインインしてください。",
    "The next one frees up on %@.": "次の 1 個は %@ に空きます。",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "このアプリに必要な App ID はすべて Apple ID に登録済みなので、インストールしても消費しません。",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "署名すると、アプリに App ID が 1 個登録され、拡張機能もそれを共有します。7 日間カウントされます。",
    "This Apple ID can register %d a week.": "この Apple ID で登録できるのは週に %d 個までです。",

    // MARK: - Links (iloaderx://install, iloaderx://pairingFile)

    "Install from a link?": "リンクからインストールしますか？",
    "Download and install": "ダウンロードしてインストール",
    "iLoader X will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "iLoader X はこの .ipa をダウンロードし、あなたの Apple ID で署名してインストールします。リンクの出どころを信頼できる場合のみ続けてください。",
    "It replaces %@, the custom .ipa you have now.": "現在のカスタム .ipa（%@）は置き換えられます。",
    "Use SideStore's pairing file?": "SideStore のペアリングファイルを使いますか？",
    "Import this pairing file?": "このペアリングファイルをインポートしますか？",
    "Import": "インポート",
    "SideStore sent back the pairing file it has. iLoader X will connect to this iPhone with it.":
        "SideStore が保持しているペアリングファイルを送り返しました。iLoader X はこれを使ってこの iPhone に接続します。",
    "A link sent iLoader X a pairing file. Only import it if you asked for one: iLoader X will connect to this iPhone with it.":
        "リンクから iLoader X にペアリングファイルが送られてきました。自分で要求した場合のみインポートしてください。iLoader X はこれを使ってこの iPhone に接続します。",
    "It replaces %@.": "%@ は置き換えられます。",
    "It replaces the pairing file in use now.": "現在使用中のペアリングファイルは置き換えられます。",
    "Get it from SideStore": "SideStore から取得",
    "SideStore opens and sends back the pairing file it has.": "SideStore が開き、保持しているペアリングファイルを送り返します。",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "この iPhone には SideStore がインストールされていないため、ペアリングファイルを取得できません。",
    "iLoader X takes the pairing file LiveContainer's built-in SideStore has.":
        "LiveContainer 内蔵の SideStore が保持しているペアリングファイルを、iLoader X が読み込みます。",
    "This is the pairing file LiveContainer's built-in SideStore has. iLoader X will connect to this iPhone with it.":
        "これは LiveContainer 内蔵の SideStore が保持しているペアリングファイルです。iLoader X はこれを使ってこの iPhone に接続します。",
    "In LiveContainer's Multitask Mode, iLoader X can't open the built-in SideStore's files. Open iLoader X in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "LiveContainer のマルチタスクモードでは、iLoader X は内蔵の SideStore のファイルを開けません。マルチタスクモードを使わずに LiveContainer で iLoader X を開いてからもう一度試すか、「ペアリングファイルをインポート」をタップしてパソコンで作成したファイルを選択してください。",
    "Inside LiveContainer, SideStore can't send its pairing file back to iLoader X, and LiveContainer's built-in SideStore has none that iLoader X can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "LiveContainer の中では、SideStore はペアリングファイルを iLoader X に送り返せません。また、LiveContainer 内蔵の SideStore には iLoader X が使えるペアリングファイルがありません。「ペアリングファイルをインポート」をタップしてパソコンで作成したファイルを選択するか、先に SideStore にペアリングファイルをインポートしてから、ここでもう一度試してください。",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "このインストールリンクには .ipa が含まれていません。?url= の後に .ipa のダウンロード元の https:// アドレスが必要です。",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "このリンクにはペアリングファイルが含まれているはずですが、内容を読み取れません。",
    "That link carries a file, but it isn't a pairing file.": "このリンクにはファイルが含まれていますが、ペアリングファイルではありません。",

    // MARK: - Report a problem

    "Report a problem": "問題を報告",
    "Report this problem": "この問題を報告",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "アプリの情報、ログ、クラッシュログを添えて GitHub に Issue を作成します。",
    "What happened?": "何が起きましたか？",
    "What were you doing, and what went wrong?": "何をしていて、何がうまくいきませんでしたか？",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "何をタップしたか、何が起きると思ったか、実際に何が起きたかを書いてください。英語が望ましいですが、どの言語でも構いません。",
    "Included": "含まれる内容",
    "Device": "デバイス",
    "App": "アプリ",
    "Stopped at": "停止したステップ",
    "not connected": "未接続",
    "none": "なし",
    "made on this iPhone": "この iPhone で作成",
    "Runs inside LiveContainer": "LiveContainer 内で実行",
    "on": "オン",
    "off": "オフ",
    "unknown": "不明",
    "yes": "はい",
    "no": "いいえ",
    "latest": "最新",
    "custom server": "カスタムサーバー",
    "Auto, starts with %@": "自動、%@ から開始",
    "Error": "エラー",
    "Activity log": "アクティビティログ",
    "%d lines": "%d 行",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Apple ID、デバイス名、シリアル番号、キーは先にログから取り除かれます。",
    "Crash logs": "クラッシュログ",
    "Looking for crash logs …": "クラッシュログを探しています …",
    "Look for crash logs on this iPhone": "この iPhone のクラッシュログを探す",
    "Look again": "もう一度探す",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "過去 %d 日間に SideStore、LiveContainer、Madeira のクラッシュログはありません。",
    "Open a GitHub issue": "GitHub で Issue を作成",
    "Share the report": "レポートを共有",
    "Preview the report": "レポートをプレビュー",
    "Report": "レポート",
    "The issue opens filled in. When the log is too long for that, iLoader X copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Issue は入力済みの状態で開きます。ログが長すぎて入力しきれないときは iLoader X がログをコピーするので、Issue の末尾に貼り付けてください。レポート全体は %@ にも保存されます。",
    "Files › On My iPhone": "「ファイル」›「この iPhone 内」",
    "Copy the full log": "ログ全体をコピー",
    "Paste the log into the issue": "ログを Issue に貼り付けてください",
    "Open GitHub": "GitHub を開く",
    "The full log is too long to fill in, so iLoader X copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "ログ全体が長すぎて自動で入力できないため、iLoader X がコピーしました。GitHub でテキストの末尾をタップし、「ペースト」を選んでから Issue を送信してください。",
    "Describe the problem above first.": "先に上で問題を説明してください。",
    "Couldn't save the report: %@": "レポートを保存できませんでした：%@",

    // MARK: - Official download check

    "Did you download iLoader X from iamgasgass.github.io/iLoaderX?":
        "iLoader X を iamgasgass.github.io/iLoaderX からダウンロードしましたか？",
    "iLoader X is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only iamgasgass.github.io/iLoaderX is official.":
        "iLoader X はオープンソースのため、入力された Apple ID を盗むように改変したコピーを誰でも公開できます。公式は iamgasgass.github.io/iLoaderX だけです。",
    "Yes, from iamgasgass.github.io/iLoaderX":
        "はい、iamgasgass.github.io/iLoaderX から",
    "No, or I'm not sure":
        "いいえ、またはわからない",
    "Don't sign in with this copy":
        "このコピーではサインインしないでください",
    "Copies from anywhere other than iamgasgass.github.io/iLoaderX are unofficial and may have been changed to steal your Apple ID. Delete this one and install iLoader X from iamgasgass.github.io/iLoaderX, then sign in there.":
        "iamgasgass.github.io/iLoaderX 以外から入手したコピーは非公式で、Apple ID を盗むように改変されている可能性があります。このコピーを削除し、iamgasgass.github.io/iLoaderX から iLoader X をインストールしてからサインインしてください。",
    "Open iamgasgass.github.io/iLoaderX":
        "iamgasgass.github.io/iLoaderX を開く",
    "Back":
        "戻る",
    "I understand the risks":
        "リスクを理解しました",
    "Use an unofficial copy?":
        "非公式のコピーを使用しますか？",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "このコピーが改変されている場合、Apple ID とパスワードが第三者に送信される可能性があります。入手元を信頼できる場合のみ続行してください。",

    // MARK: - Side by Side: their address, and the pairing file iLoader X gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for iLoader X in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "%@ の相手の iPhone に接続できませんでした。アドレス（相手の iPhone の「設定」>「Wi-Fi」> ⓘ）、両方の iPhone が同じ Wi-Fi ネットワークに接続されていること、この iPhone の「設定」で iLoader X のローカルネットワークがオンになっていることを確認してください。ゲストネットワークや公共のネットワークでは、デバイス同士の通信が遮断されることがよくあります。",
    "Their iPhone": "相手の iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "相手が iPhone で「信頼しない」をタップしました。最初からやり直し、「信頼」をタップしてもらってください。",
    "Pairs from its Settings": "相手の「設定」からペアリング",
    "Waiting for them to tap Trust…": "相手が「信頼」をタップするのを待っています…",
    "Tap Trust on their iPhone": "相手の iPhone で「信頼」をタップ",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "相手の iPhone で「設定」>「Wi-Fi」>ネットワーク横の ⓘ >「IP アドレス」の順に開きます。",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "相手の iPhone のロックを解除し、表示される確認で「信頼」をタップしてください。",
    "This iPhone is %@, so theirs will look similar.": "この iPhone は %@ です。相手のアドレスもこれに近い形になります。",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "「%@」は IPv4 アドレスではありません。192.168.1.42 のような形式で入力してください。",
    "Do you have the device's IP?": "相手のデバイスの IP アドレスはわかりますか？",
    "Optional": "任意",
    "iLoader X asks their iPhone to pair directly. Needed below iOS 27.":
        "iLoader X が相手の iPhone に直接ペアリングを求めます。iOS 27 より前では必要です。",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "相手の iPhone が自分の「設定」からペアリングします。iOS 27 が必要です。",
    "IP address": "IP アドレス",
    "Their iPhone runs iOS %@. From iOS 26.4 on, iLoader X can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "相手の iPhone は iOS %@ です。iOS 26.4 以降では、相手の iPhone が Wi-Fi 経由で渡すペアリングを iLoader X は使えないため、コンピュータで作ったペアリングファイルが必要です。",
    "Open iLoader X. Its pairing file is already in place.": "iLoader X を開きます。ペアリングファイルはすでに入っています。",
    "Open iLoader X and import a pairing file made on a computer.":
        "iLoader X を開き、コンピュータで作ったペアリングファイルを読み込みます。",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ はこの iPhone 自身のアドレスです。Side by Side は他の人の iPhone にインストールするための機能なので、相手のアドレスを入力してください。この iPhone にインストールするには「インストール」タブを使用してください。",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "相手の iPhone は iOS %@ です。iOS 26.4 以降では、相手の iPhone が Wi-Fi 経由で渡すペアリングを %@ は使えません。iOS 27 なら自分の「設定」からペアリングするので動作します。相手の iPhone をアップデートしてからもう一度お試しください。IP を聞かれたら「いいえ」を選びます。",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "%@ に接続できませんでした：%@",
    "%@ answered HTTP %d":
        "%@ が HTTP %d を返しました",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "%@ のアプリ一覧を読み取れませんでした（%@）。このネットワーク上の何かが内容を置き換えている可能性があります。",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "届いた %@ は %@ に記載されたファイルではないため、インストールしません。しばらくしてからもう一度お試しください。",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ には、%@ の iOS %@ 対応バージョンがありません。",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "ホーム画面から AltStore を開き、お使いの Apple ID でサインインします。",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "パソコンなしでアプリをインストール・更新するには、AltStore の設定で「Set up Remote AltServer」をタップします。ペアリングファイルはすでに入っているので、設定ではペアリングが省かれます。",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "パソコンなしでアプリをインストール・更新するには、AltStore の設定で「Set up Remote AltServer」をタップし、表示される手順に従ってください。",
    "Open AltStore and sign in with the same Apple ID.":
        "AltStore を開き、同じ Apple ID でサインインします。",

    // MARK: - Developer team

    "Free · %@": "無料 · %@",
    "Paid · %@": "有料 · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "この Apple アカウントは %d 個の開発者チームに所属しています。署名に使うチームを選んでください。",
    "Which Team?": "どのチーム？",
    "Signed this copy of iLoader X": "この iLoader X に署名したチーム",
    "A free team's apps last 7 days; a paid team's last a year.": "無料チームで署名したアプリは7日間、有料チームで署名したアプリは1年間使えます。",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "別のチームでインストールしたアプリは置き換えられません。このチームで署名すると、2つ目のコピーがインストールされます。",
    "iLoader X remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "iLoader X はこの Apple ID で選んだチームを記憶します。選び直すには、「設定 › アカウント」を開いて、その Apple ID を左にスワイプし、「チーム」をタップしてください。",
    "No developer team was picked, so the sign-in stopped.": "開発者チームが選ばれなかったため、サインインを中止しました。",
    "Your Apple Account is on more than one developer team. Open iLoader X and pick the one that signs.":
        "Apple アカウントが複数の開発者チームに所属しています。iLoader X を開いて、署名に使うチームを選んでください。",
    "Pick the team again?": "チームを選び直しますか？",
    "Pick Again": "選び直す",
    "The next sign-in with “%@” asks which developer team signs.": "次回「%@」でサインインするときに、署名に使う開発者チームを確認します。",
    "iLoader X is a fork of it, with its own name, bundle ID and icon.":
        "iLoader X はそのフォークで、独自の名前、バンドル ID、アイコンを持っています。",
    "App Icon":
        "Appアイコン",
    "Couldn't change the icon: %@":
        "アイコンを変更できませんでした: %@",
    "Each icon has Dark and Tinted versions, which iOS uses with the Home Screen's appearance.":
        "各アイコンにはダークと色合いのバージョンがあり、iOS がホーム画面の外観に合わせて使い分けます。",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: iLoader X has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into iLoader X first.":
        "%@ を更新できません。iLoader X に署名し直すための IPA がありません。インストール元のアプリで更新するか、先にその .ipa を iLoader X に読み込んでください。",
    "%@ is installed.":
        "%@ をインストールしました。",
    "Apple is asking you to finish signing in. Continue in iLoader X to answer it.":
        "Apple がサインインの完了を求めています。iLoader X で続けて応答してください。",
    "LocalDevVPN is connected.":
        "LocalDevVPN は接続されています。",
    "LocalDevVPN isn't connected. Continue in iLoader X to connect it.":
        "LocalDevVPN が接続されていません。接続するには iLoader X で続けてください。",
    "No route is playing.":
        "再生中のルートはありません。",
    "Open iLoader X and accept its terms first.":
        "先に iLoader X を開いて、利用規約に同意してください。",
    "Hand over iLoader X's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "iLoader X のペアリングファイルを渡しますか？これを持つ人は、この iPhone に App をインストールし、そのデータを読み取り、デバッグできます。渡す先を信頼できる場合のみ続けてください。",
    "Pick where the route starts, or set a location first.":
        "ルートの出発地点を選ぶか、先に位置情報を設定してください。",
    "Route started: %@, about %@.":
        "ルートを開始しました: %@、約 %@。",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "その場所には座標がありません。地図で選ぶか、住所を入力してください。",
    "The install didn't start. Open iLoader X to see why.":
        "インストールが開始されませんでした。iLoader X を開いて理由を確認してください。",

    // MARK: - Sources

    "Suggested":
        "おすすめ",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "SideStore または AltStore のソース、または .json ソースファイルのリンクを貼り付けてください。アプリ、アップデート、リリースノートがここに表示されます。",

    "Sources":
        "ソース",
    "Add a source":
        "ソースを追加",
    "Add":
        "追加",
    "Apps":
        "アプリ",
    "Updates":
        "アップデート",
    "Update":
        "アップデート",
    "Your sources":
        "追加したソース",
    "Check for updates":
        "アップデートを確認",
    "Copy link":
        "リンクをコピー",
    "Source options":
        "ソースのオプション",
    "Loading…":
        "読み込み中…",
    "What's new":
        "新機能",
    "Version history":
        "バージョン履歴",
    "This version has no release notes.":
        "このバージョンにはリリースノートがありません。",
    "%d update":
        "%d 件のアップデート",
    "%d updates":
        "%d 件のアップデート",
    "%d source":
        "%d 件のソース",
    "%d sources":
        "%d 件のソース",
    "Update to %@":
        "%@ にアップデート",
    "Install %@ %@?":
        "%@ %@ をインストールしますか？",
    "Version %@ · from %@":
        "バージョン %@ · %@ から",
    "%@ installed · %@ available":
        "%@ をインストール済み · %@ が利用可能",
    "%@ installed · up to date":
        "%@ をインストール済み · 最新",
    "That source is already added.":
        "そのソースは追加済みです。",
    "The source answered with HTTP %d.":
        "ソースが HTTP %d を返しました。",
    "Couldn't reach the source: %@":
        "ソースに接続できませんでした：%@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "ソースのリンクではありません。ソースの https:// アドレスを丸ごと貼り付けてください。",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "そのリンクはソースを返しませんでした。ソースの JSON ファイルそのものを指定してください。",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "ソースから IPA をダウンロードし、あなたの Apple ID で署名してインストールします。カスタム .ipa と同じです。",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "このバージョンは最新より古いものです。この iPhone のアプリに上書きでインストールされ、新しいバージョンが保存したデータを開けない場合があります。",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "このバージョンは、この iPhone にあるもの（%@）より古いものです。上書きでインストールすると、新しいバージョンが保存したデータを開けない場合があります。",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so iLoader X let go of it. JIT stays on until it quits.":
        "%@ は要求した JIT メモリを受け取ったため、iLoader X はデタッチしました。アプリを終了するまで JIT は有効なままです。",
    "%@ of JIT memory prepared": "JIT メモリ %@ を準備済み",
    "%d app can use JIT": "JIT を使えるアプリ %d 個",
    "%d apps can use JIT": "JIT を使えるアプリ %d 個",
    "Search by name or bundle ID": "名前またはバンドル ID で検索",
    "Attach and detach": "アタッチしてデタッチ",
    "Attaching the debugger": "デバッガをアタッチ中",
    "Auto: %@": "自動: %@",
    "Connecting to this iPhone's debugger": "この iPhone のデバッガに接続中",
    "Couldn't open %@ under the debugger: %@": "%@ をデバッガで開けませんでした: %@",
    "Couldn't reach the debugger on this iPhone: %@": "この iPhone のデバッガに接続できませんでした: %@",
    "Enable JIT": "JIT を有効にする",
    "JIT is on for %@ until it quits.": "%@ の JIT は終了するまで有効です。",
    "JIT is on. iLoader X stays attached while %@ runs: keep iLoader X in the background, since closing it ends JIT.":
        "JIT は有効です。%@ の実行中は iLoader X がアタッチしたままになります。iLoader X を閉じると JIT が終わるため、バックグラウンドに残しておいてください。",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "JIT にはデベロッパモードが必要です。「設定 › プライバシーとセキュリティ › デベロッパモード」でオンにし、再起動後に確認します。",
    "JIT on for %@": "%@ の JIT は有効",
    "Legacy": "レガシー",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or iLoader X, which sign apps that way, then load the apps again.":
        "この iPhone には開発用に署名されたアプリがありません。デバッガにはそれが必要です。その方法で署名する SideStore か iLoader X でアプリをインストールしてから、もう一度アプリを読み込んでください。",
    "No apps can use JIT": "JIT を使えるアプリはありません",
    "Opening %@": "%@ を開いています",
    "Quit %@": "%@ を終了",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or iLoader X, which sign apps so a debugger can attach.":
        "デバッガは %@ にアタッチできませんでした（%@）。デバッガがアタッチできるように署名する SideStore か iLoader X で再インストールしてください。",
    "The debugger lost %@ (%@). Open it with JIT again.": "デバッガが %@ を見失いました（%@）。もう一度 JIT で開いてください。",
    "Universal": "ユニバーサル",
    "The a-Shell and rootshell engine of siboot X, which installs iLoader X with no computer.":
        "コンピュータなしで iLoader X をインストールする siboot X の、a-Shell と rootshell のエンジン。",
    "For BariStore, the a-Shell and rootshell engine siboot X is built on.":
        "siboot X の土台となった a-Shell と rootshell のエンジン、BariStore に。",
    "The a-Shell and rootshell engine siboot X installs iLoader X with. By barismd, MIT.":
        "siboot X が iLoader X をインストールするのに使う a-Shell と rootshell のエンジン。barismd 作、MIT。",
    "The certificate siboot X left couldn't be opened: its password belongs to an earlier install. Nothing was changed. To sign with the same certificate, install iLoader X again with siboot X, or export its certificate there and import it in Tools › Certificates.":
        "siboot X が残した証明書を開けませんでした：そのパスワードは以前のインストールのものです。何も変更されていません。同じ証明書で署名するには、siboot X で iLoader X を再インストールするか、そこで証明書を書き出して「ツール › 証明書」で読み込んでください。",
    "For SideInstaller, the base iLoader X is built on.":
        "iLoader X の土台となった SideInstaller に。",
    "The app iLoader X is a fork of: pairing, signing and installing on the device. By FrizzleM, SideInstaller License.":
        "iLoader X のフォーク元のアプリ：デバイス上でのペアリング、署名、インストール。FrizzleM 作、SideInstaller License。",
    "Export for BariStore":
        "BariStore用に書き出す",
    "For BariStore, type a password and tap Export for BariStore: it imports only that format (Options › Apple ID › Certificates › Import).":
        "BariStoreの場合はパスワードを入力して「BariStore用に書き出す」をタップしてください。BariStoreはその形式のみ読み込めます（Options › Apple ID › Certificates › Import）。",
    "Import a certificate":
        "証明書を読み込む",
    "Import a certificate (.p12)":
        "証明書を読み込む（.p12）",
    "Signing with BariStore or another app on this Apple ID? Import its certificate (.p12): iLoader X signs with it too, so on a free Apple ID none of them has to revoke the other's. In BariStore: Options › Apple ID › Certificates › Export.":
        "このApple IDでBariStoreや他のアプリでも署名していますか？その証明書（.p12）を読み込むと、iLoader Xも同じ証明書で署名するため、無料のApple IDでもお互いの証明書を失効させずに済みます。BariStoreでは Options › Apple ID › Certificates › Export。",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (BariStore or the app it came from may be signed in with a different one). Nothing was changed.":
        "その証明書はこのApple IDのものではありません。失効しているか、別のApple IDのものです（BariStoreや元のアプリが別のアカウントを使っている可能性があります）。何も変更していません。",
    "That file isn't a certificate (.p12) iLoader X can read.":
        "このファイルはiLoader Xが読み込める証明書（.p12）ではありません。",
    "“%@”: iLoader X signs with this certificate from now on, once Apple lists it for this Apple ID, and nothing is revoked. Type the password it was exported with (BariStore shows it after its export).":
        "「%@」：AppleがこのApple IDの証明書として表示し次第、iLoader Xは今後この証明書で署名します。何も失効しません。書き出したときのパスワードを入力してください（BariStoreは書き出し後に表示します）。",

    // MARK: - Mobile Data Mode (beta)

    "Next, iLoader X signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "次に iLoader X は Apple にサインインし、App をダウンロードして Apple に署名してもらいます。これにはインターネットが必要です。",
    "Next, iLoader X signs in to Apple, which needs the internet.":
        "次に iLoader X は Apple にサインインします。これにはインターネットが必要です。",
    "Next, Apple signs the app, which needs the internet.":
        "次に Apple が App に署名します。これにはインターネットが必要です。",
    "Next, iLoader X downloads the developer disk image, which needs the internet.":
        "次に iLoader X は Developer Disk Image をダウンロードします。これにはインターネットが必要です。",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "次に Apple がこの iPhone 用の Developer Disk Image に署名します。これにはインターネットが必要です。",
    "Try Mobile Data Mode?":
        "モバイルデータモードを試しますか？",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while iLoader X connects, and off again when iLoader X needs the internet. iLoader X tells you when.":
        "モバイルデータモードは機内モードを使ってこれを回避します。iLoader X が接続する間は機内モードをオンにし、iLoader X がインターネットを必要とするときにオフに戻します。タイミングは iLoader X が知らせます。",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wi-Fi が安定した方法で、より安全です。そちらを使うには、Wi-Fi をオンにしてもう一度お試しください。",
    "Try Mobile Data Mode":
        "モバイルデータモードを試す",
    "Use Wi-Fi Instead":
        "Wi-Fi を使う",
    "Turn on Airplane Mode":
        "機内モードをオンにする",
    "The connection iLoader X kept has closed, so it needs a new one.":
        "iLoader X が保っていた接続が閉じたため、新しい接続が必要です。",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "コントロールセンターを開きます：画面の右上隅から下にスワイプします。",
    "Come back to iLoader X. It carries on by itself.":
        "iLoader X に戻ります。あとは自動で続きます。",
    "Then pair this iPhone with iLoader X in Settings, as usual.":
        "そのあと、いつもどおり設定でこの iPhone を iLoader X とペアリングします。",
    "Connecting in Airplane Mode":
        "機内モードで接続中",
    "Keep Airplane Mode on until iLoader X asks you to turn it off.":
        "iLoader X がオフにするよう知らせるまで、機内モードはオンのままにしてください。",
    "Turn off Airplane Mode":
        "機内モードをオフにする",
    "iLoader X is connected, and keeps its connection once mobile data is back.":
        "iLoader X は接続済みで、モバイルデータ通信が戻っても接続を保ちます。",
    "Open Control Center again.":
        "もう一度コントロールセンターを開きます。",
    "Tap Airplane Mode to turn it off.":
        "機内モードをタップしてオフにします。",
    "Come back to iLoader X. It carries on once mobile data is back.":
        "iLoader X に戻ります。モバイルデータ通信が戻ると続きます。",
    "You can turn off Airplane Mode":
        "機内モードをオフにできます",
    "iLoader X is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "iLoader X は今のところ機内モードを必要とせず、次の操作のために接続を保ちます。機内モードはいつでもオフにしてかまいません。",
    "Waiting for Airplane Mode…":
        "機内モードを待っています…",
    "Waiting for mobile data…":
        "モバイルデータ通信を待っています…",
    "This iPhone is on mobile data. Continue in iLoader X to use Mobile Data Mode.":
        "この iPhone はモバイルデータ通信を使っています。iLoader X で続けて、モバイルデータモードを使ってください。",
    "Mobile data":
        "モバイルデータ通信",
    "Mobile Data Mode":
        "モバイルデータモード",

    // My apps: the apps iLoader X installed.
    "My apps":
        "マイアプリ",
    "No apps yet":
        "まだアプリがありません",
    "Apps iLoader X installs show up here, with how long they have left.":
        "iLoader X でインストールしたアプリが、残りの期間とともにここに表示されます。",
    "Apps on a free Apple ID last seven days. Refreshing one starts its seven days again.":
        "無料の Apple ID のアプリは7日間使えます。更新すると、7日間が数え直されます。",
    "Its IPA is gone. Install it again to refresh it.":
        "IPA が残っていません。更新するには、もう一度インストールしてください。",
    // Settings › Icons
    "Icons":
        "アイコン",
    // Settings › Appearance
    "Appearance":
        "外観",
    "System":
        "システム",
    "Light":
        "ライト",
    "Dark":
        "ダーク",
    "Black background":
        "黒い背景",
    "Dark mode on pure black, for OLED screens.":
        "有機 EL 画面向けに、ダークモードを純粋な黒で表示します。",

    // MARK: - Tools › Pairing › This iPhone; My apps › App IDs

    "Model":
        "モデル",
    "Not paired yet.":
        "まだペアリングされていません。",
    "App IDs":
        "App ID",
    "Extension":
        "拡張機能",
    "Under %@":
        "%@ の下",
    "Each app you install, and each extension it keeps, takes an App ID.":
        "インストールする各App、およびそれが保持する各拡張機能は、App IDを1つ使います。",
    "%1$d of %2$d left":
        "残り %1$d / %2$d",
    "No App IDs yet.":
        "App IDはまだありません。",
    "Each app and each of its extensions needs one. They free up 7 days after they were made.":
        "各Appとその各拡張機能に1つずつ必要です。作成から7日後に解放されます。",
    "Each app and each of its extensions needs one.":
        "各Appとその各拡張機能に1つずつ必要です。",
    "Not on this iPhone":
        "このiPhoneにはありません",
    "until %@":
        "%@ まで",
    "Reading the App IDs":
        "App IDを読み込み中",
    "Load App IDs":
        "App IDを読み込む",
    "Turn on Loopback": "Loopback をオンにする",
    "Set up Loopback": "Loopback を設定",
    "Loopback is off": "Loopback はオフ",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, iLoader X's Settings show how, under Backup connection.":
        "Loopback がオンになっていません。WireGuard でオンにしてから、もう一度お試しください。まだ設定していない場合は、iLoader X の設定の「予備の接続」に手順があります。",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only iLoader X's connection, not your internet traffic.":
        "Loopback は、無料の WireGuard アプリでオンにする VPN です。この iPhone の中だけで動作し、運ぶのは iLoader X の接続だけで、インターネットの通信は通りません。",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one, when they come through Loopback. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "この iPhone は、接続が開いた直後に切断しました。iOS 26.4 以降、Loopback を経由する lockdown 形式のペアリングファイル（このファイルなど）はこのように切断されます。代わりにこの iPhone を自分自身とペアリングしてください。「ツール › ペアリング」で「再生成」をタップするか、「インストール」をタップすると最初にペアリングが行われます。",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, when they come through Loopback, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "この iPhone は、接続が開いた直後に切断しました。iOS 26.4 以降、Loopback を経由する lockdown 形式のペアリングファイル（このファイルなど）はこのように切断されるため、同じ形式のファイルを作り直しても解決しません。「Remote pairing」形式のペアリングファイルなら今でも使えます。パソコンで idevice_pair を開き、「Remote pairing」を選んで「Create」、続けて「Save to file…」をクリックし、そのファイルを「ペアリングファイル」からインポートしてください。",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "この iPhone はモバイルデータ通信を使っています。その間 iOS はペアリング用のポートを閉じているため、%@:%d が接続を拒否しました。Wi-Fi に接続してから、もう一度お試しください。WireGuard は機内モードでは停止するため、モバイルデータ通信中は接続を折り返せません。",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Turn on Airplane Mode, keep Loopback connected, then try again.":
        "この iPhone はモバイルデータ通信を使っています。その間 iOS はペアリング用のポートを閉じているため、%@:%d が接続を拒否しました。機内モードをオンにし、Loopback は接続したままで、もう一度お試しください。",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "%@:%d で接続は受け付けられましたが、この iPhone のペアリング用のポートとして応答せず、ほかのポートにも応答するものはありませんでした。オンになっている VPN が Loopback であることと、デベロッパモードがオンであること（設定 › プライバシーとセキュリティ › デベロッパモード）を確認してから、もう一度お試しください。それでも失敗する場合は、iPhone を再起動してください。",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one when they come through Loopback. See the steps above.":
        "この iPhone が接続を切断しました。iOS 26.4 以降、Loopback を経由する lockdown 形式のペアリングファイル（このファイルなど）はこのように切断されます。上記の手順をご覧ください。",
    "Get WireGuard from the App Store.": "App Store から WireGuard を入手します。",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "そのアプリで Loopback をオンにします。その後こちらに戻ってください。続きは自動的に進みます。",
    "Close the other app": "もう一方のアプリを閉じる",
    "WireGuard is on, but another app answers it (SideStore or siboot X), so iLoader X can't.":
        "WireGuard はオンですが、別のアプリ（SideStore か siboot X）が応答しているため、iLoader X は応答できません。",
    "Swipe that app away in the App Switcher.": "Appスイッチャーで、そのアプリを上にスワイプして閉じてください。",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "初期値の 10.7.0.1 に戻してください。これはトンネルの向こう側の端点で、Loopback がこの iPhone に折り返します。トンネル自身の端点は、VPN アプリがこの iPhone のアドレスとして表示するアドレスです。",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "VPN やプロキシのアプリで GitHub に接続している場合は、Loopback をオフにしてそのアプリをオンにしてください。iOS では一度に 1 つの VPN しか動作しません。",
    "Turn Loopback back on, then tap Install.": "Loopback をもう一度オンにしてから、「インストール」をタップしてください。",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on lockdown ones, like jitterbugpair's, when they come through Loopback.":
        "iOS 26.4 以降は「Remote pairing」形式のファイルが必要です。jitterbugpair で作るような lockdown 形式のファイルは、Loopback を経由するとこの iPhone に切断されます。",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on those when they come through Loopback, so it can't connect, and a new one of the same kind won't either.":
        "インポートしたペアリングファイルは lockdown 形式です。iOS 26.4 以降、この iPhone は Loopback を経由する lockdown 形式のファイルを切断するため、このファイルでは接続できず、同じ形式で作り直しても同じです。",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. iLoader X gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "今後は、Madeira を開いていて Loopback が接続されているときに、Madeira が自分で署名を更新します。そのために iLoader X がサインイン情報を渡しました。Apple の開発者サービス用のトークンで、パスワードではありません。Madeira の Settings › Signing で削除できます。",
    "WireGuard is on, but another app answers it (SideStore or siboot X), so iLoader X can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard はオンですが、別のアプリ（SideStore か siboot X）が応答しているため、iLoader X は応答できません。そのアプリを閉じてください。Appスイッチャーで上にスワイプします。その後、もう一度お試しください。",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "「Loopback.conf を共有」をタップして WireGuard を選び、VPN 構成の追加を許可します。",
    "Turn on Loopback in WireGuard, then come back here.":
        "WireGuard で Loopback をオンにしてから、こちらに戻ってください。",
    "Share Loopback.conf": "Loopback.conf を共有",
    "WireGuard works only while iLoader X is open, and stops in Airplane Mode, so Mobile Data Mode can't use it.":
        "WireGuard は iLoader X を開いている間だけ動作し、機内モードでは停止するため、モバイルデータモードでは使えません。",
    "Still have LocalDevVPN? Connecting it works too.": "まだ LocalDevVPN がありますか？それを接続しても使えます。",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from Loopback then. Join Wi-Fi: WireGuard stops in Airplane Mode, so Mobile Data Mode can't use it.":
        "この iPhone は Wi-Fi ではなくモバイルデータ通信を使っています。その間 iOS は Loopback からの新しい接続を受け付けません。Wi-Fi に接続してください。WireGuard は機内モードでは停止するため、モバイルデータモードでは使えません。",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from Loopback then.":
        "この iPhone は Wi-Fi ではなくモバイルデータ通信を使っています。その間 iOS は Loopback からの新しい接続を受け付けません。",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and Loopback connected.":
        "機内モードをタップしてオンにします。Wi-Fi はオフのまま、Loopback は接続したままにしてください。",
    "Airplane Mode is on, but Loopback isn't connected. Turn it on again.":
        "機内モードはオンですが、Loopback が接続されていません。もう一度オンにしてください。",
    "Loopback app": "Loopback のアプリ",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN が開かなかったので、インストールされていません。LocalDevVPN は App Store から削除されました。代わりに WireGuard で Loopback を使ってください。",
    "Off": "オフ",
    "On": "オン",
    "On · %@": "オン · %@",
    "Loopback isn't on. Turn it on before this action runs: in Shortcuts, Set VPN can turn on WireGuard's Loopback.":
        "Loopback がオンになっていません。このアクションの実行前にオンにしてください。ショートカットの VPN アクションで WireGuard の Loopback をオンにできます。",
    "Needs Loopback on their iPhone": "相手の iPhone に Loopback が必要",
    "Get WireGuard from the App Store: iLoader X works through Loopback, and shows how to turn it on.":
        "App Store から WireGuard を入手します。iLoader X は Loopback を通じて動作し、オンにする方法も表示します。",
    "Get WireGuard from the App Store and add Loopback from iamgasgass.github.io/iLoaderX/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "App Store から WireGuard を入手し、iamgasgass.github.io/iLoaderX/loopback から Loopback を追加します。SideStore の設定で「EMProxy (WireGuard) Server」をオンにします。SideStore はそれを通じて動作します。",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "%@ をカスタマイズ",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "署名の前に名前、アイコン、識別子を変更したり、tweak を注入したり、エンタイトルメントを追加したりできます。",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "インストールと更新は変更内容で署名されます。開いて「リセット」をタップすると、公開されたままのビルドに戻ります。",
    "%@ has no room left for another library to load.": "%@ には別のライブラリを読み込む余地がありません。",
    "%@ has no tweak library in it.": "%@ に tweak ライブラリが含まれていません。",
    "%@ isn't a .deb, .dylib or .framework.": "%@ は .deb、.dylib、.framework のいずれでもありません。",
    "%@ isn't a list of entitlements.": "%@ はエンタイトルメントの一覧ではありません。",
    "%@ isn't built for this iPhone (arm64).": "%@ はこの iPhone（arm64）用にビルドされていません。",
    "%d items": "%d 項目",
    "1 item": "1 項目",
    "%d keys": "%d 個のキー",
    "1 key": "1 個のキー",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        ".deb、.dylib、.framework のいずれか。中のライブラリが App にコピーされ、App の起動時に読み込まれます。Substrate でフックする tweak には ElleKit が追加されますが、脱獄していない iPhone ではごく一部の関数しかフックできません。",
    "Add a tweak": "tweak を追加",
    "Brings %d more libraries": "ほかに %d 個のライブラリを含む",
    "Brings 1 more library": "ほかに 1 個のライブラリを含む",
    "Changed": "変更済み",
    "Choose an entitlements file": "エンタイトルメントファイルを選択",
    "Choose another file": "別のファイルを選択",
    "Couldn't unpack %@: %@": "%@ を展開できませんでした：%@",
    "From a file": "ファイルから",
    "Hooks with Substrate, so ElleKit is added": "Substrate でフックするため、ElleKit を追加します",
    "In this file": "このファイルの内容",
    "Inject into extensions too": "拡張機能にも注入",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "このファイルのエンタイトルメントは、プロビジョニングプロファイルのものに上乗せして署名され、同じ名前のものは置き換えられます。App ID とチームは常にプロファイルのものです。プロファイルが許可しないものがあると App はインストールできず、無料の Apple アカウントで許可されるものはわずかです。",
    "Loads %@": "%@ を読み込む",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "%@ が必要ですが、ここにある tweak はどれも追加しないため、App が開かない可能性があります。",
    "Reading…": "読み込み中…",
    "iLoader X's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "iLoader X 内蔵の ElleKit が見つからないため、Substrate が必要な tweak は追加できません。",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "カスタマイズした内容で Apple アカウントで署名し、ペアリングファイルなしでインストールします。",
    "Tweaks": "tweak",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "ウィジェット、共有シート、その他の App の拡張機能も tweak を読み込みます。",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d / %d",
    "%d system libraries aren't shown.": "システムライブラリ %d 件は表示されていません。",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "新しい識別子にすると、独自のデータを持つ別のアプリとしてインストールされ、Apple ID の App ID を 1 つ使います。",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "新しい名前はアプリの各言語の名前にも上書きされます。ホーム画面ではそちらが優先して表示されるためです。",
    "Alternate icons": "代替アイコン",
    "App features": "アプリの機能",
    "Change icon": "アイコンを変更",
    "Choose from Files": "“ファイル”から選択",
    "Choose from Photos": "“写真”から選択",
    "Couldn't change %@ before signing: %@": "署名前に %@ を変更できませんでした: %@",
    "Couldn't save the changes": "変更を保存できませんでした",
    "Couldn't unpack %@ to change it: %@": "変更のために %@ を展開できませんでした: %@",
    "Customization": "カスタマイズ",
    "Customize": "カスタマイズ",
    "Default": "デフォルト",
    "Default (%@)": "デフォルト（%@）",
    "Document browser": "ドキュメントブラウザ",
    "Existing dylibs": "既存の dylib",
    "Experiments": "実験的機能",
    "Frameworks": "フレームワーク",
    "Frameworks & PlugIns": "フレームワークとプラグイン",
    "Game Mode": "ゲームモード",
    "General": "一般",
    "Hidden": "非表示",
    "Identifier": "識別子",
    "Install as it is": "そのままインストール",
    "Lasts 7 days": "7 日間有効",
    "Lasts a year": "1 年間有効",
    "Links meant for the app stop opening it.": "アプリ宛てのリンクでアプリが開かなくなります。",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "最低 iOS バージョン",
    "Modify": "変更",
    "No Apple ID": "Apple ID なし",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "オフにすると iOS 26 より前の外観のままになります。オンにするとアプリが iOS 26 SDK を名乗り、iOS が Liquid Glass で描画します。対応できないアプリもあります。",
    "PlugIns": "プラグイン",
    "ProMotion (120 Hz)": "ProMotion（120 Hz）",
    "Properties": "プロパティ",
    "Removal": "削除",
    "Remove URL schemes": "URL スキームを削除",
    "Rename translations too": "翻訳名も変更",
    "Reset": "リセット",
    "Show its files in Files": "“ファイル”にファイルを表示",
    "iLoader X can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "iLoader X はこの IPA のアプリを読み取れないため、変更できる項目はありません。そのままインストールを試すことはできます。",
    "Signing": "署名",
    "Signing adds your team ID to the end, as with every app iLoader X installs.":
        "署名時に、iLoader X がインストールするすべてのアプリと同様、末尾にチーム ID が付きます。",
    "Signing adds your team ID, so it installs as %@.": "署名時にチーム ID が付くため、%@ としてインストールされます。",
    "The app has no Info.plist to change.": "このアプリには変更できる Info.plist がありません。",
    "The app loads nothing of its own.": "このアプリは独自のライブラリを読み込んでいません。",
    "This app has no frameworks or extensions.": "このアプリにはフレームワークも拡張機能もありません。",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "オフにするとアプリはそれを読み込まなくなります。注入された tweak はこうして取り除けます。アプリに必要なものをオフにすると開かなくなります。",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "オフにするとアプリから取り除かれます。ウィジェットや共有シートなどの拡張機能は問題なく外せますが、必要なフレームワークがないとアプリは開きません。",
    "Unknown": "不明",
    "Use the app's own icon": "アプリ本来のアイコンを使用",
    "Use the app's own: %@": "元の値を使用: %@",
    "iPad full screen": "iPad でフルスクリーン",

    // MARK: - Tools › Profiles, Tools › Devices, install links to LiveContainer

    "%@ is at %@ now.": "%@ は現在 %@ にあります。",
    "%@ is forgotten. Its own copy of the pairing stays on it until it's removed there: Settings › Privacy & Security › Developer Mode.":
        "%@ の登録を解除しました。そのiPhone側のペアリングのコピーは、そちらで削除するまで残ります：「設定」›「プライバシーとセキュリティ」›「デベロッパモード」。",
    "%@ is this iPhone's own address. Type the other iPhone's: on it, Settings › Wi-Fi › ⓘ.":
        "%@ はこのiPhone自身のアドレスです。もう一方のiPhoneのアドレスを入力してください：そのiPhoneで「設定」›「Wi-Fi」› ⓘ。",
    "%@ isn't on this Wi-Fi: iLoader X looked for it and didn't find it. Unlock it, keep it on the same Wi-Fi as this iPhone, then try again. Or type its address in Tools › Devices.":
        "%@ はこのWi-Fiにいません：iLoader Xが探しましたが見つかりませんでした。ロックを解除し、このiPhoneと同じWi-Fiにつないでから、もう一度お試しください。または「ツール › デバイス」でアドレスを入力してください。",
    "%@'s pairing and the list of apps iLoader X installed on it go. The apps stay on it.":
        "%@ のペアリングと、iLoader Xがそこにインストールしたアプリの一覧が削除されます。アプリはそのまま残ります。",
    "%d can go": "%d 件を削除可能",
    "%d days left": "残り %d 日",
    "%d profile(s)": "%d 件のプロファイル",
    "1 day left": "残り 1 日",
    "A refresh is running. Wait for it to finish, then try again.": "更新中です。完了するまで待ってから、もう一度お試しください。",
    "Address": "アドレス",
    "An install is running. Wait for it to finish, then try again.": "インストール中です。完了するまで待ってから、もう一度お試しください。",
    "Code": "コード",
    "Devices": "デバイス",
    "Enter its passcode if it asks, then type the code iLoader X shows here.":
        "求められたらそのiPhoneのパスコードを入力し、iLoader Xがここに表示するコードを入力してください。",
    "Every provisioning profile on this iPhone, with the apps it covers. With a free Apple ID, the profiles of apps deleted long ago stay, one for each week's refresh, and expired ones stay too. Those can go; a wildcard profile stays while it's valid.":
        "このiPhoneのすべてのプロビジョニングプロファイルと、それが対象とするアプリです。無料のApple IDでは、とうに削除したアプリのプロファイルが毎週の更新ごとに1つずつ残り、期限切れのものも残ります。これらは削除できます。ワイルドカードのプロファイルは有効な間は残ります。",
    "Forget": "登録解除",
    "Forget this iPhone?": "このiPhoneの登録を解除しますか？",
    "Install in LiveContainer?": "LiveContainerにインストールしますか？",
    "Installed by iLoader X": "iLoader Xでインストール済み",
    "Its address": "アドレス",
    "Join Wi-Fi": "Wi-Fiに接続",
    "Join Wi-Fi first: other iPhones are found on the Wi-Fi this one is on.":
        "まずWi-Fiに接続してください：ほかのiPhoneは、このiPhoneが接続しているWi-Fi上で探します。",
    "Join Wi-Fi first: the other iPhone pairs over the Wi-Fi both are on.":
        "まずWi-Fiに接続してください：もう一方のiPhoneは、両方が接続しているWi-Fi経由でペアリングします。",
    "Join Wi-Fi: iLoader X reaches %@ over the Wi-Fi both iPhones are on.":
        "Wi-Fiに接続してください：iLoader Xは両方のiPhoneが接続しているWi-Fi経由で %@ に接続します。",
    "Keep both iPhones on the same Wi-Fi, and this one open on iLoader X.":
        "両方のiPhoneを同じWi-Fiにつないだまま、このiPhoneではiLoader Xを開いたままにしてください。",
    "Knocking at %@": "%@ に問い合わせ中",
    "LiveContainer on this iPhone will download this .ipa and install it inside itself, without signing it with your Apple ID. Only go ahead if you trust where the link came from.":
        "このiPhoneのLiveContainerがこの .ipa をダウンロードし、Apple IDで署名せずに自身の中にインストールします。リンクの出どころを信頼できる場合のみ続けてください。",
    "Load profiles": "プロファイルを読み込む",
    "Look on this Wi-Fi": "このWi-Fiで探す",
    "Looking on this Wi-Fi": "このWi-Fiで検索中",
    "No profile to remove.": "削除するプロファイルはありません。",
    "No profiles": "プロファイルなし",
    "No “Pair with iLoader X” after a minute? Import a pairing file instead, made by LL Pair: Developer Mode, SideStore, StikDebug or a computer.":
        "1分たっても「iLoader Xとペアリング」が表示されませんか？代わりに、LL Pair: Developer Mode、SideStore、StikDebug、またはコンピュータで作成したペアリングファイルを読み込んでください。",
    "None to remove": "削除対象なし",
    "Not known yet": "まだ不明",
    "Not read yet": "未読み込み",
    "Nothing answers at %@ right now. iLoader X keeps it as %@'s address, and looks for it on this Wi-Fi when it doesn't answer.":
        "現在 %@ から応答がありません。iLoader Xはこれを %@ のアドレスとして保存し、応答がないときはこのWi-Fiで探します。",
    "Nothing answers at %@. Is %@ on, unlocked and on this Wi-Fi? Type its address in Tools › Devices if it changed (Settings › Wi-Fi › ⓘ on it).":
        "%@ から応答がありません。%@ は電源が入り、ロックが解除され、このWi-Fiにつながっていますか？アドレスが変わった場合は「ツール › デバイス」で入力してください（そのiPhoneで「設定」›「Wi-Fi」› ⓘ）。",
    "On %@": "%@ 上",
    "On %@, open Settings › Privacy & Security › Developer Mode.": "%@ で「設定」›「プライバシーとセキュリティ」›「デベロッパモード」を開きます。",
    "On this iPhone": "このiPhone上",
    "Open in LiveContainer": "LiveContainerで開く",
    "Other devices": "ほかのデバイス",
    "Pair %@ in its Settings": "%@ の「設定」でペアリング",
    "Pair another iPhone": "別のiPhoneとペアリング",
    "Paired with %@. It's selected: the Install tab, My apps and the Tools work on it now.":
        "%@ とペアリングしました。選択済みです：「インストール」タブ、マイアプリ、ツールはそのiPhoneで動作します。",
    "Pairing didn't finish: %@": "ペアリングが完了しませんでした：%@",
    "Profiles": "プロファイル",
    "Reading its apps": "アプリを読み込み中",
    "Reading the iPhone's profiles": "iPhoneのプロファイルを読み込み中",
    "Remove the unneeded": "不要なものを削除",
    "Remove the unneeded profiles?": "不要なプロファイルを削除しますか？",
    "Remove this profile?": "このプロファイルを削除しますか？",
    "Removed %d of %d profiles: %@": "%d/%d 件のプロファイルを削除しました：%@",
    "Removed %d profiles.": "%d 件のプロファイルを削除しました。",
    "Removed 1 profile.": "1 件のプロファイルを削除しました。",
    "Removing profile %d of %d": "プロファイルを削除中（%d/%d）",
    "Replaced": "置き換え済み",
    "Tap “Pair with %@” at the bottom.": "一番下の「%@ とペアリング」をタップします。",
    "That iPhone isn't in Tools › Devices any more.": "そのiPhoneはもう「ツール › デバイス」にありません。",
    "The expired ones, those no app uses and those a newer one replaced go. Every app keeps the profile it opens with.":
        "期限切れのもの、どのアプリも使っていないもの、新しいものに置き換えられたものを削除します。各アプリは起動に使うプロファイルを保持します。",
    "The iPhone listed no apps, so iLoader X can't tell which profiles they use.":
        "iPhoneがアプリを1つも返さなかったため、iLoader Xはどのプロファイルが使われているか判断できません。",
    "The iPhone that paired didn't say which one it is (no UDID), so iLoader X can't keep it apart. Try again.":
        "ペアリングしたiPhoneが自身を示しませんでした（UDIDなし）。そのためiLoader Xは区別できません。もう一度お試しください。",
    "The iPhone that paired is %@, not %@. Pair %@ from its own Settings.":
        "ペアリングしたiPhoneは %@ で、%@ ではありません。%@ 自身の「設定」からペアリングしてください。",
    "The iPhone that paired was this one. Pair from the other iPhone's Settings. This iPhone is paired under Tools › Pairing.":
        "ペアリングしたのはこのiPhoneでした。もう一方のiPhoneの「設定」からペアリングしてください。このiPhoneは「ツール › ペアリング」でペアリングします。",
    "This iPhone": "このiPhone",
    "This iPhone has no provisioning profiles.": "このiPhoneにはプロビジョニングプロファイルがありません。",
    "To install on this iPhone instead, select This iPhone in Tools › Devices.":
        "代わりにこのiPhoneにインストールするには、「ツール › デバイス」で「このiPhone」を選択してください。",
    "Unused": "未使用",
    "Waiting for the other iPhone": "もう一方のiPhoneを待っています",
    "Where iLoader X reaches %@ on this Wi-Fi. It's in Settings › Wi-Fi › ⓘ on it. iLoader X finds it again by itself when it changes, while both are on the same Wi-Fi.":
        "このWi-FiでiLoader Xが %@ に接続する場所です。そのiPhoneの「設定」›「Wi-Fi」› ⓘ にあります。変わっても、両方が同じWi-FiにいればiLoader Xが自動で見つけ直します。",
    "Wildcard": "ワイルドカード",
    "from pairing": "ペアリングから",
    "iLoader X doesn't know where %@ is. Type its address in Tools › Devices (Settings › Wi-Fi › ⓘ on it), or pair it again.":
        "iLoader Xは %@ の場所がわかりません。「ツール › デバイス」でアドレスを入力するか（そのiPhoneで「設定」›「Wi-Fi」› ⓘ）、もう一度ペアリングしてください。",
    "iLoader X has no pairing for %@ any more. Pair it again in Tools › Devices, or tap Install, which pairs it first.":
        "iLoader Xには %@ のペアリングがもうありません。「ツール › デバイス」で再度ペアリングするか、先にペアリングを行う「インストール」をタップしてください。",
    "iLoader X has no pairing for that iPhone any more. Pair it again with Pair another iPhone.":
        "iLoader XにはそのiPhoneのペアリングがもうありません。「別のiPhoneとペアリング」で再度ペアリングしてください。",
    "iLoader X is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or Side by Side. Finish that pairing, or close and reopen iLoader X, then try again.":
        "iLoader Xは「インストール」タブ、ペアリングページ、またはSide by SideからのiPhoneのペアリングをすでに待っています。そのペアリングを完了するか、iLoader Xを閉じて開き直してから、もう一度お試しください。",
    "iLoader X reaches %@ over Wi-Fi, without Loopback: join the same Wi-Fi it's on.":
        "iLoader XはLoopbackなしでWi-Fi経由で %@ に接続します：同じWi-Fiに接続してください。",
    "paired": "ペアリング済み",
    "the other iPhone": "もう一方のiPhone",
    "typed": "手入力",
    "“%@” goes from the iPhone. Nothing on it opens with this profile.": "「%@」をiPhoneから削除します。このプロファイルで起動するものはありません。",
    "“%@” isn't an address on this Wi-Fi. It's four numbers with dots, like 192.168.1.20: on the other iPhone, Settings › Wi-Fi › ⓘ.":
        "「%@」はこのWi-Fiのアドレスではありません。192.168.1.20 のように、ドットで区切った4つの数字です：もう一方のiPhoneで「設定」›「Wi-Fi」› ⓘ。",

    // MARK: - Tools › Devices: JIT on another iPhone, pairing at an address

    "Connecting to %@'s debugger": "%@ のデバッガに接続中",
    "No app on %@ is signed for development, which a debugger needs. Install the app with iLoader X, which signs apps that way, then load the apps again.":
        "%@ には開発用に署名されたアプリがありません。デバッガにはそれが必要です。アプリをそのように署名するiLoader Xでインストールしてから、アプリをもう一度読み込んでください。",
    "Pair": "ペアリング",
    "Pair at an address": "アドレスでペアリング",
    "The iPhone at %@ isn't %@: the pairing service there is another iPhone's. Check the address on %@: Settings › Wi-Fi › ⓘ.":
        "%@ のiPhoneは %@ ではありません：そこにあるペアリングサービスは別のiPhoneのものです。%@ でアドレスを確認してください：「設定」›「Wi-Fi」› ⓘ。",
    "The other iPhone's address on this Wi-Fi, in Settings › Wi-Fi › ⓘ on it. iLoader X shows itself in that iPhone's Settings › Privacy & Security › Developer Mode by sending to the address directly, for a Wi-Fi where it isn't found by itself.":
        "このWi-Fiでのもう一方のiPhoneのアドレスです。そのiPhoneの「設定」›「Wi-Fi」› ⓘ にあります。自動で見つからないWi-Fiでは、iLoader Xがそのアドレスに直接送信して、そのiPhoneの「設定」›「プライバシーとセキュリティ」›「デベロッパモード」に表示されます。",

    // MARK: - Tools › Devices as siboot X lays it out; an imported file for another iPhone

    "%@ holds only a lockdown record, which works for this iPhone alone, through Loopback. For %@ import a remote pairing file (idevice_pair › Remote pairing), or pair it again in Tools › Devices.":
        "%@ にはlockdownレコードしか含まれておらず、Loopback経由でこのiPhoneにしか使えません。%@ にはリモートペアリングファイル（idevice_pair › Remote pairing）を読み込むか、「ツール」›「デバイス」でもう一度ペアリングしてください。",
    "Address…": "アドレス…",
    "An iPhone not paired with iLoader X": "iLoader XとペアリングしていないiPhone",
    "Kept": "保存済み",
    "Last connected": "最後の接続",
    "Missing: pair it again": "なし：もう一度ペアリングしてください",
    "No apps installed by iLoader X yet.": "iLoader Xでインストールしたアプリはまだありません。",
    "No other iPhone answered. A locked iPhone may not: unlock it and look again.":
        "ほかのiPhoneは応答しませんでした。ロック中のiPhoneは応答しないことがあります。ロックを解除してもう一度探してください。",
    "No other iPhone paired yet.": "ほかのiPhoneはまだペアリングされていません。",
    "Not paired yet: iLoader X pairs it the first time you install.":
        "まだペアリングされていません：最初のインストール時にiLoader Xがペアリングします。",
    "Not yet": "まだ",
    "On this Wi-Fi": "このWi-Fiで",
    "Other devices (%d)": "ほかのデバイス（%d）",
    "Other iPhones": "ほかのiPhone",
    "Pair again": "もう一度ペアリング",
    "Reached": "接続経路",
    "This iPhone doesn't take the pairing file you imported (%@): it's for another iPhone, or this one was erased or its computers' trust reset since. Make a new one on a computer and import it.":
        "このiPhoneは読み込んだペアリングファイル（%@）を受け付けません：別のiPhone用か、このiPhoneがその後消去されたか、コンピュータの信頼がリセットされました。コンピュータで新しく作成して読み込んでください。",
    "Through Loopback": "Loopback経由",
    "Use": "使用",
    "Use this iPhone": "このiPhoneを使用",
    "found on this Wi-Fi": "このWi-Fiで見つかった",
    "iLoader X installs on another iPhone on this Wi-Fi too, once paired. It finds it again by itself when its address changes; a typed address works where the network hides it.":
        "ペアリングすれば、iLoader XはこのWi-Fi上の別のiPhoneにもインストールできます。アドレスが変わっても自動で見つけ直します。ネットワークで見えない場合は手入力のアドレスが使えます。",
    "Quick refresh":
        "クイック更新",
    "A refresh renews only the provisioning profiles of the apps it can, as AltStore, SideStore and BariStore do: in seconds, without signing and sending each app again. The others are signed again in full, and the refresh says why.":
        "更新時、可能なアプリはプロビジョニングプロファイルだけを更新します（AltStore、SideStore、BariStore と同じ）。数秒で終わり、各アプリを再署名・再送信しません。それ以外のアプリは完全に再署名され、理由が表示されます。",
    "Renewing profiles":
        "プロファイルを更新中",
    "it was signed with another certificate":
        "別の証明書で署名されていました",
    "its App ID had expired":
        "App ID の期限が切れていました",
    "its new profile could not be installed":
        "新しいプロファイルをインストールできませんでした",
    "%@ was signed again: %@.":
        "%@ を再署名しました：%@。",
    "%@ were signed again: %@.":
        "%@ を再署名しました：%@。",
    // Corrections taken from SideInstaller and BariStore
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for an iLoader X update.":
        "Apple はパスワードを確認する前にサインインを拒否しました（エラー -29004、「possible environment mismatch」）。Apple ID やパスワードの問題ではありません。Anisette サーバーが送ったデバイス情報を Apple が受け付けませんでした。しばらくしてからもう一度試すか、「設定 › Anisette サーバー」で別のサーバーを選ぶか、iLoader X のアップデートを確認してください。",
    "iLoader X lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "アプリの署名中に Apple との接続が切れました。アプリにも Apple ID にも問題はありません。インターネット接続を確認して、もう一度お試しください。モバイルデータ通信より Wi-Fi のほうが安定します。",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ には iOS %@ 以降が必要です。相手の iPhone は iOS %@ です。",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "%@:%d で接続は受け付けられましたが、この iPhone のペアリング用のポートとして応答せず、ほかのポートにも応答するものはありませんでした。iPhone のペアリングサービスが応答していません。ほかのペアリングアプリやサイドロードアプリを閉じ、「ツール › ペアリング」で「再生成」をタップしてこの iPhone をもう一度ペアリングしてから、お試しください。それでも失敗する場合は、iPhone を再起動し、オンになっている VPN が Loopback であることを確認してください。",
    "The copy of %@ that was downloaded is incomplete or out of date. Try again later.":
        "ダウンロードした%@は不完全か、古いものです。しばらくしてからもう一度お試しください。",
    "The connection to the iPhone dropped during the install, and the app isn't on it. Try again.":
        "インストール中にiPhoneとの接続が切れ、アプリはインストールされていません。もう一度お試しください。",
    // Signing with a certificate of one's own, and JIT from Shortcuts
    "%@ can't have JIT: it isn't on this iPhone, or it wasn't signed for development.":
        "%@ は JIT を使えません。この iPhone にないか、開発用に署名されていません。",
    "%@ quit before JIT was on.": "%@ は JIT が有効になる前に終了しました。",
    "A new identifier installs a separate copy of the app, with its own data.":
        "新しい識別子にすると、独自のデータを持つ別のアプリとしてインストールされます。",
    "Ad Hoc": "Ad Hoc",
    "Apple ID": "Apple ID",
    "Certificate": "証明書",
    "Choose Files": "ファイルを選択",
    "Couldn't read the files: %@": "ファイルを読み込めませんでした：%@",
    "Couldn't save the certificate: %@": "証明書を保存できませんでした：%@",
    "Development": "開発",
    "Enterprise": "エンタープライズ",
    "Import Certificate": "証明書をインポート",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "署名は %@ まで有効です。その日に証明書かプロファイルの期限が切れます。",
    "Next: set up %@": "次の手順：%@ の設定",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        ".p12 と .mobileprovision を一緒に、または 1 つずつ選ぶか、それらが入っていた .zip を選んでください。",
    "Provisioning profile": "プロビジョニングプロファイル",
    "Refreshed.": "更新しました。",
    "Remove this certificate?": "この証明書を削除しますか？",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore は自分の証明書では署名できません。プロファイルに SideStore の App Group がなく、それがないと SideStore は起動しません。「設定 › 署名」で Apple ID を選んでから、SideStore をもう一度インストールしてください。",
    "Sign it with your certificate": "証明書で署名",
    "Signed with your certificate, it installs as %@.": "自分の証明書で署名すると、%@ としてインストールされます。",
    "Signs with your certificate “%@”": "自分の証明書「%@」で署名",
    "Tap “%@” under “Enterprise App”, then tap Trust.":
        "「エンタープライズ App」の下にある「%@」をタップし、「信頼」をタップしてください。",
    "That .zip doesn't hold a .p12 and a .mobileprovision.":
        "この .zip には .p12 と .mobileprovision が入っていません。",
    "That password doesn't open the .p12 file.": "このパスワードでは .p12 ファイルを開けません。",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        ".p12 のパスワード（ある場合）。この iPhone のキーチェーンに保存されます。",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "証明書「%@」を読み込めなくなりました。「設定 › 署名」でもう一度インポートしてください。",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "保存されたパスワードでは証明書を開けなくなりました。「設定 › 署名」でもう一度インポートしてください。",
    "This certificate has expired.": "この証明書は期限切れです。",
    "This iPhone isn't in its provisioning profile.": "この iPhone はプロビジョニングプロファイルに含まれていません。",
    "This iPhone isn't paired yet. Continue in iLoader X to pair it.":
        "この iPhone はまだペアリングされていません。iLoader X で続けてペアリングしてください。",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "これは App Store 用のプロファイルです。これで署名したアプリは App Store または TestFlight からしかインストールできません。開発用、Ad Hoc、またはエンタープライズのプロファイルを使ってください。",
    "This provisioning profile has expired.": "このプロビジョニングプロファイルは期限切れです。",
    "This provisioning profile isn't for iOS.": "このプロビジョニングプロファイルは iOS 用ではありません。",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "このプロビジョニングプロファイルはこの証明書用に作られたものではありません。この証明書を含むプロファイルを使ってください。",
    "Until %@": "%@ まで",
    "Use your certificate": "自分の証明書を使用",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "プロビジョニングプロファイル「%@」にこの iPhone（%@）が含まれていません。デベロッパアカウントでこの iPhone をプロファイルに追加し、プロファイルをダウンロードし直して「設定 › 署名」でインポートしてください。",
    "iLoader X can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "iLoader X はこの証明書の発行元を特定できないため、iOS はこれで署名したアプリを信頼しません。発行元の証明書を含めて .p12 を書き出し直してください。",
    "iLoader X is keeping JIT on for %@. Quit it first, then try again.":
        "iLoader X が %@ の JIT を維持しています。先にそのアプリを終了してから、もう一度お試しください。",
    "iLoader X will download this .ipa, then sign it with your certificate and install it. Only go ahead if you trust where the link came from.":
        "iLoader X はこの .ipa をダウンロードし、あなたの証明書で署名してインストールします。リンクの出どころを信頼できる場合のみ続けてください。",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "「%@」とそのプロビジョニングプロファイルがこの iPhone から削除されます。すでにこれで署名したアプリは、期限が切れるまで使えます。",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "「%@」の期限が切れました。「設定 › 署名」で新しい証明書とプロファイルをインポートするか、そこで Apple ID を選んでください。",
    "Delete the old copy of %@.":
        "%@ の古いコピーを削除してください。",
    "Delete the old copies of %@.":
        "次のアプリの古いコピーを削除してください: %@。",
    "Signed by another team, so installed as a new copy without its data, beside the old one: %@.":
        "別のチームの署名のため、古いコピーとは別に、データのない新しいコピーとしてインストールされます: %@。",

    // MARK: - Direct Connection
    "Answers at %@":
        "%@ で応答",
    "Didn't open; tried again in a few minutes":
        "開きませんでした。数分後にもう一度試します",
    "Direct Connection won't use it until you import one again. The pairing iLoader X uses for the rest stays.":
        "もう一度読み込むまで、直接接続では使われません。iLoader X がほかで使うペアリングはそのまま残ります。",
    "Import Lockdown pairing file":
        "Lockdown ペアリングファイルをインポート",
    "Imported":
        "インポート済み",
    "Lockdown file":
        "Lockdown ファイル",
    "Needs a Lockdown file":
        "Lockdown ファイルが必要",
    "Personal Hotspot":
        "インターネット共有",
    "Remove Lockdown file":
        "Lockdown ファイルを削除",
    "Remove the Lockdown file?":
        "Lockdown ファイルを削除しますか？",
    "Replace Lockdown pairing file":
        "Lockdown ペアリングファイルを置き換え",
    "The pairing iLoader X uses now stays.":
        "iLoader X が現在使っているペアリングはそのまま残ります。",
    "This iPhone can't pair with itself: that takes iOS 27. Import a pairing file made on a computer instead.":
        "この iPhone は自分自身とペアリングできません。それには iOS 27 が必要です。代わりに、コンピュータで作成したペアリングファイルを読み込んでください。",
    "Tried first, before Loopback.":
        "Loopback より先に試します。",
    "Use Direct Connection":
        "直接接続を使う",
    "Add these actions, in this order: Set Personal Hotspot to Off, Wait 1 second, Set Personal Hotspot to On.":
        "次のアクションをこの順に追加します: インターネット共有をオフに設定、1 秒待機、インターネット共有をオンに設定。",
    "Check Direct Connection":
        "直接接続を確認",
    "Come back here and turn on the switch below.":
        "ここに戻り、下のスイッチをオンにします。",
    "Connect this iPhone to a computer with a cable and tap Trust. In Finder, iTunes or Apple Devices, turn on “Show this iPhone when on Wi-Fi” and click Apply.":
        "この iPhone をケーブルでコンピュータに接続し、「信頼」をタップします。Finder、iTunes、または Apple デバイスで「Wi-Fi がオンになっているときにこの iPhone を表示」をオンにし、「適用」をクリックします。",
    "Direct Connection":
        "直接接続",
    "Direct Connection reached this iPhone, but the connection didn't open. Keep the iPhone unlocked and try again. If it still fails, turn on Loopback, or make a new lockdown pairing file on a computer.":
        "直接接続はこの iPhone に届きましたが、リンクを開けませんでした。iPhone のロックを解除したまま、もう一度試してください。それでも失敗する場合は、Loopback をオンにするか、コンピュータで新しい lockdown ペアリングファイルを作成してください。",
    "In Shortcuts, tap + and name the new shortcut exactly “%@”.":
        "ショートカットで + をタップし、新しいショートカットの名前を正確に「%@」にします。",
    "No answer":
        "応答なし",
    "On mobile data, without Wi-Fi":
        "Wi-Fi なしのモバイルデータ通信時",
    "Open Shortcuts":
        "ショートカットを開く",
    "Open idevice_pair on the computer, pick this iPhone, choose “Lockdown”, and save the file. A pairing file exported from iLoader works too.":
        "コンピュータで idevice_pair を開き、この iPhone を選択し、「Lockdown」を選んでファイルを保存します。iLoader から書き出したペアリングファイルも使えます。",
    "Or connect without a VPN, with a pairing file made once on a computer.":
        "または、コンピュータで一度だけ作成したペアリングファイルで、VPN なしで接続できます。",
    "Ready, with Personal Hotspot":
        "準備完了（インターネット共有を使用）",
    "Send the file to this iPhone, then import it here.":
        "ファイルをこの iPhone に送り、ここで読み込みます。",
    "Set up Direct Connection":
        "直接接続を設定",
    "Status":
        "状態",
    "This iPhone doesn't answer on its own address. In Finder, iTunes or Apple Devices on your computer, turn on “Show this iPhone when on Wi-Fi”, then check again.":
        "この iPhone は自身のアドレスで応答しません。コンピュータの Finder、iTunes、または Apple デバイスで「Wi-Fi がオンになっているときにこの iPhone を表示」をオンにしてから、もう一度確認してください。",
    "This iPhone doesn't know the lockdown pairing file Direct Connection uses: it's for another iPhone, or this one was erased or its computers' trust reset since. Make a new one on a computer and import it under Tools › Pairing.":
        "この iPhone は、直接接続が使う lockdown ペアリングファイルを認識しません。別の iPhone 用のファイルか、その後この iPhone が消去されたか、コンピュータへの信頼がリセットされています。コンピュータで新しく作成し、「ツール › ペアリング」で読み込んでください。",
    "This iPhone has no Wi-Fi or Personal Hotspot address now. Join any Wi-Fi, or turn on Personal Hotspot.":
        "この iPhone には今、Wi-Fi またはインターネット共有のアドレスがありません。いずれかの Wi-Fi に接続するか、インターネット共有をオンにしてください。",
    "This iPhone is locked, so Direct Connection couldn't open. Unlock it, then try again.":
        "この iPhone はロックされているため、直接接続を開けませんでした。ロックを解除してから、もう一度試してください。",
    "This iPhone is on mobile data. Continue in iLoader X to turn on Personal Hotspot.":
        "この iPhone はモバイルデータ通信中です。iLoader X で続けてインターネット共有をオンにしてください。",
    "Turn on Personal Hotspot when needed":
        "必要なときにインターネット共有をオンにする",
    "Without Wi-Fi, this iPhone needs Personal Hotspot on for an address of its own. A shortcut turns it on when iLoader X needs it. Your plan has to include Personal Hotspot.":
        "Wi-Fi がない場合、この iPhone が自身のアドレスを持つにはインターネット共有をオンにする必要があります。iLoader X が必要とするときに、ショートカットがオンにします。ご契約のプランにインターネット共有が含まれている必要があります。",
    "iLoader X can reach this iPhone on its own Wi-Fi or Personal Hotspot address, with no VPN. It needs a lockdown pairing file, made once on a computer. After that, the computer isn't needed again.":
        "iLoader X は、VPN なしで、この iPhone 自身の Wi-Fi またはインターネット共有のアドレスに接続できます。コンピュータで一度だけ作成する lockdown ペアリングファイルが必要です。その後、コンピュータは不要です。",
    "iLoader X leaves Personal Hotspot on. Turn it off in Control Center when you're done.":
        "iLoader X はインターネット共有をオンのままにします。使い終わったらコントロールセンターでオフにしてください。",
    "iOS blocked the connection. Turn on Local Network for iLoader X in Settings › Privacy & Security › Local Network, then check again.":
        "iOS が接続をブロックしました。「設定 › プライバシーとセキュリティ › ローカルネットワーク」で iLoader X をオンにしてから、もう一度確認してください。",
    "%@ is a Remote pairing file, which the rest of iLoader X uses. Tap “Check Direct Connection” to see whether this iPhone opens with it too. If it doesn't, make a Lockdown one.":
        "%@ は Remote pairing ファイルで、iLoader X のほかの機能が使う種類です。「直接接続を確認」をタップして、この iPhone がこのファイルでも開くか確認してください。開かない場合は、Lockdown ファイルを作成してください。",
    "Remote pairing file: iOS closed the connection before reading it, as it does when the iPhone connects to itself. The file still works through Loopback.":
        "Remote pairing ファイル：iOS はファイルを読む前に接続を閉じました。iPhone が自分自身に接続するとこうなります。このファイルは Loopback 経由では引き続き使えます。",
    "Remote pairing file: the pairing service answered, but the connection didn't open.":
        "Remote pairing ファイル：ペアリングサービスは応答しましたが、接続は開きませんでした。",
    "Remote pairing file: not tried, because this iPhone's pairing service didn't answer.":
        "Remote pairing ファイル：この iPhone のペアリングサービスが応答しなかったため、試していません。",
    "%@ isn't used: iLoader X already has a Remote pairing file, and checks Direct Connection with that one. To change it, use “Import pairing file” in Tools › Pairing.":
        "%@ は使われません。iLoader X にはすでに Remote pairing ファイルがあり、直接接続の確認にはそちらを使います。変更するには、「ツール › ペアリング」の「ペアリングファイルをインポート」を使ってください。",
    "Direct Connection works with the Lockdown file: iLoader X reached this iPhone without a VPN.":
        "直接接続は Lockdown ファイルで機能しています。iLoader X は VPN なしでこの iPhone に接続できました。",
    "Direct Connection works with the Remote pairing file: iLoader X reached this iPhone without a VPN.":
        "直接接続は Remote pairing ファイルで機能しています。iLoader X は VPN なしでこの iPhone に接続できました。",
    "%@ is a Remote pairing file. Direct Connection doesn't need it: it keeps using the Lockdown file it already has.":
        "%@ は Remote pairing ファイルです。直接接続には必要ありません。すでにある Lockdown ファイルを引き続き使用します。",
    "This iPhone answers without a VPN, but doesn't open Direct Connection with a Remote pairing file. Make a Lockdown one with the steps above, then import it.":
        "この iPhone は VPN なしで応答しますが、Remote pairing ファイルでは直接接続を開きません。上の手順で Lockdown ファイルを作成してから読み込んでください。",
    "This iPhone answers without a VPN. Now it needs a Lockdown pairing file: make it with the steps above, then import it.":
        "この iPhone は VPN なしで応答しています。次に Lockdown ペアリングファイルが必要です。上の手順で作成してから読み込んでください。",
    "Until it opens, installing and refreshing work with Loopback on.":
        "開くまでは、Loopbackをオンにすればインストールと更新ができます。",
    "its Lockdown record is incomplete. Save the file again with idevice_pair.":
        "Lockdownレコードが不完全です。idevice_pairでファイルを保存し直してください。",
    "The look of the tool tiles and app tiles inside iLoader X: iLoader X's glass, or siboot X's white glyphs on a pattern, both in the main color. The apps' own icons stay the same.":
        "iLoader X 内のツールとアプリのタイルの見た目：iLoader X のガラス、または siboot X の柄に白いグリフ。どちらもメインカラーで描かれます。各アプリ自身のアイコンは変わりません。",
    "The page, cards, popups and quiet buttons use a faint shade of it.":
        "背景、カード、ポップアップ、控えめなボタンに、この色の淡い色調が使われます。",
    "Garnet": "ガーネット",
    "Pause to switch VPNs":
        "VPN を切り替えるために一時停止",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. Install then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "別の VPN を通さないと Apple に接続できない地域向けです。iOS では一度に 1 つの VPN しか動作しません。オンにすると、インストールは Apple へのサインイン、ダウンロード、署名のためにご自身の VPN に切り替えるまで待機し、その後インストールのために Loopback に戻すまでもう一度待機します。",
    "Switch to your VPN":
        "ご自身の VPN に切り替える",
    "iLoader X has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "この iPhone から必要なものは、ひとまず取得できました。次に Apple にサインインし、アプリをダウンロードして、Apple に署名してもらいます。",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Apple への接続に使っている VPN をオンにしてください。Loopback は iOS が自動的にオフにします。",
    "Come back here and tap Continue. iLoader X asks for Loopback again when it's time to install.":
        "ここに戻って「続ける」をタップしてください。インストールの段階になると、iLoader X がもう一度 Loopback を求めます。",
    "Turn on your own VPN, then open iLoader X and tap Continue.":
        "ご自身の VPN をオンにしてから、iLoader X を開いて「続ける」をタップしてください。",
    "Add Loopback to it from iLoader X: Settings › Backup connection.":
        "iLoader X から Loopback を追加します：設定 › 予備の接続。",
    "Backup connection on": "予備の接続がオン",
    "Backup connection": "予備の接続",
    "Check the connection": "接続を確認",
    "Couldn't connect to this iPhone": "この iPhone に接続できませんでした",
    "Couldn't connect": "接続できませんでした",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "デバイス IP が %@ になっています。これはこの iPhone 自身のアドレスの一つで、iOS はアプリがそこへ接続することを許可しません。「設定 › 予備の接続 › デバイス IP」を初期値の 10.7.0.1 に戻してください。これはトンネルの向こう側の端点で、この iPhone 側の端点ではありません。",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only iLoader X's connection, not your internet traffic.":
        "無料の WireGuard アプリでオンにする VPN「Loopback」を通ります。この iPhone の中だけで動作し、運ぶのは iLoader X の接続だけで、インターネットの通信は通りません。",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: iLoader X's Settings show how, under Backup connection.":
        "LocalDevVPN がインストールされておらず、App Store からも削除されています。代わりに WireGuard の Loopback を使ってください。方法は iLoader X の設定の「予備の接続」で確認できます。",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "Wi-Fi がない場合は、「設定」アプリで「インターネット共有」を開き、「ほかの人の接続を許可」をオンにします。実際に誰かが接続する必要はありません。",
    "No Wi-Fi or hotspot": "Wi-Fi もインターネット共有もオフ",
    "Still not connecting? Use the backup connection:": "まだ接続できない場合は、予備の接続を使います：",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "「設定 › 予備の接続 › デバイス IP」に入力されているアドレスは、この iPhone が既に持っているものです。そのため、接続先が存在しません。",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "まず、もう一方のネットワークをお試しください。Wi-Fi をお使いならインターネット共有、インターネット共有をお使いなら Wi-Fi です。",
    "Use the backup connection": "予備の接続を使う",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard はオンですが、何も返ってきません。WireGuard で「Loopback」という名前のトンネルをオンにして、もう一度お試しください。",
    "You only need this when iLoader X can't connect to this iPhone by itself.":
        "必要になるのは、iLoader X が自力でこの iPhone に接続できないときだけです。",
    "iLoader X connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "iLoader X は Wi-Fi を通じてこの iPhone に接続します。「設定」アプリで「Wi-Fi」を開き、ネットワークに接続してください。",
    "iLoader X connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "iLoader X は Wi-Fi を通じてこの iPhone に接続します。ネットワークに接続するか、インターネット共有をオンにして、もう一度お試しください。",
    "iLoader X connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "iLoader X は Wi-Fi を通じてこの iPhone に接続します。Wi-Fi がない場合は、代わりにインターネット共有をオンにしてください。実際に誰かが接続する必要はありません。",
    "iLoader X couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in iLoader X's Settings, under Backup connection.":
        "iLoader X はこの iPhone に接続できませんでした。もう一方のネットワークをお試しください。Wi-Fi をお使いならインターネット共有、インターネット共有をお使いなら Wi-Fi です。それでもうまくいかない場合は、iLoader X の設定にある「予備の接続」を設定してください。",
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS がこの iPhone 上で %@ への接続を拒否しました（何も送信されていません）。iOS は、トンネルのこの iPhone 側の端点のような、この iPhone 自身のアドレスへの接続を拒否します。「設定 › 予備の接続 › デバイス IP」は、トンネルの向こう側の端点である初期値の 10.7.0.1 でなければなりません。既にそうなっている場合は、Loopback をオフにしてからオンに戻し、もう一度お試しください。",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS では一度に 1 つの VPN しか動作しないため、Loopback をオンにすると他の VPN はオフになります。",
    "Checking": "確認中",
    "Loopback, for when Direct Connection doesn't open. Leave it off otherwise.":
        "Direct Connectionが開かないときのためのLoopbackです。それ以外はオフのままにしてください。",
    "Loopback, which iLoader X connects through until Direct Connection is set up.":
        "Loopbackです。Direct Connectionを設定するまで、iLoader Xはこれを通して接続します。",
    "Reaches this iPhone without a VPN, on Wi-Fi or with Personal Hotspot on. The backup connection is used when it doesn't answer.":
        "VPNなしで、Wi-Fiまたはインターネット共有がオンのときにこのiPhoneに接続します。応答がないときは予備の接続を使います。",
    "iLoader X connects to this iPhone through Loopback: a VPN in WireGuard that hands this iPhone's connections back to it.":
        "iLoader XはLoopbackを通してこのiPhoneに接続します。LoopbackはこのiPhoneの接続を自分自身に戻すWireGuardのVPNです。",
    "Connection": "接続",
    "iOS hands iLoader X its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "iLoader X 自身のクラッシュは、次に開いたときに iOS から渡されます。SideStore、LiveContainer、Madeira のクラッシュログはこの iPhone から読み取ります。",

    // MARK: - Developer portal, expiry, store sign-in

    "%@ created.": "%@ を作成しました。",
    "%@ deleted.": "%@ を削除しました。",
    "%@ is registered. Apps signed from now on can be installed on it.":
        "%@ を登録しました。今後署名するAppはこのデバイスにインストールできます。",
    "%@: open iLoader X and refresh to keep using them.": "%@：使い続けるには iLoader X を開いて更新してください。",
    "%d days before": "%d日前",
    "%d more": "ほか%d件",
    "1 day before": "1日前",
    "A free Apple ID makes 10 App IDs in 7 days, and deleting one doesn't give its place back sooner.":
        "無料の Apple ID で作成できる App ID は7日間に10個です。削除しても枠が早く戻ることはありません。",
    "A team's profiles hold every device registered with it. A free Apple ID can't take one off again.":
        "チームのプロファイルには、登録されたすべてのデバイスが含まれます。無料の Apple ID では、登録したデバイスをあとから外せません。",
    "App expiry": "Appの有効期限",
    "App groups": "Appグループ",
    "Apple's answer has no profile in it.": "Apple の応答にプロファイルが含まれていません。",
    "Apps of the same team that share a group can share files.": "同じチームでグループを共有するAppは、ファイルを共有できます。",
    "Apps that expire in %d days": "%d日後に期限が切れるApp",
    "Apps that expire tomorrow": "明日期限が切れるApp",
    "Apps that share files through it can't be refreshed until it's made again.":
        "このグループでファイルを共有しているAppは、作り直すまで更新できません。",
    "Couldn't refresh in the background": "バックグラウンドで更新できませんでした",
    "Create": "作成",
    "Creating": "作成中",
    "Delete %@?": "%@ を削除しますか？",
    "Delete app": "Appを削除",
    "Deleting": "削除中",
    "Developer portal": "デベロッパポータル",
    "Download profile": "プロファイルをダウンロード",
    "Downloading the profile": "プロファイルをダウンロード中",
    "Expires in %d days": "あと%d日で期限切れ",
    "In the background, iLoader X refreshes the apps with less than 3 days left when iOS lets it, usually while the iPhone charges. Direct Connection or Loopback has to be on then, and iOS doesn't promise when, or whether, it runs.":
        "バックグラウンドでは、残り3日未満のAppを iOS が許可したとき（通常は iPhone の充電中）に更新します。そのとき Direct Connection か Loopback がオンになっている必要があります。いつ実行されるか、実行されるかどうかも iOS は保証しません。",
    "New App ID": "新規 App ID",
    "New app group": "新規Appグループ",
    "No app groups yet.": "Appグループはまだありません。",
    "No devices registered yet.": "登録済みのデバイスはまだありません。",
    "Notifications are off for iLoader X. Turn them on in Settings › Notifications.":
        "iLoader X の通知がオフになっています。「設定 › 通知」でオンにしてください。",
    "Open them signed in": "サインイン済みで開く",
    "Options for %@": "%@ のオプション",
    "Read the portal": "ポータルを読み込む",
    "Reading the portal": "ポータルを読み込み中",
    "Refresh in the background": "バックグラウンドで更新",
    "Register": "登録",
    "Register a device": "デバイスを登録",
    "Registering": "登録中",
    "Remind me": "通知するタイミング",
    "Remind me before apps expire": "Appの期限が切れる前に通知",
    "Hand over the password without asking": "確認せずにパスワードを渡す",
    "SideStore installed with your Apple ID opens already signed in. It gets a sign-in of its own, which Apple sends a code for the first time, and your certificate, not your password. AltStore and older SideStore builds sign in only with the password: you're asked before they get it, unless the second switch is on. A small library added to the store moves all this into its Keychain the first time it opens, then deletes the file it came in. Open the store right after installing it.":
        "あなたの Apple ID でインストールした SideStore は、サインイン済みの状態で開きます。渡されるのは SideStore 専用のサインイン（初回のみ Apple がコードを送ります）と証明書で、パスワードではありません。AltStore と古い SideStore はパスワードでしかサインインできません。2 つ目のスイッチがオフなら、渡す前に確認します。ストアに追加した小さなライブラリが、最初に開いたときにこれらをストアのキーチェーンへ移し、届いたファイルを削除します。インストールしたらすぐにストアを開いてください。",
    "Sign in for %@?": "%@ 用にサインインしますか？",
    "%@ can't use iLoader X's own sign-in, so it needs one of its own to open signed in. Apple sends a code, and it's asked for only this once. Without it, the app is installed all the same and asks for your Apple ID when it opens.":
        "%@ は iLoader X のサインインを使えないため、サインイン済みで開くには専用のサインインが必要です。Apple からコードが届きますが、求められるのは今回だけです。行わなくてもアプリはインストールされ、開いたときに Apple ID を求めます。",
    "Sign in for %@": "%@ 用にサインイン",
    "Not now": "今はしない",
    "Open %@ signed in?": "%@ をサインイン済みで開きますか？",
    "%@ signs in only with your Apple ID's password. iLoader X can put it in its Keychain, where %@ would keep it anyway.":
        "%@ は Apple ID のパスワードでしかサインインできません。iLoader X がアプリのキーチェーンに入れることができます。%@ はいずれにせよそこに保存します。",
    "Hand it over": "渡す",
    "It asks for it itself": "アプリに入力する",
    "Open iLoader X to answer.": "iLoader X を開いて回答してください。",
    "Open AltStore from your Home Screen: it signs in with your Apple ID by itself.":
        "ホーム画面から AltStore を開きます。Apple ID で自動的にサインインします。",
    "SideStore has an Account.sideconf you exported, and asks for its file password. Delete it in the Files app to stop that.":
        "SideStore に、あなたが書き出した Account.sideconf があり、ファイルのパスワードを求めます。止めるには「ファイル」App で削除してください。",
    "iLoader X couldn't sign in for %@ (%@), so it asks for your Apple ID when it opens. Install it again to try once more.":
        "iLoader X は %@ 用にサインインできませんでした（%@）。そのため、開いたときに Apple ID を求めます。もう一度試すには、再インストールしてください。",
    "That isn't a UDID. It's 40 letters and digits, or 8 and 16 with a dash between them.":
        "UDID ではありません。40文字の英数字か、ハイフンで区切った8文字と16文字です。",
    "That isn't an identifier. It's two or more parts with dots between them, such as com.example.app, in letters, digits and dashes.":
        "識別子ではありません。com.example.app のように、ピリオドで区切った2つ以上の部分を、英数字とハイフンで入力します。",
    "The App expiry widgets, for the Home Screen and the Lock Screen, show the same dates.":
        "ホーム画面とロック画面用の App expiry ウィジェットにも同じ日付が表示されます。",
    "The Home Screen and Lock Screen widgets need an app group, which this copy of iLoader X wasn't signed with. Install it with siboot X or iLoader X to use them.":
        "ホーム画面とロック画面のウィジェットにはAppグループが必要ですが、この iLoader X はグループ付きで署名されていません。使うには siboot X か iLoader X でインストールしてください。",
    "The app that uses it opens until its profile runs out, but can't be refreshed: it needs a new App ID.":
        "これを使うAppはプロファイルの期限まで開けますが、更新はできません。新しい App ID が必要です。",
    "This deletes the app and its data from the iPhone. Its App ID stays with your Apple ID.":
        "Appとそのデータが iPhone から削除されます。App ID は Apple ID に残ります。",
    "the file isn't the one its source describes (its SHA-256 differs), so it wasn't kept":
        "ファイルがソースの記載と一致しない（SHA-256 が異なる）ため、保存しませんでした",

    // MARK: - Anisette client configuration

    "An empty field goes back to iLoader X's own value. Another client info, device identifier or local user ID is another Mac to Apple: it gets an identity and a sign-in of its own, and the ones of before come back with their values.":
        "空欄にすると iLoader X 自身の値に戻ります。クライアント情報、デバイス識別子、ローカルユーザIDを変えると、Apple からは別の Mac に見えます。専用のIDとサインインが作られ、値を戻せば以前のものも戻ります。",
    "Apple sees another Mac now: the next sign-in may ask for a verification code.":
        "Apple からは別の Mac に見えるようになりました。次のサインインで確認コードを求められることがあります。",
    "As Apple gives it": "Apple が決めた値",
    "Ask the server": "サーバに問い合わせる",
    "Asking the server…": "サーバに問い合わせ中…",
    "Changed: %@": "変更済み: %@",
    "Client configuration": "クライアント設定",
    "Configuration file": "設定ファイル",
    "Device and identity": "デバイスとID",
    "Device identifier": "デバイス識別子",
    "Environment": "環境",
    "Every value goes back to iLoader X's own.": "すべての値が iLoader X 自身の値に戻ります。",
    "From an anisette server": "anisette サーバから",
    "Interactive": "項目ごと",
    "It's used from the next request on.": "次のリクエストから使われます。",
    "It's used when anisette is made on this iPhone.": "anisette をこの iPhone で作るときに使われます。",
    "Language and region": "言語と地域",
    "Local user ID": "ローカルユーザID",
    "Made for each request": "リクエストごとに作られるもの",
    "Made on this iPhone each time. It can't be set.": "毎回この iPhone で作られます。設定はできません。",
    "Made with the identity": "IDと一緒に作成",
    "No anisette server answered: %@": "応答した anisette サーバがありません: %@",
    "Not sent": "送信しない",
    "Nothing changed.": "変更はありません。",
    "Primary client headers": "主なクライアントヘッダ",
    "Reset and sign out": "リセットしてサインアウト",
    "Reset to defaults": "デフォルトに戻す",
    "Reset to defaults?": "デフォルトに戻しますか？",
    "Routing info": "ルーティング情報",
    "Saved": "保存しました",
    "Serial number": "シリアル番号",
    "That didn't work": "うまくいきませんでした",
    "That isn't a client configuration.": "クライアント設定ではありません。",
    "The time of the request, sent along with a time zone.": "リクエストの時刻。時間帯を設定すると一緒に送られます。",
    "These are the values in use.": "これが使用中の値です。",
    "This %1$@ can't be sent. It should look like %2$@.": "この値は送れません（%1$@）。%2$@ のような形にしてください。",
    "This iPhone's identity, as Apple made it. It can't be set.": "Apple が作ったこの iPhone のID。設定はできません。",
    "Time zone": "時間帯",
    "Use these values": "これらの値を使う",
    "Used only while anisette is made on this iPhone: a server says itself what it is.":
        "anisette をこの iPhone で作るときだけ使われます。サーバは自分が何であるかを自分で伝えます。",
    "What this iPhone tells Apple it is when it makes the anisette.":
        "この iPhone が anisette を作るとき、Apple に何と名乗るか。",
    "What your anisette server says it is, or the first that answers.":
        "使っている anisette サーバ、または最初に応答したサーバが何と名乗るか。",
    "Xcode version": "Xcode のバージョン",
    "iLoader X's own values are in use.": "iLoader X 自身の値を使用中です。",
    "Back to the default configuration": "デフォルトの設定に戻しました",
    "Clear the anisette data kept on this iPhone": "この iPhone に保存された anisette データを消去",
    "This signs you out of your Apple ID and clears the anisette data (adi.pb) in use now. Your signing certificate stays, and so does the Apple ID saved in iLoader X.":
        "Apple ID からサインアウトし、使用中の anisette データ（adi.pb）を消去します。署名用の証明書と、iLoader X に保存した Apple ID は残ります。",
    "Keep the client configuration": "クライアント設定を残す",
    "adi.pb cleared": "adi.pb を消去しました",
    "Signed out. The next sign-in makes a new identity and may ask for a verification code.":
        "サインアウトしました。次のサインインで新しいIDが作られ、確認コードを求められることがあります。",
    "Apple refused every anisette identity made on this iPhone (error -29004, “possible environment mismatch”) before checking your password. It isn't about your Apple ID or your password: Apple takes only a few new identities, at random. Try again: iLoader X goes on with new ones, and keeps the first one Apple takes.":
        "Apple はパスワードを確認する前に、この iPhone で作成した anisette ID をすべて拒否しました（エラー -29004、「possible environment mismatch」）。Apple ID やパスワードの問題ではありません。Apple が受け付ける新しい ID はごく一部で、無作為です。もう一度お試しください。iLoader X は新しい ID で続け、Apple が最初に受け付けたものを保存します。",

    // MARK: - SideInstaller 2.7.2

    "My apps|Refresh":
        "更新",
    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "LiveContainer に %@ がないか、非表示またはロックされています。もう一度アプリを読み込んでください。",
    "“%@” (%@) will be removed. iLoader X can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "「%@」（%@）が削除されます。このファイルからインストールしたアプリは、新しいプロビジョニングプロファイルで引き続き更新できますが、このファイルがないと署名し直すことはできません。",
    "Refresh every day":
        "毎日更新する",
    "In the Shortcuts app, make a new shortcut.":
        "「ショートカット」アプリで、新規ショートカットを作ります。",
    "Add “Set VPN”, and have it connect to Loopback.":
        "「VPNを設定」を追加し、Loopback に接続するようにします。",
    "Add iLoader X's “Refresh All Apps”, then “Show Notification” with its result.":
        "iLoader X の「Refresh All Apps」を追加し、続けて「通知を表示」を追加してその結果を使います。",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "「オートメーション」で「時刻」を追加し、「毎日」と「すぐに実行」を選びます。そのあと、このショートカットを選びます。",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: iLoader X signs with that one too, and nothing is revoked.":
        "この Apple ID で SideStore にサインインしている場合は、上の「SideStore の証明書を使う」をタップしてください。iLoader X もその証明書で署名し、何も失効しません。",
    "it has new entitlements":
        "新しいエンタイトルメントがあります",
    "its IPA here is another version":
        "ここにある IPA は別のバージョンです",
    "its customization has changed":
        "カスタマイズの内容が変わりました",
    "its extensions have profiles of their own":
        "拡張機能に専用のプロファイルがあります",
    "Refresh them every day with Shortcuts":
        "ショートカットで毎日更新する",
    "%@ has to be signed again this time, and iLoader X doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "%@ は今回、署名し直す必要がありますが、インストールに使った IPA が iLoader X にありません。「インストール」タブで、その IPA か新しい IPA を使ってもう一度インストールしてください。データはそのまま残ります。",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ は Apple から新しいプロビジョニングプロファイルを受け取り、7日間が数え直されます。それで足りない場合は、署名してインストールし直します。データはそのまま残ります。",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d 個のアプリが Apple から新しいプロビジョニングプロファイルを受け取り、7日間が数え直されます。それで足りないアプリは、署名してインストールし直します。データはそのまま残ります。",
    "%d app can be refreshed from this page.":
        "このページから %d 個のアプリを更新できます。",
    "%d apps can be refreshed from this page.":
        "このページから %d 個のアプリを更新できます。",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore から証明書が送られてきませんでした。SideStore にまだサインインしていない場合、SideStore に証明書はありません。この Apple ID で SideStore にサインインしてから、もう一度お試しください。",
    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "リリース前のビルドなので、不安定な場合があります。この iPhone にあるコピーに上書きでインストールされ、データは残ります。",
    "Beta builds":
        "ベータ版ビルド",
    "Builds from before a release. They may be unstable.":
        "リリース前のビルドです。不安定な場合があります。",
    "Screenshots":
        "スクリーンショット",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, iLoader X can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple はこの Apple ID に 2 つ目の署名用証明書を発行しません。この Apple ID で SideStore にサインインしている場合は、iLoader X も SideStore の証明書で署名でき、何も失効しません。サインインしていない場合は、既存の証明書を失効させてください。インストールを続行できますが、この操作は取り消せません。",
    "Apple kept %d of %d: %@":
        "Apple が %d/%d 個を残しました：%@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "保存しました。%@ は、署名してインストールし直すとアプリグループを使えます。",
    "Remove this device?":
        "このデバイスを削除しますか？",
    "Delete this profile?":
        "このプロファイルを削除しますか？",
    "Delete all %d profiles?":
        "%d 個のプロファイルをすべて削除しますか？",
    "Delete all":
        "すべて削除",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "「%@」用に作られたプロファイルは、このデバイスでは無効になります。Apple がリストに無効として残すことがあり、有料チームでは今のメンバーシップ年度の枠を使ったままになります。",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "「%@」は Apple のポータルから消えます。インストール済みのアプリは期限が切れるまで開けます。",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "手動で作成したものも含まれます。インストール済みのアプリは期限が切れるまで開け、次のインストールか更新のときに Apple が新しいプロファイルを作ります。",
    "Disabled":
        "無効",
    "Add capabilities":
        "機能を追加",
    "Provisioning profiles":
        "プロビジョニングプロファイル",
    "No provisioning profiles yet.":
        "プロビジョニングプロファイルはまだありません。",
    "Your team has no app groups yet. Add one under App groups.":
        "チームにはまだアプリグループがありません。「アプリグループ」で追加してください。",
    "Saving puts these in place of the ones it has.":
        "保存すると、今のグループがこれらに置き換わります。",
    "It has app groups on. Apple tells which only in its profile.":
        "アプリグループが有効です。どのグループかは、Apple がプロファイルの中でだけ示します。",
    "Read its app groups":
        "アプリグループを読み込む",
    "In LiveContainer":
        "LiveContainer 内",
    "LiveContainer's apps couldn't be read: %@":
        "LiveContainer のアプリを読み込めませんでした：%@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "表示できるアプリがありません。非表示やロック中のアプリ、LiveContainer がコピーと共有しているアプリは表示されません。",
    "Each opens straight in LiveContainer, with JIT on.":
        "それぞれ JIT を有効にして、LiveContainer で直接開きます。",

    // MARK: - Extensions, App IDs, LiveContainer's copies and Update all

    "An App ID for each extension": "拡張機能ごとに App ID を使う",
    "An App ID for each extension (%d more)": "拡張機能ごとに App ID を使う（あと %d 個）",
    "An install is already running. Wait for it to finish, then update.":
        "インストールがすでに実行中です。終わるまで待ってからアップデートしてください。",
    "Another LiveContainer": "別の LiveContainer",
    "Couldn't make %@: %@": "%@ を作成できませんでした：%@",
    "Downloading %@": "%@ をダウンロード中",
    "Each extension is signed with a profile of its own, and takes one more of your Apple ID's App IDs: %d here.":
        "拡張機能はそれぞれ専用のプロファイルで署名され、Apple ID の App ID を 1 個ずつ使います。このアプリでは %d 個です。",
    "Extensions": "拡張機能",
    "Extensions are signed with the app's profile and take no App IDs. If iOS refuses the app that way, or an extension doesn't work, give each its own.":
        "拡張機能はアプリのプロファイルで署名され、App ID を使いません。そのために iOS がアプリを拒否する場合や、動かない拡張機能がある場合は、それぞれに App ID を割り当ててください。",
    "Extensions refused": "拡張機能が拒否されました",
    "Install without extensions": "拡張機能なしでインストール",
    "Its Apple Watch app is left out: it can't be sideloaded with the app.":
        "Apple Watch 用アプリは含まれません。アプリと一緒にサイドロードできないためです。",
    "Its widgets, share sheets and other extensions aren't installed.":
        "ウィジェット、共有シートなどの拡張機能はインストールされません。",
    "Leave out all extensions": "すべての拡張機能を外す",
    "Nothing was updated.": "何もアップデートされませんでした。",
    "Runs more of LiveContainer's apps at once: a copy with its own name and icon, without SideStore, that shares its apps. It's made from this LiveContainer and picked as your .ipa. Then tap Install.":
        "LiveContainer のアプリをより多く同時に動かせます。独自の名前とアイコンを持ち、SideStore を含まず、アプリを共有するコピーです。この LiveContainer から作成され、.ipa として選択されます。そのあと「インストール」をタップしてください。",
    "Show your App IDs": "App ID を表示",
    "Signed as an App ID you have already, the app takes no new one. It replaces the app installed with it, and opens that app's data.":
        "すでに持っている App ID で署名すると、新しい App ID は使われません。その App ID でインストールされているアプリを置き換え、そのアプリのデータを開きます。",
    "Signed as the App ID %@, chosen under App IDs, it installs as that.":
        "「App ID」で選んだ App ID %@ で署名され、その ID でインストールされます。",
    "Signing registers an App ID for the app and one for each extension, as set under Customize. Each counts for 7 days.":
        "「カスタマイズ」の設定に従い、署名するとアプリに 1 個、拡張機能ごとに 1 個の App ID が登録されます。それぞれ 7 日間カウントされます。",
    "The app's own": "アプリ自身のもの",
    "These are downloaded, signed with your Apple ID and installed over the copies on this device, keeping their data: %@.":
        "次のアプリをダウンロードし、あなたの Apple ID で署名して、この端末にあるコピーに上書きインストールします。データはそのまま残ります：%@。",
    "These are downloaded, signed with your certificate and installed over the copies on this device, keeping their data: %@.":
        "次のアプリをダウンロードし、あなたの証明書で署名して、この端末にあるコピーに上書きインストールします。データはそのまま残ります：%@。",
    "This Apple ID has no App IDs yet.": "この Apple ID にはまだ App ID がありません。",
    "Update all": "すべてアップデート",
    "Update all apps?": "すべてのアプリをアップデートしますか？",
    "Updated %d of %d apps.": "%d／%d 個のアプリをアップデートしました。",
    "Updated.": "アップデートしました。",
    "Updating %@": "%@ をアップデート中",
    "Your choice for %@ is saved. Tap Install again to sign it that way.":
        "%@ についての選択を保存しました。もう一度「インストール」をタップすると、その方法で署名します。",
    "iOS refused %@ with its extensions (%@). Install it from the Install tab: under Advanced › Customize › Extensions, give each extension an App ID or leave them out.":
        "iOS が拡張機能付きの %@ を拒否しました（%@）。「インストール」タブからインストールしてください。「詳細設定 › カスタマイズ › 拡張機能」で、拡張機能ごとに App ID を割り当てるか、拡張機能を外します。",
    "iOS refused %@ with its extensions signed with the app's profile. Sign it again another way? Your choice is kept for this app's refreshes.":
        "拡張機能をアプリのプロファイルで署名した %@ を iOS が拒否しました。別の方法で署名し直しますか？選択はこのアプリの更新でも使われます。",
    "iOS refused %@ with its extensions. Open iLoader X and choose how to go on.":
        "iOS が拡張機能付きの %@ を拒否しました。iLoader X を開いて、続け方を選んでください。",
    "iOS refused %@ with its extensions. Sign it again without them? Your choice is kept for this app's refreshes.":
        "iOS が拡張機能付きの %@ を拒否しました。拡張機能なしで署名し直しますか？選択はこのアプリの更新でも使われます。",
    "the file its source has isn't this app, so it wasn't kept": "ソースにあるファイルがこのアプリではないため、保存しませんでした",
]
