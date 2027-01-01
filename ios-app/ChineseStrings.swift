import Foundation

/// Simplified Chinese translations (same rules as `spanishStrings`). Uses Apple's
/// zh-Hans wording for Settings paths and "tap", full-width punctuation, 吊销 for
/// "revoke", and 你 for "you".

let chineseStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "取消",
    "Copy": "复制",
    "Copy logs": "复制日志",
    "Email": "电子邮件",
    "Password": "密码",
    "Install": "安装",
    "Installing": "正在安装",
    "Cancelling": "正在取消",
    "Installed": "已安装",
    "Something went wrong": "出了点问题",
    "an app by iamgasgass": "由 iamgasgass 打造的应用",
    "device": "设备",

    // MARK: - Welcome

    "I have accepted the": "我已接受",
    "Start": "开始",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "你需要一个配对文件",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. iLoader X walks you through it.":
        "本机运行 iOS %@。只有 iOS %@ 能与自身配对，因此你需要在电脑上用 jitterbugpair 或 pymobiledevice3 生成配对文件，再导入到 App 中。iLoader X 会逐步引导你。",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "更新到 iOS %@",
    "This iPhone can run iOS %@, where iLoader X works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "此 iPhone 可以运行 iOS %@。在该版本上，iLoader X 无需电脑即可使用：iPhone 会与自身配对，因此无需生成配对文件。请在 设置 › 通用 › 软件更新 中更新。",
    "OK": "好",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "使用你的 Apple ID 登录",
    "Don't worry, these are stored locally":
        "别担心，这些信息只保存在本机",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "保存在本机的钥匙串中，仅在登录时发送给 Apple。",
    "Continue": "继续",
    "Set this up later": "稍后设置",
    "Add Apple ID": "添加 Apple ID",
    "Edit Apple ID": "编辑 Apple ID",
    "Save": "存储",
    "Enter the password again to save this Apple ID.": "请再次输入密码以保存此 Apple ID。",
    "Account": "账户",
    "In use": "使用中",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "正在安装或续签应用时，无法更改 Apple ID。",
    "Edit": "编辑",
    "Remove": "移除",
    "No Apple ID saved yet. Add one and iLoader X will use it for every sign-in.":
        "尚未保存 Apple ID。添加一个后，iLoader X 每次登录都会使用它。",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "保存在本机的钥匙串中，仅在登录时发送给 Apple。左滑某一行可修改其密码或将其移除。",
    "Remove this Apple ID?": "移除此 Apple ID？",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@”及其保存的密码将从本机删除。你的 Apple 账户不会有任何变化。",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until iLoader X quits.":
        "本机钥匙串拒绝保存该密码（错误 %d），因此密码只会保留到 iLoader X 退出为止。",
    "No Apple ID saved. Add one in Settings › Account.": "尚未保存 Apple ID。请在“设置 › 账户”中添加一个。",

    "Add your Apple ID": "添加你的 Apple ID",
    "Open Settings with the gear at the top right.": "点按右上角的齿轮打开设置。",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "在“账户”一节中点按“添加 Apple ID”，然后输入你的电子邮件和密码。",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "工具",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "配对",
    "Certificates": "证书",
    "Two-Factor Code": "双重认证验证码",
    "6-digit code": "6 位验证码",
    "Submit": "提交",
    "Enter the code Apple just sent to your trusted device.":
        "请输入 Apple 刚刚发送到你受信任设备的验证码。",
    "Enter the code Apple texted to %@.":
        "输入 Apple 通过短信发送到 %@ 的验证码。",
    "Enter the code Apple texted to your phone.":
        "输入 Apple 通过短信发送到你手机的验证码。",
    "Apple is calling %@. Enter the code you hear.":
        "Apple 正在拨打 %@。请输入你听到的验证码。",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple 正在拨打你的电话。请输入你听到的验证码。",
    "Choose how Apple should send your verification code.":
        "选择 Apple 发送验证码的方式。",
    "Choose How to Get a Code":
        "选择获取验证码的方式",
    "Verify":
        "验证",
    "Didn't get it?":
        "没有收到？",
    "Send a new code to my devices":
        "向我的设备发送新验证码",
    "Text me a new code":
        "通过短信给我发送新验证码",
    "Call me again":
        "再次给我打电话",
    "Send a code to my Apple devices":
        "向我的 Apple 设备发送验证码",
    "Text %@":
        "发短信到 %@",
    "Call %@":
        "拨打 %@",
    "Checking the code…":
        "正在验证验证码…",
    "Requesting a new code…":
        "正在请求新验证码…",
    "Sending a code to your devices…":
        "正在向你的设备发送验证码…",
    "Texting a code to %@…":
        "正在通过短信将验证码发送到 %@…",
    "Calling %@…":
        "正在拨打 %@…",

    // MARK: - Install tab

    "Tunnel connected": "隧道已连接",
    "Update available": "有可用更新",
    "iLoader X %@ is available — you're on %@.":
        "iLoader X %@ 已发布 —— 你当前使用的是 %@。",
    "Get the latest version": "获取最新版本",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "版本说明",
    "What changed in each version, from GitHub.": "来自 GitHub 的各版本更新内容。",
    "New": "新版本",
    "No notes for this version.": "此版本没有说明。",
    "View on GitHub": "在 GitHub 上查看",
    "Open on GitHub": "在 GitHub 上打开",
    "Couldn't load the release notes. Check your connection and try again.": "无法加载版本说明。请检查网络连接后重试。",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub 正在限制来自此网络的请求。请几分钟后重试。",

    "From the website": "从网站安装",
    "Sign it with your Apple ID": "用你的 Apple ID 签名",
    "Install it in LiveContainer": "安装到 LiveContainer",
    "LiveContainer isn't installed on this iPhone.": "这台 iPhone 上没有安装 LiveContainer。",
    "Release": "渠道",
    "Reinstall": "重新安装",
    "Install %@": "安装 %@",
    "Custom .ipa": "自定义 .ipa",
    "Import .ipa": "导入 .ipa",
    "Importing…": "正在导入…",
    "Replace": "更换",
    "or": "或",
    "Paste a download link": "粘贴下载链接",
    "iLoader X recognizes this as %@ and sets it up just like its own download.":
        "iLoader X 识别出这是 %@，会像它自己下载的版本一样完成设置。",
    "Downloading… %d%%": "正在下载… %d%%",
    "Downloading… %@": "正在下载… %@",
    "iOS %@ required": "需要 iOS %@",
    "This iPhone runs iOS %@, which iLoader X can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "此 iPhone 运行的是 iOS %@，iLoader X 无法在该版本上安装。请在 设置 › 通用 › 软件更新 中更新到 iOS %@ 或更高版本。",
    "Pairing code": "配对码",
    "Type this into the prompt in Settings.":
        "将它输入到 设置 中的提示框内。",
    "Install stopped": "安装已停止",
    "Close": "关闭",
    "Yes": "是",
    "No": "否",
    "Closing this popup will end the process. Are you sure?":
        "关闭此弹窗将终止当前流程。确定要关闭吗？",
    "Cancel the install?": "要取消安装吗？",
    "Success: last steps": "成功：最后几步",
    "Action needed": "需要操作",
    "Step %@ of %@": "第 %@ 步，共 %@ 步",
    "Show all steps": "显示所有步骤",
    "Show fewer steps": "收起步骤",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.": "LocalDevVPN 未连接。请先连接，然后重试。",
    "If GitHub is blocked where you are, use a VPN that can proxy your traffic too: iOS runs one VPN at a time, so a local-only tunnel leaves nothing to download SideStore through.":
        "如果你所在的地区无法访问 GitHub，请使用同时能代理流量的 VPN：iOS 一次只能运行一个 VPN，仅限本地的隧道会让 SideStore 无法下载。",

    // MARK: - Install steps

    "Get pairing file": "获取配对文件",
    "Open the device link": "打开设备连接",
    "Sign in to Apple ID": "登录 Apple ID",
    "Download %@": "下载 %@",
    "Use your imported IPA": "使用已导入的 IPA",
    "Use a custom .ipa instead": "改用自定义 .ipa",
    "Pick an .ipa to install.": "请选择要安装的 .ipa。",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "用该 Apple ID 签名后原样安装，不附带配对文件。",
    "Open %@.": "打开 %@。",
    "Sign the app": "为应用签名",
    "Finish setup": "完成设置",

    // MARK: - Pairing tab

    "Pairing file ready": "配对文件已就绪",
    "No pairing file": "没有配对文件",
    "Pairing file": "配对文件",
    "Pairing…": "正在配对…",
    "Regenerate": "重新生成",
    "Generate pairing file": "生成配对文件",
    "Export pairing file": "导出配对文件",
    "Pair in Settings": "在 设置 中配对",
    "Install into an app": "安装到应用",
    "Scanning": "正在扫描",
    "Rescan apps": "重新扫描应用",
    "Scan installed apps": "扫描已安装的应用",
    "%d supported app installed": "已安装 %d 个受支持的应用",
    "%d supported apps installed": "已安装 %d 个受支持的应用",
    "No supported apps found": "未找到受支持的应用",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "请先安装 SideStore、StikDebug 或 Feather 之类的应用，然后重新扫描。",
    "Install pairing": "安装配对文件",
    "Pairing file ready. You can export it or install it into an app below.":
        "配对文件已就绪。你可以导出，或安装到下面的某个应用中。",
    "Pairing file installed into %@.": "配对文件已安装到 %@。",
    "Install pairing into all apps": "将配对文件安装到所有应用",
    "Installing into all apps": "正在安装到所有应用",
    "Pairing file installed into all %d apps.": "配对文件已安装到全部 %d 个应用。",
    "Couldn't write into %@.": "无法写入 %@。",
    "Couldn't write into %@. The pairing file went into %@.":
        "无法写入 %@。配对文件已安装到 %@。",
    "The %@ record isn't a plist dictionary.": "%@ 记录不是 plist 字典。",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "导入配对文件",
    "How do I make one?": "怎么生成？",
    "(Optional)": "（可选）",
    "imported pairing file": "已导入配对文件",
    "No pairing file yet — tap “Import pairing file” first.": "还没有配对文件 — 请先点按“导入配对文件”。",
    "Pairing file missing — import it first.": "缺少配对文件 — 请先导入。",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ 不是配对文件。请选择电脑生成的文件 — 包含本机配对记录的 .mobiledevicepairing 或 .plist。",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ 无法自行生成配对文件，那需要 iOS %@。请在“配对文件”中导入一个在电脑上生成的文件，然后重试。",

    // MARK: - Pairing service status

    "not paired": "未配对",
    "connected": "已连接",
    "requesting Local Network…": "正在请求本地网络权限…",
    "Local Network denied": "本地网络权限被拒绝",
    "waiting for device…": "正在等待设备…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "正在广播 —— 打开 设置 › 隐私与安全性 › 开发者模式",
    "enter PIN %@ in Settings": "在 设置 中输入 PIN 码 %@",
    "paired: %@ (%dB)": "已配对：%@（%d B）",
    "failed: empty pairing file": "失败：配对文件为空",
    "failed: %@": "失败：%@",
    "Pairing is already in progress.": "配对已在进行中。",
    "Local Network permission is off. Enable it in Settings › iLoader X › Local Network, then try again.":
        "本地网络权限已关闭。请在 设置 › iLoader X › 本地网络 中开启，然后重试。",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "配对生成了一个空文件。请确认你已同意配对请求，然后重试。",

    // MARK: - Certificates tab

    "Revoke this certificate?": "吊销此证书？",
    "Revoke": "吊销",
    "Revoking": "正在吊销",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "“%@”将被吊销。已用它签名的应用将无法在任何设备上启动。此操作无法撤销。",
    "Refreshing": "正在刷新",
    "Signing in": "正在登录",
    "Refresh": "刷新",
    "Load certificates": "加载证书",
    "%d certificate(s)": "%d 个证书",
    "No certificates": "没有证书",
    "This Apple ID has no development certificates to revoke.":
        "此 Apple ID 没有可吊销的开发证书。",
    "Expired": "已过期",
    "Expires %@": "%@ 到期",
    "Unnamed certificate": "未命名的证书",
    "This certificate has no serial number, so it can't be revoked.":
        "此证书没有序列号，因此无法吊销。",

    // Export: the certificate iLoader X signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.": "此证书没有序列号，因此无法导出。",
    "Only the certificate iLoader X signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "只能导出 iLoader X 用来签名的证书：其他证书的私钥只保存在向 Apple 申请它的设备上。",
    "Couldn't export the certificate: %@": "无法导出证书：%@",
    "Export certificate": "导出证书",
    "Password (optional)": "密码（可选）",
    "Export": "导出",
    "Exporting": "正在导出",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "将此证书及其私钥存为 .p12 文件，供其他签名 App 或电脑签名使用。可以为它设置密码（导入文件时需要输入），也可以留空：签名 App 无需密码即可导入，但 Mac 不行。请勿将文件交给他人。",
    "iLoader X can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "iLoader X 只能导出它用来签名的证书，而这里没有：证书的私钥只保存在向 Apple 申请它的设备上。",
    "iLoader X signs with this one": "iLoader X 用此证书签名",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller 只能导出它用来签名的证书，而这里没有：证书的私钥只保存在向 Apple 申请它的设备上。",
    "SideInstaller signs with this one": "SideInstaller 用此证书签名",
    "iLoader X itself is signed with this one": "iLoader X 本身由此证书签名",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "使用 SideStore 的证书",
    "Checking the certificate": "正在检查证书",
    "SideStore opens and sends back its certificate. iLoader X then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore 会打开并发回它的证书。之后 iLoader X 也用它签名，这样在免费 Apple ID 上两个 App 都不必吊销对方的证书。",
    "iLoader X signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "从现在起 iLoader X 使用“%@”签名。没有吊销任何证书，因此已用它签名的 App 会继续正常运行。",
    "iLoader X already signs with “%@”.": "iLoader X 已经在使用“%@”签名。",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "该证书不属于此 Apple ID：它已被吊销，或属于另一个 Apple ID（SideStore 可能登录了其他 Apple ID）。未做任何更改。",
    "Couldn't use that certificate: %@": "无法使用该证书：%@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "这台 iPhone 上没有安装 SideStore，因此无法从中获取证书。",
    "Inside LiveContainer, SideStore can't send its certificate back to iLoader X, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "在 LiveContainer 中，SideStore 无法把证书发回 iLoader X，而 LiveContainer 里也还没有证书。请在 LiveContainer 的 Settings 中轻点“Import Certificate From SideStore”（如果 SideStore 还没有证书，请先登录 SideStore），然后回到这里重试。",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "LiveContainer 为 SideStore 保存的证书不属于此 Apple ID：它已被吊销，或属于另一个 Apple ID。未做任何更改。如果 SideStore 之后生成了新证书，请在 LiveContainer 的 Settings 中轻点“Refresh Certificate from SideStore”，然后回到这里重试。",
    "iLoader X takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "iLoader X 会从 LiveContainer 取得 SideStore 的证书，并也用它签名，这样在免费 Apple ID 上两个 App 都不必吊销对方的证书。",
    "Sign with this certificate?": "使用此证书签名？",
    "A link sent iLoader X a signing certificate. Only use it if you asked for one: iLoader X will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "某个链接向 iLoader X 发送了签名证书。只有在你主动请求时才使用：从现在起 iLoader X 将用它代替自己的证书为 App 签名。只有当它是你 Apple ID 的证书时才会被使用。",
    "Use it": "使用",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "该链接本应包含签名证书，但其内容无法读取。",

    // MARK: - Location tab

    "Location spoofing": "位置模拟",
    "Not simulating": "未模拟",
    "Simulated": "模拟位置",
    "Pick a place": "选择地点",
    "Search for a place": "搜索地点",
    "Nothing found for “%@”.": "找不到“%@”的结果。",
    "Set location": "设置位置",
    "Downloading the developer disk image… %d%%": "正在下载开发者磁盘映像… %d%%",
    "Setting": "正在设置",
    "Reset to real location": "恢复真实位置",
    "Location set to %@.": "位置已设为 %@。",
    "Location reset. The device is using its own again.": "位置已恢复。设备重新使用自己的位置。",
    "That isn't a valid coordinate.": "该坐标无效。",
    "Location session closed — set it up again.": "位置会话已关闭 — 请重新设置。",
    "Downloading %@ failed (HTTP %d).": "下载 %@ 失败（HTTP %d）。",
    "Couldn't build the download URL for %@.": "无法为 %@ 构建下载链接。",

    // Location › saved places and GPX routes.
    "Saved places": "已存储的地点",
    "Save this place": "存储此地点",
    "Rename this place": "重命名此地点",
    "Rename": "重命名",
    "Name": "名称",
    "Show on map": "在地图上显示",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "轻点地图下方的“存储”即可保留图钉下的位置。轻点已存储的地点会立即设置该位置。",
    "Play a GPX route": "播放 GPX 路线",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "导入 GPX、KML 或 GeoJSON 文件，或一份坐标列表后，设备会按你选择的速度沿路线移动，结束后停在最后一个点。",
    "Import GPX file": "导入 GPX 文件",
    "Couldn't read %@ as a GPX file.": "无法将 %@ 读取为 GPX 文件。",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "无法将 %@ 读取为路线。请导入 GPX、KML 或 GeoJSON 文件，或每行包含一个纬度和经度的文件。",
    "%@ has no track, route or waypoints in it.": "%@ 中没有轨迹、路线或航点。",
    "As recorded": "按记录时间",
    "Walk": "步行",
    "Cycle": "骑行",
    "Drive": "驾车",
    "Speed": "速度",
    "Play route": "播放路线",
    "Playing route · %d%%": "正在播放路线 · %d%%",
    "Route paused · %d%%": "路线已暂停 · %d%%",
    "Pause": "暂停",
    "Resume": "继续",
    "At the end": "到达终点后",
    "Stay there": "停留在终点",
    "Start again": "从头再来",
    "Go back to the real location": "恢复真实位置",
    "Stop here": "停在此处",
    "%@ of %@": "%@ / %@",
    "Route finished. The device stays at its last point.": "路线已结束。设备停留在最后一个点。",
    "Route stopped. The device stays where it got to.": "路线已停止。设备停留在当前所到位置。",
    "Route playback stopped: %@": "路线播放已停止：%@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "添加停靠点",
    "Add as stop": "添加为停靠点",
    "Plan a route": "规划路线",
    "Travel by": "出行方式",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "按 OpenStreetMap 中每条街道的限速行驶。未标注限速的街道采用该类道路的常见限速。",
    "Rides streets and paths a bike can take, at a cycling pace.": "沿自行车可通行的街道和小路，以骑行速度前进。",
    "Walks streets and paths at a walking pace.": "沿街道和小路，以步行速度前进。",
    "Start where the device is": "从设备所在位置出发",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "移动地图，让图钉落在某个地点上，然后轻点“添加停靠点”。想加多少个都可以：路线会按顺序经过每一个。",
    "The device's location": "设备位置",
    "Stop %d": "停靠点 %d",
    "Clear stops": "清除停靠点",
    "Move up": "上移",
    "Move down": "下移",
    "Find route": "查找路线",
    "Finding route": "正在查找路线",
    "Add one more stop to plan a route.": "再添加一个停靠点即可规划路线。",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "路线来自 OpenStreetMap，© OpenStreetMap 贡献者",
    "Speed limits are mapped for all of it.": "全程均已标注限速。",
    "Speed limits are mapped for %d%% of it; the rest is estimated.": "%d%% 的路段已标注限速，其余为估算值。",
    "Average %@": "平均 %@",
    "Speed limit %@": "限速 %@",
    "No speed limit · going %@": "不限速 · 当前 %@",
    "No limit mapped · going %@": "未标注限速 · 当前 %@",
    "Going %@": "当前 %@",
    "No street name": "无名道路",
    "Estimated speed limit %@": "估算限速 %@",
    "No speed limit": "不限速",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "未找到这些停靠点之间的路线。请将它们移到道路或小路上，或换一种出行方式。",
    "A stop is too far from any road or path. Move it closer and try again.":
        "有一个停靠点离道路或小路太远。请将它移近一些后重试。",
    "Too many stops for the route server. Take some out and try again.":
        "停靠点太多，路线服务器无法处理。请删除一些后重试。",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "这条路线对路线服务器来说太长了。请缩短或分段。",
    "The route server is busy. Try again in a minute.": "路线服务器繁忙。请一分钟后重试。",
    "The route server couldn't plan this route (%@).": "路线服务器无法规划这条路线（%@）。",

    // MARK: - Entitlements tab

    "Entitlements": "权限",
    "Load apps": "加载应用",
    "%d App ID": "%d 个 App ID",
    "%d App IDs": "%d 个 App ID",
    "No App IDs": "没有 App ID",
    "This Apple ID hasn't registered any apps yet. Install something with iLoader X first, then come back.":
        "此 Apple ID 还没有注册任何应用。请先用 iLoader X 安装一个，然后再回来。",
    "Memory and performance": "内存与性能",
    "Other free capabilities": "其他免费能力",
    "Beta": "测试版",
    "Recommended": "推荐",
    "Select all": "全选",
    "None": "全不选",
    "Enable %d selected": "启用所选的 %d 项",
    "Asking Apple": "正在询问 Apple",
    "%d of %d enabled": "已启用 %d/%d",
    "Install the app again for these to take effect.": "重新安装应用后这些权限才会生效。",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "侧载应用",
    "Reading the device": "正在读取设备",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — iLoader X needs iOS %@ or later.":
        "不支持 iOS %@：iLoader X 需要 iOS %@ 或更高版本。",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple 不会为此 Apple ID 签发签名证书：它报告已经存在一个（错误 7460）。请在“工具 › 证书”中使用 SideStore 的证书或吊销该证书，然后重新续签。",
    "An install is already running. Wait for it to finish, then refresh.":
        "已有安装正在进行。请等它完成后再续签。",
    "Getting ready": "正在准备",
    "Stopping after this app": "将在这个应用之后停止",
    "Refreshing %@": "正在续签 %@",
    "Refreshed. Its seven days start again now.": "已续签。七天从现在重新开始。",
    "Nothing was refreshed.": "没有续签任何应用。",
    "Refreshed %d of %d apps.": "已续签 %d 个应用，共 %d 个。",
    "Refresh all apps?": "续签所有应用？",
    "Refresh all": "全部续签",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ 将用你的 Apple ID 重新签名，并覆盖安装到本设备上的副本。数据会保留，七天重新开始计算。",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d 个应用将用你的 Apple ID 重新签名，并覆盖安装到本设备上的副本。数据会保留，七天重新开始计算。",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ 将用你的证书重新签名，并覆盖安装到本设备上的副本。数据会保留。",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d 个应用将用你的证书重新签名，并覆盖安装到本设备上的副本。数据会保留。",
    "Reload": "重新读取",
    "Waiting": "等待中",
    "In progress": "进行中",
    "Failed": "失败",
    "%d app here has no IPA in iLoader X, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "这里有 %d 个应用在 iLoader X 中没有对应的 IPA，因此无法从本页续签。请在安装它的应用里续签，或先导入它的 .ipa。",
    "%d apps here have no IPA in iLoader X, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "这里有 %d 个应用在 iLoader X 中没有对应的 IPA，因此无法从本页续签。请在安装它们的应用里续签，或先导入它们的 .ipa。",
    "%d app": "%d 个应用",
    "%d apps": "%d 个应用",
    "%d app needs refreshing": "%d 个应用需要续签",
    "%d apps need refreshing": "%d 个应用需要续签",
    "No sideloaded apps": "没有侧载应用",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "这台设备上没有任何应用是用描述文件安装的。App Store 的应用不会过期，因此不会列在这里。",
    "No matching profile": "没有匹配的描述文件",
    "Expires today": "今天过期",
    "Expires tomorrow": "明天过期",
    "Expires in %d days — %@": "%d 天后过期 — %@",
    "Expired %@": "已于 %@ 过期",
    "Unused profiles": "未使用的描述文件",
    "Issued to App IDs no installed app is running on.":
        "签发给了没有任何已安装应用在使用的 App ID。",
    "Older profiles": "较旧的描述文件",
    "Bundle identifier": "Bundle 标识符",
    "App ID": "App ID",
    "Version": "版本",
    "Profile name": "描述文件名称",
    "Team": "团队",
    "Team ID": "团队 ID",
    "Issued": "签发时间",
    "Profile UUID": "描述文件 UUID",
    "Capabilities": "功能",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "通配符 App ID：它涵盖其下的任意 bundle id，因此无法携带针对单个应用的功能。",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "设备上没有这个 App ID 的描述文件。该应用可能已经无法启动——重新安装一次即可解决。",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "与对方的 iPhone 配对",
    "Install on their iPhone": "安装到对方的 iPhone",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "完成配对的是这台 iPhone。请在对方 iPhone 的“设置”中配对。要安装到这台 iPhone，请使用“安装”标签页。",
    "Enter the Apple ID to sign with, and its password.": "请输入用于签名的 Apple ID 及其密码。",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "无线局域网已关闭。两台 iPhone 必须连接同一个 Wi-Fi 网络才能使用。",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "下载到的发行版不是 IPA 文件。GitHub 可能返回了错误页面，请过一分钟再试。",
    "Couldn't download the latest iLoader X release: %@":
        "无法下载最新的 iLoader X 发行版：%@",
    "No iLoader X IPA downloaded.": "尚未下载 iLoader X 的 IPA。",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple 不会为此 Apple ID 签发签名证书：它报告已经存在一个（错误 7460）。必须先吊销一个：如果这就是“设置 › 账户”中保存的 Apple ID，可用“证书”工具；否则请用该账户登录 developer.apple.com 吊销。",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple 未能将对方的 iPhone 注册到此 Apple ID 的开发团队，因此不会签发描述文件。%@",
    "No pair record for their iPhone.": "没有对方 iPhone 的配对记录。",
    "The link to their iPhone dropped. Start again.": "与对方 iPhone 的连接已断开，请重新开始。",
    "Set up someone else's iPhone": "为别人的 iPhone 完成设置",
    "Same Wi-Fi network": "同一个 Wi-Fi 网络",
    "Apple ID to sign with": "用于签名的 Apple ID",
    "Waiting for them to pair in Settings…":
        "等待对方在 设置 中配对…",
    "Waiting for them to enter the code…":
        "等待对方输入验证码…",
    "Pair their iPhone in Settings":
        "在 设置 中配对对方的 iPhone",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "对方的 iPhone 不会自己弹出提示，配对要从它的 设置 开始。",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "在对方的 iPhone 上，打开 设置 › 隐私与安全性 › 开发者模式。",
    "Tap “Pair with %@”.":
        "轻点“与 %@ 配对”。",
    "Enter their iPhone’s passcode if it asks for it.":
        "如果系统要求，请输入对方 iPhone 的密码。",
    "Type the code that appears here into the prompt on their iPhone.":
        "把这里显示的验证码输入到对方 iPhone 上的提示框内。",
    "Type this into the prompt on their iPhone.":
        "将它输入到对方 iPhone 上的提示框内。",
    "iLoader X is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen iLoader X, then try again.":
        "iLoader X 已在等待某台 iPhone 与它配对，来自“安装”标签页、“配对”页面，或这里之前的一次尝试。请先完成那次配对，或关闭后重新打开 iLoader X，然后重试。",
    "Pairing with their iPhone didn't finish: %@":
        "与对方 iPhone 的配对未完成：%@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "对方位于 %@ 的 iPhone 拒绝了连接。只有开启开发者模式时它才接受连接，而且每次重启后 iOS 都会要求再次确认：请在对方 iPhone 的 设置 › 隐私与安全性 › 开发者模式 中打开它，然后重试。",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for iLoader X in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "无法连接到位于 %@ 的对方 iPhone。请确认两台 iPhone 连接的是同一个 Wi-Fi 网络，并确认已在这台 iPhone 的 设置 中为 iLoader X 打开本地网络。访客网络和公共网络通常会阻止设备之间互相连接。",
    "The link to their iPhone didn't come up: %@":
        "未能建立与对方 iPhone 的连接：%@",
    "%d%% downloaded": "已下载 %d%%",
    "%d%% uploaded": "已上传 %d%%",
    "Start the install": "开始安装",
    "Clear their details": "清除对方的信息",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "这台 iPhone 仍与对方的 iPhone 配对。清除后会忘记这次配对。",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "在对方的 iPhone 上：设置 › 通用 › VPN 与设备管理。",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "在“开发者 App”下轻点该 Apple ID，然后轻点“信任”。",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "无法下载 %@：%@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "对方的 iPhone 上已有三个用免费 Apple ID 签名的 App（已过期的也算），这是 iOS 允许的上限。请对方先删除一个，然后再试。",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ 已在对方的 iPhone 上，但无法放入它的配对文件（%@）。请再运行一次 Side by Side，或在 %@ 中导入配对文件。",
    "Get started": "开始",
    "What should go on their iPhone?": "要在对方的 iPhone 上安装什么？",
    "Pick one. You can come back for another one later.": "选择一个。之后可以回来再装另一个。",
    "Which Apple ID signs it?": "用哪个 Apple ID 签名？",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "App 会用这个 Apple ID 签名，并且每 7 天需要再次用它才能继续打开。请使用 iPhone 机主的 Apple ID。",
    "Their Apple ID": "对方的 Apple ID",
    "Recommended: they keep their apps signed with it.": "推荐：对方可以用它让自己的 App 保持签名。",
    "My Apple ID": "我的 Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "仅当你会亲自为对方的 App 续签时才选：对方不会有这个 Apple ID 的密码。",
    "Used for this install only, and never saved.": "只用于这次安装，绝不保存。",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple 可能会向对方的设备发送验证码，请把对方的 iPhone 放在身边。",
    "Get their iPhone ready": "准备好对方的 iPhone",
    "Do this on their iPhone, then start.": "在对方的 iPhone 上完成以下步骤，然后开始。",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "将对方的 iPhone 连接到与这台 iPhone 相同的 Wi-Fi 网络。",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "在 设置 › 隐私与安全性 › 开发者模式 中打开开发者模式，并在重启后确认。",
    "Unlock their iPhone and keep it next to this one.": "解锁对方的 iPhone，并放在这台 iPhone 旁边。",
    "Installing %@ on their iPhone": "正在将 %@ 安装到对方的 iPhone",
    "Waiting for their iPhone…": "正在等待对方的 iPhone…",
    "Looking for their iPhone…": "正在查找对方的 iPhone…",
    "Handing over the pairing file…": "正在交付配对文件…",
    "Change details": "更改信息",
    "%@ is on their iPhone": "%@ 已安装到对方的 iPhone",
    "Finish on their iPhone": "在对方的 iPhone 上完成",
    "This iPhone no longer keeps a pairing with theirs.": "这台 iPhone 不再保留与对方 iPhone 的配对。",
    "Install another app": "安装另一个 App",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "打开 SideStore，用同一个 Apple ID 登录。它的配对文件已经放好了。",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "打开 LiveContainer，进入它的 Settings 标签页，轻点“Import Certificate From SideStore”。",

    // MARK: - Settings

    "Settings": "设置",
    "Done": "完成",
    "Language": "语言",
    "App language": "应用语言",
    "Main color": "主色",
    "Secondary color": "辅助色",
    "Custom": "自定义",
    "Hex code": "十六进制代码",
    "Blue": "蓝色",
    "Purple": "紫色",
    "Pink": "粉色",
    "Red": "红色",
    "Orange": "橙色",
    "Yellow": "黄色",
    "Green": "绿色",
    "Teal": "蓝绿色",
    "Sounds": "声音",
    "Sound effects": "音效",
    "Auto": "自动",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "%@:%d 上有东西拒绝了连接，说明隧道是通的，只是设备没有在它的配对端口上监听。该端口只有在开启开发者模式时才会打开，而且每次重启后 iOS 都会再次要求确认：请在 设置 › 隐私与安全性 › 开发者模式 中打开它，然后重试。如果已经打开，请在“配对文件”中重新配对这台 iPhone。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "%@:%d 上有东西拒绝了连接，说明隧道是通的，但这台 iPhone 没有在配对端口上监听：开发者模式已关闭。请在 设置 › 隐私与安全性 › 开发者模式 中打开它（iPhone 会重启），然后重试。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "%@:%d 上有东西拒绝了连接，说明隧道是通的，但尽管开发者模式已打开，这台 iPhone 仍没有在配对端口上监听。请在“配对文件”中重新配对这台 iPhone，然后重试。如果仍然失败，请重启 iPhone。",
    "Start LocalDevVPN when needed": "需要时打开 LocalDevVPN",
    "Start LocalDevVPN now": "立即启动 LocalDevVPN",

    "Downloaded IPAs": "已下载的 IPA",
    "%@ used": "已用 %@",
    "imported": "已导入",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "还没有已下载的 IPA。你从“安装”标签页安装的 IPA 会缓存在这里。",
    "Downloaded %@": "下载于 %@",
    "Added %@": "添加于 %@",
    "Delete this download?": "删除此下载项？",
    "Delete": "删除",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "“%@”（%@）将被移除。你随时可以从“安装”标签页重新下载。",
    "Couldn't delete %@: %@": "无法删除 %@：%@",
    "Server": "服务器",
    "Custom…": "自定义…",
    "Server URL": "服务器 URL",
    "Anisette Server": "Anisette 服务器",
    "this iPhone": "这部 iPhone",
    "Apple ID sign-in failed with the anisette made on this iPhone. Error: %@":
        "使用这部 iPhone 上生成的 anisette 登录 Apple ID 失败。错误：%@",
    "The anisette servers weren't tried: turn off “Make anisette on this iPhone” to use them.":
        "没有尝试 anisette 服务器：关闭“在这部 iPhone 上生成 anisette”即可使用它们。",
    "Make anisette on this iPhone": "在这部 iPhone 上生成 anisette",
    "The data Apple asks a Mac for at sign-in is made here, with macOS's own code, and no server sees it. The first sign-in downloads that code from Apple (2 MB) and may ask for a verification code. Another app can't take over a sign-in made this way: to have SideStore open signed in, use a server.":
        "登录时 Apple 向 Mac 索取的数据由 macOS 自己的代码在本机生成，任何服务器都看不到。首次登录会从 Apple 下载这段代码（2 MB），并可能要求输入验证码。其他 App 无法接手这样的登录：要让 SideStore 打开时已登录，请使用服务器。",
    "Anisette": "Anisette",
    "With macOS's own code, downloaded from Apple. No anisette server is used.":
        "使用从 Apple 下载的 macOS 代码，不使用 anisette 服务器。",
    "Anisette comes from the servers in Settings.": "Anisette 来自设置中的服务器。",
    "Starts with %@": "从 %@ 开始",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "“自动”会先使用上次成功登录的服务器，然后按成功可能性从高到低尝试其他服务器。",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have iLoader X try the others.":
        "只会尝试这个服务器。它失败时登录也会失败：选择“自动”，让 iLoader X 尝试其他服务器。",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let iLoader X try the others when one fails.":
        "只尝试了在“设置 › Anisette 服务器”中选择的服务器。在那里选择“自动”，iLoader X 就会在一个服务器失败时尝试其他服务器。",
    "Device IP": "设备 IP",
    "Advanced": "高级",
    "Clear": "清除",
    "Activity Log (%d)": "活动日志（%d）",
    "Verbose logging": "详细日志",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "将与 iOS 往来的消息写入日志，用于排查连接问题。其他时候请保持关闭，因为这些消息很快就会占满日志。",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "开发者模式",
    "Show Developer Mode in Settings": "在设置中显示开发者模式",
    "Turn on Developer Mode": "打开开发者模式",
    "Asking this iPhone…": "正在询问这台 iPhone…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "这两项都需要一条已经可用、通往这台 iPhone 的连接：LocalDevVPN 加上配对文件，例如在 iOS 17.4 至 26 上导入的配对文件。在 iOS 27 上，连接本身就需要开发者模式，因此无法找回已经消失的选项。",
    "Turn on Developer Mode?": "要打开开发者模式吗？",
    "Turn On and Restart": "打开并重新启动",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "这台 iPhone 会立即重新启动。解锁后，在弹出的提示中点按“打开”。只有在 iPhone 未设置密码时，iOS 才允许这样做。",
    "Developer Mode is already on.": "开发者模式已经打开。",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "开发者模式现在显示在 设置 › 隐私与安全性 的底部附近。在那里打开它，iOS 会重新启动以完成设置。",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "开发者模式即将打开，这台 iPhone 现在会重新启动。解锁后，点按“打开”。",
    "An install is already running. Wait for it to finish, then try again.": "已有安装正在进行。请等它完成后再试一次。",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "只有在这台 iPhone 未设置密码时，iOS 才能从这里打开开发者模式。请点按“在设置中显示开发者模式”，然后在设置里打开它。",
    "This iPhone didn't take the Developer Mode request: %@": "这台 iPhone 没有接受开发者模式请求：%@",

    // MARK: - Release channels & downloads

    "Stable": "稳定版",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "%@ 版本",
    "Latest": "最新",
    "Latest (%@)": "最新（%@）",
    "Couldn't load the other versions: %@": "无法加载其他版本：%@",
    "Try again": "重试",

    "couldn't find the IPA in the %@ %@ release":
        "在 %@ 渠道的 %@ 发行版中找不到 IPA 文件",
    "%@ has no %@ release right now": "%@ 目前没有任何 %@ 发行版",
    "bad asset URL": "下载资源的 URL 无效",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub 正在限制此网络的请求频率 —— 它没有被屏蔽，限制会自动解除。请在%@重试。",
    "GitHub answered HTTP %d%@": "GitHub 返回了 HTTP %d%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub 目前无法提供 %@ —— 该代码仓库已被下架、迁移或设为私有，因此没有可下载的内容。这台 iPhone 及其网络没有任何问题。",
    "couldn't reach GitHub: %@": "无法连接到 GitHub：%@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "GitHub 的响应不是发行版信息（%@）—— 此网络上的某个环节可能替换了它。",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "以 %@ 为名下载到的文件不是 IPA —— 此网络上的某个环节可能返回了一个网页，或者传输中断了。",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "该链接返回 HTTP %d — 它不是直接下载链接，或者需要登录。",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "GitHub 目前没有 %1$@ 的 %2$@ 分支构建版本可供下载。",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "无法通过 nightly.link（转交 GitHub 构建版本的服务）下载 %@：%@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "收到的 %@ 构建版本不是 GitHub 记录的文件，因此不会安装。请稍后重试。",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "双重认证验证已取消。",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID 或密码不正确。请检查你的 Apple 账户电子邮件和密码，然后重试。",
    "Apple ID sign-in failed on %@. Error: %@":
        "在 %@ 上登录 Apple ID 失败。错误：%@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "在 %@ 上登录 Apple ID 失败。经由 %@ 的错误：%@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update iLoader X.":
        "Apple 登录服务器拒绝了请求（HTTP 503）。这不是你的密码或 anisette 服务器的问题，换用其他服务器也无济于事。请稍后重试，或更新 iLoader X。",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@”使用 Apple 的 Android 库生成 anisette 数据，而 Apple 现在会在你输入密码和验证码之后，拒绝完成通过这类服务器的登录（错误 -80046）。请在“设置 › Anisette 服务器”中选择“自动”，或选择 Mac 服务器，例如“SideStore (New)”。",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a iLoader X update.":
        "Apple 拒绝完成登录（错误 -80046），即使通过的是它此前仍接受的 Mac anisette 服务器。请稍后重试，或检查 iLoader X 是否有更新。",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple 拒绝完成通过“%@”的登录（错误 -80046）。它现在只接受通过使用其 macOS 库的 anisette 服务器登录：请在“设置 › Anisette 服务器”中选择“自动”，或选择 Mac 服务器，例如“SideStore (New)”。",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple 不会为此次登录通过短信或电话发送验证码，因此已将验证码发送到你的 Apple 设备。",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple 未确认已向你的 Apple 设备发送验证码。如果收到了，请输入；如果没有，请换一种方式。",
    "iLoader X can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "iLoader X 无法连接 Apple 登录服务器（gsa.apple.com），但这台 iPhone 已连接互联网。有东西在拦截它：防火墙、DNS 过滤或广告拦截工具、屏幕使用时间的内容限制，或其他 VPN App。请将其关闭或换一个网络，然后重试。",
    "iLoader X can't reach Apple: Cellular Data is turned off for it. Turn iLoader X on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "iLoader X 无法连接 Apple：它的蜂窝数据已被关闭。请在 设置 › 蜂窝网络 中打开 iLoader X，或连接可以上网的无线局域网，然后重试。",
    "iLoader X can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › iLoader X › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "iLoader X 无法连接 Apple：iOS 不允许它使用无线局域网。请在 设置 › App › iLoader X › 无线数据 中选择“无线局域网与蜂窝网络”，然后重试。",
    "iLoader X can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "iLoader X 无法连接 Apple：一个设为承载所有流量的 VPN 已断开，因此 iOS 暂停了网络流量。请重新连接它，或关闭它的断网保护（kill switch）或按需连接，然后重试。",
    "iLoader X can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "iLoader X 无法连接 Apple：这台 iPhone 没有连接互联网。请连接无线局域网或打开蜂窝数据，然后重试。",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple 正在暂时限制此 Apple ID 或此网络的登录（HTTP 429）。换用其他服务器无济于事，每次尝试还可能延长等待时间，请过一段时间再登录。",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple 在检查密码之前就拒绝了这次登录（错误 -20970）。请检查 Apple ID 的电子邮件地址有没有输错。如果没有输错，原因很可能在 Apple 那边：更改密码或反复尝试都没有用，而且尝试次数过多可能会导致账户被锁定。请稍后再试。",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "如果你确定密码正确，可能是 Apple 正在限制登录尝试：请过一段时间再试。",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "出于安全原因，Apple 已锁定此 Apple 账户（错误 -20209），在解锁之前每次登录都会失败。请在 iforgot.apple.com 重设其密码，然后用新密码重新登录。",
    "the anisette server": "anisette 服务器",
    "all %d anisette servers": "全部 %d 个 anisette 服务器",
    "%d anisette servers (%d skipped)": "%d 个 anisette 服务器（跳过 %d 个）",
    "Not signed in.": "尚未登录。",
    "No SideStore IPA downloaded.": "尚未下载 SideStore 的 IPA。",
    "Signing failed: %@": "签名失败：%@",
    "No signed bundle to install.": "没有可安装的已签名程序包。",
    "Device link dropped — reconnect.":
        "与设备的连接已断开 —— 请重新连接。",
    "Pairing didn't finish — no pairing file yet.":
        "配对未完成 —— 还没有配对文件。",
    "Pairing file missing — pairing must run first.":
        "缺少配对文件 —— 必须先进行配对。",
    "Pairing file missing — generate it first.":
        "缺少配对文件 —— 请先生成。",
    "No pairing file yet — tap “Generate pairing file” first.":
        "还没有配对文件 —— 请先轻点“生成配对文件”。",
    "%@ isn't installed yet — install must run first.":
        "%@ 尚未安装 —— 必须先进行安装。",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ 不是有效的 IPA —— 多半是下载时返回了一个错误页面，或者复制中途中断。请替换它，然后再次轻点“安装”。",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ 不是 IPA。请选择 .ipa 文件本身；如果看起来没错，可能是下载时保存的是错误页面，或者中途中断了。",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "还没有导入任何 IPA。请轻点“导入 .ipa”并选择一个文件。",
    "Couldn't import %@: %@": "无法导入 %@：%@",
    "That isn't a link iLoader X can download. Paste the whole https:// address the .ipa downloads from.":
        "iLoader X 无法下载该链接。请粘贴 .ipa 的完整 https:// 下载地址。",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "该链接返回的不是 IPA。它必须直接下载文件——只是指向 .ipa 的网页，或先要求登录的网页，到这里都只是一个网页。",
    "Couldn't download that link: %@": "无法下载该链接：%@",
    "there's nothing to download for a custom IPA — import one first":
        "自定义 IPA 没有可下载的内容 —— 请先导入一个文件",
    "your app": "你的应用",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). iLoader X couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple 不会为此 Apple ID 签发签名证书：它报告已经存在一个证书，或者仍有一个申请在处理中（错误 7460）。iLoader X 无法复用已有的证书，因此停止了操作，而不是替换它。请参见上面的步骤。",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "无法将此 iPhone%@ 注册到你 Apple ID 的开发者团队，因此 Apple 不会签发描述文件。%@ —— 请参见上面的步骤。",
    "Then come back here — this continues automatically.": "然后回到这里 —— 接下来会自动继续。",
    "Import an .ipa first": "请先导入一个 .ipa",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "轻点上方的“导入 .ipa”并选择文件 —— 文件可以放在“文件”App 能访问的任何位置，包括 iCloud 云盘或 U 盘。",
    "Or paste a direct download link under that button, and iLoader X fetches the .ipa itself.":
        "或者在该按钮下方粘贴直接下载链接，iLoader X 会自己把 .ipa 取回来。",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick iLoader X — that hands the file over without the picker.":
        "或者打开“文件”App，长按该 .ipa，点按“共享”并选择 iLoader X——这样文件不经过选择器就能交过来。",
    "Or copy it into Files › On My iPhone › iLoader X, where iLoader X also finds it.":
        "也可以把它复制到 文件 › 我的 iPhone › iLoader X，iLoader X 同样能找到。",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "在 GitHub 被封锁的地区，这就是可行的办法：在任何设备上取得 IPA，带过来，然后在这里安装。",
    "Bring the .ipa yourself": "自行提供 .ipa",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@ 的 GitHub 代码仓库下线期间无法下载。其他 App 仍可照常安装。",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › iLoader X.":
        "如果仍想安装，请从你信任的来源取得它的 .ipa，命名为 %@，然后复制到 文件 › 我的 iPhone › iLoader X。",
    "Then tap Install again — iLoader X uses your file instead of downloading one.":
        "然后再次轻点“安装”—— iLoader X 会使用你的文件，而不再下载。",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "轻点下方的“获取 .ipa”并保存文件，或者在另一台设备上下载后再传到这台 iPhone。",
    "Back in iLoader X, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. iLoader X recognizes %@ and sets it up just like its own download.":
        "回到 iLoader X，在“安装”下选择“自定义 .ipa”，轻点“导入 .ipa”并选取该文件。iLoader X 会识别出 %@，并像它自己下载的版本一样完成设置。",
    "Get the .ipa": "获取 .ipa",
    "That code didn't match": "验证码不匹配",
    "Tap “Pair with iLoader X” again for a new code.": "再次轻点“与 iLoader X 配对”以获取新的验证码。",
    "In Settings, tap “Pair with iLoader X” again.": "在 设置 中，再次轻点“与 iLoader X 配对”。",
    "Type the new 6-digit code iLoader X shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "输入 iLoader X 显示的新 6 位验证码。它不是你的 iPhone 锁屏密码，旧的验证码已失效。",
    "Pair this iPhone in Settings": "在 设置 中配对此 iPhone",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "打开 设置 应用，然后进入 隐私与安全性 › 开发者模式。",
    "Tap “Pair with iLoader X”.": "轻点“与 iLoader X 配对”。",
    "Enter your iPhone’s passcode if it asks for it.": "如果系统要求，请输入你的 iPhone 密码。",
    "Come back to iLoader X, read the code it shows you, then type that same code into the prompt in Settings.":
        "回到 iLoader X，查看它显示给你的验证码，然后把相同的验证码输入到 设置 中的提示框内。",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to iLoader X to read it.":
        "将屏幕顶部显示的验证码输入到 设置 中的提示框内。如果没有显示，请回到 iLoader X 查看。",
    "Allow notifications when iLoader X asks: that's how the pairing code reaches you in Settings.":
        "当 iLoader X 询问时，请允许通知：配对码会通过通知显示在 设置 中。",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with iLoader X":
        "隐私与安全性 › 开发者模式 › 与 iLoader X 配对",
    "Paired": "已配对",
    "Tap to return to iLoader X.": "轻点以返回 iLoader X。",

    // The install's progress outside the app
    "Installing %@": "正在安装 %@",
    "Paused": "已暂停",
    "Open iLoader X to finish the install.":
        "打开 iLoader X 以完成安装。",
    "Check the App IDs it needs, then tap Install.":
        "查看所需的 App ID，然后轻点“安装”。",
    "Tap Trust": "轻点“信任”",
    "Unlock this iPhone and tap Trust when it asks.":
        "解锁此 iPhone，并在询问时轻点“信任”。",

    "A signing certificate already exists": "已存在签名证书",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple 返回错误 7460：此 Apple ID 已有一个 iOS 开发证书，或者有一个申请仍在处理中。",
    "iLoader X couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "iLoader X 无法复用它。当证书是在别处签发时就会这样——另一台设备上的 AltStore、SideStore、Sideloadly 或 Xcode——所需的私钥并不在这台 iPhone 上。",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "使用上方的“吊销并重试”，或在“工具”标签页中打开“证书”，点按“加载证书”，在那里吊销它。",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "吊销不可撤回：所有已用该证书签名的 App 都将无法启动，在所有设备上都是如此。",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "或者，在上面用另一个（或备用的）Apple ID 登录，然后再次轻点“安装”。",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "重设你的 Apple 账户密码",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "出于安全原因，Apple 已锁定此 Apple 账户，通常是因为登录尝试次数过多。在解锁之前每次登录都会失败，所以现在再次轻点“安装”也没有用。",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "打开 iForgot，输入此 Apple 账户的电子邮件，然后按照 Apple 的步骤解锁并重设密码。",
    "Back in iLoader X, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "回到 iLoader X，打开“设置 › 账户”，在此 Apple ID 上向左轻扫，轻点“编辑”，然后输入新密码。",
    "Then tap Install again.": "然后再次轻点“安装”。",
    "Open iForgot": "打开 iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "由于账户持有人的年龄，Apple 不允许此 Apple 账户使用开发者服务（错误 1102）。请改用成年人的 Apple 账户登录。",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "此 Apple ID 已没有可用的 App ID（错误 9120）。免费 Apple ID 每周可注册 10 个，每个会占用 7 天，所以请等一些过期，或用另一个 Apple ID 登录。",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "此 iPhone 上已有三个用免费 Apple ID 签名的 App，这是 iOS 允许的上限，已过期的也算在内。删除其中一个后再试一次。",
    "This Apple Account can't sign apps": "此 Apple 账户无法签名 App",
    "Apple only lets adults use the developer services iLoader X signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple 只允许成年人使用 iLoader X 用来签名 App 的开发者服务，而它显示此 Apple 账户属于未成年人（错误 1102）。",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "请改用成年人的 Apple 账户登录：打开“设置 › 账户”并在那里添加。",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "在电子邮件地址通过验证之前，Apple 不允许此 Apple 账户使用开发者服务（错误 2160）。请在 account.apple.com 验证后再试。",
    "Verify your Apple Account's email":
        "验证你的 Apple 账户电子邮件",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "在电子邮件地址通过验证之前，Apple 不允许此 Apple 账户签名 App（错误 2160）。重新登录或换用其他 anisette 服务器都无法改变这一点。",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "用此 Apple 账户登录 account.apple.com，并在 Apple 提示时验证电子邮件地址。Apple 会把验证码或链接发送到该地址，也请检查垃圾邮件文件夹。",
    "Open Apple Account":
        "打开 Apple 账户",
    "No App IDs left this week": "本周已没有可用的 App ID",
    "Every app iLoader X signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "iLoader X 签名的每个 App 都需要一个 App ID，其扩展共用这个 App ID。免费 Apple ID 每周可注册 10 个，每个会占用 7 天。",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "它们无法提前删除。等一些过期后，再次轻点“安装”。",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "或者在“设置 › 账户”中用另一个（或备用的）Apple ID 登录，然后再次轻点“安装”。",
    "Three sideloaded apps already": "已有三个侧载应用",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS 只允许一台 iPhone 同时安装三个用免费 Apple ID 签名的 App，因此拒绝了第四个。",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "已过期的 App 也算在内。从主屏幕删除一个不再需要的 App。",

    // Guide: import a pairing file

    "Import a pairing file": "导入配对文件",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ 是 iPhone 能与自身配对的第一个版本。在本机上，配对文件必须在电脑上生成。",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "在 Mac、Windows 电脑或 Linux 上插上本机，选择信任该电脑，然后运行 jitterbugpair（或“pymobiledevice3 lockdown pair”）。",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "通过隔空投送、iCloud 云盘或数据线，把生成的文件（.mobiledevicepairing 或 .plist）传到本机。",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "回到这里，点按“导入配对文件”并选中它。之后的步骤与 iOS %@ 上完全一致。",
    "Get jitterbugpair": "获取 jitterbugpair",
    "Get idevice_pair": "获取 idevice_pair",
    "Make a remote pairing file": "生成“Remote pairing”配对文件",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "回到这里，在“配对文件”卡片上轻点“更换”，然后选中它。",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "在 Mac、Windows 电脑或 Linux 上打开 idevice_pair，插上本机，如有提示就轻点“信任”。选中本机，选择“Remote pairing”，点击“Create”，在完成前保持本机解锁。",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "点击“Save to file…”，再通过隔空投送、iCloud 云盘或数据线把文件传到本机。从 iLoader 导出的配对文件也可以用。",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "已存在证书",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple 不会为此 Apple ID 签发第二个签名证书。吊销已有的那个可以让安装继续——但此操作无法撤回。",
    "Loading certificates": "正在加载证书",
    "Revoke and retry": "吊销并重试",
    "Which certificate should be revoked?": "要吊销哪个证书？",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple 报告此 Apple ID 上有证书，但列表返回为空。可能是仍在处理中的申请——请等几分钟后再次点按“安装”。",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "所有已用你选择的证书签名的 App 都将无法启动，在所有设备上都是如此——包括通过 AltStore、SideStore 或电脑安装的 App。此操作无法撤回。安装会紧接着重试。",
    " (expired)": "（已过期）",
    " (signed iLoader X)": "（iLoader X 由它签名）",
    "Revoking the certificate iLoader X itself is signed with stops it from opening too, until it's installed again.":
        "吊销 iLoader X 自身所用的签名证书后，iLoader X 也将无法打开，直到重新安装。",

    "Couldn't register this device": "无法注册此设备",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "你的 Apple ID 已达到注册设备数量的上限。免费账户每年只能注册少量设备，并且在年度重置之前无法移除旧设备。",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "最简单的解决办法：在上面的输入框中填入另一个（或备用的）Apple ID，然后再次轻点“安装”。",
    "iLoader X couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "iLoader X 无法自动将此 iPhone 添加到你 Apple ID 的开发者团队。再次轻点“安装”通常就能成功 —— Apple 的开发者服务有时会短暂不可用。",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "如果一直失败，请手动添加该设备。它的 UDID 是：",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "把它粘贴到 Apple Developer 门户中的“Register a Device”表单里（这需要付费的 Apple Developer 账户），然后再次轻点“安装”。",
    "Open device list": "打开设备列表",

    "Last step: trust %@": "最后一步：信任 %@",
    "Open Settings › General › VPN & Device Management.":
        "打开 设置 › 通用 › VPN 与设备管理。",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "在“开发者 App”下轻点你的 Apple ID，然后轻点“信任”。",
    "Open %@ from your Home Screen — you're done.":
        "从主屏幕打开 %@ —— 就大功告成了。",

    "Import the certificate into LiveContainer": "将证书导入 LiveContainer",
    "Open LiveContainer from your Home Screen.": "从主屏幕打开 LiveContainer。",
    "Tap the Settings tab.": "轻点 Settings 标签页。",
    "Tap “Import Certificate From SideStore”.":
        "轻点“Import Certificate From SideStore”。",
    "Wrong device IP": "设备 IP 有误",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "若你改过 LocalDevVPN 的地址，请把它的 Device IP 复制到这里——如果末尾带 /32，一并保留即可。",

    // MARK: - About

    "About": "关于",
    "Version %@ (%@)": "版本 %@ (%@)",
    "iLoader X installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "iLoader X 直接把 SideStore 和 LiveContainer 装到你的 iPhone 上，全程不需要电脑。",

    "Links": "链接",
    "Source code": "源代码",
    "Support the project": "支持这个项目",
    "Crypto": "加密货币",
    "Donation wallets for Bitcoin, Ethereum and Solana.": "比特币、以太坊和 Solana 的捐赠钱包。",
    "Crypto donations": "加密货币捐赠",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if iLoader X has helped you.":
        "捐赠完全自愿。捐赠不会购买任何东西，不会解锁任何功能，也不会带来任何回报；这只是在 iLoader X 帮到你时表达感谢的一种方式。",
    "Coin": "币种",
    "Network: %@": "网络：%@",
    "QR code for the %@ address": "%@ 地址的二维码",
    "Copied": "已复制",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "每种币请只通过所示网络发送。通过其他网络发送的加密货币将无法找回。",

    "Special thanks": "特别感谢",
    "For idevice, the library iLoader X talks to your iPhone through. None of this exists without it.":
        "感谢 idevice——iLoader X 正是通过这个库与你的 iPhone 通信的。没有它，这一切都不会存在。",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "感谢一路以来的支持，以及发现了那些因此得到修复的问题。",
    "For the Japanese translation.": "感谢提供日语翻译。",
    "For the Korean translation.": "感谢提供韩语翻译。",
    "For the Turkish translation.": "感谢提供土耳其语翻译。",

    "Built with": "基于以下项目",
    "The open source work this app is built on:": "这个应用所依赖的开源成果：",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "配对、隧道以及安装本身，由 jkcoxson 开发，MIT 许可证。",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Apple ID 登录、证书与本机签名，由 nab138 开发，MIT 许可证。",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "isideload 用来为每个 App 签名的代码签名工具，由 Dadoum 开发，LGPL-2.1 许可证。",
    "The sideloading app this installs for you.":
        "本应用为你安装的侧载应用。",
    "Runs sideloaded apps without spending an app slot on each one.":
        "运行侧载应用，而不必为每个应用占用一个名额。",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "位置模拟所挂载的开发者磁盘映像，由 doronz88 镜像存放。",

    "Where to get it": "从哪里获取",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "只有官方安装页面和代码仓库上的构建版本才是我发布的。任何人都可以 fork 源代码，加入窃取凭据的代码，再用同样的名称和图标发布——所以不要把你的 Apple ID 交给来自其他地方的副本。",
    "Install page": "安装页面",
    "Terms": "条款",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ 需要 iOS %@ 或更高版本。这台 iPhone 运行的是 iOS %@。",
    "Open Madeira from your Home Screen.": "从主屏幕打开 Madeira。",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: iLoader X already put the file there, so tap “Continue”.":
        "在它的设置流程中，在“Set up JIT”下选择“In-app with pairing file”：iLoader X 已经把文件放进去了，轻点“Continue”即可。",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "在它的设置流程中，在“Set up JIT”下选择这台 iPhone 获得 JIT 的方式。",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "它的签名有效期为 7 天。到期前，请在这里的“工具 › 侧载应用”中续签。",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "这个配对文件没有 RPPairing 记录，而 %@ 只读取这一种。",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "在你的 iPhone 上运行 Windows 电脑游戏，由 Will Faust 开发，GPL-3.0 许可证。",

    // MARK: - App ID cost

    "App IDs for this app": "此 App 所需的 App ID",
    "Cost": "消耗",
    "Left now": "当前剩余",
    "Left after": "安装后剩余",
    "New App IDs": "新 App ID",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "此 Apple ID 剩余的 App ID 不够：此 App 需要 %d 个，只剩 %d 个。每个会占用 7 天，请等一些过期，或改用其他 Apple ID 登录。",
    "The next one frees up on %@.": "下一个将于 %@ 释放。",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "你的 Apple ID 已拥有此 App 需要的所有 App ID，安装它不会消耗任何 App ID。",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "签名时只为 App 注册一个 App ID，其扩展共用它。它会占用 7 天。",
    "This Apple ID can register %d a week.": "此 Apple ID 每周可注册 %d 个。",

    // MARK: - Links (iloaderx://install, iloaderx://pairingFile)

    "Install from a link?": "从链接安装？",
    "Download and install": "下载并安装",
    "iLoader X will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "iLoader X 将下载此 .ipa，用你的 Apple ID 签名后安装。只有在你信任该链接来源时才继续。",
    "It replaces %@, the custom .ipa you have now.": "它会替换你当前的自定义 .ipa %@。",
    "Use SideStore's pairing file?": "使用 SideStore 的配对文件？",
    "Import this pairing file?": "导入此配对文件？",
    "Import": "导入",
    "SideStore sent back the pairing file it has. iLoader X will connect to this iPhone with it.":
        "SideStore 已发回它现有的配对文件。iLoader X 将用它连接这台 iPhone。",
    "A link sent iLoader X a pairing file. Only import it if you asked for one: iLoader X will connect to this iPhone with it.":
        "某个链接向 iLoader X 发送了配对文件。只有在你主动请求时才导入：iLoader X 将用它连接这台 iPhone。",
    "It replaces %@.": "它会替换 %@。",
    "It replaces the pairing file in use now.": "它会替换当前使用的配对文件。",
    "Get it from SideStore": "从 SideStore 获取",
    "SideStore opens and sends back the pairing file it has.": "SideStore 会打开并发回它现有的配对文件。",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "这台 iPhone 上没有安装 SideStore，因此无法从中获取配对文件。",
    "iLoader X takes the pairing file LiveContainer's built-in SideStore has.":
        "iLoader X 会读取 LiveContainer 内置 SideStore 现有的配对文件。",
    "This is the pairing file LiveContainer's built-in SideStore has. iLoader X will connect to this iPhone with it.":
        "这是 LiveContainer 内置 SideStore 现有的配对文件。iLoader X 将用它连接这台 iPhone。",
    "In LiveContainer's Multitask Mode, iLoader X can't open the built-in SideStore's files. Open iLoader X in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "在 LiveContainer 的多任务模式下，iLoader X 无法打开内置 SideStore 的文件。请在 LiveContainer 中不使用多任务模式打开 iLoader X，然后重试；或者点按“导入配对文件”，选择电脑生成的文件。",
    "Inside LiveContainer, SideStore can't send its pairing file back to iLoader X, and LiveContainer's built-in SideStore has none that iLoader X can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "在 LiveContainer 中，SideStore 无法把配对文件发回给 iLoader X，而 LiveContainer 内置的 SideStore 也没有 iLoader X 能用的配对文件。请点按“导入配对文件”，选择电脑生成的文件；或者先把配对文件导入 SideStore，然后回到这里重试。",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "该安装链接中没有 .ipa。它需要 ?url= 后跟下载 .ipa 的 https:// 地址。",
    "That link was meant to carry a pairing file, but what it holds can't be read.": "该链接本应包含配对文件，但其内容无法读取。",
    "That link carries a file, but it isn't a pairing file.": "该链接包含一个文件，但不是配对文件。",

    // MARK: - Report a problem

    "Report a problem": "报告问题",
    "Report this problem": "报告此问题",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "在 GitHub 上新建 Issue，附带本应用的详细信息、日志和崩溃日志。",
    "What happened?": "发生了什么？",
    "What were you doing, and what went wrong?": "你当时在做什么，出了什么问题？",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "请说明你点了什么、预期会发生什么、实际发生了什么。最好用英文，但任何语言都可以。",
    "Included": "包含内容",
    "Device": "设备",
    "App": "应用",
    "Stopped at": "停止于",
    "not connected": "未连接",
    "none": "无",
    "made on this iPhone": "在此 iPhone 上生成",
    "Runs inside LiveContainer": "在 LiveContainer 中运行",
    "on": "已开启",
    "off": "已关闭",
    "unknown": "未知",
    "yes": "是",
    "no": "否",
    "latest": "最新",
    "custom server": "自定义服务器",
    "Auto, starts with %@": "自动，从 %@ 开始",
    "Error": "错误",
    "Activity log": "活动日志",
    "%d lines": "%d 行",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Apple ID、设备名称、序列号和密钥会先从日志中移除。",
    "Crash logs": "崩溃日志",
    "Looking for crash logs …": "正在查找崩溃日志 …",
    "Look for crash logs on this iPhone": "在此 iPhone 上查找崩溃日志",
    "Look again": "重新查找",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "最近 %d 天内没有 SideStore、LiveContainer 或 Madeira 的崩溃日志。",
    "Open a GitHub issue": "在 GitHub 上新建 Issue",
    "Share the report": "分享报告",
    "Preview the report": "预览报告",
    "Report": "报告",
    "The issue opens filled in. When the log is too long for that, iLoader X copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Issue 会自动填好。如果日志太长、无法自动填入，iLoader X 会把它复制下来，供你粘贴到 Issue 末尾。完整报告也保存在 %@。",
    "Files › On My iPhone": "“文件” › 我的 iPhone",
    "Copy the full log": "复制完整日志",
    "Paste the log into the issue": "把日志粘贴到 Issue 中",
    "Open GitHub": "打开 GitHub",
    "The full log is too long to fill in, so iLoader X copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "完整日志太长，无法自动填入，所以 iLoader X 已将其复制。在 GitHub 上轻点文本末尾，选择“粘贴”，然后提交 Issue。",
    "Describe the problem above first.": "请先在上方描述问题。",
    "Couldn't save the report: %@": "无法保存报告：%@",

    // MARK: - Official download check

    "Did you download iLoader X from iamgasgass.github.io/iLoaderX?":
        "你是从 iamgasgass.github.io/iLoaderX 下载的 iLoader X 吗？",
    "iLoader X is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only iamgasgass.github.io/iLoaderX is official.":
        "iLoader X 是开源的，任何人都可以发布经过修改、会窃取所输入 Apple ID 的副本。只有 iamgasgass.github.io/iLoaderX 是官方来源。",
    "Yes, from iamgasgass.github.io/iLoaderX":
        "是，来自 iamgasgass.github.io/iLoaderX",
    "No, or I'm not sure":
        "不是，或不确定",
    "Don't sign in with this copy":
        "请勿用此副本登录",
    "Copies from anywhere other than iamgasgass.github.io/iLoaderX are unofficial and may have been changed to steal your Apple ID. Delete this one and install iLoader X from iamgasgass.github.io/iLoaderX, then sign in there.":
        "来自 iamgasgass.github.io/iLoaderX 以外的副本均非官方，可能已被修改以窃取你的 Apple ID。请删除此副本，从 iamgasgass.github.io/iLoaderX 安装 iLoader X，然后在那里登录。",
    "Open iamgasgass.github.io/iLoaderX":
        "打开 iamgasgass.github.io/iLoaderX",
    "Back":
        "返回",
    "I understand the risks":
        "我了解风险",
    "Use an unofficial copy?":
        "使用非官方副本？",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "如果此副本被修改过，它可能会把你的 Apple ID 和密码发送给他人。只有在你信任其来源时才继续。",

    // MARK: - Side by Side: their address, and the pairing file iLoader X gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for iLoader X in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "无法连接到位于 %@ 的对方 iPhone。请检查地址（在对方 iPhone 的 设置 › 无线局域网 › ⓘ 中），确认两台 iPhone 连接的是同一个 Wi-Fi 网络，并确认已在这台 iPhone 的 设置 中为 iLoader X 打开本地网络。访客网络和公共网络通常会阻止设备之间互相连接。",
    "Their iPhone": "对方的 iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "对方在 iPhone 上轻点了“不信任”。请重新开始，并让对方轻点“信任”。",
    "Pairs from its Settings": "在其设置中配对",
    "Waiting for them to tap Trust…": "等待对方轻点“信任”…",
    "Tap Trust on their iPhone": "在对方的 iPhone 上轻点“信任”",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "在对方的 iPhone 上：设置 › 无线局域网 › 网络旁的 ⓘ，然后查看“IP 地址”。",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.": "解锁对方的 iPhone，然后在弹出的提示中轻点“信任”。",
    "This iPhone is %@, so theirs will look similar.": "这台 iPhone 是 %@，对方的地址会与之相近。",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.": "“%@”不是 IPv4 地址。它应该形如 192.168.1.42。",
    "Do you have the device's IP?": "你知道对方设备的 IP 地址吗？",
    "Optional": "可选",
    "iLoader X asks their iPhone to pair directly. Needed below iOS 27.":
        "iLoader X 直接请求对方的 iPhone 配对。iOS 27 以下需要这样做。",
    "Their iPhone pairs from its own Settings, which needs iOS 27.": "对方的 iPhone 在自己的 设置 中配对，这需要 iOS 27。",
    "IP address": "IP 地址",
    "Their iPhone runs iOS %@. From iOS 26.4 on, iLoader X can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "对方的 iPhone 运行 iOS %@。从 iOS 26.4 起，iLoader X 无法使用对方 iPhone 通过 Wi-Fi 给出的配对，所以需要用电脑制作的配对文件。",
    "Open iLoader X. Its pairing file is already in place.": "打开 iLoader X。它的配对文件已经放好了。",
    "Open iLoader X and import a pairing file made on a computer.": "打开 iLoader X，导入用电脑制作的配对文件。",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ 是这台 iPhone 自己的地址。Side by Side 用于安装到别人的 iPhone 上，请填对方的地址。要安装到这台设备，请使用“安装”标签页。",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "对方的 iPhone 运行 iOS %@。从 iOS 26.4 起，%@ 无法使用对方 iPhone 通过 Wi-Fi 给出的配对。iOS 27 改为在自己的设置中配对，这样可行：请先更新对方的 iPhone，再重试，并在询问 IP 时选择“否”。",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "无法连接到 %@：%@",
    "%@ answered HTTP %d":
        "%@ 返回了 HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "无法读取 %@ 的应用列表（%@）。此网络上的某个环节可能替换了它。",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "收到的 %@ 不是 %@ 列出的文件，因此不会安装。请稍后重试。",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ 没有列出 %@ 可在 iOS %@ 上运行的版本。",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "从主屏幕打开 AltStore，并用你的 Apple ID 登录。",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "如需在没有电脑的情况下安装和续签应用，请在 AltStore 的设置中轻点“Set up Remote AltServer”。它的配对文件已经放好了，所以设置时会跳过配对。",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "如需在没有电脑的情况下安装和续签应用，请在 AltStore 的设置中轻点“Set up Remote AltServer”，然后按步骤操作。",
    "Open AltStore and sign in with the same Apple ID.":
        "打开 AltStore，用同一个 Apple ID 登录。",

    // MARK: - Developer team

    "Free · %@": "免费 · %@",
    "Paid · %@": "付费 · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "此 Apple 账户属于 %d 个开发团队。请选择用来签名的团队。",
    "Which Team?": "哪个团队？",
    "Signed this copy of iLoader X": "签名了这份 iLoader X",
    "A free team's apps last 7 days; a paid team's last a year.": "免费团队签名的应用可用 7 天；付费团队签名的可用一年。",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "用其他团队安装的应用不会被替换：用此团队签名会另外安装一个副本。",
    "iLoader X remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "iLoader X 会为此 Apple ID 记住这个选择。如需重新选择，请打开“设置 › 账户”，在该 Apple ID 上向左轻扫，然后轻点“团队”。",
    "No developer team was picked, so the sign-in stopped.": "未选择开发团队，因此登录已停止。",
    "Your Apple Account is on more than one developer team. Open iLoader X and pick the one that signs.":
        "你的 Apple 账户属于多个开发团队。请打开 iLoader X，选择用来签名的团队。",
    "Pick the team again?": "重新选择团队？",
    "Pick Again": "重新选择",
    "The next sign-in with “%@” asks which developer team signs.": "下次用“%@”登录时，会询问用哪个开发团队签名。",
    "iLoader X is a fork of it, with its own name, bundle ID and icon.":
        "iLoader X 是它的分支，拥有自己的名称、Bundle ID 和图标。",
    "App Icon":
        "App 图标",
    "Couldn't change the icon: %@":
        "无法更改图标：%@",
    "Each icon has Dark and Tinted versions, which iOS uses with the Home Screen's appearance.":
        "每个图标都有深色和着色版本，iOS 会根据主屏幕的外观使用它们。",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: iLoader X has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into iLoader X first.":
        "无法续签 %@：iLoader X 没有可用来重新签名的 IPA。请在安装它的应用里续签，或先将它的 .ipa 导入 iLoader X。",
    "%@ is installed.":
        "%@ 已安装。",
    "Apple is asking you to finish signing in. Continue in iLoader X to answer it.":
        "Apple 要求你完成登录。请在 iLoader X 中继续操作。",
    "LocalDevVPN is connected.":
        "LocalDevVPN 已连接。",
    "LocalDevVPN isn't connected. Continue in iLoader X to connect it.":
        "LocalDevVPN 未连接。请在 iLoader X 中继续以连接它。",
    "No route is playing.":
        "没有正在播放的路线。",
    "Open iLoader X and accept its terms first.":
        "请先打开 iLoader X 并接受其条款。",
    "Hand over iLoader X's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "要交出 iLoader X 的配对文件吗？持有它的人可以在这台 iPhone 上安装 App、读取 App 的数据并调试它们。只有在你信任它的去向时才继续。",
    "Pick where the route starts, or set a location first.":
        "请选择路线的起点，或先设置一个位置。",
    "Route started: %@, about %@.":
        "路线已开始：%@，约 %@。",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "该地点没有坐标。请在地图上选择，或输入它的地址。",
    "The install didn't start. Open iLoader X to see why.":
        "安装没有开始。请打开 iLoader X 查看原因。",

    // MARK: - Sources

    "Suggested":
        "推荐",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "粘贴 SideStore 或 AltStore 源的链接，或 .json 源文件的链接。它的应用、更新和发布说明会显示在这里。",

    "Sources":
        "源",
    "Add a source":
        "添加源",
    "Add":
        "添加",
    "Apps":
        "应用",
    "Updates":
        "更新",
    "Update":
        "更新",
    "Your sources":
        "你的源",
    "Check for updates":
        "检查更新",
    "Copy link":
        "拷贝链接",
    "Source options":
        "源选项",
    "Loading…":
        "正在载入…",
    "What's new":
        "新功能",
    "Version history":
        "版本历史",
    "This version has no release notes.":
        "此版本没有发布说明。",
    "%d update":
        "%d 个更新",
    "%d updates":
        "%d 个更新",
    "%d source":
        "%d 个源",
    "%d sources":
        "%d 个源",
    "Update to %@":
        "更新到 %@",
    "Install %@ %@?":
        "安装 %@ %@？",
    "Version %@ · from %@":
        "版本 %@ · 来自 %@",
    "%@ installed · %@ available":
        "已安装 %@ · 可用 %@",
    "%@ installed · up to date":
        "已安装 %@ · 已是最新",
    "That source is already added.":
        "该源已添加。",
    "The source answered with HTTP %d.":
        "源返回了 HTTP %d。",
    "Couldn't reach the source: %@":
        "无法访问该源：%@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "这不是源链接。请粘贴源的完整 https:// 地址。",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "该链接未返回源。它必须是源的 JSON 文件本身。",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "从源下载 IPA，然后用你的 Apple 账户签名并安装，与自定义 .ipa 相同。",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "此版本比最新版本旧。它会覆盖安装在此 iPhone 上的副本，可能无法打开较新版本保存的数据。",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "此版本比此 iPhone 上的版本（%@）旧。覆盖安装后，它可能无法打开较新版本保存的数据。",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so iLoader X let go of it. JIT stays on until it quits.":
        "%@ 已拿到所需的 JIT 内存，因此 iLoader X 已与它分离。JIT 会保持开启，直到它退出。",
    "%@ of JIT memory prepared": "已准备 %@ JIT 内存",
    "%d app can use JIT": "%d 个应用可使用 JIT",
    "%d apps can use JIT": "%d 个应用可使用 JIT",
    "Search by name or bundle ID": "按名称或 bundle id 搜索",
    "Attach and detach": "附加后分离",
    "Attaching the debugger": "正在附加调试器",
    "Auto: %@": "自动：%@",
    "Connecting to this iPhone's debugger": "正在连接此 iPhone 的调试器",
    "Couldn't open %@ under the debugger: %@": "无法在调试器下打开 %@：%@",
    "Couldn't reach the debugger on this iPhone: %@": "无法连接此 iPhone 的调试器：%@",
    "Enable JIT": "启用 JIT",
    "JIT is on for %@ until it quits.": "%@ 的 JIT 已开启，直到它退出。",
    "JIT is on. iLoader X stays attached while %@ runs: keep iLoader X in the background, since closing it ends JIT.":
        "JIT 已开启。%@ 运行期间，iLoader X 会保持附加：请让 iLoader X 留在后台，关闭它会结束 JIT。",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "JIT 需要开发者模式。在 设置 › 隐私与安全性 › 开发者模式 中打开它，并在重启后确认。",
    "JIT on for %@": "%@ 的 JIT 已开启",
    "Legacy": "旧版",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or iLoader X, which sign apps that way, then load the apps again.":
        "此 iPhone 上没有以开发方式签名的应用，而调试器需要这种签名。请用 SideStore 或 iLoader X 安装该应用（它们都这样签名），然后重新加载应用。",
    "No apps can use JIT": "没有可使用 JIT 的应用",
    "Opening %@": "正在打开 %@",
    "Quit %@": "退出 %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or iLoader X, which sign apps so a debugger can attach.":
        "调试器无法附加到 %@（%@）。请用 SideStore 或 iLoader X 重新安装它，它们签名的应用可以被调试器附加。",
    "The debugger lost %@ (%@). Open it with JIT again.": "调试器与 %@ 断开了（%@）。请再次用 JIT 打开它。",
    "Universal": "通用",
    "The a-Shell and rootshell engine of siboot X, which installs iLoader X with no computer.":
        "siboot X 的 a-Shell 与 rootshell 引擎，siboot X 无需电脑即可安装 iLoader X。",
    "For BariStore, the a-Shell and rootshell engine siboot X is built on.":
        "感谢 BariStore，siboot X 所基于的 a-Shell 与 rootshell 引擎。",
    "The a-Shell and rootshell engine siboot X installs iLoader X with. By barismd, MIT.":
        "siboot X 用来安装 iLoader X 的 a-Shell 与 rootshell 引擎。作者 barismd，MIT。",
    "The certificate siboot X left couldn't be opened: its password belongs to an earlier install. Nothing was changed. To sign with the same certificate, install iLoader X again with siboot X, or export its certificate there and import it in Tools › Certificates.":
        "无法打开 siboot X 留下的证书：其密码属于之前的一次安装。未做任何更改。要使用同一证书签名，请用 siboot X 重新安装 iLoader X，或在那里导出其证书并在“工具 › 证书”中导入。",
    "For SideInstaller, the base iLoader X is built on.":
        "感谢 SideInstaller，iLoader X 构建于其上。",
    "The app iLoader X is a fork of: pairing, signing and installing on the device. By FrizzleM, SideInstaller License.":
        "iLoader X 所分支的应用：在设备上完成配对、签名和安装。作者 FrizzleM，SideInstaller License。",
    "Export for BariStore":
        "为 BariStore 导出",
    "For BariStore, type a password and tap Export for BariStore: it imports only that format (Options › Apple ID › Certificates › Import).":
        "若用于 BariStore，请输入密码并轻点“为 BariStore 导出”：它只能导入这种格式（Options › Apple ID › Certificates › Import）。",
    "Import a certificate":
        "导入证书",
    "Import a certificate (.p12)":
        "导入证书（.p12）",
    "Signing with BariStore or another app on this Apple ID? Import its certificate (.p12): iLoader X signs with it too, so on a free Apple ID none of them has to revoke the other's. In BariStore: Options › Apple ID › Certificates › Export.":
        "是否也在此 Apple ID 上用 BariStore 或其他 App 签名？导入它的证书（.p12）：iLoader X 也会用它签名，这样在免费 Apple ID 上谁都不必吊销对方的证书。在 BariStore 中：Options › Apple ID › Certificates › Export。",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (BariStore or the app it came from may be signed in with a different one). Nothing was changed.":
        "该证书不属于此 Apple ID：它已被吊销，或属于另一个 Apple ID（BariStore 或其来源 App 可能登录了其他账户）。未做任何更改。",
    "That file isn't a certificate (.p12) iLoader X can read.":
        "该文件不是 iLoader X 能读取的证书（.p12）。",
    "“%@”: iLoader X signs with this certificate from now on, once Apple lists it for this Apple ID, and nothing is revoked. Type the password it was exported with (BariStore shows it after its export).":
        "“%@”：一旦 Apple 为此 Apple ID 列出该证书，iLoader X 从此用它签名，不会吊销任何证书。请输入导出时使用的密码（BariStore 会在导出后显示）。",

    // MARK: - Mobile Data Mode (beta)

    "Next, iLoader X signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "接下来，iLoader X 要登录 Apple、下载 App 并让 Apple 签名，这些都需要联网。",
    "Next, iLoader X signs in to Apple, which needs the internet.":
        "接下来，iLoader X 要登录 Apple，这需要联网。",
    "Next, Apple signs the app, which needs the internet.":
        "接下来要由 Apple 为 App 签名，这需要联网。",
    "Next, iLoader X downloads the developer disk image, which needs the internet.":
        "接下来，iLoader X 要下载开发者磁盘映像，这需要联网。",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "接下来要由 Apple 为这台 iPhone 签名开发者磁盘映像，这需要联网。",
    "Try Mobile Data Mode?":
        "试试蜂窝数据模式？",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while iLoader X connects, and off again when iLoader X needs the internet. iLoader X tells you when.":
        "蜂窝数据模式借助飞行模式绕过这个限制：iLoader X 连接时打开飞行模式，需要联网时再关闭。iLoader X 会告诉你什么时候操作。",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wi-Fi 是稳定的方式，也更安全。要使用它，请打开 Wi-Fi 后重试。",
    "Try Mobile Data Mode":
        "试用蜂窝数据模式",
    "Use Wi-Fi Instead":
        "改用 Wi-Fi",
    "Turn on Airplane Mode":
        "打开飞行模式",
    "The connection iLoader X kept has closed, so it needs a new one.":
        "iLoader X 保留的连接已关闭，需要建立新的连接。",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "打开控制中心：从屏幕右上角向下轻扫。",
    "Come back to iLoader X. It carries on by itself.":
        "回到 iLoader X，它会自行继续。",
    "Then pair this iPhone with iLoader X in Settings, as usual.":
        "然后像平常一样，在设置中将这台 iPhone 与 iLoader X 配对。",
    "Connecting in Airplane Mode":
        "正在飞行模式下连接",
    "Keep Airplane Mode on until iLoader X asks you to turn it off.":
        "保持飞行模式打开，直到 iLoader X 提示你关闭。",
    "Turn off Airplane Mode":
        "关闭飞行模式",
    "iLoader X is connected, and keeps its connection once mobile data is back.":
        "iLoader X 已连接，蜂窝数据恢复后也会保持连接。",
    "Open Control Center again.":
        "再次打开控制中心。",
    "Tap Airplane Mode to turn it off.":
        "轻点飞行模式将它关闭。",
    "Come back to iLoader X. It carries on once mobile data is back.":
        "回到 iLoader X，蜂窝数据恢复后它会继续。",
    "You can turn off Airplane Mode":
        "可以关闭飞行模式了",
    "iLoader X is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "iLoader X 目前不再需要飞行模式，并会为你接下来的操作保持连接。你可以随时关闭飞行模式。",
    "Waiting for Airplane Mode…":
        "正在等待飞行模式…",
    "Waiting for mobile data…":
        "正在等待蜂窝数据…",
    "This iPhone is on mobile data. Continue in iLoader X to use Mobile Data Mode.":
        "这台 iPhone 正在使用蜂窝数据。在 iLoader X 中继续以使用蜂窝数据模式。",
    "Mobile data":
        "蜂窝数据",
    "Mobile Data Mode":
        "蜂窝数据模式",

    // My apps: the apps iLoader X installed.
    "My apps":
        "我的应用",
    "No apps yet":
        "还没有应用",
    "Apps iLoader X installs show up here, with how long they have left.":
        "iLoader X 安装的应用会显示在这里，并注明剩余时间。",
    "Apps on a free Apple ID last seven days. Refreshing one starts its seven days again.":
        "免费 Apple ID 的应用可用七天。续签后，七天重新开始计算。",
    "Its IPA is gone. Install it again to refresh it.":
        "它的 IPA 已不在了。重新安装后才能续签。",
    // Settings › Icons
    "Icons":
        "图标",
    // Settings › Appearance
    "Appearance":
        "外观",
    "System":
        "系统",
    "Light":
        "浅色",
    "Dark":
        "深色",
    "Black background":
        "黑色背景",
    "Dark mode on pure black, for OLED screens.":
        "深色模式使用纯黑背景，适合 OLED 屏幕。",

    // MARK: - Tools › Pairing › This iPhone; My apps › App IDs

    "Model":
        "型号",
    "Not paired yet.":
        "尚未配对。",
    "App IDs":
        "App ID",
    "Extension":
        "扩展",
    "Under %@":
        "位于 %@ 之下",
    "Each app you install, and each extension it keeps, takes an App ID.":
        "你安装的每个 App，以及它保留的每个扩展，都会占用一个 App ID。",
    "%1$d of %2$d left":
        "剩余 %1$d / %2$d",
    "No App IDs yet.":
        "还没有 App ID。",
    "Each app and each of its extensions needs one. They free up 7 days after they were made.":
        "每个 App 及其每个扩展都需要一个。它们在创建 7 天后释放。",
    "Each app and each of its extensions needs one.":
        "每个 App 及其每个扩展都需要一个。",
    "Not on this iPhone":
        "不在这台 iPhone 上",
    "until %@":
        "至 %@",
    "Reading the App IDs":
        "正在读取 App ID",
    "Load App IDs":
        "载入 App ID",
    "Turn on Loopback": "打开 Loopback",
    "Set up Loopback": "设置 Loopback",
    "Loopback is off": "Loopback 已关闭",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, iLoader X's Settings show how, under Backup connection.":
        "Loopback 没有打开。请在 WireGuard 中打开它，然后重试。如果还没有设置，iLoader X 设置中的“备用连接”会说明方法。",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only iLoader X's connection, not your internet traffic.":
        "Loopback 是你在免费的 WireGuard App 中打开的一个 VPN。它只在这台 iPhone 上运行，只传输 iLoader X 的连接，不会经过你的上网流量。",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one, when they come through Loopback. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "这台 iPhone 在连接刚建立时就把它断开了。从 iOS 26.4 起，通过 Loopback 连接的 lockdown 配对文件（比如这个）都会被这样断开。请改为让这台 iPhone 与自身配对：在 工具 › 配对 中轻点“重新生成”，或者轻点“安装”，它会先完成配对。",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, when they come through Loopback, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "这台 iPhone 在连接刚建立时就把它断开了。从 iOS 26.4 起，通过 Loopback 连接的 lockdown 配对文件（比如这个）都会被这样断开，所以重新生成一个同类文件也没用。“Remote pairing”配对文件仍然可用：在电脑上打开 idevice_pair，选择“Remote pairing”，点击“Create”，再点击“Save to file…”，然后在“配对文件”中导入这个文件。",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "这台 iPhone 正在使用蜂窝数据，此时 iOS 会关闭它的配对端口，所以 %@:%d 拒绝了连接。请连接 Wi-Fi，然后重试：WireGuard 在飞行模式下会停止，所以使用蜂窝数据时它无法把连接交还回来。",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Turn on Airplane Mode, keep Loopback connected, then try again.":
        "这台 iPhone 正在使用蜂窝数据，此时 iOS 会关闭它的配对端口，所以 %@:%d 拒绝了连接。请打开飞行模式，保持 Loopback 连接，然后重试。",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "%@:%d 上有东西接受了连接，但没有像这台 iPhone 的配对端口那样应答，其他端口也没有。请确认当前打开的 VPN 是 Loopback，并且开发者模式已打开（设置 › 隐私与安全性 › 开发者模式），然后重试。如果仍然失败，请重启 iPhone。",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one when they come through Loopback. See the steps above.":
        "这台 iPhone 断开了连接：从 iOS 26.4 起，通过 Loopback 连接的 lockdown 配对文件（比如这个）都会被这样断开。请参见上面的步骤。",
    "Get WireGuard from the App Store.": "从 App Store 获取 WireGuard。",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "在该 App 中打开 Loopback。然后回到这里 —— 接下来会自动继续。",
    "Close the other app": "关闭另一个 App",
    "WireGuard is on, but another app answers it (SideStore or siboot X), so iLoader X can't.":
        "WireGuard 已打开，但另一个 App（SideStore 或 siboot X）在应答它，所以 iLoader X 无法应答。",
    "Swipe that app away in the App Switcher.": "在 App 切换器中把那个 App 向上轻扫关闭。",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "改回默认值 10.7.0.1：隧道的另一端，Loopback 会把发往它的连接交还给这台 iPhone。隧道自己的一端是 VPN App 显示为本机地址的那个地址。",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "如果你需要通过 VPN 或代理 App 才能访问 GitHub，请关闭 Loopback，再打开那个 App：iOS 一次只能运行一个 VPN。",
    "Turn Loopback back on, then tap Install.": "重新打开 Loopback，然后轻点“安装”。",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on lockdown ones, like jitterbugpair's, when they come through Loopback.":
        "从 iOS 26.4 起，必须使用“Remote pairing”配对文件：通过 Loopback 连接时，这台 iPhone 会断开 lockdown 配对文件（例如 jitterbugpair 生成的）的连接。",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on those when they come through Loopback, so it can't connect, and a new one of the same kind won't either.":
        "你导入的配对文件是 lockdown 类型。从 iOS 26.4 起，这类文件通过 Loopback 连接时，这台 iPhone 会断开连接，所以它无法连接，重新生成一个同类文件也一样。",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. iLoader X gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "从现在起，只要 Madeira 处于打开状态且 Loopback 已连接，它就会自行续签。为此 iLoader X 给了它一个登录凭据：用于 Apple 开发者服务的令牌，而不是你的密码。可以在 Madeira 的 Settings › Signing 中将其移除。",
    "WireGuard is on, but another app answers it (SideStore or siboot X), so iLoader X can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard 已打开，但另一个 App（SideStore 或 siboot X）在应答它，所以 iLoader X 无法应答。请关闭那个 App：在 App 切换器中把它向上轻扫关闭。然后重试。",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "轻点“分享 Loopback.conf”，选择 WireGuard，然后允许添加 VPN 配置。",
    "Turn on Loopback in WireGuard, then come back here.": "在 WireGuard 中打开 Loopback，然后回到这里。",
    "Share Loopback.conf": "分享 Loopback.conf",
    "WireGuard works only while iLoader X is open, and stops in Airplane Mode, so Mobile Data Mode can't use it.":
        "WireGuard 只在 iLoader X 打开时可用，而且在飞行模式下会停止，所以蜂窝数据模式无法使用它。",
    "Still have LocalDevVPN? Connecting it works too.": "还装着 LocalDevVPN？连接它也可以。",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from Loopback then. Join Wi-Fi: WireGuard stops in Airplane Mode, so Mobile Data Mode can't use it.":
        "这台 iPhone 正在使用蜂窝数据而不是 Wi-Fi，此时 iOS 不接受来自 Loopback 的新连接。请连接 Wi-Fi：WireGuard 在飞行模式下会停止，所以蜂窝数据模式无法使用它。",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from Loopback then.":
        "这台 iPhone 正在使用蜂窝数据而不是 Wi-Fi，此时 iOS 不接受来自 Loopback 的新连接。",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and Loopback connected.":
        "轻点飞行模式将它打开。保持 Wi-Fi 关闭，Loopback 保持连接。",
    "Airplane Mode is on, but Loopback isn't connected. Turn it on again.":
        "飞行模式已打开，但 Loopback 没有连接。请重新打开它。",
    "Loopback app": "Loopback 所用的 App",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN 没有打开，说明它没有安装。它已从 App Store 下架：请改用 WireGuard 中的 Loopback。",
    "Off": "关闭",
    "On": "打开",
    "On · %@": "打开 · %@",
    "Loopback isn't on. Turn it on before this action runs: in Shortcuts, Set VPN can turn on WireGuard's Loopback.":
        "Loopback 没有打开。请在此操作运行前打开它：在“快捷指令”中，VPN 操作可以打开 WireGuard 的 Loopback。",
    "Needs Loopback on their iPhone": "对方的 iPhone 需要 Loopback",
    "Get WireGuard from the App Store: iLoader X works through Loopback, and shows how to turn it on.":
        "从 App Store 获取 WireGuard：iLoader X 要通过 Loopback 工作，并会告诉你如何打开它。",
    "Get WireGuard from the App Store and add Loopback from iamgasgass.github.io/iLoaderX/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "从 App Store 获取 WireGuard，并从 iamgasgass.github.io/iLoaderX/loopback 添加 Loopback。在 SideStore 的设置中打开“EMProxy (WireGuard) Server”：SideStore 要通过它工作。",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "自定义 %@",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "在签名前更改其名称、图标或标识符，注入插件或添加权限。",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "安装和刷新都会使用你的更改签名。打开后轻点“重置”即可恢复为发布的版本。",
    "%@ has no room left for another library to load.": "%@ 已没有空间再加载一个库。",
    "%@ has no tweak library in it.": "%@ 中没有插件库。",
    "%@ isn't a .deb, .dylib or .framework.": "%@ 不是 .deb、.dylib 或 .framework 文件。",
    "%@ isn't a list of entitlements.": "%@ 不是权限列表。",
    "%@ isn't built for this iPhone (arm64).": "%@ 不是为这台 iPhone（arm64）编译的。",
    "%d items": "%d 项",
    "1 item": "1 项",
    "%d keys": "%d 个键",
    "1 key": "1 个键",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        ".deb、.dylib 或 .framework。其中的库会被复制到 App 中，App 打开时加载它们。使用 Substrate 进行 Hook 的插件会添加 ElleKit，但在未越狱的 iPhone 上它只能 Hook 少数函数。",
    "Add a tweak": "添加插件",
    "Brings %d more libraries": "另带 %d 个库",
    "Brings 1 more library": "另带 1 个库",
    "Changed": "已更改",
    "Choose an entitlements file": "选择权限文件",
    "Choose another file": "选择其他文件",
    "Couldn't unpack %@: %@": "无法解包 %@：%@",
    "From a file": "来自文件",
    "Hooks with Substrate, so ElleKit is added": "使用 Substrate 进行 Hook，因此会添加 ElleKit",
    "In this file": "此文件中",
    "Inject into extensions too": "同时注入扩展",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "其中的权限会叠加签入描述文件提供的权限之上，同名的会被替换。App ID 和团队始终来自描述文件。描述文件不允许的权限会导致 App 无法安装，而免费 Apple 账户允许的权限很少。",
    "Loads %@": "加载 %@",
    "Needs %@, which no tweak here adds, so the app may not open.": "需要 %@，但这里没有插件提供它，App 可能无法打开。",
    "Reading…": "正在读取…",
    "iLoader X's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "iLoader X 自带的 ElleKit 缺失，无法添加需要 Substrate 的插件。",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "按你的自定义设置用 Apple 账户签名，不带配对文件。",
    "Tweaks": "插件",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "小组件、共享菜单和 App 的其他扩展也会加载这些插件。",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d / %d",
    "%d system libraries aren't shown.": "未显示 %d 个系统库。",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "新的标识符会安装一份独立的应用副本，拥有自己的数据，并占用你的 Apple ID 的一个 App ID。",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "新名称也会覆盖应用的各语言名称，主屏幕会优先显示这些名称。",
    "Alternate icons": "备用图标",
    "App features": "应用功能",
    "Change icon": "更改图标",
    "Choose from Files": "从“文件”中选取",
    "Choose from Photos": "从“照片”中选取",
    "Couldn't change %@ before signing: %@": "签名前无法修改 %@：%@",
    "Couldn't save the changes": "无法存储更改",
    "Couldn't unpack %@ to change it: %@": "无法解包 %@ 以进行修改：%@",
    "Customization": "自定义",
    "Customize": "自定义",
    "Default": "默认",
    "Default (%@)": "默认（%@）",
    "Document browser": "文稿浏览器",
    "Existing dylibs": "现有 dylib",
    "Experiments": "实验性",
    "Frameworks": "框架",
    "Frameworks & PlugIns": "框架和插件",
    "Game Mode": "游戏模式",
    "General": "通用",
    "Hidden": "已隐藏",
    "Identifier": "标识符",
    "Install as it is": "按原样安装",
    "Lasts 7 days": "有效期 7 天",
    "Lasts a year": "有效期一年",
    "Links meant for the app stop opening it.": "指向该应用的链接将不再打开它。",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "最低 iOS 版本",
    "Modify": "修改",
    "No Apple ID": "没有 Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "“关”保留 iOS 26 之前的外观。“开”让应用报告 iOS 26 SDK，使 iOS 以 Liquid Glass 绘制它；并非所有应用都能适应。",
    "PlugIns": "插件",
    "ProMotion (120 Hz)": "ProMotion（120 Hz）",
    "Properties": "属性",
    "Removal": "移除",
    "Remove URL schemes": "移除 URL 协议",
    "Rename translations too": "同时重命名翻译",
    "Reset": "还原",
    "Show its files in Files": "在“文件”中显示其文件",
    "iLoader X can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "iLoader X 无法读取此 IPA 中的应用，因此没有可修改的内容。它仍可尝试按原样安装。",
    "Signing": "签名",
    "Signing adds your team ID to the end, as with every app iLoader X installs.":
        "签名时会在末尾加上你的团队 ID，iLoader X 安装的每个应用都是如此。",
    "Signing adds your team ID, so it installs as %@.": "签名时会加上你的团队 ID，因此它将以 %@ 安装。",
    "The app has no Info.plist to change.": "该应用没有可修改的 Info.plist。",
    "The app loads nothing of its own.": "该应用没有加载任何自带的库。",
    "This app has no frameworks or extensions.": "此应用没有框架或扩展。",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "关闭某项后，应用将不再加载它：这就是移除注入插件的方法。关闭应用必需的项会导致它无法打开。",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "关闭某项即可将其从应用中移除。小组件、共享菜单等扩展可以放心移除；缺少必需框架的应用将无法打开。",
    "Unknown": "未知",
    "Use the app's own icon": "使用应用自带的图标",
    "Use the app's own: %@": "使用原始值：%@",
    "iPad full screen": "iPad 全屏",

    // MARK: - Tools › Profiles, Tools › Devices, install links to LiveContainer

    "%@ is at %@ now.": "%@ 现在位于 %@。",
    "%@ is forgotten. Its own copy of the pairing stays on it until it's removed there: Settings › Privacy & Security › Developer Mode.":
        "已忘记 %@。它自己保存的配对副本会一直留在它上面，直到在那里移除：设置 › 隐私与安全性 › 开发者模式。",
    "%@ is this iPhone's own address. Type the other iPhone's: on it, Settings › Wi-Fi › ⓘ.":
        "%@ 是这台 iPhone 自己的地址。请输入另一台 iPhone 的地址：在那台设备上，设置 › Wi-Fi › ⓘ。",
    "%@ isn't on this Wi-Fi: iLoader X looked for it and didn't find it. Unlock it, keep it on the same Wi-Fi as this iPhone, then try again. Or type its address in Tools › Devices.":
        "%@ 不在此 Wi-Fi 上：iLoader X 找过但没找到。请解锁它，让它与这台 iPhone 连接同一 Wi-Fi，然后重试。或者在“工具 › 设备”中输入它的地址。",
    "%@'s pairing and the list of apps iLoader X installed on it go. The apps stay on it.":
        "将删除 %@ 的配对以及 iLoader X 在其上安装的应用列表。应用仍保留在设备上。",
    "%d can go": "%d 个可删除",
    "%d days left": "剩余 %d 天",
    "%d profile(s)": "%d 个描述文件",
    "1 day left": "剩余 1 天",
    "A refresh is running. Wait for it to finish, then try again.": "正在续签。请等待完成后重试。",
    "Address": "地址",
    "An install is running. Wait for it to finish, then try again.": "正在安装。请等待完成后重试。",
    "Code": "代码",
    "Devices": "设备",
    "Enter its passcode if it asks, then type the code iLoader X shows here.": "如有要求，请输入它的密码，然后输入 iLoader X 在此显示的代码。",
    "Every provisioning profile on this iPhone, with the apps it covers. With a free Apple ID, the profiles of apps deleted long ago stay, one for each week's refresh, and expired ones stay too. Those can go; a wildcard profile stays while it's valid.":
        "这台 iPhone 上的所有描述文件，以及它们覆盖的应用。使用免费 Apple ID 时，早已删除的应用的描述文件会留下来，每周续签一个，已过期的也会留下。这些可以删除；通配符（wildcard）描述文件在有效期内会保留。",
    "Forget": "忘记",
    "Forget this iPhone?": "忘记这台 iPhone？",
    "Install in LiveContainer?": "安装到 LiveContainer？",
    "Installed by iLoader X": "由 iLoader X 安装",
    "Its address": "它的地址",
    "Join Wi-Fi": "连接 Wi-Fi",
    "Join Wi-Fi first: other iPhones are found on the Wi-Fi this one is on.":
        "请先连接 Wi-Fi：会在这台 iPhone 所连的 Wi-Fi 上查找其他 iPhone。",
    "Join Wi-Fi first: the other iPhone pairs over the Wi-Fi both are on.":
        "请先连接 Wi-Fi：另一台 iPhone 通过两者共同所连的 Wi-Fi 配对。",
    "Join Wi-Fi: iLoader X reaches %@ over the Wi-Fi both iPhones are on.":
        "连接 Wi-Fi：iLoader X 通过两台 iPhone 共同所连的 Wi-Fi 访问 %@。",
    "Keep both iPhones on the same Wi-Fi, and this one open on iLoader X.":
        "让两台 iPhone 保持在同一 Wi-Fi 上，并在这台上保持 iLoader X 打开。",
    "Knocking at %@": "正在探测 %@",
    "LiveContainer on this iPhone will download this .ipa and install it inside itself, without signing it with your Apple ID. Only go ahead if you trust where the link came from.":
        "这台 iPhone 上的 LiveContainer 将下载此 .ipa 并安装到自身内部，不会用你的 Apple ID 签名。仅在你信任链接来源时继续。",
    "Load profiles": "载入描述文件",
    "Look on this Wi-Fi": "在此 Wi-Fi 上查找",
    "Looking on this Wi-Fi": "正在此 Wi-Fi 上查找",
    "No profile to remove.": "没有可移除的描述文件。",
    "No profiles": "没有描述文件",
    "No “Pair with iLoader X” after a minute? Import a pairing file instead, made by LL Pair: Developer Mode, SideStore, StikDebug or a computer.":
        "一分钟后仍未出现“与 iLoader X 配对”？请改为导入配对文件，可由 LL Pair: Developer Mode、SideStore、StikDebug 或电脑生成。",
    "None to remove": "没有可移除的",
    "Not known yet": "尚不知道",
    "Not read yet": "尚未读取",
    "Nothing answers at %@ right now. iLoader X keeps it as %@'s address, and looks for it on this Wi-Fi when it doesn't answer.":
        "%@ 目前没有响应。iLoader X 会把它保存为 %@ 的地址，并在无响应时在此 Wi-Fi 上查找。",
    "Nothing answers at %@. Is %@ on, unlocked and on this Wi-Fi? Type its address in Tools › Devices if it changed (Settings › Wi-Fi › ⓘ on it).":
        "%@ 没有响应。%@ 是否已开机、已解锁并在此 Wi-Fi 上？如果地址已变，请在“工具 › 设备”中输入（在那台设备上：设置 › Wi-Fi › ⓘ）。",
    "On %@": "在 %@ 上",
    "On %@, open Settings › Privacy & Security › Developer Mode.": "在 %@ 上，打开设置 › 隐私与安全性 › 开发者模式。",
    "On this iPhone": "在这台 iPhone 上",
    "Open in LiveContainer": "在 LiveContainer 中打开",
    "Other devices": "其他设备",
    "Pair %@ in its Settings": "在 %@ 的设置中配对",
    "Pair another iPhone": "配对另一台 iPhone",
    "Paired with %@. It's selected: the Install tab, My apps and the Tools work on it now.":
        "已与 %@ 配对。它已被选中：“安装”标签页、我的应用和工具现在作用于它。",
    "Pairing didn't finish: %@": "配对未完成：%@",
    "Profiles": "描述文件",
    "Reading its apps": "正在读取它的应用",
    "Reading the iPhone's profiles": "正在读取 iPhone 的描述文件",
    "Remove the unneeded": "移除不需要的",
    "Remove the unneeded profiles?": "移除不需要的描述文件？",
    "Remove this profile?": "移除此描述文件？",
    "Removed %d of %d profiles: %@": "已移除 %d/%d 个描述文件：%@",
    "Removed %d profiles.": "已移除 %d 个描述文件。",
    "Removed 1 profile.": "已移除 1 个描述文件。",
    "Removing profile %d of %d": "正在移除第 %d 个描述文件（共 %d 个）",
    "Replaced": "已被取代",
    "Tap “Pair with %@” at the bottom.": "轻点底部的“与 %@ 配对”。",
    "That iPhone isn't in Tools › Devices any more.": "那台 iPhone 已不在“工具 › 设备”中。",
    "The expired ones, those no app uses and those a newer one replaced go. Every app keeps the profile it opens with.":
        "将删除已过期的、没有应用使用的以及被较新描述文件取代的。每个应用都保留其打开时使用的描述文件。",
    "The iPhone listed no apps, so iLoader X can't tell which profiles they use.":
        "iPhone 未列出任何应用，因此 iLoader X 无法判断它们使用哪些描述文件。",
    "The iPhone that paired didn't say which one it is (no UDID), so iLoader X can't keep it apart. Try again.":
        "完成配对的 iPhone 没有说明自己是哪台（无 UDID），因此 iLoader X 无法区分它。请重试。",
    "The iPhone that paired is %@, not %@. Pair %@ from its own Settings.": "完成配对的 iPhone 是 %@，而不是 %@。请从 %@ 自己的设置中配对。",
    "The iPhone that paired was this one. Pair from the other iPhone's Settings. This iPhone is paired under Tools › Pairing.":
        "完成配对的是这台 iPhone。请从另一台 iPhone 的设置中配对。这台 iPhone 在“工具 › 配对”中配对。",
    "This iPhone": "这台 iPhone",
    "This iPhone has no provisioning profiles.": "这台 iPhone 没有描述文件。",
    "To install on this iPhone instead, select This iPhone in Tools › Devices.":
        "要改为安装到这台 iPhone，请在“工具 › 设备”中选择“这台 iPhone”。",
    "Unused": "未使用",
    "Waiting for the other iPhone": "正在等待另一台 iPhone",
    "Where iLoader X reaches %@ on this Wi-Fi. It's in Settings › Wi-Fi › ⓘ on it. iLoader X finds it again by itself when it changes, while both are on the same Wi-Fi.":
        "iLoader X 在此 Wi-Fi 上访问 %@ 的位置。可在那台设备的设置 › Wi-Fi › ⓘ 中找到。只要两者在同一 Wi-Fi 上，地址变化时 iLoader X 会自动重新找到它。",
    "Wildcard": "通配符",
    "from pairing": "来自配对",
    "iLoader X doesn't know where %@ is. Type its address in Tools › Devices (Settings › Wi-Fi › ⓘ on it), or pair it again.":
        "iLoader X 不知道 %@ 在哪里。请在“工具 › 设备”中输入它的地址（在那台设备上：设置 › Wi-Fi › ⓘ），或重新配对。",
    "iLoader X has no pairing for %@ any more. Pair it again in Tools › Devices, or tap Install, which pairs it first.":
        "iLoader X 已没有 %@ 的配对。请在“工具 › 设备”中重新配对，或轻点“安装”，它会先进行配对。",
    "iLoader X has no pairing for that iPhone any more. Pair it again with Pair another iPhone.":
        "iLoader X 已没有那台 iPhone 的配对。请用“配对另一台 iPhone”重新配对。",
    "iLoader X is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or Side by Side. Finish that pairing, or close and reopen iLoader X, then try again.":
        "iLoader X 已在等待 iPhone 与它配对（来自“安装”标签页、配对页面或 Side by Side）。请完成该配对，或关闭并重新打开 iLoader X，然后重试。",
    "iLoader X reaches %@ over Wi-Fi, without Loopback: join the same Wi-Fi it's on.":
        "iLoader X 通过 Wi-Fi 访问 %@，无需 Loopback：请连接它所在的同一 Wi-Fi。",
    "paired": "已配对",
    "the other iPhone": "另一台 iPhone",
    "typed": "手动输入",
    "“%@” goes from the iPhone. Nothing on it opens with this profile.": "将从 iPhone 上移除“%@”。上面没有任何内容使用此描述文件打开。",
    "“%@” isn't an address on this Wi-Fi. It's four numbers with dots, like 192.168.1.20: on the other iPhone, Settings › Wi-Fi › ⓘ.":
        "“%@”不是此 Wi-Fi 上的地址。地址是用点分隔的四个数字，例如 192.168.1.20：在另一台 iPhone 上，设置 › Wi-Fi › ⓘ。",

    // MARK: - Tools › Devices: JIT on another iPhone, pairing at an address

    "Connecting to %@'s debugger": "正在连接 %@ 的调试器",
    "No app on %@ is signed for development, which a debugger needs. Install the app with iLoader X, which signs apps that way, then load the apps again.":
        "%@ 上没有为开发签名的应用，而调试器需要这种签名。请用 iLoader X 安装该应用（它会这样签名），然后重新载入应用。",
    "Pair": "配对",
    "Pair at an address": "按地址配对",
    "The iPhone at %@ isn't %@: the pairing service there is another iPhone's. Check the address on %@: Settings › Wi-Fi › ⓘ.":
        "%@ 上的 iPhone 不是 %@：那里的配对服务属于另一台 iPhone。请在 %@ 上核对地址：设置 › Wi-Fi › ⓘ。",
    "The other iPhone's address on this Wi-Fi, in Settings › Wi-Fi › ⓘ on it. iLoader X shows itself in that iPhone's Settings › Privacy & Security › Developer Mode by sending to the address directly, for a Wi-Fi where it isn't found by itself.":
        "另一台 iPhone 在此 Wi-Fi 上的地址，可在那台设备的设置 › Wi-Fi › ⓘ 中找到。在无法自动找到的 Wi-Fi 上，iLoader X 会直接发送到该地址，从而出现在那台 iPhone 的设置 › 隐私与安全性 › 开发者模式中。",

    // MARK: - Tools › Devices as siboot X lays it out; an imported file for another iPhone

    "%@ holds only a lockdown record, which works for this iPhone alone, through Loopback. For %@ import a remote pairing file (idevice_pair › Remote pairing), or pair it again in Tools › Devices.":
        "%@ 只包含 lockdown 记录，它只能通过 Loopback 用于这台 iPhone。对于 %@，请导入远程配对文件（idevice_pair › Remote pairing），或在“工具 › 设备”中重新配对。",
    "Address…": "地址…",
    "An iPhone not paired with iLoader X": "未与 iLoader X 配对的 iPhone",
    "Kept": "已保存",
    "Last connected": "上次连接",
    "Missing: pair it again": "缺失：请重新配对",
    "No apps installed by iLoader X yet.": "iLoader X 尚未安装任何 App。",
    "No other iPhone answered. A locked iPhone may not: unlock it and look again.":
        "没有其他 iPhone 响应。锁定的 iPhone 可能不会响应：请解锁后再查找。",
    "No other iPhone paired yet.": "尚未配对其他 iPhone。",
    "Not paired yet: iLoader X pairs it the first time you install.": "尚未配对：iLoader X 会在你第一次安装时配对。",
    "Not yet": "尚未",
    "On this Wi-Fi": "在此 Wi-Fi 上",
    "Other devices (%d)": "其他设备（%d）",
    "Other iPhones": "其他 iPhone",
    "Pair again": "重新配对",
    "Reached": "连接方式",
    "This iPhone doesn't take the pairing file you imported (%@): it's for another iPhone, or this one was erased or its computers' trust reset since. Make a new one on a computer and import it.":
        "这台 iPhone 不接受你导入的配对文件（%@）：它属于另一台 iPhone，或者这台 iPhone 此后已被抹掉或重置了对电脑的信任。请在电脑上重新制作一个并导入。",
    "Through Loopback": "通过 Loopback",
    "Use": "使用",
    "Use this iPhone": "使用这台 iPhone",
    "found on this Wi-Fi": "在此 Wi-Fi 上找到",
    "iLoader X installs on another iPhone on this Wi-Fi too, once paired. It finds it again by itself when its address changes; a typed address works where the network hides it.":
        "配对后，iLoader X 也能安装到此 Wi-Fi 上的另一台 iPhone。地址变化时它会自动重新找到；在网络隐藏它的地方，手动输入的地址也能用。",
    "Quick refresh":
        "快速刷新",
    "A refresh renews only the provisioning profiles of the apps it can, as AltStore, SideStore and BariStore do: in seconds, without signing and sending each app again. The others are signed again in full, and the refresh says why.":
        "刷新时只为能续期的应用更新描述文件，与 AltStore、SideStore 和 BariStore 相同：几秒钟完成，无需重新签名和发送每个应用。其他应用会完整重新签名，并说明原因。",
    "Renewing profiles":
        "正在续期描述文件",
    "it was signed with another certificate":
        "它是用另一个证书签名的",
    "its App ID had expired":
        "它的 App ID 已过期",
    "its new profile could not be installed":
        "无法安装它的新描述文件",
    "%@ was signed again: %@.":
        "%@ 已重新签名：%@。",
    "%@ were signed again: %@.":
        "%@ 已重新签名：%@。",
    // Corrections taken from SideInstaller and BariStore
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for an iLoader X update.":
        "Apple 在检查密码之前就拒绝了登录（错误 -29004，“possible environment mismatch”）。这与你的 Apple ID 或密码无关：Apple 没有接受 anisette 服务器发送的设备信息。请稍后再试，在“设置 › Anisette 服务器”中换一个服务器，或检查 iLoader X 是否有更新。",
    "iLoader X lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "iLoader X 在签名 App 时与 Apple 的连接中断。App 和你的 Apple ID 都没有问题：请检查网络连接后重试。使用蜂窝数据时，Wi-Fi 更稳定。",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ 需要 iOS %@ 或更高版本。对方的 iPhone 运行的是 iOS %@。",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "%@:%d 上有东西接受了连接，但没有像这台 iPhone 的配对端口那样应答，其他端口也没有。iPhone 的配对服务没有应答。请关闭其他配对或侧载 App，在 工具 › 配对 中轻点“重新生成”让这台 iPhone 重新配对，然后重试。如果仍然失败，请重启 iPhone，并确认当前打开的 VPN 是 Loopback。",
    "The copy of %@ that was downloaded is incomplete or out of date. Try again later.":
        "下载的 %@ 不完整或已过期。请稍后再试。",
    "The connection to the iPhone dropped during the install, and the app isn't on it. Try again.":
        "安装过程中与 iPhone 的连接中断，App 未安装到设备上。请重试。",
    // Signing with a certificate of one's own, and JIT from Shortcuts
    "%@ can't have JIT: it isn't on this iPhone, or it wasn't signed for development.":
        "%@ 无法使用 JIT：它不在这台 iPhone 上，或者不是以开发方式签名的。",
    "%@ quit before JIT was on.": "%@ 在 JIT 开启之前就退出了。",
    "A new identifier installs a separate copy of the app, with its own data.":
        "新的标识符会安装一份独立的应用副本，拥有自己的数据。",
    "Ad Hoc": "Ad Hoc",
    "Apple ID": "Apple ID",
    "Certificate": "证书",
    "Choose Files": "选择文件",
    "Couldn't read the files: %@": "无法读取文件：%@",
    "Couldn't save the certificate: %@": "无法保存证书：%@",
    "Development": "开发",
    "Enterprise": "企业",
    "Import Certificate": "导入证书",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "它的签名有效期至 %@，届时你的证书或描述文件将到期。",
    "Next: set up %@": "下一步：设置 %@",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        "选择 .p12 和 .mobileprovision（可以一起选，也可以分别选），或者选择装有它们的 .zip。",
    "Provisioning profile": "描述文件",
    "Refreshed.": "已续签。",
    "Remove this certificate?": "移除此证书？",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore 无法用你的证书签名：它的描述文件没有 SideStore 的 App Group，而 SideStore 没有它就无法启动。请在“设置 › 签名”中选择你的 Apple ID，然后重新安装 SideStore。",
    "Sign it with your certificate": "用你的证书签名",
    "Signed with your certificate, it installs as %@.": "用你的证书签名后，它将以 %@ 安装。",
    "Signs with your certificate “%@”": "使用你的证书“%@”签名",
    "Tap “%@” under “Enterprise App”, then tap Trust.": "在“企业级 App”下轻点“%@”，然后轻点“信任”。",
    "That .zip doesn't hold a .p12 and a .mobileprovision.": "该 .zip 中没有 .p12 和 .mobileprovision。",
    "That password doesn't open the .p12 file.": "该密码无法打开此 .p12 文件。",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        ".p12 的密码（如有）。它保存在本机的钥匙串中。",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "证书“%@”已无法读取。请在“设置 › 签名”中重新导入。",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "已保存的密码无法再打开你的证书。请在“设置 › 签名”中重新导入。",
    "This certificate has expired.": "此证书已过期。",
    "This iPhone isn't in its provisioning profile.": "这台 iPhone 不在它的描述文件中。",
    "This iPhone isn't paired yet. Continue in iLoader X to pair it.":
        "这台 iPhone 尚未配对。请在 iLoader X 中继续进行配对。",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "这是 App Store 描述文件：用它签名的 App 只能通过 App Store 或 TestFlight 安装。请使用开发、Ad Hoc 或企业描述文件。",
    "This provisioning profile has expired.": "此描述文件已过期。",
    "This provisioning profile isn't for iOS.": "此描述文件不适用于 iOS。",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "此描述文件不是为这个证书生成的。请使用列有该证书的描述文件。",
    "Until %@": "有效期至 %@",
    "Use your certificate": "使用你的证书",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "你的描述文件“%@”中没有这台 iPhone（%@）。请在开发者账户中将这台 iPhone 加入该描述文件，然后重新下载描述文件，并在“设置 › 签名”中导入。",
    "iLoader X can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "iLoader X 无法确定此证书的签发者，因此 iOS 不会信任用它签名的 App。请重新导出 .p12，并包含签发者的证书。",
    "iLoader X is keeping JIT on for %@. Quit it first, then try again.":
        "iLoader X 正在为 %@ 保持 JIT。请先退出它，然后重试。",
    "iLoader X will download this .ipa, then sign it with your certificate and install it. Only go ahead if you trust where the link came from.":
        "iLoader X 将下载此 .ipa，用你的证书签名后安装。只有在你信任该链接来源时才继续。",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "“%@”及其描述文件将从本机删除。已用它签名的 App 在到期前仍可使用。",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "“%@”已到期。请在“设置 › 签名”中导入新的证书和描述文件，或在那里改用你的 Apple ID。",
    "Delete the old copy of %@.":
        "请删除 %@ 的旧副本。",
    "Delete the old copies of %@.":
        "请删除以下 App 的旧副本：%@。",
    "Signed by another team, so installed as a new copy without its data, beside the old one: %@.":
        "由其他团队签名，因此会在旧副本旁安装为不含数据的新副本：%@。",

    // MARK: - Direct Connection
    "Answers at %@":
        "在 %@ 应答",
    "Didn't open; tried again in a few minutes":
        "未能打开；几分钟后会再次尝试",
    "Direct Connection won't use it until you import one again. The pairing iLoader X uses for the rest stays.":
        "在你重新导入之前，直接连接不会再使用它。iLoader X 用于其他功能的配对会保留。",
    "Import Lockdown pairing file":
        "导入 Lockdown 配对文件",
    "Imported":
        "已导入",
    "Lockdown file":
        "Lockdown 文件",
    "Needs a Lockdown file":
        "需要 Lockdown 文件",
    "Personal Hotspot":
        "个人热点",
    "Remove Lockdown file":
        "移除 Lockdown 文件",
    "Remove the Lockdown file?":
        "移除 Lockdown 文件？",
    "Replace Lockdown pairing file":
        "更换 Lockdown 配对文件",
    "The pairing iLoader X uses now stays.":
        "iLoader X 目前使用的配对会保留。",
    "This iPhone can't pair with itself: that takes iOS 27. Import a pairing file made on a computer instead.":
        "这部 iPhone 无法与自身配对：这需要 iOS 27。请改为导入在电脑上生成的配对文件。",
    "Tried first, before Loopback.":
        "在 Loopback 之前优先尝试。",
    "Use Direct Connection":
        "使用直接连接",
    "Add these actions, in this order: Set Personal Hotspot to Off, Wait 1 second, Set Personal Hotspot to On.":
        "按此顺序添加这些操作：将个人热点设为关闭、等待 1 秒、将个人热点设为打开。",
    "Check Direct Connection":
        "检查直接连接",
    "Come back here and turn on the switch below.":
        "回到这里，打开下方的开关。",
    "Connect this iPhone to a computer with a cable and tap Trust. In Finder, iTunes or Apple Devices, turn on “Show this iPhone when on Wi-Fi” and click Apply.":
        "用线缆将这部 iPhone 连接到电脑，并轻点“信任”。在“访达”、iTunes 或“Apple 设备”中打开“接入 Wi-Fi 时显示此 iPhone”，然后点按“应用”。",
    "Direct Connection":
        "直接连接",
    "Direct Connection reached this iPhone, but the connection didn't open. Keep the iPhone unlocked and try again. If it still fails, turn on Loopback, or make a new lockdown pairing file on a computer.":
        "直接连接已到达这部 iPhone，但链路没有打开。请保持 iPhone 解锁并重试。如果仍然失败，请打开 Loopback，或在电脑上重新生成 lockdown 配对文件。",
    "In Shortcuts, tap + and name the new shortcut exactly “%@”.":
        "在“快捷指令”中轻点 +，并将新快捷指令准确命名为“%@”。",
    "No answer":
        "没有应答",
    "On mobile data, without Wi-Fi":
        "使用蜂窝数据且没有 Wi-Fi 时",
    "Open Shortcuts":
        "打开“快捷指令”",
    "Open idevice_pair on the computer, pick this iPhone, choose “Lockdown”, and save the file. A pairing file exported from iLoader works too.":
        "在电脑上打开 idevice_pair，选择这部 iPhone，选择“Lockdown”并存储文件。从 iLoader 导出的配对文件也可以。",
    "Or connect without a VPN, with a pairing file made once on a computer.":
        "或者使用在电脑上只需生成一次的配对文件，无需 VPN 即可连接。",
    "Ready, with Personal Hotspot":
        "就绪（使用个人热点）",
    "Send the file to this iPhone, then import it here.":
        "将文件发送到这部 iPhone，然后在此导入。",
    "Set up Direct Connection":
        "设置直接连接",
    "Status":
        "状态",
    "This iPhone doesn't answer on its own address. In Finder, iTunes or Apple Devices on your computer, turn on “Show this iPhone when on Wi-Fi”, then check again.":
        "这部 iPhone 在自己的地址上没有应答。请在电脑的“访达”、iTunes 或“Apple 设备”中打开“接入 Wi-Fi 时显示此 iPhone”，然后再次检查。",
    "This iPhone doesn't know the lockdown pairing file Direct Connection uses: it's for another iPhone, or this one was erased or its computers' trust reset since. Make a new one on a computer and import it under Tools › Pairing.":
        "这部 iPhone 不认识直接连接使用的 lockdown 配对文件：它属于另一部 iPhone，或者这部 iPhone 之后被抹掉或重置了对电脑的信任。请在电脑上重新生成，并在“工具 › 配对”中导入。",
    "This iPhone has no Wi-Fi or Personal Hotspot address now. Join any Wi-Fi, or turn on Personal Hotspot.":
        "这部 iPhone 现在没有 Wi-Fi 或个人热点地址。请加入任意 Wi-Fi，或打开个人热点。",
    "This iPhone is locked, so Direct Connection couldn't open. Unlock it, then try again.":
        "这部 iPhone 已锁定，因此直接连接无法打开。请解锁后重试。",
    "This iPhone is on mobile data. Continue in iLoader X to turn on Personal Hotspot.":
        "这部 iPhone 正在使用蜂窝数据。请在 iLoader X 中继续，以打开个人热点。",
    "Turn on Personal Hotspot when needed":
        "需要时打开个人热点",
    "Without Wi-Fi, this iPhone needs Personal Hotspot on for an address of its own. A shortcut turns it on when iLoader X needs it. Your plan has to include Personal Hotspot.":
        "没有 Wi-Fi 时，这部 iPhone 需要打开个人热点才能拥有自己的地址。iLoader X 需要时会由快捷指令打开它。你的套餐必须包含个人热点。",
    "iLoader X can reach this iPhone on its own Wi-Fi or Personal Hotspot address, with no VPN. It needs a lockdown pairing file, made once on a computer. After that, the computer isn't needed again.":
        "iLoader X 无需 VPN，即可通过这部 iPhone 自己的 Wi-Fi 或个人热点地址进行连接。它需要一个 lockdown 配对文件，只需在电脑上生成一次。之后不再需要电脑。",
    "iLoader X leaves Personal Hotspot on. Turn it off in Control Center when you're done.":
        "iLoader X 会让个人热点保持打开。用完后请在控制中心关闭。",
    "iOS blocked the connection. Turn on Local Network for iLoader X in Settings › Privacy & Security › Local Network, then check again.":
        "iOS 阻止了连接。请在“设置 › 隐私与安全性 › 本地网络”中打开 iLoader X，然后再次检查。",
    "%@ is a Remote pairing file, which the rest of iLoader X uses. Tap “Check Direct Connection” to see whether this iPhone opens with it too. If it doesn't, make a Lockdown one.":
        "%@ 是 Remote pairing 文件，也就是 iLoader X 其他功能所用的类型。轻点“检查直接连接”，看看这部 iPhone 能否也用它打开。如果不能，请生成 Lockdown 文件。",
    "Remote pairing file: iOS closed the connection before reading it, as it does when the iPhone connects to itself. The file still works through Loopback.":
        "Remote pairing 文件：iOS 在读取它之前就关闭了连接，iPhone 连接自身时就会这样。该文件仍可通过 Loopback 使用。",
    "Remote pairing file: the pairing service answered, but the connection didn't open.":
        "Remote pairing 文件：配对服务已应答，但连接未能打开。",
    "Remote pairing file: not tried, because this iPhone's pairing service didn't answer.":
        "Remote pairing 文件：未尝试，因为这部 iPhone 的配对服务没有应答。",
    "%@ isn't used: iLoader X already has a Remote pairing file, and checks Direct Connection with that one. To change it, use “Import pairing file” in Tools › Pairing.":
        "未使用 %@：iLoader X 已有 Remote pairing 文件，并用该文件检查直接连接。要更换，请使用“工具 › 配对”中的“导入配对文件”。",
    "Direct Connection works with the Lockdown file: iLoader X reached this iPhone without a VPN.":
        "直接连接可通过 Lockdown 文件使用：iLoader X 无需 VPN 即连接到了这部 iPhone。",
    "Direct Connection works with the Remote pairing file: iLoader X reached this iPhone without a VPN.":
        "直接连接可通过 Remote pairing 文件使用：iLoader X 无需 VPN 即连接到了这部 iPhone。",
    "%@ is a Remote pairing file. Direct Connection doesn't need it: it keeps using the Lockdown file it already has.":
        "%@ 是 Remote pairing 文件。直接连接不需要它：会继续使用已有的 Lockdown 文件。",
    "This iPhone answers without a VPN, but doesn't open Direct Connection with a Remote pairing file. Make a Lockdown one with the steps above, then import it.":
        "这部 iPhone 无需 VPN 即可应答，但无法用 Remote pairing 文件打开直接连接。请按上述步骤生成 Lockdown 文件，然后导入。",
    "This iPhone answers without a VPN. Now it needs a Lockdown pairing file: make it with the steps above, then import it.":
        "这部 iPhone 无需 VPN 即可应答。现在需要 Lockdown 配对文件：请按上述步骤生成，然后导入。",
    "Until it opens, installing and refreshing work with Loopback on.":
        "在它能打开之前，打开 Loopback 即可安装和刷新。",
    "its Lockdown record is incomplete. Save the file again with idevice_pair.":
        "其 Lockdown 记录不完整。请用 idevice_pair 重新保存文件。",
    "The look of the tool tiles and app tiles inside iLoader X: iLoader X's glass, or siboot X's white glyphs on a pattern, both in the main color. The apps' own icons stay the same.":
        "iLoader X 内工具和应用图块的外观：iLoader X 的玻璃风格，或 siboot X 的图案配白色图形，两者都使用主色。各应用自己的图标保持不变。",
    "The page, cards, popups and quiet buttons use a faint shade of it.": "背景、卡片、弹窗和次要按钮会使用它的淡色调。",
    "Garnet": "石榴红",
    "Pause to switch VPNs":
        "暂停以切换 VPN",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. Install then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "适用于只能通过其他 VPN 访问 Apple 的地区：iOS 一次只能运行一个 VPN。开启后，安装会先等你切换到自己的 VPN，以完成 Apple 登录、下载和签名，然后再等你切换回 Loopback 进行安装。",
    "Switch to your VPN":
        "切换到你的 VPN",
    "iLoader X has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "iLoader X 暂时已从此 iPhone 取得所需的信息。接下来它会登录 Apple、下载应用并让 Apple 为其签名。",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "打开你用来访问 Apple 的 VPN。iOS 会自动关闭 Loopback。",
    "Come back here and tap Continue. iLoader X asks for Loopback again when it's time to install.":
        "回到这里并轻点“继续”。到安装时，iLoader X 会再次要求打开 Loopback。",
    "Turn on your own VPN, then open iLoader X and tap Continue.":
        "打开你自己的 VPN，然后打开 iLoader X 并轻点“继续”。",
    "Add Loopback to it from iLoader X: Settings › Backup connection.":
        "从 iLoader X 把 Loopback 添加进去：设置 › 备用连接。",
    "Backup connection on": "备用连接已打开",
    "Backup connection": "备用连接",
    "Check the connection": "检查连接",
    "Couldn't connect to this iPhone": "无法连接这台 iPhone",
    "Couldn't connect": "无法连接",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "设备 IP 填的是 %@，这是本机自己的地址之一，iOS 不允许 App 连接到这类地址。请在“设置 › 备用连接”中，把设备 IP 改回默认值 10.7.0.1：隧道的另一端，而不是本机这一端。",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only iLoader X's connection, not your internet traffic.":
        "它通过 Loopback 连接，这是你在免费的 WireGuard App 中打开的一个 VPN。它只在这台 iPhone 上运行，只传输 iLoader X 的连接，不会经过你的上网流量。",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: iLoader X's Settings show how, under Backup connection.":
        "未安装 LocalDevVPN，而且它已从 App Store 下架。请改用 WireGuard 中的 Loopback：iLoader X 设置的“备用连接”里有说明。",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "附近没有 Wi-Fi？在“设置”App 中打开“个人热点”，再打开“允许其他人加入”。不需要有人真的加入。",
    "No Wi-Fi or hotspot": "没有 Wi-Fi 或热点",
    "Still not connecting? Use the backup connection:": "还是连接不上？请使用备用连接：",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "“设置 › 备用连接 › 设备 IP”中填的地址是本机已有的地址，另一端没有可连接的对象。",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "请先试试另一种网络：如果正在使用 Wi-Fi，就改用个人热点；如果正在使用个人热点，就改用 Wi-Fi。",
    "Use the backup connection": "使用备用连接",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard 已打开，但没有任何数据从它返回。请在其中打开名为 Loopback 的隧道，然后重试。",
    "You only need this when iLoader X can't connect to this iPhone by itself.":
        "只有当 iLoader X 无法自行连接这台 iPhone 时，你才需要它。",
    "iLoader X connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "iLoader X 通过 Wi-Fi 连接这台 iPhone。请在“设置”App 中打开“无线局域网”，加入一个网络。",
    "iLoader X connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "iLoader X 通过 Wi-Fi 连接这台 iPhone。请加入一个网络，或打开个人热点，然后重试。",
    "iLoader X connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "iLoader X 通过 Wi-Fi 连接这台 iPhone。附近没有 Wi-Fi？改为打开个人热点即可：不需要有人加入。",
    "iLoader X couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in iLoader X's Settings, under Backup connection.":
        "iLoader X 无法连接这台 iPhone。请试试另一种网络：如果正在使用 Wi-Fi，就改用个人热点；如果正在使用个人热点，就改用 Wi-Fi。如果还是不行，请设置备用连接：在 iLoader X 设置的“备用连接”中。",
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS 在本机上拒绝了到 %@ 的连接，还没有发出任何数据。iOS 会拒绝连接本机自己的地址，比如隧道在本机这一端的地址。“设置 › 备用连接”中的设备 IP 必须是隧道的另一端：默认值 10.7.0.1。如果已经是了，请把 Loopback 关掉再打开，然后重试。",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS 一次只能运行一个 VPN，所以打开 Loopback 会关闭其他 VPN。",
    "Checking": "正在检查",
    "Loopback, for when Direct Connection doesn't open. Leave it off otherwise.":
        "Loopback，供 Direct Connection 无法打开时使用。其他时候请保持关闭。",
    "Loopback, which iLoader X connects through until Direct Connection is set up.":
        "Loopback：在设置好 Direct Connection 之前，iLoader X 通过它连接。",
    "Reaches this iPhone without a VPN, on Wi-Fi or with Personal Hotspot on. The backup connection is used when it doesn't answer.":
        "无需 VPN，在 Wi-Fi 下或打开个人热点时连接此 iPhone。无响应时使用备用连接。",
    "iLoader X connects to this iPhone through Loopback: a VPN in WireGuard that hands this iPhone's connections back to it.":
        "iLoader X 通过 Loopback 连接此 iPhone：它是 WireGuard 中的一个 VPN，会把此 iPhone 的连接送回给它自己。",
    "Connection": "连接",
    "iOS hands iLoader X its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "iLoader X 自身的崩溃会在下次打开时由 iOS 交给它。SideStore、LiveContainer 和 Madeira 的崩溃日志从此 iPhone 读取。",

    // MARK: - Developer portal, expiry, store sign-in

    "%@ created.": "已创建 %@。",
    "%@ deleted.": "已删除 %@。",
    "%@ is registered. Apps signed from now on can be installed on it.":
        "已注册 %@。此后签名的 App 可以安装到该设备上。",
    "%@: open iLoader X and refresh to keep using them.": "%@：打开 iLoader X 并刷新，以便继续使用。",
    "%d days before": "提前 %d 天",
    "%d more": "另有 %d 个",
    "1 day before": "提前 1 天",
    "A free Apple ID makes 10 App IDs in 7 days, and deleting one doesn't give its place back sooner.":
        "免费 Apple ID 在 7 天内可创建 10 个 App ID，删除其中一个也不会提前腾出名额。",
    "A team's profiles hold every device registered with it. A free Apple ID can't take one off again.":
        "团队的描述文件包含在该团队注册的所有设备。免费 Apple ID 无法再将设备移除。",
    "App expiry": "App 到期",
    "App groups": "App 群组",
    "Apple's answer has no profile in it.": "Apple 的回复中没有描述文件。",
    "Apps of the same team that share a group can share files.": "同一团队中共用一个群组的 App 可以共享文件。",
    "Apps that expire in %d days": "%d 天后到期的 App",
    "Apps that expire tomorrow": "明天到期的 App",
    "Apps that share files through it can't be refreshed until it's made again.":
        "通过它共享文件的 App 在重新创建该群组之前无法刷新。",
    "Couldn't refresh in the background": "无法在后台刷新",
    "Create": "创建",
    "Creating": "正在创建",
    "Delete %@?": "删除 %@？",
    "Delete app": "删除 App",
    "Deleting": "正在删除",
    "Developer portal": "开发者门户",
    "Download profile": "下载描述文件",
    "Downloading the profile": "正在下载描述文件",
    "Expires in %d days": "%d 天后到期",
    "In the background, iLoader X refreshes the apps with less than 3 days left when iOS lets it, usually while the iPhone charges. Direct Connection or Loopback has to be on then, and iOS doesn't promise when, or whether, it runs.":
        "iLoader X 会在 iOS 允许时（通常是 iPhone 充电时）在后台刷新剩余不足 3 天的 App。届时 Direct Connection 或 Loopback 必须处于打开状态，而且 iOS 不保证何时运行，也不保证一定运行。",
    "New App ID": "新建 App ID",
    "New app group": "新建 App 群组",
    "No app groups yet.": "还没有 App 群组。",
    "No devices registered yet.": "还没有注册设备。",
    "Notifications are off for iLoader X. Turn them on in Settings › Notifications.":
        "iLoader X 的通知已关闭。请在 设置 › 通知 中打开。",
    "Open them signed in": "打开时已登录",
    "Options for %@": "%@ 的选项",
    "Read the portal": "读取门户",
    "Reading the portal": "正在读取门户",
    "Refresh in the background": "在后台刷新",
    "Register": "注册",
    "Register a device": "注册设备",
    "Registering": "正在注册",
    "Remind me": "提醒我",
    "Remind me before apps expire": "在 App 到期前提醒我",
    "Hand over the password without asking": "不询问直接交出密码",
    "SideStore installed with your Apple ID opens already signed in. It gets a sign-in of its own, which Apple sends a code for the first time, and your certificate, not your password. AltStore and older SideStore builds sign in only with the password: you're asked before they get it, unless the second switch is on. A small library added to the store moves all this into its Keychain the first time it opens, then deletes the file it came in. Open the store right after installing it.":
        "用你的 Apple ID 安装的 SideStore 打开时已经登录。它会得到一个专属的登录（首次 Apple 会为此发送验证码）和你的证书，而不是你的密码。AltStore 和较旧的 SideStore 版本只能用密码登录：除非打开第二个开关，否则交出之前会先询问你。添加到商店里的一个小型库会在首次打开时把这些移入它的钥匙串，然后删除带来它们的文件。请在安装后马上打开商店。",
    "Sign in for %@?": "要为 %@ 登录吗？",
    "%@ can't use iLoader X's own sign-in, so it needs one of its own to open signed in. Apple sends a code, and it's asked for only this once. Without it, the app is installed all the same and asks for your Apple ID when it opens.":
        "%@ 无法使用 iLoader X 自己的登录，因此需要一个专属的登录才能在打开时已登录。Apple 会发送验证码，只需这一次。不登录也会照常安装，App 打开时会询问你的 Apple ID。",
    "Sign in for %@": "为 %@ 登录",
    "Not now": "以后再说",
    "Open %@ signed in?": "打开 %@ 时已登录？",
    "%@ signs in only with your Apple ID's password. iLoader X can put it in its Keychain, where %@ would keep it anyway.":
        "%@ 只能用你的 Apple ID 密码登录。iLoader X 可以把密码放进它的钥匙串，%@ 本来也会保存在那里。",
    "Hand it over": "交出",
    "It asks for it itself": "让它自己询问",
    "Open iLoader X to answer.": "打开 iLoader X 来回答。",
    "Open AltStore from your Home Screen: it signs in with your Apple ID by itself.":
        "从主屏幕打开 AltStore：它会用你的 Apple ID 自动登录。",
    "SideStore has an Account.sideconf you exported, and asks for its file password. Delete it in the Files app to stop that.":
        "SideStore 里有一个你导出的 Account.sideconf，会询问该文件的密码。在“文件”App 中将其删除即可停止询问。",
    "iLoader X couldn't sign in for %@ (%@), so it asks for your Apple ID when it opens. Install it again to try once more.":
        "iLoader X 未能为 %@ 登录（%@），因此它打开时会询问你的 Apple ID。重新安装即可再试一次。",
    "That isn't a UDID. It's 40 letters and digits, or 8 and 16 with a dash between them.":
        "这不是 UDID。UDID 由 40 个字母和数字组成，或由连字符隔开的 8 个和 16 个字符组成。",
    "That isn't an identifier. It's two or more parts with dots between them, such as com.example.app, in letters, digits and dashes.":
        "这不是标识符。标识符由两个或更多以点分隔的部分组成，例如 com.example.app，只能包含字母、数字和连字符。",
    "The App expiry widgets, for the Home Screen and the Lock Screen, show the same dates.":
        "用于主屏幕和锁定屏幕的 App expiry 小组件会显示相同的日期。",
    "The Home Screen and Lock Screen widgets need an app group, which this copy of iLoader X wasn't signed with. Install it with siboot X or iLoader X to use them.":
        "主屏幕和锁定屏幕小组件需要 App 群组，而这份 iLoader X 签名时没有包含群组。请用 siboot X 或 iLoader X 安装以使用小组件。",
    "The app that uses it opens until its profile runs out, but can't be refreshed: it needs a new App ID.":
        "使用它的 App 在描述文件到期前仍可打开，但无法刷新：需要新的 App ID。",
    "This deletes the app and its data from the iPhone. Its App ID stays with your Apple ID.":
        "这会从 iPhone 上删除该 App 及其数据。它的 App ID 仍保留在你的 Apple ID 中。",
    "the file isn't the one its source describes (its SHA-256 differs), so it wasn't kept":
        "该文件与软件源描述的不一致（SHA-256 不同），因此未保留",

    // MARK: - Anisette client configuration

    "An empty field goes back to iLoader X's own value. Another client info, device identifier or local user ID is another Mac to Apple: it gets an identity and a sign-in of its own, and the ones of before come back with their values.":
        "留空的字段会恢复为 iLoader X 自己的值。更改客户端信息、设备标识符或本地用户 ID 后，在 Apple 看来就是另一台 Mac：它有自己的身份和登录，换回原来的值时，之前的身份和登录也会回来。",
    "Apple sees another Mac now: the next sign-in may ask for a verification code.":
        "Apple 现在看到的是另一台 Mac：下次登录可能会要求输入验证码。",
    "As Apple gives it": "由 Apple 提供",
    "Ask the server": "询问服务器",
    "Asking the server…": "正在询问服务器…",
    "Changed: %@": "已更改：%@",
    "Client configuration": "客户端配置",
    "Configuration file": "配置文件",
    "Device and identity": "设备与身份",
    "Device identifier": "设备标识符",
    "Environment": "环境",
    "Every value goes back to iLoader X's own.": "所有值都会恢复为 iLoader X 自己的值。",
    "From an anisette server": "来自 anisette 服务器",
    "Interactive": "交互式",
    "It's used from the next request on.": "从下一次请求开始使用。",
    "It's used when anisette is made on this iPhone.": "在这台 iPhone 上生成 anisette 时使用。",
    "Language and region": "语言与地区",
    "Local user ID": "本地用户 ID",
    "Made for each request": "每次请求时生成",
    "Made on this iPhone each time. It can't be set.": "每次都在这台 iPhone 上生成，无法设置。",
    "Made with the identity": "随身份生成",
    "No anisette server answered: %@": "没有 anisette 服务器响应：%@",
    "Not sent": "不发送",
    "Nothing changed.": "没有任何更改。",
    "Primary client headers": "主要客户端标头",
    "Reset and sign out": "重置并退出登录",
    "Reset to defaults": "恢复默认值",
    "Reset to defaults?": "恢复默认值？",
    "Routing info": "路由信息",
    "Saved": "已保存",
    "Serial number": "序列号",
    "That didn't work": "操作未成功",
    "That isn't a client configuration.": "这不是客户端配置。",
    "The time of the request, sent along with a time zone.": "请求的时间，设置时区后一并发送。",
    "These are the values in use.": "这些就是正在使用的值。",
    "This %1$@ can't be sent. It should look like %2$@.": "无法发送此值（%1$@）。它应类似于 %2$@。",
    "This iPhone's identity, as Apple made it. It can't be set.": "由 Apple 生成的这台 iPhone 的身份，无法设置。",
    "Time zone": "时区",
    "Use these values": "使用这些值",
    "Used only while anisette is made on this iPhone: a server says itself what it is.":
        "仅在这台 iPhone 上生成 anisette 时使用：服务器会自行说明自己的身份。",
    "What this iPhone tells Apple it is when it makes the anisette.":
        "这台 iPhone 生成 anisette 时向 Apple 表明的身份。",
    "What your anisette server says it is, or the first that answers.":
        "你的 anisette 服务器（或第一个响应的服务器）表明的身份。",
    "Xcode version": "Xcode 版本",
    "iLoader X's own values are in use.": "正在使用 iLoader X 自己的值。",
    "Back to the default configuration": "已恢复默认配置",
    "Clear the anisette data kept on this iPhone": "清除这台 iPhone 上保存的 anisette 数据",
    "This signs you out of your Apple ID and clears the anisette data (adi.pb) in use now. Your signing certificate stays, and so does the Apple ID saved in iLoader X.":
        "这会退出你的 Apple ID 登录，并清除当前使用的 anisette 数据（adi.pb）。签名证书会保留，iLoader X 中保存的 Apple ID 也会保留。",
    "Keep the client configuration": "保留客户端配置",
    "adi.pb cleared": "adi.pb 已清除",
    "Signed out. The next sign-in makes a new identity and may ask for a verification code.":
        "已退出登录。下次登录会生成新的身份，并可能要求输入验证码。",
    "Apple refused every anisette identity made on this iPhone (error -29004, “possible environment mismatch”) before checking your password. It isn't about your Apple ID or your password: Apple takes only a few new identities, at random. Try again: iLoader X goes on with new ones, and keeps the first one Apple takes.":
        "Apple 在检查密码之前就拒绝了在这台 iPhone 上创建的所有 anisette 身份（错误 -29004，“possible environment mismatch”）。这与你的 Apple ID 或密码无关：Apple 只会随机接受少数新身份。请重试：iLoader X 会继续使用新的身份，并保留 Apple 接受的第一个。",

    // MARK: - SideInstaller 2.7.2

    "My apps|Refresh":
        "续签",
    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "LiveContainer 中已没有 %@，或者它被隐藏或锁定了。请重新加载应用。",
    "“%@” (%@) will be removed. iLoader X can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "“%@”（%@）将被移除。iLoader X 仍可用新的描述文件为由它安装的应用续签，但没有这个文件就无法重新签名。",
    "Refresh every day":
        "每天续签",
    "In the Shortcuts app, make a new shortcut.":
        "在“快捷指令”App 中新建一个快捷指令。",
    "Add “Set VPN”, and have it connect to Loopback.":
        "添加“设定VPN”，让它连接到 Loopback。",
    "Add iLoader X's “Refresh All Apps”, then “Show Notification” with its result.":
        "添加 iLoader X 的“Refresh All Apps”，再添加“显示通知”并使用其结果。",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "在“自动化”中添加“特定时间”：选“每天”和“立即运行”，然后选择该快捷指令。",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: iLoader X signs with that one too, and nothing is revoked.":
        "如果你已用此 Apple ID 登录 SideStore，请点按上方的“使用 SideStore 的证书”：iLoader X 也会用它签名，不会吊销任何证书。",
    "it has new entitlements":
        "它有新的权限",
    "its IPA here is another version":
        "这里的 IPA 是另一个版本",
    "its customization has changed":
        "它的自定义设置已更改",
    "its extensions have profiles of their own":
        "它的扩展有各自的描述文件",
    "Refresh them every day with Shortcuts":
        "用“快捷指令”每天续签",
    "%@ has to be signed again this time, and iLoader X doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "%@ 这次需要重新签名，但 iLoader X 没有安装它时所用的 IPA。请在“安装”标签页用那个 IPA 或更新的 IPA 重新安装。数据会保留。",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ 将从 Apple 获取新的描述文件，七天重新开始计算。如果这样还不够，会重新签名并安装。数据会保留。",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d 个应用将从 Apple 获取新的描述文件，七天重新开始计算。如果某个应用这样还不够，会重新签名并安装。数据会保留。",
    "%d app can be refreshed from this page.":
        "有 %d 个应用可以从本页续签。",
    "%d apps can be refreshed from this page.":
        "有 %d 个应用可以从本页续签。",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore 没有发来它的证书。如果你还没有登录 SideStore，它就没有证书：请先在 SideStore 中用此 Apple ID 登录，然后重试。",
    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "这是正式发布前的构建，可能不稳定。它会覆盖安装到此 iPhone 上的副本，并保留其数据。",
    "Beta builds":
        "测试版构建",
    "Builds from before a release. They may be unstable.":
        "正式发布前的构建，可能不稳定。",
    "Screenshots":
        "截屏",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, iLoader X can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple 不会为此 Apple ID 签发第二个签名证书。如果你已用此 Apple ID 登录 SideStore，iLoader X 也可以用 SideStore 的证书签名，无需吊销任何证书。否则，请吊销已有的那个：安装会继续，但此操作无法撤回。",
    "Apple kept %d of %d: %@":
        "Apple 保留了 %d 个，共 %d 个：%@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "已保存。%@ 重新签名并安装后才会获得它的 App 群组。",
    "Remove this device?":
        "移除此设备？",
    "Delete this profile?":
        "删除此描述文件？",
    "Delete all %d profiles?":
        "删除全部 %d 个描述文件？",
    "Delete all":
        "全部删除",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "为“%@”制作的描述文件将不再对它有效。Apple 可能会将它以停用状态保留在列表中；在付费团队中，它在本会员年度内仍占用名额。",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "“%@”会从 Apple 的门户中移除。已安装的 App 在过期前仍可打开。",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "手动创建的也包括在内。已安装的 App 在过期前仍可打开，Apple 会在下次安装或续签时创建新的描述文件。",
    "Disabled":
        "已停用",
    "Add capabilities":
        "添加功能",
    "Provisioning profiles":
        "描述文件",
    "No provisioning profiles yet.":
        "还没有描述文件。",
    "Your team has no app groups yet. Add one under App groups.":
        "你的团队还没有 App 群组。请在“App 群组”中添加一个。",
    "Saving puts these in place of the ones it has.":
        "保存后，这些会取代它现有的群组。",
    "It has app groups on. Apple tells which only in its profile.":
        "它启用了 App 群组。具体是哪些，Apple 只在它的描述文件中说明。",
    "Read its app groups":
        "读取它的 App 群组",
    "In LiveContainer":
        "在 LiveContainer 中",
    "LiveContainer's apps couldn't be read: %@":
        "无法读取 LiveContainer 中的应用：%@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "没有可列出的应用。隐藏和锁定的应用，以及 LiveContainer 与其副本共享的应用不会显示。",
    "Each opens straight in LiveContainer, with JIT on.":
        "每个应用都会直接在 LiveContainer 中打开，并开启 JIT。",

    // MARK: - Extensions, App IDs, LiveContainer's copies and Update all

    "An App ID for each extension": "每个扩展使用单独的 App ID",
    "An App ID for each extension (%d more)": "每个扩展使用单独的 App ID（多用 %d 个）",
    "An install is already running. Wait for it to finish, then update.": "已有安装正在进行。请等它完成后再更新。",
    "Another LiveContainer": "另一个 LiveContainer",
    "Couldn't make %@: %@": "无法制作 %@：%@",
    "Downloading %@": "正在下载 %@",
    "Each extension is signed with a profile of its own, and takes one more of your Apple ID's App IDs: %d here.":
        "每个扩展都用自己的描述文件签名，并各占用你的 Apple ID 的一个 App ID：此处为 %d 个。",
    "Extensions": "扩展",
    "Extensions are signed with the app's profile and take no App IDs. If iOS refuses the app that way, or an extension doesn't work, give each its own.":
        "扩展使用 App 的描述文件签名，不占用 App ID。如果 iOS 因此拒绝该 App，或某个扩展无法工作，请为每个扩展分配单独的 App ID。",
    "Extensions refused": "扩展被拒绝",
    "Install without extensions": "不带扩展安装",
    "Its Apple Watch app is left out: it can't be sideloaded with the app.":
        "其 Apple Watch App 不会包含在内：它无法随 App 一起侧载。",
    "Its widgets, share sheets and other extensions aren't installed.": "它的小组件、共享菜单和其他扩展不会被安装。",
    "Leave out all extensions": "去除所有扩展",
    "Nothing was updated.": "没有更新任何应用。",
    "Runs more of LiveContainer's apps at once: a copy with its own name and icon, without SideStore, that shares its apps. It's made from this LiveContainer and picked as your .ipa. Then tap Install.":
        "可同时运行更多 LiveContainer 中的应用：这是一个有自己名称和图标、不含 SideStore 的副本，并与它共享应用。副本由这个 LiveContainer 制作，并被选为你的 .ipa。然后轻点“安装”。",
    "Show your App IDs": "显示你的 App ID",
    "Signed as an App ID you have already, the app takes no new one. It replaces the app installed with it, and opens that app's data.":
        "使用你已有的 App ID 签名时，App 不会占用新的 App ID。它会替换用该 App ID 安装的应用，并打开那个应用的数据。",
    "Signed as the App ID %@, chosen under App IDs, it installs as that.":
        "使用在“App ID”中选择的 App ID %@ 签名，将以它安装。",
    "Signing registers an App ID for the app and one for each extension, as set under Customize. Each counts for 7 days.":
        "签名时会按照“自定义”中的设置，为 App 注册一个 App ID，并为每个扩展各注册一个。每个会占用 7 天。",
    "The app's own": "App 自己的",
    "These are downloaded, signed with your Apple ID and installed over the copies on this device, keeping their data: %@.":
        "以下应用将被下载，用你的 Apple ID 签名，并覆盖安装到本设备上的副本，数据会保留：%@。",
    "These are downloaded, signed with your certificate and installed over the copies on this device, keeping their data: %@.":
        "以下应用将被下载，用你的证书签名，并覆盖安装到本设备上的副本，数据会保留：%@。",
    "This Apple ID has no App IDs yet.": "此 Apple ID 还没有 App ID。",
    "Update all": "全部更新",
    "Update all apps?": "更新所有应用？",
    "Updated %d of %d apps.": "已更新 %d 个应用，共 %d 个。",
    "Updated.": "已更新。",
    "Updating %@": "正在更新 %@",
    "Your choice for %@ is saved. Tap Install again to sign it that way.":
        "已保存你对 %@ 的选择。再次轻点“安装”即可按此方式签名。",
    "iOS refused %@ with its extensions (%@). Install it from the Install tab: under Advanced › Customize › Extensions, give each extension an App ID or leave them out.":
        "iOS 拒绝了带扩展的 %@（%@）。请从“安装”标签页安装：在“高级 › 自定义 › 扩展”中，为每个扩展分配 App ID，或去除扩展。",
    "iOS refused %@ with its extensions signed with the app's profile. Sign it again another way? Your choice is kept for this app's refreshes.":
        "扩展使用 App 的描述文件签名时，iOS 拒绝了 %@。要换一种方式重新签名吗？你的选择会保留，用于此应用的续签。",
    "iOS refused %@ with its extensions. Open iLoader X and choose how to go on.":
        "iOS 拒绝了带扩展的 %@。请打开 iLoader X 选择如何继续。",
    "iOS refused %@ with its extensions. Sign it again without them? Your choice is kept for this app's refreshes.":
        "iOS 拒绝了带扩展的 %@。要去除扩展后重新签名吗？你的选择会保留，用于此应用的续签。",
    "the file its source has isn't this app, so it wasn't kept": "软件源中的文件不是此应用，因此未保留",
]
