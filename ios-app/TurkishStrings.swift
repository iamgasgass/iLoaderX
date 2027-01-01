import Foundation

/// Turkish translations, keyed by the English string passed to `L(_:)`. Missing
/// keys fall back to English. Keep `%@`/`%d` placeholders, and leave product and
/// third-party UI names in English.

let turkishStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "İptal",
    "Copy": "Kopyala",
    "Copy logs": "Günlükleri kopyala",
    "Email": "E-posta",
    "Password": "Parola",
    "Install": "Yükle",
    "Installing": "Yükleniyor",
    "Cancelling": "İptal ediliyor",
    "Installed": "Yüklendi",
    "Something went wrong": "Bir şeyler ters gitti",
    "an app by iamgasgass": "iamgasgass tarafından bir uygulama",
    "device": "cihaz",

    // MARK: - Welcome

    "I have accepted the": "Kabul ettim:",
    "Start": "Başla",
    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Bir eşleme dosyasına ihtiyacın olacak",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. iLoader X walks you through it.":
        "Bu iPhone iOS %@ çalıştırıyor. Yalnızca iOS %@ kendi kendine eşlenebilir, bu yüzden bilgisayarda — jitterbugpair veya pymobiledevice3 ile — bir eşleme dosyası oluşturup uygulamaya içe aktarman gerekir. iLoader X adım adım gösterir.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "iOS %@ sürümüne güncelle",
    "This iPhone can run iOS %@, where iLoader X works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "Bu iPhone iOS %@ çalıştırabilir; bu sürümde iLoader X bilgisayarsız çalışır: iPhone kendi kendine eşlenir, böylece eşleme dosyası oluşturman gerekmez. Ayarlar › Genel › Yazılım Güncelleme'den güncelle.",
    "OK": "Tamam",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Apple kimliğinle oturum aç",
    "Don't worry, these are stored locally": "Merak etme, bunlar yalnızca bu cihazda saklanır",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "Bu iPhone'un anahtar zincirinde saklanır ve yalnızca oturum açılırken Apple'a gönderilir.",
    "Continue": "Devam et",
    "Set this up later": "Bunu daha sonra ayarla",
    "Add Apple ID": "Apple kimliği ekle",
    "Edit Apple ID": "Apple kimliğini düzenle",
    "Save": "Kaydet",
    "Enter the password again to save this Apple ID.": "Bu Apple kimliğini kaydetmek için parolayı yeniden gir.",
    "Account": "Hesap",
    "In use": "Kullanımda",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "Bir uygulama yüklenirken veya yenilenirken Apple kimliği değiştirilemez.",
    "Edit": "Düzenle",
    "Remove": "Kaldır",
    "No Apple ID saved yet. Add one and iLoader X will use it for every sign-in.":
        "Henüz kayıtlı Apple kimliği yok. Bir tane ekle; iLoader X her oturum açışında onu kullanır.",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "Bu iPhone'un anahtar zincirinde saklanır ve yalnızca oturum açılırken Apple'a gönderilir. Parolasını düzenlemek veya silmek için bir satırı kaydır.",
    "Remove this Apple ID?": "Bu Apple kimliği kaldırılsın mı?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@” ve kayıtlı parolası bu iPhone'dan silinecek. Apple hesabında bir şey değişmez.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until iLoader X quits.":
        "Bu iPhone'un anahtar zinciri parolayı saklamayı reddetti (hata %d), bu yüzden yalnızca iLoader X kapanana kadar tutulur.",
    "No Apple ID saved. Add one in Settings › Account.":
        "Kayıtlı Apple kimliği yok. Ayarlar › Hesap bölümünden bir tane ekle.",
    "Add your Apple ID": "Apple kimliğini ekle",
    "Open Settings with the gear at the top right.": "Sağ üstteki dişli ile Ayarlar'ı aç.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "Hesap altında “Apple kimliği ekle”ye dokun ve e-posta ile parolanı gir.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "Araçlar",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "Eşleme",
    "Certificates": "Sertifikalar",
    "Two-Factor Code": "İki adımlı doğrulama kodu",
    "6-digit code": "6 haneli kod",
    "Submit": "Gönder",
    "Enter the code Apple just sent to your trusted device.": "Apple'ın az önce güvenilir cihazına gönderdiği kodu gir.",
    "Enter the code Apple texted to %@.": "Apple'ın %@ numarasına gönderdiği kodu gir.",
    "Enter the code Apple texted to your phone.": "Apple'ın telefonuna mesajla gönderdiği kodu gir.",
    "Apple is calling %@. Enter the code you hear.": "Apple %@ numarasını arıyor. Duyduğun kodu gir.",
    "Apple is calling your phone. Enter the code you hear.": "Apple telefonunu arıyor. Duyduğun kodu gir.",
    "Choose how Apple should send your verification code.": "Apple'ın doğrulama kodunu nasıl göndereceğini seç.",
    "Choose How to Get a Code": "Kodu nasıl alacağını seç",
    "Verify": "Doğrula",
    "Didn't get it?": "Gelmedi mi?",
    "Send a new code to my devices": "Cihazlarıma yeni kod gönder",
    "Text me a new code": "Bana yeni kod kısa mesajla gönder",
    "Call me again": "Beni yeniden ara",
    "Send a code to my Apple devices": "Apple cihazlarıma kod gönder",
    "Text %@": "%@ numarasına mesaj gönder",
    "Call %@": "%@ numarasını ara",
    "Checking the code…": "Kod kontrol ediliyor…",
    "Requesting a new code…": "Yeni kod isteniyor…",
    "Sending a code to your devices…": "Cihazlarına kod gönderiliyor…",
    "Texting a code to %@…": "%@ numarasına kod mesajı gönderiliyor…",
    "Calling %@…": "%@ aranıyor…",

    // MARK: - Install tab

    "Tunnel connected": "Tünel bağlı",
    "Update available": "Güncelleme mevcut",
    "iLoader X %@ is available — you're on %@.": "iLoader X %@ mevcut — sen %@ sürümündesin.",
    "Get the latest version": "En son sürümü al",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "Sürüm notları",
    "What changed in each version, from GitHub.": "GitHub'dan, her sürümde nelerin değiştiği.",
    "New": "Yeni",
    "No notes for this version.": "Bu sürüm için not yok.",
    "View on GitHub": "GitHub'da görüntüle",
    "Open on GitHub": "GitHub'da aç",
    "Couldn't load the release notes. Check your connection and try again.":
        "Sürüm notları yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub bu ağdan gelen istekleri sınırlıyor. Birkaç dakika sonra tekrar deneyin.",

    "From the website": "Web sitesinden",
    "Sign it with your Apple ID": "Apple kimliğinle imzala",
    "Install it in LiveContainer": "LiveContainer'a yükle",
    "LiveContainer isn't installed on this iPhone.": "Bu iPhone'da LiveContainer yüklü değil.",
    "Release": "Sürüm",
    "Reinstall": "Yeniden yükle",
    "Install %@": "%@ yükle",
    "Custom .ipa": "Özel .ipa",
    "Import .ipa": ".ipa içe aktar",
    "Importing…": "İçe aktarılıyor…",
    "Replace": "Değiştir",
    "or": "veya",
    "Paste a download link": "Bir indirme bağlantısı yapıştır",
    "iLoader X recognizes this as %@ and sets it up just like its own download.":
        "iLoader X bunu %@ olarak tanır ve kendi indirmesi gibi kurar.",
    "Downloading… %d%%": "İndiriliyor… %%%d",
    "Downloading… %@": "İndiriliyor… %@",
    "iOS %@ required": "iOS %@ gerekli",
    "This iPhone runs iOS %@, which iLoader X can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "Bu iPhone iOS %@ çalıştırıyor; iLoader X buna yükleme yapamaz. Ayarlar › Genel › Yazılım Güncelleme'den iOS %@ veya sonrasına güncelle.",
    "Pairing code": "Eşleme kodu",
    "Type this into the prompt in Settings.": "Bunu Ayarlar'daki istem alanına yaz.",
    "Install stopped": "Yükleme durdu",
    "Close": "Kapat",
    "Yes": "Evet",
    "No": "Hayır",
    "Closing this popup will end the process. Are you sure?": "Bu pencereyi kapatmak işlemi sonlandırır. Emin misin?",
    "Cancel the install?": "Yükleme iptal edilsin mi?",
    "Success: last steps": "Başarılı: son adımlar",
    "Action needed": "İşlem gerekli",
    "Step %@ of %@": "Adım %@ / %@",
    "Show all steps": "Tüm adımları göster",
    "Show fewer steps": "Daha az adım göster",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.": "LocalDevVPN bağlı değil. Bağlan, sonra yeniden dene.",
    "If GitHub is blocked where you are, use a VPN that can proxy your traffic too: iOS runs one VPN at a time, so a local-only tunnel leaves nothing to download SideStore through.":
        "Bulunduğun yerde GitHub engelleniyorsa, trafiği de vekilleyebilen bir VPN kullan: iOS aynı anda tek VPN çalıştırır; yalnızca yerel bir tünel SideStore indirmeye yetmez.",

    // MARK: - Install steps

    "Get pairing file": "Eşleme dosyasını al",
    "Open the device link": "Cihaz bağlantısını aç",
    "Sign in to Apple ID": "Apple kimliği ile oturum aç",
    "Download %@": "%@ indir",
    "Use your imported IPA": "İçe aktardığın IPA'yı kullan",
    "Use a custom .ipa instead": "Bunun yerine özel bir .ipa kullan",
    "Pick an .ipa to install.": "Yüklenecek .ipa dosyasını seç.",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Apple kimliğiyle imzalanır ve eşleme dosyası olmadan olduğu gibi yüklenir.",
    "Open %@.": "%@ uygulamasını aç.",
    "Sign the app": "Uygulamayı imzala",
    "Finish setup": "Kurulumu bitir",

    // MARK: - Pairing tab

    "Pairing file ready": "Eşleme dosyası hazır",
    "No pairing file": "Eşleme dosyası yok",
    "Pairing file": "Eşleme dosyası",
    "Pairing…": "Eşleniyor…",
    "Regenerate": "Yeniden oluştur",
    "Generate pairing file": "Eşleme dosyası oluştur",
    "Export pairing file": "Eşleme dosyasını dışa aktar",
    "Pair in Settings": "Ayarlar'da eşle",
    "Install into an app": "Bir uygulamaya yükle",
    "Scanning": "Taranıyor",
    "Rescan apps": "Uygulamaları yeniden tara",
    "Scan installed apps": "Yüklü uygulamaları tara",
    "%d supported app installed": "%d desteklenen uygulama yüklü",
    "%d supported apps installed": "%d desteklenen uygulama yüklü",
    "No supported apps found": "Desteklenen uygulama bulunamadı",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "Önce SideStore, StikDebug veya Feather gibi bir uygulama yükle, sonra yeniden tara.",
    "Install pairing": "Eşlemeyi yükle",
    "Pairing file ready. You can export it or install it into an app below.":
        "Eşleme dosyası hazır. Aşağıdan dışa aktarabilir veya bir uygulamaya yükleyebilirsin.",
    "Pairing file installed into %@.": "Eşleme dosyası %@ içine yüklendi.",
    "Install pairing into all apps": "Eşlemeyi tüm uygulamalara yükle",
    "Installing into all apps": "Tüm uygulamalara yükleniyor",
    "Pairing file installed into all %d apps.": "Eşleme dosyası tüm %d uygulamaya yüklendi.",
    "Couldn't write into %@.": "%@ içine yazılamadı.",
    "Couldn't write into %@. The pairing file went into %@.":
        "%@ içine yazılamadı. Eşleme dosyası %@ içine yüklendi.",
    "The %@ record isn't a plist dictionary.": "%@ kaydı bir plist sözlüğü değil.",
    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "Eşleme dosyasını içe aktar",
    "How do I make one?": "Nasıl oluştururum?",
    "(Optional)": "(İsteğe bağlı)",
    "imported pairing file": "içe aktarılmış eşleme dosyası",
    "No pairing file yet — tap “Import pairing file” first.":
        "Henüz eşleme dosyası yok — önce “Eşleme dosyasını içe aktar”a dokun.",
    "Pairing file missing — import it first.": "Eşleme dosyası eksik — önce içe aktar.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ bir eşleme dosyası değil. Bilgisayarının oluşturduğu dosyayı seç — bu iPhone'un eşleme kaydını tutan .mobiledevicepairing veya .plist.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ kendi eşleme dosyasını oluşturamaz — bunun için iOS %@ gerekir. “Eşleme dosyası” altında bilgisayarda yapılmış birini içe aktar, sonra yeniden dene.",

    // MARK: - Pairing service status

    "not paired": "eşlenmedi",
    "connected": "bağlı",
    "requesting Local Network…": "Yerel Ağ izni isteniyor…",
    "Local Network denied": "Yerel Ağ reddedildi",
    "waiting for device…": "cihaz bekleniyor…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "duyuruluyor — Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'nu aç",
    "enter PIN %@ in Settings": "Ayarlar'da PIN %@ gir",
    "paired: %@ (%dB)": "eşlendi: %@ (%dB)",
    "failed: empty pairing file": "başarısız: boş eşleme dosyası",
    "failed: %@": "başarısız: %@",
    "Pairing is already in progress.": "Eşleme zaten sürüyor.",
    "Local Network permission is off. Enable it in Settings › iLoader X › Local Network, then try again.":
        "Yerel Ağ izni kapalı. Ayarlar › iLoader X › Yerel Ağ'dan aç, sonra yeniden dene.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "Eşleme boş bir dosya üretti. Eşleme isteğini onayladığından emin ol, sonra yeniden dene.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "Bu sertifika iptal edilsin mi?",
    "Revoke": "İptal et",
    "Revoking": "İptal ediliyor",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "“%@” iptal edilecek. Bununla imzalanmış uygulamalar her cihazda açılmayı bırakır. Bu geri alınamaz.",
    "Refreshing": "Yenileniyor",
    "Signing in": "Oturum açılıyor",
    "Refresh": "Yenile",
    "Load certificates": "Sertifikaları yükle",
    "%d certificate(s)": "%d sertifika",
    "No certificates": "Sertifika yok",
    "This Apple ID has no development certificates to revoke.":
        "Bu Apple kimliğinin iptal edilecek geliştirici sertifikası yok.",
    "Expired": "Süresi dolmuş",
    "Expires %@": "Bitiş %@",
    "Unnamed certificate": "Adsız sertifika",
    "This certificate has no serial number, so it can't be revoked.":
        "Bu sertifikanın seri numarası yok, bu yüzden iptal edilemez.",
    // Export: the certificate iLoader X signs with, as a .p12

    "This certificate has no serial number, so it can't be exported.":
        "Bu sertifikanın seri numarası yok, bu yüzden dışa aktarılamaz.",
    "Only the certificate iLoader X signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "Yalnızca iLoader X'ın imzaladığı sertifika dışa aktarılabilir: diğerlerinin özel anahtarı, Apple'dan onu isteyen cihazda kalır.",
    "Couldn't export the certificate: %@": "Sertifika dışa aktarılamadı: %@",
    "Export certificate": "Sertifikayı dışa aktar",
    "Password (optional)": "Parola (isteğe bağlı)",
    "Export": "Dışa aktar",
    "Exporting": "Dışa aktarılıyor",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "Bu sertifikayı ve özel anahtarını .p12 dosyası olarak kaydeder; başka bir imzalama uygulaması veya bilgisayar bununla imzalayabilir. Dosyayı içe aktarmak için gerekecek bir parola seç veya boş bırak: imzalama uygulamaları parolasız içe aktarır, Mac ise aktarmaz. Dosyayı kendine sakla.",
    "iLoader X can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "iLoader X yalnızca imzaladığı sertifikayı dışa aktarabilir ve bunların hiçbiri o değil: bir sertifikanın özel anahtarı, Apple'dan onu isteyen cihazda kalır.",
    "iLoader X signs with this one": "iLoader X bununla imzalıyor",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller yalnızca imzaladığı sertifikayı dışa aktarabilir ve bunların hiçbiri o değil: bir sertifikanın özel anahtarı, Apple'dan onu isteyen cihazda kalır.",
    "SideInstaller signs with this one": "SideInstaller bununla imzalıyor",
    "iLoader X itself is signed with this one": "iLoader X'ın kendisi bununla imzalanmış",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "SideStore'un sertifikasını kullan",
    "Checking the certificate": "Sertifika kontrol ediliyor",
    "SideStore opens and sends back its certificate. iLoader X then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore açılır ve sertifikasını geri gönderir. iLoader X da onunla imzalar; böylece ücretsiz bir Apple kimliğinde iki uygulama birbirinin sertifikasını iptal etmek zorunda kalmaz.",
    "iLoader X signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "iLoader X bundan sonra “%@” ile imzalıyor. Hiçbir şey iptal edilmedi, bu yüzden zaten bununla imzalanmış uygulamalar çalışmaya devam eder.",
    "iLoader X already signs with “%@”.": "iLoader X zaten “%@” ile imzalıyor.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Bu sertifika bu Apple kimliğine ait değil: iptal edilmiş veya başka bir Apple kimliğine ait (SideStore farklı bir hesapla oturum açmış olabilir). Hiçbir şey değişmedi.",
    "Couldn't use that certificate: %@": "Bu sertifika kullanılamadı: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "Bu iPhone'da SideStore yüklü değil, bu yüzden ondan alınacak sertifika yok.",
    "Inside LiveContainer, SideStore can't send its certificate back to iLoader X, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "LiveContainer içinde SideStore sertifikasını iLoader X'a geri gönderemez ve LiveContainer henüz bir tane tutmuyor. LiveContainer'ın Ayarlar sekmesinde “Sertifikayı SideStore'dan içe aktar”a dokun (sertifikası yoksa önce SideStore'da oturum aç), sonra burada yeniden dene.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "LiveContainer'ın SideStore için tuttuğu sertifika bu Apple kimliğine ait değil: iptal edilmiş veya başka bir Apple kimliğine ait. Hiçbir şey değiştirilmedi. SideStore o zamandan beri yeni bir tane oluşturduysa LiveContainer'ın Ayarlar sekmesinde “Sertifikayı SideStore'dan yenile”ye dokun, sonra burada yeniden dene.",
    "iLoader X takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "iLoader X, SideStore'un sertifikasını LiveContainer'dan alır ve onunla da imzalar; böylece ücretsiz bir Apple kimliğinde iki uygulama birbirininkini iptal etmek zorunda kalmaz.",
    "Sign with this certificate?": "Bu sertifika ile imzalansın mı?",
    "A link sent iLoader X a signing certificate. Only use it if you asked for one: iLoader X will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "Bir bağlantı iLoader X'a bir imzalama sertifikası gönderdi. Yalnızca sen istediysen kullan: iLoader X bundan sonra kendi sertifikası yerine bununla uygulamaları imzalayacak. Yalnızca Apple kimliğinin sertifikalarından biri ise kullanılır.",
    "Use it": "Kullan",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "Bu bağlantı bir imzalama sertifikası taşıyacaktı, ancak içeriği okunamıyor.",

    // MARK: - Location tab

    "Location spoofing": "Konum taklidi",
    "Not simulating": "Simüle edilmiyor",
    "Simulated": "Simüle edildi",
    "Pick a place": "Bir yer seç",
    "Search for a place": "Yer ara",
    "Nothing found for “%@”.": "“%@” için bir şey bulunamadı.",
    "Set location": "Konumu ayarla",
    "Downloading the developer disk image… %d%%": "Geliştirici disk görüntüsü indiriliyor… %%%d",
    "Setting": "Ayarlanıyor",
    "Reset to real location": "Gerçek konuma sıfırla",
    "Location set to %@.": "Konum %@ olarak ayarlandı.",
    "Location reset. The device is using its own again.": "Konum sıfırlandı. Cihaz yine kendi konumunu kullanıyor.",
    "That isn't a valid coordinate.": "Bu geçerli bir koordinat değil.",
    "Location session closed — set it up again.": "Konum oturumu kapandı — yeniden ayarla.",
    "Downloading %@ failed (HTTP %d).": "%@ indirme başarısız (HTTP %d).",
    "Couldn't build the download URL for %@.": "%@ için indirme adresi oluşturulamadı.",
    // Location › saved places and GPX routes.

    "Saved places": "Kayıtlı yerler",
    "Save this place": "Bu yeri kaydet",
    "Rename this place": "Bu yeri yeniden adlandır",
    "Rename": "Yeniden adlandır",
    "Name": "Ad",
    "Show on map": "Haritada göster",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "İğnenin altındaki yeri saklamak için haritanın altındaki Kaydet'e dokun. Kayıtlı bir yere dokunmak hemen uygular.",
    "Play a GPX route": "GPX rotası oynat",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "GPX, KML veya GeoJSON dosyası ya da bir koordinat listesi içe aktar; cihaz seçtiğin hızda rota boyunca hareket eder, sonra son noktada kalır.",
    "Import GPX file": "GPX dosyasını içe aktar",
    "Couldn't read %@ as a GPX file.": "%@ bir GPX dosyası olarak okunamadı.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "%@ bir rota olarak okunamadı. GPX, KML veya GeoJSON dosyası ya da her satırında bir enlem ve boylam olan bir dosya içe aktar.",
    "%@ has no track, route or waypoints in it.": "%@ içinde iz, rota veya yol noktası yok.",
    "As recorded": "Kayıtlı hızda",
    "Walk": "Yürüme",
    "Cycle": "Bisiklet",
    "Drive": "Araba",
    "Speed": "Hız",
    "Play route": "Rotayı oynat",
    "Playing route · %d%%": "Rota oynatılıyor · %%%d",
    "Route paused · %d%%": "Rota duraklatıldı · %%%d",
    "Pause": "Duraklat",
    "Resume": "Sürdür",
    "At the end": "Sonunda",
    "Stay there": "Orada kal",
    "Start again": "Baştan başla",
    "Go back to the real location": "Gerçek konuma dön",
    "Stop here": "Burada dur",
    "%@ of %@": "%@ / %@",
    "Route finished. The device stays at its last point.": "Rota bitti. Cihaz son noktada kalır.",
    "Route stopped. The device stays where it got to.": "Rota durduruldu. Cihaz ulaştığı yerde kalır.",
    "Route playback stopped: %@": "Rota oynatma durdu: %@",
    // Location › planned routes (OpenStreetMap).

    "Add stop": "Durak ekle",
    "Add as stop": "Durak olarak ekle",
    "Plan a route": "Rota planla",
    "Travel by": "Ulaşım",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "OpenStreetMap'ten her caddede hız sınırında ilerler. Haritalanmamış bir cadde, yol türünün olağan sınırını alır.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "Bisikletin gidebileceği cadde ve yollarda bisiklet temposunda ilerler.",
    "Walks streets and paths at a walking pace.": "Cadde ve yollarda yürüme temposunda ilerler.",
    "Start where the device is": "Cihazın olduğu yerden başla",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "İğne bir yerin üstüne gelsin diye haritayı kaydır, sonra Durak ekle'ye dokun. İstediğin kadar ekle: rota sırayla her birine gider.",
    "The device's location": "Cihazın konumu",
    "Stop %d": "Durak %d",
    "Clear stops": "Durakları temizle",
    "Move up": "Yukarı taşı",
    "Move down": "Aşağı taşı",
    "Find route": "Rota bul",
    "Finding route": "Rota bulunuyor",
    "Add one more stop to plan a route.": "Rota planlamak için bir durak daha ekle.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "Rotalar OpenStreetMap'ten, © OpenStreetMap katkıda bulunanlar",
    "Speed limits are mapped for all of it.": "Hız sınırlarının tümü haritalanmış.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "Hız sınırlarının %%%d kadarı haritalanmış; geri kalanı tahmini.",
    "Average %@": "Ortalama %@",
    "Speed limit %@": "Hız sınırı %@",
    "No speed limit · going %@": "Hız sınırı yok · %@ ile gidiliyor",
    "No limit mapped · going %@": "Haritalanmış sınır yok · %@ ile gidiliyor",
    "Going %@": "%@ ile gidiliyor",
    "No street name": "Sokak adı yok",
    "Estimated speed limit %@": "Tahmini hız sınırı %@",
    "No speed limit": "Hız sınırı yok",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "Bu duraklar arasında rota bulunamadı. Onları yol veya patikaya taşı veya başka bir ulaşım seç.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "Bir durak herhangi bir yol veya patikadan çok uzak. Daha yakına taşı ve yeniden dene.",
    "Too many stops for the route server. Take some out and try again.":
        "Rota sunucusu için çok fazla durak. Bazılarını çıkar ve yeniden dene.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "Bu rota rota sunucusu için çok uzun. Kısalt veya böl.",
    "The route server is busy. Try again in a minute.": "Rota sunucusu meşgul. Bir dakika sonra yeniden dene.",
    "The route server couldn't plan this route (%@).": "Rota sunucusu bu rotayı planlayamadı (%@).",

    // MARK: - Entitlements tab

    "Entitlements": "Yetkiler",
    "Load apps": "Uygulamaları yükle",
    "%d App ID": "%d App ID",
    "%d App IDs": "%d App ID",
    "No App IDs": "App ID yok",
    "This Apple ID hasn't registered any apps yet. Install something with iLoader X first, then come back.":
        "Bu Apple kimliği henüz hiç uygulama kaydetmemiş. Önce iLoader X ile bir şey yükle, sonra dön.",
    "Memory and performance": "Bellek ve performans",
    "Other free capabilities": "Diğer ücretsiz yetenekler",
    "Beta": "Beta",
    "Recommended": "Önerilen",
    "Select all": "Tümünü seç",
    "None": "Hiçbiri",
    "Enable %d selected": "Seçilenleri etkinleştir (%d)",
    "Asking Apple": "Apple'a soruluyor",
    "%d of %d enabled": "%d / %d etkin",
    "Install the app again for these to take effect.": "Bunların geçerli olması için uygulamayı yeniden yükle.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "Yan yüklenen uygulamalar",
    "Reading the device": "Cihaz okunuyor",
    // Refresh all: signing the installed apps again.

    "iOS %@ isn't supported — iLoader X needs iOS %@ or later.":
        "iOS %@ desteklenmiyor — iLoader X iOS %@ veya sonrasını ister.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple bu Apple kimliği için imzalama sertifikası vermiyor: zaten bir tane olduğunu bildiriyor (hata 7460). Araçlar › Sertifikalar altında SideStore'un sertifikasını kullan veya onu iptal et, sonra yeniden yenile.",
    "An install is already running. Wait for it to finish, then refresh.":
        "Bir yükleme zaten sürüyor. Bitmesini bekle, sonra yenile.",
    "Getting ready": "Hazırlanıyor",
    "Stopping after this app": "Bu uygulamadan sonra duruluyor",
    "Refreshing %@": "%@ yenileniyor",
    "Refreshed. Its seven days start again now.": "Yenilendi. Yedi günü şimdi yeniden başlar.",
    "Nothing was refreshed.": "Hiçbir şey yenilenmedi.",
    "Refreshed %d of %d apps.": "%d / %d uygulama yenilendi.",
    "Refresh all apps?": "Tüm uygulamalar yenilensin mi?",
    "Refresh all": "Tümünü yenile",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ Apple kimliğinle yeniden imzalanıp bu cihazdaki kopyanın üzerine yüklenecek. Verileri korunur ve yedi günü yeniden başlar.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d uygulama Apple kimliğinle yeniden imzalanıp bu cihazdaki kopyaların üzerine yüklenecek. Verileri korunur ve yedi günleri yeniden başlar.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ sertifikanla yeniden imzalanıp bu cihazdaki kopyanın üzerine yüklenecek. Verileri korunur.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d uygulama sertifikanla yeniden imzalanıp bu cihazdaki kopyaların üzerine yüklenecek. Verileri korunur.",
    "Reload": "Yeniden yükle",
    "Waiting": "Bekliyor",
    "In progress": "Devam ediyor",
    "Failed": "Başarısız",
    "%d app here has no IPA in iLoader X, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "Buradaki %d uygulamanın iLoader X'da IPA'sı yok, bu yüzden bu sayfadan yenilenemez. Onu yükleyen uygulamada yenile veya önce .ipa dosyasını içe aktar.",
    "%d apps here have no IPA in iLoader X, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "Buradaki %d uygulamanın iLoader X'da IPA'sı yok, bu yüzden bu sayfadan yenilenemez. Onları yükleyen uygulamada yenile veya önce .ipa dosyalarını içe aktar.",
    "%d app": "%d uygulama",
    "%d apps": "%d uygulama",
    "%d app needs refreshing": "%d uygulamanın yenilenmesi gerekiyor",
    "%d apps need refreshing": "%d uygulamanın yenilenmesi gerekiyor",
    "No sideloaded apps": "Yan yüklenen uygulama yok",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "Bu cihazda hiçbir şey sağlama profiliyle yüklenmemiş. App Store uygulamalarının süresi dolmaz, bu yüzden burada listelenmezler.",
    "No matching profile": "Eşleşen profil yok",
    "Expires today": "Bugün doluyor",
    "Expires tomorrow": "Yarın doluyor",
    "Expires in %d days — %@": "%d gün içinde doluyor — %@",
    "Expired %@": "Süresi doldu %@",
    "Unused profiles": "Kullanılmayan profiller",
    "Issued to App IDs no installed app is running on.": "Yüklü hiçbir uygulamanın çalışmadığı App ID'lere verilmiş.",
    "Older profiles": "Eski profiller",
    "Bundle identifier": "Paket tanımlayıcı",
    "App ID": "App ID",
    "Version": "Sürüm",
    "Profile name": "Profil adı",
    "Team": "Ekip",
    "Team ID": "Ekip kimliği",
    "Issued": "Verildi",
    "Profile UUID": "Profil UUID'si",
    "Capabilities": "Yetenekler",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "Joker App ID — altındaki herhangi bir paket kimliğini kapsar ve uygulamaya özel yetenekler taşıyamaz.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "Cihazda bu App ID için sağlama profili yok. Uygulama zaten açılmayı bırakmış olabilir — düzeltmek için yeniden yükle.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.

    "Side by Side": "Side by Side",
    "Pair with their iPhone": "Diğer iPhone ile eşle",
    "Sign in to their Apple ID": "iPhone sahibinin Apple kimliğiyle oturum aç",
    "Download iLoader X": "iLoader X'ı indir",
    "Install on their iPhone": "Diğer iPhone'a yükle",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "Eşlenen iPhone bu iPhone'du. Bunun yerine diğer iPhone'un Ayarlar'ından eşle. Bu iPhone'a yüklemek için Yükle sekmesini kullan.",
    "Enter the Apple ID to sign with, and its password.": "İmzalamak için Apple kimliğini ve parolasını gir.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Wi-Fi kapalı. Bunun çalışması için her iki iPhone'un da aynı Wi-Fi ağında olması gerekir.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "İndirilen sürüm bir IPA değildi. GitHub bir hata sayfası döndürüyor olabilir, bir dakika sonra yeniden dene.",
    "Couldn't download the latest iLoader X release: %@": "En son iLoader X sürümü indirilemedi: %@",
    "No iLoader X IPA downloaded.": "iLoader X IPA indirilmedi.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple bu Apple kimliği için imzalama sertifikası vermiyor: zaten bir tane olduğunu bildiriyor (hata 7460). Önce birinin iptal edilmesi gerekir. Bu Ayarlar › Hesap'ta kayıtlı Apple kimliğiyse Sertifikalar aracıyla; değilse developer.apple.com'da o hesapla oturum açarak.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple diğer iPhone'u bu Apple kimliğinin geliştirici ekibine kaydetmedi, bu yüzden sağlama profili vermiyor. %@",
    "No pair record for their iPhone.": "Diğer iPhone için eşleme kaydı yok.",
    "The link to their iPhone dropped. Start again.": "Diğer iPhone ile bağlantı koptu. Yeniden başla.",
    "Set up someone else's iPhone": "Başkasının iPhone'unu kur",
    "Same Wi-Fi network": "Aynı Wi-Fi ağı",
    "Their iPhone needs iOS %@ — iLoader X pairs itself once it's installed, and nothing older can.":
        "Diğer iPhone'da iOS %@ gerekir — iLoader X yüklendikten sonra kendini eşler, daha eski bir sürüm bunu yapamaz.",
    "Apple ID to sign with": "İmzalamak için Apple kimliği",
    "Tip: Use the iPhone/iPad owner's Apple account credentials": "İpucu: iPhone/iPad sahibinin Apple hesap bilgilerini kullan",
    "Use my saved Apple ID instead": "Bunun yerine kayıtlı Apple kimliğimi kullan",
    "Steps": "Adımlar",
    "Waiting for them to pair in Settings…": "Diğer iPhone'un Ayarlar'da eşlenmesi bekleniyor…",
    "Waiting for them to enter the code…": "Diğer iPhone'da kodun girilmesi bekleniyor…",
    "Pair their iPhone in Settings": "Diğer iPhone'u Ayarlar'da eşle",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "Diğer iPhone kendiliğinden sormaz. Eşleme onun Ayarlar'ından başlar.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "Diğer iPhone'da Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'nu aç.",
    "Tap “Pair with %@”.": "“%@ ile eşle”ye dokun.",
    "Enter their iPhone’s passcode if it asks for it.": "Sorarsa diğer iPhone'un parolasını gir.",
    "Type the code that appears here into the prompt on their iPhone.":
        "Burada görünen kodu diğer iPhone'daki istem alanına yaz.",
    "Type this into the prompt on their iPhone.": "Bunu diğer iPhone'daki istem alanına yaz.",
    "iLoader X is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen iLoader X, then try again.":
        "iLoader X zaten bir iPhone'un eşlenmesini bekliyor: Yükle sekmesinden, Eşleme sayfasından veya buradaki önceki bir denemeden. O eşlemeyi bitir veya iLoader X'ı kapatıp aç, sonra yeniden dene.",
    "Pairing with their iPhone didn't finish: %@": "Diğer iPhone ile eşleme tamamlanmadı: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "%@ adresindeki diğer iPhone bağlantıyı reddetti. Yalnızca Geliştirici Modu açıkken bağlantı kabul eder ve iOS her yeniden başlatmadan sonra Geliştirici Modu'nu yeniden onaylatır: diğer iPhone'da Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'ndan aç, sonra yeniden dene.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for iLoader X in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Diğer iPhone'a %@ adresinden ulaşılamadı. İki iPhone'un aynı Wi-Fi ağında olduğunu ve bu iPhone'un Ayarlar'ında iLoader X için Yerel Ağ'ın açık olduğunu kontrol et. Misafir ve genel ağlar cihazların birbirine ulaşmasını sıkça engeller.",
    "The link to their iPhone didn't come up: %@": "Diğer iPhone ile bağlantı kurulamadı: %@",
    "%d%% downloaded": "%%%d indirildi",
    "%d%% uploaded": "%%%d yüklendi",
    "Start the install": "Yüklemeyi başlat",
    "Install again": "Yeniden yükle",
    "Clear their details": "Diğer iPhone'un bilgilerini temizle",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "Bu iPhone hâlâ diğer iPhone ile eşli. Temizlersen bu eşleme unutulur.",
    "Last step: they trust %@": "Son adım: diğer iPhone'da %@ için güven",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "Diğer iPhone'da: Ayarlar › Genel › VPN ve Aygıt Yönetimi.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "“Geliştirici Uygulaması” altındaki Apple kimliğine dokun, sonra Güven'e dokun.",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@":
        "%@ indirilemedi: %@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "Onun iPhone'unda ücretsiz bir Apple Kimliği ile imzalanmış üç uygulama zaten var; süresi dolanlar dahil iOS'un izin verdiği en fazla sayı bu. Birini silmesi gerekiyor, sonra yeniden deneyebilirsiniz.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ onun iPhone'unda, ancak eşleştirme dosyası eklenemedi (%@). Side by Side'ı yeniden çalıştırın veya %@ içinde bir eşleştirme dosyası içe aktarın.",
    "Get started":
        "Başlayın",
    "What should go on their iPhone?":
        "Onun iPhone'una ne yüklensin?",
    "Pick one. You can come back for another one later.":
        "Birini seçin. Daha sonra başka biri için geri gelebilirsiniz.",
    "Which Apple ID signs it?":
        "Hangi Apple Kimliği imzalasın?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "Uygulama onunla imzalanır ve açılmaya devam etmesi için her 7 günde bir yeniden gerekir. iPhone sahibininkini kullanın.",
    "Their Apple ID":
        "Onun Apple Kimliği",
    "Recommended: they keep their apps signed with it.":
        "Önerilen: uygulamalarını onunla imzalı tutar.",
    "My Apple ID":
        "Apple Kimliğim",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "Yalnızca onun uygulamalarını imzalı tutmayı siz üstlenecekseniz: bu Apple Kimliği'nin parolası onda olmayacak.",
    "Used for this install only, and never saved.":
        "Yalnızca bu yükleme için kullanılır ve asla kaydedilmez.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple onun cihazlarına bir kod gönderebilir, bu yüzden iPhone'unu yakında tutun.",
    "Get their iPhone ready":
        "Onun iPhone'unu hazırlayın",
    "Do this on their iPhone, then start.":
        "Bunu onun iPhone'unda yapın, sonra başlayın.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "Onun iPhone'unu bu iPhone ile aynı Wi-Fi ağına bağlayın.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'ndan Geliştirici Modu'nu açın ve yeniden başlatmadan sonra onaylayın.",
    "Unlock their iPhone and keep it next to this one.":
        "Onun iPhone'unun kilidini açın ve bu iPhone'un yanında tutun.",
    "Installing %@ on their iPhone":
        "%@ onun iPhone'una yükleniyor",
    "Waiting for their iPhone…":
        "Onun iPhone'u bekleniyor…",
    "Looking for their iPhone…":
        "Onun iPhone'u aranıyor…",
    "Handing over the pairing file…":
        "Eşleştirme dosyası aktarılıyor…",
    "Change details":
        "Ayrıntıları değiştir",
    "%@ is on their iPhone":
        "%@ onun iPhone'unda",
    "Finish on their iPhone":
        "Onun iPhone'unda bitirin",
    "This iPhone no longer keeps a pairing with theirs.":
        "Bu iPhone artık onunkiyle bir eşleştirme tutmuyor.",
    "Install another app":
        "Başka bir uygulama yükle",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "SideStore'u açın ve aynı Apple Kimliği ile giriş yapın. Eşleştirme dosyası zaten yerinde.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "LiveContainer'ı açın, Ayarlar sekmesine gidin ve “Import Certificate From SideStore”a dokunun.",

    // MARK: - Settings

    "Settings": "Ayarlar",
    "Done": "Tamam",
    "Language": "Dil",
    "App language": "Uygulama dili",
    "Main color": "Ana renk",
    "Secondary color": "İkincil renk",
    "Custom": "Özel",
    "Hex code": "Onaltılık kod",
    "Blue": "Mavi",
    "Purple": "Mor",
    "Pink": "Pembe",
    "Red": "Kırmızı",
    "Orange": "Turuncu",
    "Yellow": "Sarı",
    "Green": "Yeşil",
    "Teal": "Turkuaz",
    "Sounds": "Sesler",
    "Sound effects": "Ses efektleri",
    "Auto": "Otomatik",
    // The Tunnel section: starting LocalDevVPN from here.

    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "%@:%d adresindeki bir şey bağlantıyı reddetti; tünel trafik taşıyor — cihaz yalnızca eşleme bağlantı noktasında dinlemiyor. Bu bağlantı noktası yalnızca Geliştirici Modu açıkken açılır ve iOS her yeniden başlatmadan sonra yeniden ister: Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'ndan aç, sonra yeniden dene. Zaten açıksa “Eşleme dosyası” altında bu iPhone'u yeniden eşle.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "%@:%d adresindeki bir şey bağlantıyı reddetti; yani tünel trafik taşıyor, ama bu iPhone eşleme bağlantı noktasını dinlemiyor: Geliştirici Modu kapalı. Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'ndan aç (iPhone yeniden başlar), sonra yeniden dene.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "%@:%d adresindeki bir şey bağlantıyı reddetti; yani tünel trafik taşıyor, ama Geliştirici Modu açık olduğu hâlde bu iPhone eşleme bağlantı noktasını dinlemiyor. “Eşleme dosyası” altında bu iPhone'u yeniden eşle, sonra yeniden dene. Yine olmazsa iPhone'u yeniden başlat.",
    "Start LocalDevVPN when needed": "Gerektiğinde LocalDevVPN'i başlat",
    "Start LocalDevVPN now": "LocalDevVPN'i şimdi başlat",
    "Downloaded IPAs": "İndirilen IPA'lar",
    "%@ used": "%@ kullanıldı",
    "imported": "içe aktarıldı",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "İndirilmiş IPA yok. Yükle sekmesinden yüklediklerin burada önbelleğe alınır.",
    "Downloaded %@": "İndirildi: %@",
    "Added %@": "Eklendi: %@",
    "Delete this download?": "Bu indirme silinsin mi?",
    "Delete": "Sil",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "“%@” (%@) kaldırılacak. Yükle sekmesinden istediğin zaman yeniden indirebilirsin.",
    "Couldn't delete %@: %@": "%@ silinemedi: %@",
    "Server": "Sunucu",
    "Custom…": "Özel…",
    "Server URL": "Sunucu URL",
    "Anisette Server": "Anisette sunucusu",
    "this iPhone": "bu iPhone",
    "Apple ID sign-in failed with the anisette made on this iPhone. Error: %@":
        "Bu iPhone'da oluşturulan anisette ile Apple ID oturumu açılamadı. Hata: %@",
    "The anisette servers weren't tried: turn off “Make anisette on this iPhone” to use them.":
        "Anisette sunucuları denenmedi: kullanmak için “Anisette'i bu iPhone'da oluştur” seçeneğini kapat.",
    "Make anisette on this iPhone": "Anisette'i bu iPhone'da oluştur",
    "The data Apple asks a Mac for at sign-in is made here, with macOS's own code, and no server sees it. The first sign-in downloads that code from Apple (2 MB) and may ask for a verification code. Another app can't take over a sign-in made this way: to have SideStore open signed in, use a server.":
        "Apple'ın oturum açarken bir Mac'ten istediği veriler burada, macOS'in kendi koduyla oluşturulur ve hiçbir sunucu görmez. İlk oturum açma bu kodu Apple'dan indirir (2 MB) ve doğrulama kodu isteyebilir. Böyle açılan oturumu başka bir uygulama devralamaz: SideStore'un oturum açık başlaması için bir sunucu kullan.",
    "Anisette": "Anisette",
    "With macOS's own code, downloaded from Apple. No anisette server is used.":
        "macOS'in Apple'dan indirilen kendi koduyla. Anisette sunucusu kullanılmaz.",
    "Anisette comes from the servers in Settings.": "Anisette, Ayarlar'daki sunuculardan gelir.",
    "Starts with %@": "%@ ile başlar",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "Otomatik, en son oturum açılan sunucuyla başlar, sonra diğerlerini dener; önce çalışması en olası olanları dener.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have iLoader X try the others.":
        "Yalnızca bu sunucu denenir. Başarısız olursa oturum açma da başarısız olur: diğerlerini denemesi için Otomatik'i seç.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let iLoader X try the others when one fails.":
        "Yalnızca Ayarlar › Anisette sunucusu'nda seçilen sunucu denendi. Biri başarısız olunca iLoader X'ın diğerlerini denemesi için orada Otomatik'i seç.",
    "Device IP": "Cihaz IP",
    "Advanced": "Gelişmiş",
    "Clear": "Temizle",
    "Activity Log (%d)": "Etkinlik günlüğü (%d)",
    "Verbose logging": "Ayrıntılı günlük",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Bir bağlantı sorununu bulmak için iOS ile alınıp verilen mesajları günlüğe ekler. Günlüğü hızla doldurdukları için diğer zamanlarda kapalı bırak.",
    // Settings › Developer Mode: AMFI requests over the device link.

    "Developer Mode": "Geliştirici Modu",
    "Show Developer Mode in Settings": "Ayarlar'da Geliştirici Modu'nu göster",
    "Turn on Developer Mode": "Geliştirici Modu'nu aç",
    "Asking this iPhone…": "Bu iPhone'a soruluyor…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "İkisi de bu iPhone'a zaten çalışan bir bağlantı ister: LocalDevVPN artı bir eşleme dosyası (örneğin iOS 17.4–26'da içe aktarılmış biri). iOS 27'de bağlantının kendisi Geliştirici Modu ister; bu yüzden orada eksik bir seçeneği geri getiremezler.",
    "Turn on Developer Mode?": "Geliştirici Modu açılsın mı?",
    "Turn On and Restart": "Aç ve yeniden başlat",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "Bu iPhone hemen yeniden başlar. Kilit açtıktan sonra görünen uyarıda Aç'a dokun. iOS bunu yalnızca iPhone'da parola yokken izin verir.",
    "Developer Mode is already on.": "Geliştirici Modu zaten açık.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "Geliştirici Modu artık Ayarlar › Gizlilik ve Güvenlik'te, altlara doğru görünür. Oradan aç; bitirmek için iOS yeniden başlar.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "Geliştirici Modu açılmaya ayarlandı ve bu iPhone şimdi yeniden başlıyor. Kilidi açınca Aç'a dokun.",
    "An install is already running. Wait for it to finish, then try again.":
        "Bir yükleme zaten sürüyor. Bitmesini bekle, sonra yeniden dene.",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "iOS, Geliştirici Modu'nu buradan yalnızca bu iPhone'da parola yokken açar. Bunun yerine “Ayarlar'da Geliştirici Modu'nu göster”e dokunup oradan aç.",
    "This iPhone didn't take the Developer Mode request: %@": "Bu iPhone Geliştirici Modu isteğini kabul etmedi: %@",

    // MARK: - Release channels & downloads

    "Stable": "Kararlı",
    "Nightly": "Gecelik",
    // Version picker (Advanced)

    "%@ version": "%@ sürümü",
    "Latest": "En son",
    "Latest (%@)": "En son (%@)",
    "Couldn't load the other versions: %@": "Diğer sürümler yüklenemedi: %@",
    "Try again": "Yeniden dene",
    "couldn't find the IPA in the %@ %@ release": "%@ %@ sürümünde IPA bulunamadı",
    "%@ has no %@ release right now": "%@ için şu anda %@ sürüm yok",
    "bad asset URL": "geçersiz varlık adresi",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub bu ağa hız sınırı uyguluyor — engellenmiş değil ve sınır kendiliğinden kalkar. %@ yeniden dene.",
    "GitHub answered HTTP %d%@": "GitHub HTTP %d%@ yanıtladı",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub şu anda %@ deposunu sunmuyor — depo kaldırılmış, taşınmış veya gizli yapılmış, bu yüzden indirilecek bir şey yok. Bu iPhone'da veya ağında bir sorun yok.",
    "couldn't reach GitHub: %@": "GitHub'a ulaşılamadı: %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "GitHub'ın yanıtı sürüm bilgisi değildi (%@) — bu ağdaki bir şey onu değiştirmiş olabilir.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "%@ olarak inen şey bir IPA değil — bu ağda bir sayfa döndü veya aktarım yarıda kaldı.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "bu bağlantı HTTP %d yanıtı verdi — doğrudan indirme değil ya da oturum açmayı gerektiriyor.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "GitHub'da şu an %@ dalının %@ derlemesi indirilecek durumda değil.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "GitHub derlemelerini ileten nightly.link üzerinden %@ indirilemedi: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "Gelen %@ derlemesi GitHub'ın kaydettiği dosya değil, bu yüzden yüklenmedi. Daha sonra yeniden dene.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "İki adımlı doğrulama iptal edildi.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Yanlış Apple kimliği veya parola. Apple Hesabı e-posta ve parolanı kontrol et, sonra yeniden dene.",
    "Apple ID sign-in failed on %@. Error: %@": "%@ üzerinde Apple kimliği oturum açma başarısız. Hata: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "%@ üzerinde Apple kimliği oturum açma başarısız. %@ üzerinden hata: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update iLoader X.":
        "Apple'ın oturum açma sunucusu isteği reddetti (HTTP 503). Parolan veya anisette sunucusu değil; daha fazla sunucu denemek yardımcı olmaz. Daha sonra yeniden dene veya iLoader X'ı güncelle.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@” anisette verisini Apple'ın Android kütüphanesiyle üretir ve Apple artık bu sunucular üzerinden oturum açmayı tamamlamayı reddediyor (hata -80046), parola ve kodundan sonra. Ayarlar › Anisette sunucusu'nda Otomatik veya “SideStore (New)” gibi bir Mac sunucusu seç.",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a iLoader X update.":
        "Apple oturum açmayı tamamlamayı reddetti (hata -80046), hâlâ kabul ettiği türden bir Mac anisette sunucusu üzerinden bile. Daha sonra yeniden dene veya iLoader X güncellemesi kontrol et.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple, “%@” üzerinden oturum açmayı tamamlamayı reddetti (hata -80046). Artık yalnızca macOS kütüphanesindeki anisette sunucuları üzerinden oturum açmayı kabul ediyor: Ayarlar › Anisette sunucusu'nda Otomatik veya “SideStore (New)” gibi bir Mac sunucusu seç.",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple bu oturum açma için kodu mesaj veya aramayla göndermiyor; bu yüzden Apple cihazlarına gönderildi.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple, Apple cihazlarına kod gönderdiğini doğrulamadı. Biri geldiyse gir; gelmediyse başka bir yol dene.",
    "iLoader X can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "Bu iPhone internete bağlı olsa da iLoader X Apple'ın oturum açma sunucusuna (gsa.apple.com) ulaşamıyor. Bir şey engelliyor: güvenlik duvarı, DNS filtresi veya reklam engelleyici, Ekran Süresi içerik kısıtlamaları veya başka bir VPN uygulaması. Kapat veya başka ağ dene, sonra yeniden dene.",
    "iLoader X can't reach Apple: Cellular Data is turned off for it. Turn iLoader X on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "iLoader X Apple'a ulaşamıyor: Hücresel Veri kapalı. Ayarlar › Hücresel'de iLoader X'ı aç veya interneti olan bir Wi-Fi ağına bağlan, sonra yeniden dene.",
    "iLoader X can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › iLoader X › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "iLoader X Apple'a ulaşamıyor: iOS Wi-Fi kullanmasına izin vermiyor. Ayarlar › Uygulamalar › iLoader X › Kablosuz Veri'de WLAN ve Hücresel Veri'yi seç, sonra yeniden dene.",
    "iLoader X can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "iLoader X Apple'a ulaşamıyor: tüm trafiği taşıyan bir VPN bağlantısı kesik; iOS trafiği tutuyor. Yeniden bağlan veya kill switch / İstek Üzerine Bağlan'ı kapat, sonra yeniden dene.",
    "iLoader X can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "iLoader X Apple'a ulaşamıyor: bu iPhone'un internet bağlantısı yok. Wi-Fi'ye bağlan veya hücresel veriyi aç, sonra yeniden dene.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple bu Apple kimliği veya ağ için oturum açmaları geçici olarak sınırlıyor (HTTP 429). Diğer sunucuları denemek yardımcı olmaz ve her deneme beklemeyi uzatabilir; yeniden oturum açmadan önce bir süre bekle.",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple bu oturum açma isteğini parolayı kontrol etmeden reddetti (hata -20970). Apple kimliğinin e-posta adresinde yazım hatası olmadığını kontrol et. Adres doğruysa sorun büyük olasılıkla Apple tarafında: parolayı değiştirmek veya tekrar tekrar denemek işe yaramaz, çok fazla deneme de hesabı kilitleyebilir. Daha sonra yeniden dene.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "Parolanın doğru olduğundan eminsen Apple oturum açma denemelerini sınırlıyor olabilir: yeniden denemeden önce bir süre bekle.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "Apple güvenlik nedeniyle bu Apple Hesabını kilitledi (hata -20209); kilit açılana kadar her oturum açma başarısız olur. Parolasını iforgot.apple.com'da sıfırla, sonra yeni parolayla yeniden oturum aç.",
    "the anisette server": "anisette sunucusu",
    "all %d anisette servers": "tüm %d anisette sunucusu",
    "%d anisette servers (%d skipped)": "%d anisette sunucusu (%d atlandı)",
    "Not signed in.": "Oturum açılmadı.",
    "No SideStore IPA downloaded.": "SideStore IPA indirilmedi.",
    "Signing failed: %@": "İmzalama başarısız: %@",
    "No signed bundle to install.": "Yüklenecek imzalı paket yok.",
    "Device link dropped — reconnect.": "Cihaz bağlantısı koptu — yeniden bağlan.",
    "Pairing didn't finish — no pairing file yet.": "Eşleme bitmedi — henüz eşleme dosyası yok.",
    "Pairing file missing — pairing must run first.": "Eşleme dosyası eksik — önce eşleme yapılmalı.",
    "Pairing file missing — generate it first.": "Eşleme dosyası eksik — önce oluştur.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "Henüz eşleme dosyası yok — önce “Eşleme dosyası oluştur”a dokun.",
    "%@ isn't installed yet — install must run first.": "%@ henüz yüklü değil — önce yükleme çalışmalı.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ geçerli bir IPA değil — indiği kaynak muhtemelen hata sayfası döndü veya kopya yarıda kaldı. Değiştir ve Yükle'ye yeniden dokun.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ bir IPA değil. .ipa dosyasının kendisini seç — doğru görünüyorsa indirme hata sayfası kaydetmiş veya yarıda kalmış olabilir.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "Henüz IPA içe aktarılmadı. “.ipa içe aktar”a dokun ve bir tane seç.",
    "Couldn't import %@: %@": "%@ içe aktarılamadı: %@",
    "That isn't a link iLoader X can download. Paste the whole https:// address the .ipa downloads from.":
        "Bu, iLoader X'ın indirebileceği bir bağlantı değil. .ipa'nın indirildiği tam https:// adresini yapıştır.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "Bu bağlantı bir IPA döndürmedi. Dosyanın kendisini indirmesi gerekir — yalnızca .ipa'ya bağlantı veren ya da önce oturum açmanı isteyen bir sayfa buraya web sayfası olarak gelir.",
    "Couldn't download that link: %@": "Bu bağlantı indirilemedi: %@",
    "there's nothing to download for a custom IPA — import one first":
        "özel IPA için indirilecek bir şey yok — önce bir tane içe aktar",
    "your app": "uygulaman",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). iLoader X couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple bu Apple kimliği için imzalama sertifikası vermiyor: zaten bir tane olduğunu veya isteğin hâlâ beklemede olduğunu bildiriyor (hata 7460). iLoader X oradaki sertifikayı yeniden kullanamadı, bu yüzden değiştirmek yerine durdu. Yukarıdaki adımlara bak.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "Bu iPhone%@ Apple kimliğinin geliştirici ekibine kaydedilemedi; Apple sağlama profili vermiyor. %@ — yukarıdaki adımlara bak.",
    "Then come back here — this continues automatically.": "Sonra buraya dön — bu otomatik devam eder.",
    "Import an .ipa first": "Önce bir .ipa içe aktar",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "Yukarıda “.ipa içe aktar”a dokun ve dosyayı seç — Dosyalar uygulamasının erişebildiği her yerde olabilir; iCloud Drive veya USB sürücü dahil.",
    "Or paste a direct download link under that button, and iLoader X fetches the .ipa itself.":
        "Veya o düğmenin altında doğrudan indirme bağlantısı yapıştır; iLoader X .ipa'yı kendisi alır.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick iLoader X — that hands the file over without the picker.":
        "Veya Dosyalar uygulamasını aç, .ipa'ya basılı tut, Paylaş'a dokun ve iLoader X'ı seç — seçici olmadan dosyayı iletir.",
    "Or copy it into Files › On My iPhone › iLoader X, where iLoader X also finds it.":
        "Veya Dosyalar › iPhone'umda › iLoader X'a kopyala; iLoader X orada da bulur.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "GitHub'ın engellendiği yerlerde yol bu: IPA'yı herhangi bir cihazda indir, buraya getir ve buradan yükle.",
    "Bring the .ipa yourself": ".ipa'yı kendin getir",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@, GitHub deposu çevrimdışıyken indirilemez. Diğer uygulamalar her zamanki gibi yüklenir.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › iLoader X.":
        "Yine de yüklemek için .ipa'sını güvendiğin bir yerden al, adını %@ koy ve Dosyalar › iPhone'umda › iLoader X'a kopyala.",
    "Then tap Install again — iLoader X uses your file instead of downloading one.":
        "Sonra Yükle'ye yeniden dokun — iLoader X indirmek yerine senin dosyanı kullanır.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Aşağıda “.ipa'yı al”a dokunup dosyayı kaydet veya başka cihazda indirip buraya getir.",
    "Back in iLoader X, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. iLoader X recognizes %@ and sets it up just like its own download.":
        "iLoader X'a dön, Yükle altında Özel .ipa'yı seç, “.ipa içe aktar”a dokun ve dosyayı seç. iLoader X %@ olarak tanır ve kendi indirmesi gibi kurar.",
    "Get the .ipa": ".ipa'yı al",
    "That code didn't match": "Kod eşleşmedi",
    "Tap “Pair with iLoader X” again for a new code.":
        "Yeni bir kod için “iLoader X ile eşle”ye yeniden dokun.",
    "In Settings, tap “Pair with iLoader X” again.":
        "Ayarlar'da “iLoader X ile eşle”ye yeniden dokun.",
    "Type the new 6-digit code iLoader X shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "iLoader X'ın gösterdiği 6 haneli yeni kodu yaz. Bu, iPhone'unun parolası değildir ve eski kod artık geçersizdir.",
    "Pair this iPhone in Settings": "Bu iPhone'u Ayarlar'da eşle",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "Ayarlar uygulamasını aç, sonra Gizlilik ve Güvenlik › Geliştirici Modu'na git.",
    "Tap “Pair with iLoader X”.": "“iLoader X ile eşle”ye dokun.",
    "Enter your iPhone’s passcode if it asks for it.": "Sorarsa iPhone'unun parolasını gir.",
    "Come back to iLoader X, read the code it shows you, then type that same code into the prompt in Settings.":
        "iLoader X'a dön, gösterdiği kodu oku, sonra aynı kodu Ayarlar'daki istem alanına yaz.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to iLoader X to read it.":
        "Ekranın üstünde görünen kodu Ayarlar'daki istem alanına yaz. Hiçbiri görünmezse okumak için iLoader X'a dön.",
    "Allow notifications when iLoader X asks: that's how the pairing code reaches you in Settings.":
        "iLoader X istediğinde bildirimlere izin ver: eşleme kodunun Ayarlar'da sana ulaşması böyle olur.",
    // The pairing Live Activity

    "Privacy & Security › Developer Mode › Pair with iLoader X":
        "Gizlilik ve Güvenlik › Geliştirici Modu › iLoader X ile eşle",
    "Paired": "Eşlendi",
    "Tap to return to iLoader X.": "iLoader X'a dönmek için dokun.",
    // The install's progress outside the app

    "Installing %@": "%@ yükleniyor",
    "Paused": "Duraklatıldı",
    "Open iLoader X to finish the install.": "Yüklemeyi bitirmek için iLoader X'ı aç.",
    "Check the App IDs it needs, then tap Install.": "İhtiyacı olan App ID'leri kontrol et, sonra Yükle'ye dokun.",
    "Tap Trust": "Güven'e dokun",
    "Unlock this iPhone and tap Trust when it asks.": "Bu iPhone'un kilidini aç ve sorduğunda Güven'e dokun.",
    "A signing certificate already exists": "Bir imzalama sertifikası zaten var",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple hata 7460 döndürdü: bu Apple kimliğinde zaten bir iOS geliştirici sertifikası var veya isteği hâlâ beklemede.",
    "iLoader X couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "iLoader X onu yeniden kullanamadı. Sertifika başka yerde verildiğinde olur — AltStore, SideStore, Sideloadly veya başka cihazdaki Xcode — bu yüzden gereken özel anahtar bu iPhone'da değil.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "Yukarıda “İptal et ve yeniden dene”yi kullan veya Araçlar sekmesinde Sertifikalar'ı aç, “Sertifikaları yükle”ye dokun ve oradan iptal et.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "İptal kalıcıdır: o sertifikayla imzalanmış her uygulama, her cihazda açılmayı bırakır.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "Alternatif olarak yukarıda farklı (veya yedek) bir Apple kimliğiyle oturum aç, sonra Yükle'ye yeniden dokun.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Apple Hesabı parolanı sıfırla",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "Apple güvenlik nedeniyle bu Apple Hesabını kilitledi; genellikle çok fazla oturum açma denemesinden sonra. Kilit açılana kadar her oturum açma başarısız olur; şimdilik Yükle'ye yeniden dokunmak yardımcı olmaz.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "iForgot'u aç, bu Apple Hesabının e-postasını gir ve kilidi açıp parolayı sıfırlamak için Apple'ın adımlarını izle.",
    "Back in iLoader X, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "iLoader X'a dön, Ayarlar › Hesap'ı aç, bu Apple kimliğinde sola kaydır, Düzenle'ye dokun ve yeni parolayı gir.",
    "Then tap Install again.": "Sonra Yükle'ye yeniden dokun.",
    "Open iForgot": "iForgot'u aç",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "Apple, hesap sahibinin yaşı nedeniyle bu Apple Hesabının geliştirici hizmetlerini kullanmasına izin vermiyor (hata 1102). Bunun yerine bir yetişkinin Apple Hesabıyla oturum aç.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Bu Apple kimliğinde App ID kalmadı (hata 9120). Ücretsiz bir Apple kimliği haftada 10 tane kaydedebilir ve her biri 7 gün sayılır; bazılarının süresinin dolmasını bekle veya başka Apple kimliğiyle oturum aç.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "Bu iPhone'da ücretsiz Apple kimliğiyle imzalanmış üç uygulama var — iOS'un izin verdiği en fazla, süresi dolmuşlar dahil. Birini sil, sonra yeniden dene.",
    "This Apple Account can't sign apps": "Bu Apple Hesabı uygulama imzalayamaz",
    "Apple only lets adults use the developer services iLoader X signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple, iLoader X'ın uygulamaları imzaladığı geliştirici hizmetlerini yalnızca yetişkinlere açar ve bu Apple Hesabının daha genç birine ait olduğunu bildiriyor (hata 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "Bunun yerine bir yetişkinin Apple Hesabıyla oturum aç: Ayarlar › Hesap'ı aç ve oraya ekle.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "Apple, e-posta adresi doğrulanana kadar bu Apple Hesabının geliştirici hizmetlerini kullanmasına izin vermiyor (hata 2160). account.apple.com'da doğrula, sonra yeniden dene.",
    "Verify your Apple Account's email": "Apple Hesabının e-postasını doğrula",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "Apple, e-posta adresi doğrulanana kadar bu Apple Hesabının uygulama imzalamasına izin vermiyor (hata 2160). Yeniden oturum açmak veya başka anisette sunucusu kullanmak bunu değiştirmez.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "account.apple.com'da bu Apple Hesabıyla oturum aç ve Apple istediğinde e-posta adresini doğrula. Apple kodu veya bağlantıyı o adrese gönderir; spam klasörünü de kontrol et.",
    "Open Apple Account": "Apple Hesabını aç",
    "No App IDs left this week": "Bu hafta App ID kalmadı",
    "Every app iLoader X signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "iLoader X'ın imzaladığı her uygulama bir App ID ister; uzantıları da onu paylaşır. Ücretsiz Apple kimliği haftada 10 tane kaydedebilir ve her biri 7 gün sayılır.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "Daha erken silinemezler. Bazılarının süresi dolana kadar bekle, sonra Yükle'ye yeniden dokun.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "Veya Ayarlar › Hesap'ta farklı (veya yedek) bir Apple kimliğiyle oturum aç, sonra Yükle'ye yeniden dokun.",
    "Three sideloaded apps already": "Zaten üç yan yüklenmiş uygulama var",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS bir iPhone'da ücretsiz Apple kimliğiyle imzalanmış en fazla üç uygulamaya izin verir ve dördüncüyü reddetti.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Süresi dolmuş uygulamalar da sayılır. Artık ihtiyacın olmayan birini Ana Ekran'dan sil.",
    // Guide: import a pairing file

    "Import a pairing file": "Bir eşleme dosyası içe aktar",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@, bir iPhone'un kendi kendine eşlenebildiği ilk sürüm. Bu iPhone'da eşleme dosyasının bir bilgisayarda oluşturulması gerekir.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Mac, Windows PC veya Linux bilgisayarda bu iPhone'u bağla, bilgisayara güven ve jitterbugpair (veya “pymobiledevice3 lockdown pair”) çalıştır.",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "Oluşturduğu dosyayı — bir .mobiledevicepairing veya .plist — AirDrop, iCloud Drive ya da kabloyla bu iPhone'a gönder.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "Buraya dön, “Eşleme dosyasını içe aktar”a dokun ve dosyayı seç. Ondan sonrası iOS %@ üzerindeki gibi çalışır.",
    "Get jitterbugpair": "jitterbugpair al",
    "Get idevice_pair": "idevice_pair al",
    "Make a remote pairing file": "Uzaktan eşleme dosyası oluştur",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Buraya dön, Eşleme dosyası kartında “Değiştir”e dokun ve dosyayı seç.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Mac, Windows PC veya Linux bilgisayarda idevice_pair'i aç, bu iPhone'u bağla ve isterse Güven'e dokun. Seç, “Remote pairing”i seç, “Create”e tıkla ve bitene kadar bu iPhone'un kilidini açık tut.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "“Save to file…”e tıkla ve dosyayı AirDrop, iCloud Drive veya kabloyla bu iPhone'a gönder. iLoader'dan dışa aktarılmış eşleme dosyası da çalışır.",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "Bir sertifika zaten var",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple bu Apple kimliği için ikinci bir imzalama sertifikası vermez. Zaten olanı iptal etmek yüklemenin sürmesini sağlar — ama geri alınamaz.",
    "Loading certificates": "Sertifikalar yükleniyor",
    "Revoke and retry": "İptal et ve yeniden dene",
    "Which certificate should be revoked?": "Hangi sertifika iptal edilsin?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple bu Apple kimliğinde bir sertifika olduğunu bildiriyor ama listede hiçbiri gelmedi. Hâlâ beklemede olan bir istek olabilir — birkaç dakika bekle ve Yükle'ye yeniden dokun.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "Seçtiğin sertifikayla imzalanmış her uygulama, her cihazda açılmayı bırakır — AltStore, SideStore veya bilgisayarla yüklenenler dahil. Bu geri alınamaz. Yükleme hemen ardından yeniden dener.",
    " (expired)": " (süresi dolmuş)",
    " (signed iLoader X)": " (iLoader X'ı imzaladı)",
    "Revoking the certificate iLoader X itself is signed with stops it from opening too, until it's installed again.":
        "iLoader X'ın kendisinin imzalandığı sertifikayı iptal etmek, yeniden yüklenene kadar onun da açılmasını engeller.",
    "Couldn't register this device": "Bu cihaz kaydedilemedi",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Apple kimliğin kayıtlı cihaz sınırına ulaştı. Ücretsiz hesaplar yılda yalnızca birkaç cihaz kaydedebilir ve yıl sıfırlanana kadar eskileri kaldıramaz.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "En kolay çözüm: yukarıdaki alanlara farklı (veya yedek) bir Apple kimliği yaz, sonra Yükle'ye yeniden dokun.",
    "iLoader X couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "iLoader X bu iPhone'u Apple kimliğinin geliştirici ekibine otomatik ekleyemedi. Yükle'ye yeniden dokunmak sıkça işe yarar — Apple'ın geliştirici hizmeti bazen kısa süre kullanılamaz.",
    "If it keeps failing, add the device by hand. Its UDID is:": "Hata sürerse cihazı elle ekle. UDID'si:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Bunu Apple Developer portalındaki “Register a Device” formuna yapıştır (ücretli Apple Developer hesabı gerekir), sonra Yükle'ye yeniden dokun.",
    "Open device list": "Cihaz listesini aç",
    "Last step: trust %@": "Son adım: %@ için güven",
    "Open Settings › General › VPN & Device Management.": "Ayarlar › Genel › VPN ve Aygıt Yönetimi'ni aç.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "“Geliştirici Uygulaması” altındaki Apple kimliğine dokun, sonra Güven'e dokun.",
    "Open %@ from your Home Screen — you're done.": "%@ artık Ana Ekran'da — oradan aç, hepsi bu.",
    "Import the certificate into LiveContainer": "Sertifikayı LiveContainer'a içe aktar",
    "Open LiveContainer from your Home Screen.": "LiveContainer'ı Ana Ekran'dan aç.",
    "Tap the Settings tab.": "Ayarlar sekmesine dokun.",
    "Tap “Import Certificate From SideStore”.": "“Sertifikayı SideStore'dan içe aktar”a dokun.",
    "Wrong device IP": "Yanlış cihaz IP'si",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "LocalDevVPN adreslerini değiştirdiysen, Cihaz IP'sini buraya kopyala — /32 gösteriyorsa onu da ekle.",

    // MARK: - About

    "About": "Hakkında",
    "Version %@ (%@)": "Sürüm %@ (%@)",
    "iLoader X installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "iLoader X, bilgisayar olmadan SideStore ve LiveContainer'ı doğrudan iPhone'una yükler.",
    "Links": "Bağlantılar",
    "Source code": "Kaynak kodu",
    "Support the project": "Projeyi destekle",
    "Crypto": "Kripto",
    "Donation wallets for Bitcoin, Ethereum and Solana.": "Bitcoin, Ethereum ve Solana bağış cüzdanları.",
    "Crypto donations": "Kripto bağışları",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if iLoader X has helped you.":
        "Bağışlar tamamen isteğe bağlıdır. Bir şey satın almaz, özellik açmaz veya karşılığında bir şey vermez; iLoader X yardımcı olduysa teşekkür etmenin bir yoludur.",
    "Coin": "Kripto para",
    "Network: %@": "Ağ: %@",
    "QR code for the %@ address": "%@ adresi için QR kodu",
    "Copied": "Kopyalandı",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "Her kripto parayı yalnızca gösterilen ağda gönder. Başka bir ağda gönderilen kripto para geri alınamaz.",
    "Special thanks": "Özel teşekkürler",
    "For idevice, the library iLoader X talks to your iPhone through. None of this exists without it.":
        "idevice için — iLoader X'ın iPhone'unla konuştuğu kütüphane. O olmadan bunların hiçbiri olmazdı.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "Destek için ve sayesinde düzeltilen hataları bulduğu için.",
    "For the Japanese translation.": "Japonca çeviri için.",
    "For the Korean translation.": "Korece çeviri için.",
    "For the Turkish translation.": "Türkçe çeviri için.",
    "Built with": "Bunlarla yapıldı",
    "The open source work this app is built on:": "Bu uygulamanın üzerine kurulduğu açık kaynak çalışmalar:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "Eşleme, tünel ve yüklemenin kendisi. jkcoxson, MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Apple kimliği oturum açma, sertifikalar ve cihazda imzalama. nab138, MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "isideload’un her uygulama için kullandığı kod imzalayıcı. Dadoum, LGPL-2.1.",
    "The sideloading app this installs for you.": "Senin için yüklediği yan yükleme uygulaması.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "Yan yüklenen uygulamaları her biri için uygulama yuvası harcamadan çalıştırır.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "Geliştirici disk görüntüsü konum taklidi bağlama noktaları. doronz88 tarafından yansıtıldı.",
    "Where to get it": "Nereden alınır",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "Yalnızca resmi yükleme sayfası ve depodaki derlemeler bana aittir. Herkes kaynağı çatallayıp kimlik bilgisi çalan bir şey ekleyip aynı ad ve simgeyle yayınlayabilir — bu yüzden Apple kimliğini başka yerden gelen bir kopyaya emanet etme.",
    "Install page": "Yükleme sayfası",
    "Terms": "Koşullar",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ için iOS %@ veya sonrası gerekir. Bu iPhone iOS %@ çalıştırıyor.",
    "Open Madeira from your Home Screen.": "Madeira'yı Ana Ekran'dan aç.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: iLoader X already put the file there, so tap “Continue”.":
        "Kurulumunda “Set up JIT” altında “In-app with pairing file” seç: iLoader X dosyayı zaten oraya koydu, “Continue”e dokun.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "Kurulumunda “Set up JIT” altında bu iPhone'un JIT'i nasıl alacağını seç.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "İmzası 7 gün geçerli. Süre dolmadan burada, Araçlar › Yan yüklenen uygulamalar altında yenile.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "Bu eşleme dosyasında RPPairing kaydı yok; %@ yalnızca bu türü okur.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Windows PC oyunlarını iPhone'unda çalıştırır. Will Faust, GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "Bu uygulama için App ID'ler",
    "Cost": "Maliyet",
    "Left now": "Şu an kalan",
    "Left after": "Sonra kalan",
    "New App IDs": "Yeni App ID'ler",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Bu Apple kimliğinde yeterli App ID kalmadı: bu uygulama %d ister, %d kaldı. Her biri 7 gün sayılır; bazılarının süresinin dolmasını bekle veya başka Apple kimliğiyle oturum aç.",
    "The next one frees up on %@.": "Bir sonraki %@ tarihinde boşalır.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "Apple kimliğin bu uygulamanın istediği tüm App ID'lere zaten sahip; yüklemek hiçbirini kullanmaz.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "İmzalama uygulama için bir App ID kaydeder; uzantıları da onu paylaşır. 7 gün sayılır.",
    "This Apple ID can register %d a week.": "Bu Apple kimliği haftada %d tane kaydedebilir.",

    // MARK: - Links (iloaderx://install, iloaderx://pairingFile)

    "Install from a link?": "Bağlantıdan yüklensin mi?",
    "Download and install": "İndir ve yükle",
    "iLoader X will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "iLoader X bu .ipa'yı indirir, Apple kimliğinle imzalar ve yükler. Yalnızca bağlantının geldiği yere güveniyorsan devam et.",
    "It replaces %@, the custom .ipa you have now.": "Şu anki özel .ipa'nın (%@) yerine geçer.",
    "Use SideStore's pairing file?": "SideStore'un eşleme dosyası kullanılsın mı?",
    "Import this pairing file?": "Bu eşleme dosyası içe aktarılsın mı?",
    "Import": "İçe aktar",
    "SideStore sent back the pairing file it has. iLoader X will connect to this iPhone with it.":
        "SideStore elindeki eşleme dosyasını geri gönderdi. iLoader X bu iPhone'a onunla bağlanacak.",
    "A link sent iLoader X a pairing file. Only import it if you asked for one: iLoader X will connect to this iPhone with it.":
        "Bir bağlantı iLoader X'a eşleme dosyası gönderdi. Yalnızca sen istediysen içe aktar: iLoader X bu iPhone'a onunla bağlanacak.",
    "It replaces %@.": "%@ yerine geçer.",
    "It replaces the pairing file in use now.": "Şu an kullanılan eşleme dosyasının yerine geçer.",
    "Get it from SideStore": "SideStore'dan al",
    "SideStore opens and sends back the pairing file it has.": "SideStore açılır ve elindeki eşleme dosyasını geri gönderir.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "Bu iPhone'da SideStore yüklü değil, bu yüzden ondan alınacak eşleme dosyası yok.",
    "iLoader X takes the pairing file LiveContainer's built-in SideStore has.":
        "iLoader X, LiveContainer'ın yerleşik SideStore'undaki eşleme dosyasını alır.",
    "This is the pairing file LiveContainer's built-in SideStore has. iLoader X will connect to this iPhone with it.":
        "Bu, LiveContainer'ın yerleşik SideStore'undaki eşleme dosyası. iLoader X bu iPhone'a onunla bağlanacak.",
    "In LiveContainer's Multitask Mode, iLoader X can't open the built-in SideStore's files. Open iLoader X in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "LiveContainer'ın Çoklu Görev Modu'nda iLoader X yerleşik SideStore dosyalarını açamaz. iLoader X'ı LiveContainer'da Çoklu Görev Modu olmadan açıp yeniden dene, veya “Eşleme dosyasını içe aktar”a dokunup bilgisayarının oluşturduğu dosyayı seç.",
    "Inside LiveContainer, SideStore can't send its pairing file back to iLoader X, and LiveContainer's built-in SideStore has none that iLoader X can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "LiveContainer içinde SideStore eşleme dosyasını iLoader X'a geri gönderemez ve LiveContainer'ın yerleşik SideStore'unda iLoader X'ın kullanabileceği bir dosya yok. “Eşleme dosyasını içe aktar”a dokunup bilgisayarının oluşturduğu dosyayı seç, veya önce SideStore'a bir tane içe aktarıp burada yeniden dene.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "Bu yükleme bağlantısında .ipa yok. ?url= ve ardından .ipa'nın indirildiği https:// adresi gerekir.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "Bu bağlantı bir eşleme dosyası taşıyacaktı, ancak içeriği okunamıyor.",
    "That link carries a file, but it isn't a pairing file.": "Bu bağlantı bir dosya taşıyor, ancak eşleme dosyası değil.",

    // MARK: - Report a problem

    "Report a problem": "Sorun bildir",
    "Report this problem": "Bu sorunu bildir",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "Bu uygulamanın ayrıntıları, günlüğü ve çökme günlükleriyle bir GitHub sorunu açar.",
    "What happened?": "Ne oldu?",
    "What were you doing, and what went wrong?": "Ne yapıyordun ve ne ters gitti?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "Neye dokunduğunu, ne beklediğini ve bunun yerine ne olduğunu yaz. En iyisi İngilizce, ama her dil olur.",
    "Included": "Dahil",
    "Device": "Cihaz",
    "App": "Uygulama",
    "Stopped at": "Durduğu yer",
    "not connected": "bağlı değil",
    "none": "yok",
    "made on this iPhone": "bu iPhone'da oluşturuldu",
    "Runs inside LiveContainer": "LiveContainer içinde çalışır",
    "on": "açık",
    "off": "kapalı",
    "unknown": "bilinmiyor",
    "yes": "evet",
    "no": "hayır",
    "latest": "en son",
    "custom server": "özel sunucu",
    "Auto, starts with %@": "Otomatik, %@ ile başlar",
    "Error": "Hata",
    "Activity log": "Etkinlik günlüğü",
    "%d lines": "%d satır",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Apple kimliğin, cihaz adı, seri numaraları ve anahtarlar önce günlükten çıkarılır.",
    "Crash logs": "Çökme günlükleri",
    "Looking for crash logs …": "Çökme günlükleri aranıyor …",
    "Look for crash logs on this iPhone": "Bu iPhone'da çökme günlüklerini ara",
    "Look again": "Yeniden ara",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "Son %d günde SideStore, LiveContainer veya Madeira'dan çökme günlüğü yok.",
    "Open a GitHub issue": "GitHub sorunu aç",
    "Share the report": "Raporu paylaş",
    "Preview the report": "Raporu önizle",
    "Report": "Rapor",
    "The issue opens filled in. When the log is too long for that, iLoader X copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Sorun doldurulmuş olarak açılır. Günlük bunun için çok uzunsa iLoader X, sorunun sonuna yapıştırman için kopyalar. Tüm rapor ayrıca %@ konumuna kaydedilir.",
    "Files › On My iPhone": "Dosyalar › iPhone'umda",
    "Copy the full log": "Tam günlüğü kopyala",
    "Paste the log into the issue": "Günlüğü soruna yapıştır",
    "Open GitHub": "GitHub'ı aç",
    "The full log is too long to fill in, so iLoader X copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "Tam günlük doldurulamayacak kadar uzun, bu yüzden iLoader X kopyaladı. GitHub'da metnin sonuna dokun, Yapıştır'ı seç, sonra sorunu gönder.",
    "Describe the problem above first.": "Önce yukarıda sorunu açıkla.",
    "Couldn't save the report: %@": "Rapor kaydedilemedi: %@",

    // MARK: - Official download check

    "Did you download iLoader X from iamgasgass.github.io/iLoaderX?": "iLoader X'ı iamgasgass.github.io/iLoaderX'ten mi indirdin?",
    "iLoader X is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only iamgasgass.github.io/iLoaderX is official.":
        "iLoader X açık kaynaklıdır, bu yüzden herkes içine yazılan Apple kimliğini çalan değiştirilmiş bir kopya yayınlayabilir. Yalnızca iamgasgass.github.io/iLoaderX resmidir.",
    "Yes, from iamgasgass.github.io/iLoaderX": "Evet, iamgasgass.github.io/iLoaderX'ten",
    "No, or I'm not sure": "Hayır veya emin değilim",
    "Don't sign in with this copy": "Bu kopya ile oturum açma",
    "Copies from anywhere other than iamgasgass.github.io/iLoaderX are unofficial and may have been changed to steal your Apple ID. Delete this one and install iLoader X from iamgasgass.github.io/iLoaderX, then sign in there.":
        "iamgasgass.github.io/iLoaderX dışındaki her yerden gelen kopyalar resmi değildir ve Apple kimliğini çalmak için değiştirilmiş olabilir. Bunu sil, iLoader X'ı iamgasgass.github.io/iLoaderX'ten yükle ve orada oturum aç.",
    "Open iamgasgass.github.io/iLoaderX": "iamgasgass.github.io/iLoaderX'i aç",
    "Back": "Geri",
    "I understand the risks": "Riskleri anlıyorum",
    "Use an unofficial copy?": "Resmi olmayan bir kopya kullanılsın mı?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "Bu kopya değiştirildiyse Apple kimliğini ve parolanı başkasına gönderebilir. Yalnızca geldiği yere güveniyorsan devam et.",

    // MARK: - Side by Side: their address, and the pairing file iLoader X gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for iLoader X in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Diğer iPhone'a %@ adresinden ulaşılamadı. Adresi (diğer iPhone'da Ayarlar › Wi-Fi › ⓘ), iki iPhone'un aynı Wi-Fi ağında olduğunu ve bu iPhone'un Ayarlar'ında iLoader X için Yerel Ağ'ın açık olduğunu kontrol et. Misafir ve genel ağlar cihazların birbirine ulaşmasını sıkça engeller.",
    "Their iPhone": "Diğer iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "Diğer iPhone'da “Güvenme”ye dokunuldu. Yeniden başla ve bu kez Güven'e dokunulmasını iste.",
    "Pairs from its Settings": "Kendi Ayarlar'ından eşlenir",
    "Waiting for them to tap Trust…": "Diğer iPhone'da Güven'e dokunulması bekleniyor…",
    "Tap Trust on their iPhone": "Diğer iPhone'da Güven'e dokun",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "Diğer iPhone'da: Ayarlar › Wi-Fi › ağın yanındaki ⓘ, sonra “IP Adresi”.",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "Diğer iPhone'un kilidini aç, sonra çıkan istemde Güven'e dokun.",
    "This iPhone is %@, so theirs will look similar.":
        "Bu iPhone'un adresi %@; diğerininki de buna benzer olur.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "“%@” bir IPv4 adresi değil. 192.168.1.42 gibi görünmeli.",
    "Do you have the device's IP?": "Cihazın IP adresini biliyor musun?",
    "Optional": "İsteğe bağlı",
    "iLoader X asks their iPhone to pair directly. Needed below iOS 27.":
        "iLoader X diğer iPhone'dan doğrudan eşlenmesini ister. iOS 27'nin altında gerekir.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "Diğer iPhone kendi Ayarlar'ından eşlenir, bunun için iOS 27 gerekir.",
    "IP address": "IP adresi",
    "Their iPhone runs iOS %@. From iOS 26.4 on, iLoader X can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "Diğer iPhone iOS %@ kullanıyor. iOS 26.4'ten itibaren iLoader X, diğer iPhone'un Wi-Fi üzerinden verdiği eşlemeyi kullanamaz, bu yüzden bilgisayarda yapılmış bir eşleme dosyası gerekir.",
    "Open iLoader X. Its pairing file is already in place.":
        "iLoader X'ı aç. Eşleme dosyası zaten yerinde.",
    "Open iLoader X and import a pairing file made on a computer.":
        "iLoader X'ı aç ve bilgisayarda yapılmış bir eşleme dosyasını içe aktar.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ bu iPhone'un zaten sahip olduğu bir adres. Side by Side başkasının iPhone'una yükler, o yüzden onunkini kullan. Buna yüklemek için Yükle sekmesini kullan.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "Diğer iPhone iOS %@ kullanıyor. iOS 26.4'ten itibaren %@, diğer iPhone'un Wi-Fi üzerinden verdiği eşlemeyi kullanamaz. iOS 27 bunun yerine kendi Ayarlar'ından eşlenir ve bu çalışır: diğer iPhone'u güncelle, sonra yeniden dene ve IP'si sorulduğunda Hayır'ı seç.",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "%@ adresine ulaşılamadı: %@",
    "%@ answered HTTP %d":
        "%@ HTTP %d yanıtı verdi",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "%@ uygulama listesi okunamadı (%@). Bu ağdaki bir şey onu değiştirmiş olabilir.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "Gelen %@, %@ listesindeki dosya değil, bu yüzden yüklenmedi. Daha sonra yeniden dene.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ listesinde %@ için iOS %@ ile uyumlu bir sürüm yok.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "AltStore'u Ana Ekran'dan aç ve Apple ID'nle giriş yap.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "Bilgisayarsız uygulama yüklemek ve yenilemek için AltStore'un Ayarlar'ında “Set up Remote AltServer”a dokun. Eşleme dosyası zaten yerinde, bu yüzden kurulum eşleme adımını atlar.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "Bilgisayarsız uygulama yüklemek ve yenilemek için AltStore'un Ayarlar'ında “Set up Remote AltServer”a dokun ve adımları izle.",
    "Open AltStore and sign in with the same Apple ID.":
        "AltStore'u aç ve aynı Apple ID ile giriş yap.",

    // MARK: - Developer team

    "Free · %@": "Ücretsiz · %@",
    "Paid · %@": "Ücretli · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "Bu Apple Hesabı %d geliştirici ekibinde. İmzalayacak ekibi seç.",
    "Which Team?": "Hangi ekip?",
    "Signed this copy of iLoader X": "Bu iLoader X kopyasını imzaladı",
    "A free team's apps last 7 days; a paid team's last a year.":
        "Ücretsiz bir ekibin uygulamaları 7 gün, ücretli bir ekibinkiler bir yıl geçerlidir.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "Başka bir ekiple yüklenen uygulama değiştirilmez: onu bu ekiple imzalamak ikinci bir kopya yükler.",
    "iLoader X remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "iLoader X bu Apple kimliği için seçimi hatırlar. Yeniden seçmek için Ayarlar › Hesap'ı aç, Apple kimliğinde sola kaydır ve Ekip'e dokun.",
    "No developer team was picked, so the sign-in stopped.":
        "Hiçbir geliştirici ekibi seçilmedi, bu yüzden oturum açma durduruldu.",
    "Your Apple Account is on more than one developer team. Open iLoader X and pick the one that signs.":
        "Apple Hesabın birden fazla geliştirici ekibinde. iLoader X'ı aç ve imzalayacak ekibi seç.",
    "Pick the team again?": "Ekip yeniden seçilsin mi?",
    "Pick Again": "Yeniden seç",
    "The next sign-in with “%@” asks which developer team signs.":
        "“%@” ile bir sonraki oturum açmada hangi geliştirici ekibinin imzalayacağı sorulur.",
    "iLoader X is a fork of it, with its own name, bundle ID and icon.":
        "iLoader X bunun bir çatalıdır; kendi adı, paket kimliği ve simgesi vardır.",
    "App Icon":
        "Uygulama Simgesi",
    "Couldn't change the icon: %@":
        "Simge değiştirilemedi: %@",
    "Each icon has Dark and Tinted versions, which iOS uses with the Home Screen's appearance.":
        "Her simgenin Koyu ve Renklendirilmiş sürümleri vardır; iOS bunları Ana Ekran görünümüne göre kullanır.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: iLoader X has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into iLoader X first.":
        "%@ yenilenemiyor: iLoader X'da onu yeniden imzalayacak IPA yok. Onu yükleyen uygulamada yenile ya da önce .ipa dosyasını iLoader X'a aktar.",
    "%@ is installed.":
        "%@ yüklendi.",
    "Apple is asking you to finish signing in. Continue in iLoader X to answer it.":
        "Apple oturum açmayı bitirmeni istiyor. Yanıtlamak için iLoader X'da devam et.",
    "LocalDevVPN is connected.":
        "LocalDevVPN bağlı.",
    "LocalDevVPN isn't connected. Continue in iLoader X to connect it.":
        "LocalDevVPN bağlı değil. Bağlamak için iLoader X'da devam et.",
    "No route is playing.":
        "Oynatılan bir rota yok.",
    "Open iLoader X and accept its terms first.":
        "Önce iLoader X'ı aç ve koşullarını kabul et.",
    "Hand over iLoader X's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "iLoader X'ın eşleme dosyası verilsin mi? Onu elinde tutan kişi bu iPhone'a uygulama yükleyebilir, verilerini okuyabilir ve hata ayıklayabilir. Yalnızca gideceği yere güveniyorsan devam et.",
    "Pick where the route starts, or set a location first.":
        "Rotanın nereden başlayacağını seç ya da önce bir konum ayarla.",
    "Route started: %@, about %@.":
        "Rota başladı: %@, yaklaşık %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "Bu yerin koordinatları yok. Haritada seç ya da adresini yaz.",
    "The install didn't start. Open iLoader X to see why.":
        "Yükleme başlamadı. Nedenini görmek için iLoader X'ı aç.",

    // MARK: - Sources

    "Suggested":
        "Önerilen",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "Bir SideStore veya AltStore kaynağının ya da bir .json kaynak dosyasının bağlantısını yapıştırın. Uygulamaları, güncellemeleri ve sürüm notları burada görünür.",

    "Sources":
        "Kaynaklar",
    "Add a source":
        "Kaynak ekle",
    "Add":
        "Ekle",
    "Apps":
        "Uygulamalar",
    "Updates":
        "Güncellemeler",
    "Update":
        "Güncelle",
    "Your sources":
        "Kaynaklarınız",
    "Check for updates":
        "Güncellemeleri denetle",
    "Copy link":
        "Bağlantıyı kopyala",
    "Source options":
        "Kaynak seçenekleri",
    "Loading…":
        "Yükleniyor…",
    "What's new":
        "Yenilikler",
    "Version history":
        "Sürüm geçmişi",
    "This version has no release notes.":
        "Bu sürümün sürüm notu yok.",
    "%d update":
        "%d güncelleme",
    "%d updates":
        "%d güncelleme",
    "%d source":
        "%d kaynak",
    "%d sources":
        "%d kaynak",
    "Update to %@":
        "%@ sürümüne güncelle",
    "Install %@ %@?":
        "%@ %@ yüklensin mi?",
    "Version %@ · from %@":
        "Sürüm %@ · kaynak: %@",
    "%@ installed · %@ available":
        "%@ yüklü · %@ mevcut",
    "%@ installed · up to date":
        "%@ yüklü · güncel",
    "That source is already added.":
        "Bu kaynak zaten eklendi.",
    "The source answered with HTTP %d.":
        "Kaynak HTTP %d ile yanıt verdi.",
    "Couldn't reach the source: %@":
        "Kaynağa ulaşılamadı: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "Bu bir kaynak bağlantısı değil. Kaynağın https:// adresinin tamamını yapıştırın.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "Bu bağlantı bir kaynak döndürmedi. Kaynağın JSON dosyasının kendisi olmalı.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "IPA'yı kaynaktan indirir, ardından Apple Kimliğinizle imzalayıp yükler; özel bir .ipa gibi.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "Bu sürüm en yenisinden daha eski. Bu iPhone'daki kopyanın üzerine yüklenir ve daha yeni bir sürümün kaydettiği verileri açamayabilir.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "Bu sürüm, bu iPhone'daki sürümden (%@) daha eski. Üzerine yüklendiğinde, daha yeni sürümün kaydettiği verileri açamayabilir.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so iLoader X let go of it. JIT stays on until it quits.":
        "%@ istediği JIT belleğini aldı, bu yüzden iLoader X ondan ayrıldı. JIT, uygulama kapanana kadar açık kalır.",
    "%@ of JIT memory prepared": "%@ JIT belleği hazırlandı",
    "%d app can use JIT": "%d uygulama JIT kullanabilir",
    "%d apps can use JIT": "%d uygulama JIT kullanabilir",
    "Search by name or bundle ID": "Ada veya paket kimliğine göre ara",
    "Attach and detach": "Bağlan ve ayrıl",
    "Attaching the debugger": "Hata ayıklayıcı bağlanıyor",
    "Auto: %@": "Otomatik: %@",
    "Connecting to this iPhone's debugger": "Bu iPhone'un hata ayıklayıcısına bağlanılıyor",
    "Couldn't open %@ under the debugger: %@": "%@ hata ayıklayıcıyla açılamadı: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "Bu iPhone'un hata ayıklayıcısına ulaşılamadı: %@",
    "Enable JIT": "JIT'i etkinleştir",
    "JIT is on for %@ until it quits.": "%@ için JIT, uygulama kapanana kadar açık.",
    "JIT is on. iLoader X stays attached while %@ runs: keep iLoader X in the background, since closing it ends JIT.":
        "JIT açık. %@ çalışırken iLoader X bağlı kalır: iLoader X'ı arka planda bırak, çünkü kapatmak JIT'i sonlandırır.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "JIT için Geliştirici Modu gerekir. Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'ndan aç ve yeniden başlatmadan sonra onayla.",
    "JIT on for %@": "%@ için JIT açık",
    "Legacy": "Eski",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or iLoader X, which sign apps that way, then load the apps again.":
        "Bu iPhone'da geliştirme için imzalanmış bir uygulama yok, oysa hata ayıklayıcı buna ihtiyaç duyar. Uygulamayı bu şekilde imzalayan SideStore veya iLoader X ile yükle, ardından uygulamaları yeniden yükle.",
    "No apps can use JIT": "JIT kullanabilen uygulama yok",
    "Opening %@": "%@ açılıyor",
    "Quit %@": "%@ uygulamasından çık",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or iLoader X, which sign apps so a debugger can attach.":
        "Hata ayıklayıcı %@ uygulamasına bağlanamadı (%@). Uygulamaları hata ayıklayıcının bağlanabileceği şekilde imzalayan SideStore veya iLoader X ile onu yeniden yükle.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "Hata ayıklayıcı %@ ile bağlantıyı kaybetti (%@). Onu yeniden JIT ile aç.",
    "Universal": "Evrensel",
    "The a-Shell and rootshell engine of siboot X, which installs iLoader X with no computer.":
        "iLoader X'i bilgisayarsız yükleyen siboot X'in a-Shell ve rootshell motoru.",
    "For BariStore, the a-Shell and rootshell engine siboot X is built on.":
        "siboot X'in üzerine kurulduğu a-Shell ve rootshell motoru BariStore için.",
    "The a-Shell and rootshell engine siboot X installs iLoader X with. By barismd, MIT.":
        "siboot X'in iLoader X'i yüklerken kullandığı a-Shell ve rootshell motoru. barismd tarafından, MIT.",
    "The certificate siboot X left couldn't be opened: its password belongs to an earlier install. Nothing was changed. To sign with the same certificate, install iLoader X again with siboot X, or export its certificate there and import it in Tools › Certificates.":
        "siboot X'in bıraktığı sertifika açılamadı: parolası önceki bir yüklemeye ait. Hiçbir şey değiştirilmedi. Aynı sertifikayla imzalamak için iLoader X'i siboot X ile yeniden yükleyin ya da sertifikayı orada dışa aktarıp Araçlar › Sertifikalar'da içe aktarın.",
    "For SideInstaller, the base iLoader X is built on.":
        "iLoader X'in üzerine kurulduğu SideInstaller için.",
    "The app iLoader X is a fork of: pairing, signing and installing on the device. By FrizzleM, SideInstaller License.":
        "iLoader X'in çatallandığı uygulama: cihazda eşleştirme, imzalama ve yükleme. FrizzleM tarafından, SideInstaller License.",
    "Export for BariStore":
        "BariStore için dışa aktar",
    "For BariStore, type a password and tap Export for BariStore: it imports only that format (Options › Apple ID › Certificates › Import).":
        "BariStore için bir parola girin ve BariStore için dışa aktar'a dokunun: yalnızca bu biçimi içe aktarır (Options › Apple ID › Certificates › Import).",
    "Import a certificate":
        "Sertifika içe aktar",
    "Import a certificate (.p12)":
        "Sertifika içe aktar (.p12)",
    "Signing with BariStore or another app on this Apple ID? Import its certificate (.p12): iLoader X signs with it too, so on a free Apple ID none of them has to revoke the other's. In BariStore: Options › Apple ID › Certificates › Export.":
        "Bu Apple Kimliğinde BariStore veya başka bir uygulamayla da mı imzalıyorsunuz? Onun sertifikasını (.p12) içe aktarın: iLoader X de onunla imzalar, böylece ücretsiz Apple Kimliğinde hiçbiri diğerininkini iptal etmek zorunda kalmaz. BariStore'da: Options › Apple ID › Certificates › Export.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (BariStore or the app it came from may be signed in with a different one). Nothing was changed.":
        "Bu sertifika bu Apple Kimliğine ait değil: iptal edilmiş ya da başka bir Apple Kimliğine ait (BariStore veya geldiği uygulama farklı bir hesap kullanıyor olabilir). Hiçbir şey değiştirilmedi.",
    "That file isn't a certificate (.p12) iLoader X can read.":
        "Bu dosya iLoader X'in okuyabileceği bir sertifika (.p12) değil.",
    "“%@”: iLoader X signs with this certificate from now on, once Apple lists it for this Apple ID, and nothing is revoked. Type the password it was exported with (BariStore shows it after its export).":
        "“%@”: Apple bu sertifikayı bu Apple Kimliği için listeler listelemez iLoader X artık onunla imzalar ve hiçbir şey iptal edilmez. Dışa aktarılırken kullanılan parolayı girin (BariStore dışa aktarmadan sonra gösterir).",

    // MARK: - Mobile Data Mode (beta)

    "Next, iLoader X signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "Sırada iLoader X'ın Apple'da oturum açması, uygulamayı indirmesi ve Apple'a imzalatması var; bunun için internet gerekir.",
    "Next, iLoader X signs in to Apple, which needs the internet.":
        "Sırada iLoader X'ın Apple'da oturum açması var; bunun için internet gerekir.",
    "Next, Apple signs the app, which needs the internet.":
        "Sırada Apple'ın uygulamayı imzalaması var; bunun için internet gerekir.",
    "Next, iLoader X downloads the developer disk image, which needs the internet.":
        "Sırada iLoader X'ın geliştirici disk görüntüsünü indirmesi var; bunun için internet gerekir.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "Sırada Apple'ın geliştirici disk görüntüsünü bu iPhone için imzalaması var; bunun için internet gerekir.",
    "Try Mobile Data Mode?":
        "Mobil Veri Modu denensin mi?",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while iLoader X connects, and off again when iLoader X needs the internet. iLoader X tells you when.":
        "Mobil Veri Modu bunu Uçak Modu ile aşar: iLoader X bağlanırken Uçak Modu'nu açarsın, iLoader X'ın internete ihtiyacı olunca yeniden kapatırsın. Ne zaman olduğunu iLoader X söyler.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wi-Fi kararlı yoldur ve daha güvenlidir. Onu kullanmak için Wi-Fi'ı aç ve yeniden dene.",
    "Try Mobile Data Mode":
        "Mobil Veri Modu'nu dene",
    "Use Wi-Fi Instead":
        "Wi-Fi kullan",
    "Turn on Airplane Mode":
        "Uçak Modu'nu aç",
    "The connection iLoader X kept has closed, so it needs a new one.":
        "iLoader X'ın açık tuttuğu bağlantı kapandı, bu yüzden yeni bir bağlantı gerekiyor.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "Denetim Merkezi'ni aç: ekranın sağ üst köşesinden aşağı kaydır.",
    "Come back to iLoader X. It carries on by itself.":
        "iLoader X'a geri dön. Kendiliğinden devam eder.",
    "Then pair this iPhone with iLoader X in Settings, as usual.":
        "Ardından bu iPhone'u her zamanki gibi Ayarlar'da iLoader X ile eşle.",
    "Connecting in Airplane Mode":
        "Uçak Modu'nda bağlanıyor",
    "Keep Airplane Mode on until iLoader X asks you to turn it off.":
        "iLoader X kapatmanı isteyene kadar Uçak Modu'nu açık tut.",
    "Turn off Airplane Mode":
        "Uçak Modu'nu kapat",
    "iLoader X is connected, and keeps its connection once mobile data is back.":
        "iLoader X bağlandı ve mobil veri geri geldiğinde de bağlantısını korur.",
    "Open Control Center again.":
        "Denetim Merkezi'ni yeniden aç.",
    "Tap Airplane Mode to turn it off.":
        "Kapatmak için Uçak Modu'na dokun.",
    "Come back to iLoader X. It carries on once mobile data is back.":
        "iLoader X'a geri dön. Mobil veri gelince devam eder.",
    "You can turn off Airplane Mode":
        "Uçak Modu'nu kapatabilirsin",
    "iLoader X is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "iLoader X'ın şimdilik Uçak Modu'na ihtiyacı kalmadı ve sonraki işlerin için bağlantısını koruyor. Uçak Modu'nu istediğin zaman kapat.",
    "Waiting for Airplane Mode…":
        "Uçak Modu bekleniyor…",
    "Waiting for mobile data…":
        "Mobil veri bekleniyor…",
    "This iPhone is on mobile data. Continue in iLoader X to use Mobile Data Mode.":
        "Bu iPhone mobil veri kullanıyor. Mobil Veri Modu'nu kullanmak için iLoader X'da devam et.",
    "Mobile data":
        "Mobil veri",
    "Mobile Data Mode":
        "Mobil Veri Modu",

    // MARK: - Filled in by iLoader X

    // My apps: the apps iLoader X installed.
    "My apps":
        "Uygulamalarım",
    "No apps yet":
        "Henüz uygulama yok",
    "Apps iLoader X installs show up here, with how long they have left.":
        "iLoader X'ın yüklediği uygulamalar kalan süreleriyle birlikte burada görünür.",
    "Apps on a free Apple ID last seven days. Refreshing one starts its seven days again.":
        "Ücretsiz bir Apple kimliğindeki uygulamalar yedi gün çalışır. Birini yenilemek yedi gününü yeniden başlatır.",
    "Its IPA is gone. Install it again to refresh it.":
        "IPA'sı artık yok. Yenilemek için yeniden yükleyin.",
    // Settings › Icons
    "Icons":
        "Simgeler",
    // Settings › Appearance
    "Appearance":
        "Görünüm",
    "System":
        "Sistem",
    "Light":
        "Açık",
    "Dark":
        "Koyu",
    "Black background":
        "Siyah arka plan",
    "Dark mode on pure black, for OLED screens.":
        "OLED ekranlar için koyu mod saf siyah üzerinde.",

    // MARK: - Tools › Pairing › This iPhone; My apps › App IDs

    "Model":
        "Model",
    "Not paired yet.":
        "Henüz eşleştirilmedi.",
    "App IDs":
        "App ID'ler",
    "Extension":
        "Uzantı",
    "Under %@":
        "%@ altında",
    "Each app you install, and each extension it keeps, takes an App ID.":
        "Yüklediğiniz her uygulama ve tuttuğu her uzantı bir App ID kullanır.",
    "%1$d of %2$d left":
        "%2$d içinden %1$d kaldı",
    "No App IDs yet.":
        "Henüz App ID yok.",
    "Each app and each of its extensions needs one. They free up 7 days after they were made.":
        "Her uygulama ve her uzantısı için bir tane gerekir. Oluşturulduktan 7 gün sonra serbest kalırlar.",
    "Each app and each of its extensions needs one.":
        "Her uygulama ve her uzantısı için bir tane gerekir.",
    "Not on this iPhone":
        "Bu iPhone'da değil",
    "until %@":
        "%@ tarihine kadar",
    "Reading the App IDs":
        "App ID'ler okunuyor",
    "Load App IDs":
        "App ID'leri yükle",
    "Turn on Loopback": "Loopback'i aç",
    "Set up Loopback": "Loopback'i kur",
    "Loopback is off": "Loopback kapalı",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, iLoader X's Settings show how, under Backup connection.":
        "Loopback açık değil. WireGuard'da aç, sonra yeniden dene. Henüz kurmadıysan iLoader X'ın Ayarlar'ında, Yedek bağlantı altında nasıl yapılacağı gösterilir.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only iLoader X's connection, not your internet traffic.":
        "Loopback, ücretsiz WireGuard uygulamasında açtığın bir VPN'dir. Bu iPhone'da kalır ve internet trafiğini değil, yalnızca iLoader X'ın bağlantısını taşır.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one, when they come through Loopback. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "Bu iPhone bağlantıyı açılır açılmaz kesti. iOS 26.4'ten itibaren, bunun gibi lockdown eşleme dosyaları Loopback üzerinden geldiğinde bunu yapar. Bunun yerine bu iPhone'u kendisiyle eşle: Araçlar › Eşleme altında “Yeniden oluştur”a dokun ya da önce eşlemeyi yapan Yükle'ye dokun.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, when they come through Loopback, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "Bu iPhone bağlantı açılır açılmaz kesti. iOS 26.4'ten beri Loopback üzerinden gelen lockdown eşleme dosyalarında (bunun gibi) bunu yapar; aynı türden yenisi yardımcı olmaz. Uzaktan eşleme dosyası hâlâ çalışır: bilgisayarda idevice_pair'i aç, “Remote pairing” seç, “Create” sonra “Save to file…”e tıkla ve dosyayı “Eşleme dosyası” altında içe aktar.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "Bu iPhone mobil veri kullanıyor ve iOS bu durumda eşleme bağlantı noktasını kapalı tutuyor, bu yüzden %@:%d bağlantıyı reddetti. Wi-Fi'a bağlan, sonra yeniden dene: WireGuard Uçak Modu'nda durur, bu yüzden mobil veride bağlantıyı geri döndüremez.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Turn on Airplane Mode, keep Loopback connected, then try again.":
        "Bu iPhone mobil veri kullanıyor ve iOS bu durumda eşleme bağlantı noktasını kapalı tutuyor, bu yüzden %@:%d bağlantıyı reddetti. Uçak Modu'nu aç, Loopback'i bağlı tut, sonra yeniden dene.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "%@:%d adresindeki bir şey bağlantıyı kabul etti ama bu iPhone'un eşleme bağlantı noktası gibi yanıt vermedi, başka hiçbir bağlantı noktası da öyle yanıt vermedi. Açık olan VPN'in Loopback olduğunu ve Geliştirici Modu'nun açık olduğunu (Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu) denetle, sonra yeniden dene. Yine olmazsa iPhone'u yeniden başlat.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one when they come through Loopback. See the steps above.":
        "Bu iPhone bağlantıyı kesti: iOS 26.4'ten itibaren, bunun gibi lockdown eşleme dosyaları Loopback üzerinden geldiğinde bunu yapar. Yukarıdaki adımlara bak.",
    "Get WireGuard from the App Store.": "App Store'dan WireGuard'ı indir.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "Orada Loopback'i aç. Sonra buraya dön — bu otomatik devam eder.",
    "Close the other app": "Diğer uygulamayı kapat",
    "WireGuard is on, but another app answers it (SideStore or siboot X), so iLoader X can't.":
        "WireGuard açık ama ona başka bir uygulama (SideStore ya da siboot X) yanıt veriyor, bu yüzden iLoader X veremiyor.",
    "Swipe that app away in the App Switcher.":
        "Uygulama değiştiricide o uygulamayı yukarı kaydırarak kapat.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "Varsayılan 10.7.0.1 değerine geri al: tünelin öbür ucu; Loopback onu bu iPhone'a geri verir. Tünelin kendi ucu, VPN uygulamasının bu iPhone'un adresi olarak gösterdiği adrestir.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "GitHub'a bir VPN veya proxy uygulamasıyla ulaşıyorsan Loopback'i kapat ve onu aç: iOS aynı anda yalnızca bir VPN çalıştırır.",
    "Turn Loopback back on, then tap Install.": "Loopback'i yeniden aç, sonra Yükle'ye dokun.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on lockdown ones, like jitterbugpair's, when they come through Loopback.":
        "iOS 26.4'ten itibaren uzaktan eşleme dosyası olmalı: bu iPhone, jitterbugpair'inki gibi lockdown dosyaları Loopback üzerinden geldiğinde bağlantıyı keser.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on those when they come through Loopback, so it can't connect, and a new one of the same kind won't either.":
        "İçe aktardığın eşleme dosyası bir lockdown dosyası. iOS 26.4'ten beri bu iPhone, Loopback üzerinden gelen bu tür dosyalarda bağlantıyı keser; bağlanamaz ve aynı türden yenisi de işe yaramaz.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. iLoader X gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "Madeira bundan sonra kendi imzasını yeniler; açıkken ve Loopback bağlıyken. iLoader X bunun için bir oturum verdi: Apple'ın geliştirici hizmeti için jeton, parolan değil. Madeira Ayarlar › İmzalama altında bunu unutabilir.",
    "WireGuard is on, but another app answers it (SideStore or siboot X), so iLoader X can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard açık ama ona başka bir uygulama (SideStore ya da siboot X) yanıt veriyor, bu yüzden iLoader X veremiyor. O uygulamayı kapat: uygulama değiştiricide yukarı kaydır. Sonra yeniden dene.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "Loopback.conf'u paylaş'a dokun, WireGuard'ı seç ve VPN yapılandırmasına izin ver.",
    "Turn on Loopback in WireGuard, then come back here.":
        "WireGuard'da Loopback'i aç, sonra buraya dön.",
    "Share Loopback.conf": "Loopback.conf'u paylaş",
    "WireGuard works only while iLoader X is open, and stops in Airplane Mode, so Mobile Data Mode can't use it.":
        "WireGuard yalnızca iLoader X açıkken çalışır ve Uçak Modu'nda durur, bu yüzden Mobil Veri Modu onu kullanamaz.",
    "Still have LocalDevVPN? Connecting it works too.":
        "LocalDevVPN hâlâ sende mi? Onu bağlamak da işe yarar.",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from Loopback then. Join Wi-Fi: WireGuard stops in Airplane Mode, so Mobile Data Mode can't use it.":
        "Bu iPhone Wi-Fi yerine mobil veri kullanıyor ve iOS bu durumda Loopback'ten gelen yeni bağlantıları kabul etmiyor. Wi-Fi'a bağlan: WireGuard Uçak Modu'nda durur, bu yüzden Mobil Veri Modu onu kullanamaz.",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from Loopback then.":
        "Bu iPhone Wi-Fi yerine mobil veri kullanıyor ve iOS bu durumda Loopback'ten gelen yeni bağlantıları kabul etmiyor.",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and Loopback connected.":
        "Açmak için Uçak Modu'na dokun. Wi-Fi'ı kapalı, Loopback'i bağlı bırak.",
    "Airplane Mode is on, but Loopback isn't connected. Turn it on again.":
        "Uçak Modu açık ama Loopback bağlı değil. Yeniden aç.",
    "Loopback app": "Loopback uygulaması",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN açılmadı, yani yüklü değil. App Store'dan kaldırıldı: bunun yerine WireGuard'da Loopback'i kullan.",
    "Off": "Kapalı",
    "On": "Açık",
    "On · %@": "Açık · %@",
    "Loopback isn't on. Turn it on before this action runs: in Shortcuts, Set VPN can turn on WireGuard's Loopback.":
        "Loopback açık değil. Bu eylem çalışmadan önce aç: Kestirmeler'deki VPN eylemi WireGuard'ın Loopback'ini açabilir.",
    "Needs Loopback on their iPhone": "Onların iPhone'unda Loopback gerekir",
    "Get WireGuard from the App Store: iLoader X works through Loopback, and shows how to turn it on.":
        "App Store'dan WireGuard'ı indir: iLoader X Loopback üzerinden çalışır ve onu nasıl açacağını gösterir.",
    "Get WireGuard from the App Store and add Loopback from iamgasgass.github.io/iLoaderX/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "App Store'dan WireGuard'ı indir ve iamgasgass.github.io/iLoaderX/loopback'ten Loopback'i ekle. SideStore'un ayarlarında EMProxy (WireGuard) Server'ı aç: SideStore onun üzerinden çalışır.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "%@ uygulamasını özelleştir",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "İmzalanmadan önce adını, simgesini veya kimliğini değiştir, tweak enjekte et ya da yetki ekle.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "Yüklemeler ve yenilemeler değişikliklerinle imzalanır. Yayımlandığı hâline dönmek için aç ve Sıfırla'ya dokun.",
    "%@ has no room left for another library to load.":
        "%@ içinde yüklenecek başka bir kütüphane için yer kalmadı.",
    "%@ has no tweak library in it.": "%@ içinde tweak kütüphanesi yok.",
    "%@ isn't a .deb, .dylib or .framework.": "%@ bir .deb, .dylib veya .framework değil.",
    "%@ isn't a list of entitlements.": "%@ bir yetki listesi değil.",
    "%@ isn't built for this iPhone (arm64).": "%@ bu iPhone (arm64) için derlenmemiş.",
    "%d items": "%d öğe",
    "1 item": "1 öğe",
    "%d keys": "%d anahtar",
    "1 key": "1 anahtar",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "Bir .deb, .dylib veya .framework. İçindeki kütüphaneler uygulamaya kopyalanır ve uygulama açılırken yüklenir. Substrate ile hook yapan tweak'lere ElleKit eklenir; jailbreak'siz bir iPhone'da ElleKit yalnızca birkaç fonksiyona hook yapabilir.",
    "Add a tweak": "Tweak ekle",
    "Brings %d more libraries": "%d kütüphane daha getiriyor",
    "Brings 1 more library": "1 kütüphane daha getiriyor",
    "Changed": "Değiştirildi",
    "Choose an entitlements file": "Yetki dosyası seç",
    "Choose another file": "Başka bir dosya seç",
    "Couldn't unpack %@: %@": "%@ açılamadı: %@",
    "From a file": "Dosyadan",
    "Hooks with Substrate, so ElleKit is added":
        "Substrate ile hook yapıyor, bu yüzden ElleKit ekleniyor",
    "In this file": "Bu dosyada",
    "Inject into extensions too": "Uzantılara da enjekte et",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "Dosyadaki yetkiler, hazırlama profilinin verdiklerinin üzerine imzalanır ve aynı adı taşıyanların yerini alır. App ID ve ekip her zaman profilden gelir. Profilin izin vermediği bir yetki uygulamanın yüklenmesini engeller; ücretsiz bir Apple Kimliği çok azına izin verir.",
    "Loads %@": "%@ yükler",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "%@ gerekiyor ama buradaki hiçbir tweak bunu eklemiyor, bu yüzden uygulama açılmayabilir.",
    "Reading…": "Okunuyor…",
    "iLoader X's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "iLoader X'ın ElleKit kopyası eksik, bu yüzden Substrate gerektiren bir tweak eklenemiyor.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "Özelleştirdiğin hâliyle Apple Kimliği ile imzalanır, eşleştirme dosyası olmadan.",
    "Tweaks": "Tweak'ler",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "Widget'lar, paylaşım menüleri ve uygulamanın diğer uzantıları da tweak'leri yükler.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d / %d",
    "%d system libraries aren't shown.": "%d sistem kitaplığı gösterilmiyor.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "Yeni bir tanımlayıcı, uygulamanın kendi verileriyle ayrı bir kopyasını yükler ve Apple kimliğinin App ID'lerinden birini kullanır.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "Yeni ad, uygulamanın çevrilmiş adlarının da üzerine yazılır; Ana Ekran önce onları gösterir.",
    "Alternate icons": "Alternatif simgeler",
    "App features": "Uygulama özellikleri",
    "Change icon": "Simgeyi değiştir",
    "Choose from Files": "Dosyalar'dan seç",
    "Choose from Photos": "Fotoğraflar'dan seç",
    "Couldn't change %@ before signing: %@": "%@ imzalamadan önce değiştirilemedi: %@",
    "Couldn't save the changes": "Değişiklikler kaydedilemedi",
    "Couldn't unpack %@ to change it: %@": "%@ değiştirmek için açılamadı: %@",
    "Customization": "Özelleştirme",
    "Customize": "Özelleştir",
    "Default": "Varsayılan",
    "Default (%@)": "Varsayılan (%@)",
    "Document browser": "Belge tarayıcısı",
    "Existing dylibs": "Mevcut dylib'ler",
    "Experiments": "Deneysel",
    "Frameworks": "Framework'ler",
    "Frameworks & PlugIns": "Framework'ler ve PlugIn'ler",
    "Game Mode": "Oyun Modu",
    "General": "Genel",
    "Hidden": "Gizli",
    "Identifier": "Tanımlayıcı",
    "Install as it is": "Olduğu gibi yükle",
    "Lasts 7 days": "7 gün geçerli",
    "Lasts a year": "Bir yıl geçerli",
    "Links meant for the app stop opening it.": "Uygulamaya giden bağlantılar artık onu açmaz.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "En düşük iOS",
    "Modify": "Değiştir",
    "No Apple ID": "Apple kimliği yok",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "Kapalı, iOS 26 öncesi görünümü korur. Açık, uygulamanın iOS 26 SDK'sını bildirmesini sağlar, böylece iOS onu Liquid Glass ile çizer; her uygulama bunu kaldıramaz.",
    "PlugIns": "PlugIn'ler",
    "ProMotion (120 Hz)": "ProMotion (120 Hz)",
    "Properties": "Özellikler",
    "Removal": "Kaldırma",
    "Remove URL schemes": "URL şemalarını kaldır",
    "Rename translations too": "Çevirileri de yeniden adlandır",
    "Reset": "Sıfırla",
    "Show its files in Files": "Dosyalarını Dosyalar'da göster",
    "iLoader X can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "iLoader X bu IPA'daki uygulamayı okuyamıyor, bu yüzden değiştirilecek bir şey yok. Yine de olduğu gibi yüklemeyi deneyebilir.",
    "Signing": "İmzalama",
    "Signing adds your team ID to the end, as with every app iLoader X installs.":
        "İmzalama, iLoader X'ın yüklediği her uygulamada olduğu gibi sona ekip kimliğini ekler.",
    "Signing adds your team ID, so it installs as %@.":
        "İmzalama ekip kimliğini ekler, bu yüzden %@ olarak yüklenir.",
    "The app has no Info.plist to change.": "Uygulamada değiştirilecek bir Info.plist yok.",
    "The app loads nothing of its own.": "Uygulama kendine ait hiçbir şey yüklemiyor.",
    "This app has no frameworks or extensions.": "Bu uygulamada framework ya da uzantı yok.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "Birini kapatırsan uygulama onu artık yüklemez: enjekte edilmiş bir tweak böyle çıkarılır. Uygulamanın ihtiyaç duyduğu birini kapatmak açılmasını engeller.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "Birini kapatırsan uygulamanın dışında kalır. Widget'lar, paylaşım menüleri ve diğer uzantılar sorunsuz çıkarılabilir; uygulama ihtiyaç duyduğu bir framework olmadan açılmaz.",
    "Unknown": "Bilinmiyor",
    "Use the app's own icon": "Uygulamanın kendi simgesini kullan",
    "Use the app's own: %@": "Orijinalini kullan: %@",
    "iPad full screen": "iPad'de tam ekran",

    // MARK: - Tools › Profiles, Tools › Devices, install links to LiveContainer

    "%@ is at %@ now.": "%@ artık %@ adresinde.",
    "%@ is forgotten. Its own copy of the pairing stays on it until it's removed there: Settings › Privacy & Security › Developer Mode.":
        "%@ unutuldu. Eşlemenin kendi kopyası, oradan kaldırılana kadar onda kalır: Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu.",
    "%@ is this iPhone's own address. Type the other iPhone's: on it, Settings › Wi-Fi › ⓘ.":
        "%@ bu iPhone'un kendi adresi. Diğer iPhone'unkini yazın: onda Ayarlar › Wi-Fi › ⓘ.",
    "%@ isn't on this Wi-Fi: iLoader X looked for it and didn't find it. Unlock it, keep it on the same Wi-Fi as this iPhone, then try again. Or type its address in Tools › Devices.":
        "%@ bu Wi-Fi'da değil: iLoader X aradı ama bulamadı. Kilidini açın, bu iPhone ile aynı Wi-Fi'da tutun ve yeniden deneyin. Ya da adresini Araçlar › Aygıtlar'a yazın.",
    "%@'s pairing and the list of apps iLoader X installed on it go. The apps stay on it.":
        "%@ eşlemesi ve iLoader X'in ona yüklediği uygulamaların listesi silinir. Uygulamalar onda kalır.",
    "%d can go": "%d tanesi silinebilir",
    "%d days left": "%d gün kaldı",
    "%d profile(s)": "%d profil",
    "1 day left": "1 gün kaldı",
    "A refresh is running. Wait for it to finish, then try again.":
        "Bir yenileme sürüyor. Bitmesini bekleyin, sonra yeniden deneyin.",
    "Address": "Adres",
    "An install is running. Wait for it to finish, then try again.":
        "Bir yükleme sürüyor. Bitmesini bekleyin, sonra yeniden deneyin.",
    "Code": "Kod",
    "Devices": "Aygıtlar",
    "Enter its passcode if it asks, then type the code iLoader X shows here.":
        "İsterse parolasını girin, sonra iLoader X'in burada gösterdiği kodu yazın.",
    "Every provisioning profile on this iPhone, with the apps it covers. With a free Apple ID, the profiles of apps deleted long ago stay, one for each week's refresh, and expired ones stay too. Those can go; a wildcard profile stays while it's valid.":
        "Bu iPhone'daki her hazırlık profili ve kapsadığı uygulamalar. Ücretsiz bir Apple Kimliği ile uzun süre önce silinmiş uygulamaların profilleri her haftalık yenileme için bir tane olmak üzere kalır, süresi dolmuş olanlar da kalır. Bunlar silinebilir; wildcard profil geçerli olduğu sürece kalır.",
    "Forget": "Unut",
    "Forget this iPhone?": "Bu iPhone unutulsun mu?",
    "Install in LiveContainer?": "LiveContainer'a yüklensin mi?",
    "Installed by iLoader X": "iLoader X'in yükledikleri",
    "Its address": "Adresi",
    "Join Wi-Fi": "Wi-Fi'a bağlanın",
    "Join Wi-Fi first: other iPhones are found on the Wi-Fi this one is on.":
        "Önce Wi-Fi'a bağlanın: diğer iPhone'lar bu iPhone'un bağlı olduğu Wi-Fi'da aranır.",
    "Join Wi-Fi first: the other iPhone pairs over the Wi-Fi both are on.":
        "Önce Wi-Fi'a bağlanın: diğer iPhone, ikisinin de bağlı olduğu Wi-Fi üzerinden eşlenir.",
    "Join Wi-Fi: iLoader X reaches %@ over the Wi-Fi both iPhones are on.":
        "Wi-Fi'a bağlanın: iLoader X, %@ aygıtına iki iPhone'un da bağlı olduğu Wi-Fi üzerinden ulaşır.",
    "Keep both iPhones on the same Wi-Fi, and this one open on iLoader X.":
        "İki iPhone'u aynı Wi-Fi'da, bunu da iLoader X açık şekilde tutun.",
    "Knocking at %@": "%@ yoklanıyor",
    "LiveContainer on this iPhone will download this .ipa and install it inside itself, without signing it with your Apple ID. Only go ahead if you trust where the link came from.":
        "Bu iPhone'daki LiveContainer bu .ipa'yı indirip Apple Kimliğinizle imzalamadan kendi içine yükleyecek. Yalnızca bağlantının kaynağına güveniyorsanız devam edin.",
    "Load profiles": "Profilleri yükle",
    "Look on this Wi-Fi": "Bu Wi-Fi'da ara",
    "Looking on this Wi-Fi": "Bu Wi-Fi'da aranıyor",
    "No profile to remove.": "Kaldırılacak profil yok.",
    "No profiles": "Profil yok",
    "No “Pair with iLoader X” after a minute? Import a pairing file instead, made by LL Pair: Developer Mode, SideStore, StikDebug or a computer.":
        "Bir dakika sonra “iLoader X ile eşle” çıkmadı mı? Bunun yerine LL Pair: Developer Mode, SideStore, StikDebug veya bir bilgisayarla oluşturulmuş bir eşleme dosyası içe aktarın.",
    "None to remove": "Kaldırılacak yok",
    "Not known yet": "Henüz bilinmiyor",
    "Not read yet": "Henüz okunmadı",
    "Nothing answers at %@ right now. iLoader X keeps it as %@'s address, and looks for it on this Wi-Fi when it doesn't answer.":
        "Şu an %@ adresinde yanıt veren yok. iLoader X bunu %@ adresi olarak saklar ve yanıt vermediğinde onu bu Wi-Fi'da arar.",
    "Nothing answers at %@. Is %@ on, unlocked and on this Wi-Fi? Type its address in Tools › Devices if it changed (Settings › Wi-Fi › ⓘ on it).":
        "%@ adresinde yanıt veren yok. %@ açık, kilidi açılmış ve bu Wi-Fi'da mı? Adresi değiştiyse Araçlar › Aygıtlar'a yazın (onda Ayarlar › Wi-Fi › ⓘ).",
    "On %@": "%@ üzerinde",
    "On %@, open Settings › Privacy & Security › Developer Mode.":
        "%@ üzerinde Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'nu açın.",
    "On this iPhone": "Bu iPhone'da",
    "Open in LiveContainer": "LiveContainer'da aç",
    "Other devices": "Diğer aygıtlar",
    "Pair %@ in its Settings": "%@ aygıtını Ayarlar'ından eşleyin",
    "Pair another iPhone": "Başka bir iPhone eşle",
    "Paired with %@. It's selected: the Install tab, My apps and the Tools work on it now.":
        "%@ ile eşlendi. Seçili: Yükle sekmesi, Uygulamalarım ve Araçlar artık onda çalışır.",
    "Pairing didn't finish: %@": "Eşleme tamamlanmadı: %@",
    "Profiles": "Profiller",
    "Reading its apps": "Uygulamaları okunuyor",
    "Reading the iPhone's profiles": "iPhone'un profilleri okunuyor",
    "Remove the unneeded": "Gereksizleri kaldır",
    "Remove the unneeded profiles?": "Gereksiz profiller kaldırılsın mı?",
    "Remove this profile?": "Bu profil kaldırılsın mı?",
    "Removed %d of %d profiles: %@": "%d/%d profil kaldırıldı: %@",
    "Removed %d profiles.": "%d profil kaldırıldı.",
    "Removed 1 profile.": "1 profil kaldırıldı.",
    "Removing profile %d of %d": "Profil kaldırılıyor: %d/%d",
    "Replaced": "Yenisiyle değişti",
    "Tap “Pair with %@” at the bottom.": "En alttaki “%@ ile eşle”ye dokunun.",
    "That iPhone isn't in Tools › Devices any more.": "O iPhone artık Araçlar › Aygıtlar'da değil.",
    "The expired ones, those no app uses and those a newer one replaced go. Every app keeps the profile it opens with.":
        "Süresi dolmuş olanlar, hiçbir uygulamanın kullanmadıkları ve yenisiyle değişenler silinir. Her uygulama açıldığı profili korur.",
    "The iPhone listed no apps, so iLoader X can't tell which profiles they use.":
        "iPhone hiç uygulama listelemedi, bu yüzden iLoader X hangi profilleri kullandıklarını bilemiyor.",
    "The iPhone that paired didn't say which one it is (no UDID), so iLoader X can't keep it apart. Try again.":
        "Eşlenen iPhone hangisi olduğunu söylemedi (UDID yok), bu yüzden iLoader X onu ayırt edemiyor. Yeniden deneyin.",
    "The iPhone that paired is %@, not %@. Pair %@ from its own Settings.":
        "Eşlenen iPhone %@, %@ değil. %@ aygıtını kendi Ayarlar'ından eşleyin.",
    "The iPhone that paired was this one. Pair from the other iPhone's Settings. This iPhone is paired under Tools › Pairing.":
        "Eşlenen iPhone bu iPhone'du. Diğer iPhone'un Ayarlar'ından eşleyin. Bu iPhone, Araçlar › Eşleme'de eşlenir.",
    "This iPhone": "Bu iPhone",
    "This iPhone has no provisioning profiles.": "Bu iPhone'da hazırlık profili yok.",
    "To install on this iPhone instead, select This iPhone in Tools › Devices.":
        "Bunun yerine bu iPhone'a yüklemek için Araçlar › Aygıtlar'da Bu iPhone'u seçin.",
    "Unused": "Kullanılmıyor",
    "Waiting for the other iPhone": "Diğer iPhone bekleniyor",
    "Where iLoader X reaches %@ on this Wi-Fi. It's in Settings › Wi-Fi › ⓘ on it. iLoader X finds it again by itself when it changes, while both are on the same Wi-Fi.":
        "iLoader X'in bu Wi-Fi'da %@ aygıtına ulaştığı yer. Onda Ayarlar › Wi-Fi › ⓘ içinde bulunur. Değiştiğinde, ikisi aynı Wi-Fi'da olduğu sürece iLoader X onu kendiliğinden yeniden bulur.",
    "Wildcard": "Wildcard",
    "from pairing": "eşlemeden",
    "iLoader X doesn't know where %@ is. Type its address in Tools › Devices (Settings › Wi-Fi › ⓘ on it), or pair it again.":
        "iLoader X %@ aygıtının nerede olduğunu bilmiyor. Adresini Araçlar › Aygıtlar'a yazın (onda Ayarlar › Wi-Fi › ⓘ) ya da yeniden eşleyin.",
    "iLoader X has no pairing for %@ any more. Pair it again in Tools › Devices, or tap Install, which pairs it first.":
        "iLoader X'te artık %@ için eşleme yok. Araçlar › Aygıtlar'da yeniden eşleyin ya da önce eşleme yapan Yükle'ye dokunun.",
    "iLoader X has no pairing for that iPhone any more. Pair it again with Pair another iPhone.":
        "iLoader X'te artık o iPhone için eşleme yok. Başka bir iPhone eşle ile yeniden eşleyin.",
    "iLoader X is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or Side by Side. Finish that pairing, or close and reopen iLoader X, then try again.":
        "iLoader X, Yükle sekmesinden, Eşleme sayfasından ya da Side by Side'dan bir iPhone'un eşlenmesini zaten bekliyor. O eşlemeyi bitirin ya da iLoader X'i kapatıp yeniden açın, sonra yeniden deneyin.",
    "iLoader X reaches %@ over Wi-Fi, without Loopback: join the same Wi-Fi it's on.":
        "iLoader X %@ aygıtına Loopback olmadan Wi-Fi üzerinden ulaşır: onunla aynı Wi-Fi'a bağlanın.",
    "paired": "eşlendi",
    "the other iPhone": "diğer iPhone",
    "typed": "elle yazıldı",
    "“%@” goes from the iPhone. Nothing on it opens with this profile.":
        "“%@” iPhone'dan silinir. Onda bu profille açılan hiçbir şey yok.",
    "“%@” isn't an address on this Wi-Fi. It's four numbers with dots, like 192.168.1.20: on the other iPhone, Settings › Wi-Fi › ⓘ.":
        "“%@” bu Wi-Fi'da bir adres değil. 192.168.1.20 gibi noktalarla ayrılmış dört sayıdır: diğer iPhone'da Ayarlar › Wi-Fi › ⓘ.",

    // MARK: - Tools › Devices: JIT on another iPhone, pairing at an address

    "Connecting to %@'s debugger": "%@ hata ayıklayıcısına bağlanılıyor",
    "No app on %@ is signed for development, which a debugger needs. Install the app with iLoader X, which signs apps that way, then load the apps again.":
        "%@ üzerinde geliştirme için imzalanmış uygulama yok; hata ayıklayıcı bunu gerektirir. Uygulamayı, uygulamaları bu şekilde imzalayan iLoader X ile yükleyin, sonra uygulamaları yeniden yükleyin.",
    "Pair": "Eşle",
    "Pair at an address": "Bir adreste eşle",
    "The iPhone at %@ isn't %@: the pairing service there is another iPhone's. Check the address on %@: Settings › Wi-Fi › ⓘ.":
        "%@ adresindeki iPhone %@ değil: oradaki eşleme hizmeti başka bir iPhone'un. %@ üzerindeki adresi denetleyin: Ayarlar › Wi-Fi › ⓘ.",
    "The other iPhone's address on this Wi-Fi, in Settings › Wi-Fi › ⓘ on it. iLoader X shows itself in that iPhone's Settings › Privacy & Security › Developer Mode by sending to the address directly, for a Wi-Fi where it isn't found by itself.":
        "Diğer iPhone'un bu Wi-Fi'daki adresi, onda Ayarlar › Wi-Fi › ⓘ içinde. iLoader X, kendiliğinden bulunmadığı bir Wi-Fi için doğrudan bu adrese göndererek o iPhone'un Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu bölümünde görünür.",

    // MARK: - Tools › Devices as siboot X lays it out; an imported file for another iPhone

    "%@ holds only a lockdown record, which works for this iPhone alone, through Loopback. For %@ import a remote pairing file (idevice_pair › Remote pairing), or pair it again in Tools › Devices.":
        "%@ yalnızca bir lockdown kaydı içeriyor; bu, Loopback üzerinden yalnızca bu iPhone için çalışır. %@ için uzaktan eşleme dosyası içe aktarın (idevice_pair › Remote pairing) ya da Araçlar › Aygıtlar'da yeniden eşleyin.",
    "Address…": "Adres…",
    "An iPhone not paired with iLoader X": "iLoader X ile eşlenmemiş bir iPhone",
    "Kept": "Saklandı",
    "Last connected": "Son bağlantı",
    "Missing: pair it again": "Eksik: yeniden eşleyin",
    "No apps installed by iLoader X yet.": "iLoader X henüz uygulama yüklemedi.",
    "No other iPhone answered. A locked iPhone may not: unlock it and look again.":
        "Başka iPhone yanıt vermedi. Kilitli bir iPhone yanıt vermeyebilir: kilidini açıp yeniden arayın.",
    "No other iPhone paired yet.": "Henüz başka iPhone eşlenmedi.",
    "Not paired yet: iLoader X pairs it the first time you install.":
        "Henüz eşlenmedi: iLoader X ilk yüklemenizde eşler.",
    "Not yet": "Henüz değil",
    "On this Wi-Fi": "Bu Wi-Fi'da",
    "Other devices (%d)": "Diğer aygıtlar (%d)",
    "Other iPhones": "Diğer iPhone'lar",
    "Pair again": "Yeniden eşle",
    "Reached": "Erişim",
    "This iPhone doesn't take the pairing file you imported (%@): it's for another iPhone, or this one was erased or its computers' trust reset since. Make a new one on a computer and import it.":
        "Bu iPhone içe aktardığınız eşleme dosyasını (%@) kabul etmiyor: başka bir iPhone'un, ya da bu iPhone o zamandan beri silindi veya bilgisayarlarına olan güven sıfırlandı. Bir bilgisayarda yenisini oluşturup içe aktarın.",
    "Through Loopback": "Loopback üzerinden",
    "Use": "Kullan",
    "Use this iPhone": "Bu iPhone'u kullan",
    "found on this Wi-Fi": "bu Wi-Fi'da bulundu",
    "iLoader X installs on another iPhone on this Wi-Fi too, once paired. It finds it again by itself when its address changes; a typed address works where the network hides it.":
        "iLoader X, eşlendikten sonra bu Wi-Fi'daki başka bir iPhone'a da yükler. Adresi değişince onu kendiliğinden yeniden bulur; ağın gizlediği yerde elle yazılan adres çalışır.",
    "Quick refresh":
        "Hızlı yenileme",
    "A refresh renews only the provisioning profiles of the apps it can, as AltStore, SideStore and BariStore do: in seconds, without signing and sending each app again. The others are signed again in full, and the refresh says why.":
        "Yenileme, yapabildiği uygulamaların yalnızca hazırlık profillerini yeniler; AltStore, SideStore ve BariStore gibi: saniyeler içinde, her uygulamayı yeniden imzalayıp göndermeden. Diğerleri baştan imzalanır ve yenileme nedenini söyler.",
    "Renewing profiles":
        "Profiller yenileniyor",
    "it was signed with another certificate":
        "başka bir sertifikayla imzalanmıştı",
    "its App ID had expired":
        "App ID'sinin süresi dolmuştu",
    "its new profile could not be installed":
        "yeni profili yüklenemedi",
    "%@ was signed again: %@.":
        "%@ yeniden imzalandı: %@.",
    "%@ were signed again: %@.":
        "%@ yeniden imzalandı: %@.",
    // Corrections taken from SideInstaller and BariStore
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for an iLoader X update.":
        "Apple, parolanı denetlemeden önce girişi reddetti (hata -29004, “possible environment mismatch”). Sorun Apple ID'nde ya da parolanda değil: Apple, anisette sunucusunun gönderdiği cihaz bilgilerini kabul etmedi. Daha sonra yeniden dene, Ayarlar › Anisette sunucusu'nda başka bir sunucu seç ya da iLoader X güncellemesi olup olmadığına bak.",
    "iLoader X lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "iLoader X, uygulamayı imzalarken Apple ile bağlantıyı kaybetti. Uygulamada ya da Apple ID'nde sorun yok: internet bağlantısını denetle, sonra yeniden dene. Mobil veride Wi-Fi daha güvenilirdir.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ için iOS %@ veya sonrası gerekir. Diğer iPhone iOS %@ çalıştırıyor.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "%@:%d adresindeki bir şey bağlantıyı kabul etti ama bu iPhone'un eşleme bağlantı noktası gibi yanıt vermedi, başka hiçbir bağlantı noktası da öyle yanıt vermedi. iPhone'un eşleme servisi yanıt vermiyor. Başka eşleme ya da yan yükleme uygulamalarını kapat, bu iPhone'u yeniden eşlemek için Araçlar › Eşleme altında “Yeniden oluştur”a dokun, sonra yeniden dene. Yine olmazsa iPhone'u yeniden başlat ve açık olan VPN'in Loopback olduğunu denetle.",
    "The copy of %@ that was downloaded is incomplete or out of date. Try again later.":
        "İndirilen %@ kopyası eksik veya güncel değil. Daha sonra tekrar deneyin.",
    "The connection to the iPhone dropped during the install, and the app isn't on it. Try again.":
        "Yükleme sırasında iPhone bağlantısı kesildi ve uygulama iPhone'da yok. Tekrar deneyin.",
    // Signing with a certificate of one's own, and JIT from Shortcuts
    "%@ can't have JIT: it isn't on this iPhone, or it wasn't signed for development.":
        "%@ JIT kullanamaz: bu iPhone'da değil ya da geliştirme için imzalanmamış.",
    "%@ quit before JIT was on.": "%@, JIT açılmadan kapandı.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "Yeni bir tanımlayıcı, uygulamanın kendi verileriyle ayrı bir kopyasını yükler.",
    "Ad Hoc": "Ad Hoc",
    "Apple ID": "Apple kimliği",
    "Certificate": "Sertifika",
    "Choose Files": "Dosyaları Seç",
    "Couldn't read the files: %@": "Dosyalar okunamadı: %@",
    "Couldn't save the certificate: %@": "Sertifika kaydedilemedi: %@",
    "Development": "Geliştirme",
    "Enterprise": "Kurumsal",
    "Import Certificate": "Sertifikayı İçe Aktar",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "İmzası, sertifikanın veya profilin süresinin dolduğu %@ tarihine kadar geçerli.",
    "Next: set up %@": "Sıradaki: %@ kurulumu",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        ".p12 ve .mobileprovision dosyalarını birlikte ya da tek tek seç veya geldikleri .zip dosyasını seç.",
    "Provisioning profile": "Sağlama profili",
    "Refreshed.": "Yenilendi.",
    "Remove this certificate?": "Bu sertifika kaldırılsın mı?",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore sertifikanla imzalanamıyor: profilinde SideStore uygulama grubu yok ve SideStore bu olmadan açılmıyor. Ayarlar › İmzalama bölümünden Apple kimliğini seç, sonra SideStore'u yeniden yükle.",
    "Sign it with your certificate": "Sertifikanla imzala",
    "Signed with your certificate, it installs as %@.":
        "Sertifikanla imzalandığında %@ olarak yüklenir.",
    "Signs with your certificate “%@”": "“%@” sertifikanla imzalar",
    "Tap “%@” under “Enterprise App”, then tap Trust.":
        "“Kurumsal Uygulama” altındaki “%@” ögesine dokun, sonra Güven'e dokun.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.":
        "Bu .zip dosyasında .p12 ve .mobileprovision yok.",
    "That password doesn't open the .p12 file.": "Bu parola .p12 dosyasını açmıyor.",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        "Varsa .p12 dosyasının parolası. Bu iPhone'un anahtar zincirinde saklanır.",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "“%@” sertifikası artık okunamıyor. Ayarlar › İmzalama bölümünden yeniden içe aktar.",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "Kayıtlı parola artık sertifikanı açmıyor. Ayarlar › İmzalama bölümünden yeniden içe aktar.",
    "This certificate has expired.": "Bu sertifikanın süresi doldu.",
    "This iPhone isn't in its provisioning profile.": "Bu iPhone sağlama profilinde yok.",
    "This iPhone isn't paired yet. Continue in iLoader X to pair it.":
        "Bu iPhone henüz eşlenmedi. Eşlemek için iLoader X'te devam et.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "Bu bir App Store profili: iOS bununla imzalanan uygulamaları yalnızca App Store'dan veya TestFlight'tan kabul eder. Geliştirme, ad hoc ya da kurumsal bir profil kullan.",
    "This provisioning profile has expired.": "Bu sağlama profilinin süresi doldu.",
    "This provisioning profile isn't for iOS.": "Bu sağlama profili iOS için değil.",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "Bu sağlama profili bu sertifika için oluşturulmamış. Sertifikayı içeren profili kullan.",
    "Until %@": "%@ tarihine kadar",
    "Use your certificate": "Sertifikanı kullan",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "“%@” sağlama profilin bu iPhone'u (%@) içermiyor. Geliştirici hesabında iPhone'u profile ekle, ardından profili yeniden indir ve Ayarlar › İmzalama bölümünden içe aktar.",
    "iLoader X can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "iLoader X bu sertifikayı kimin verdiğini anlayamıyor, bu yüzden iOS bununla imzalanan uygulamalara güvenmez. .p12 dosyasını, sertifikayı vereni de içerecek şekilde yeniden dışa aktar.",
    "iLoader X is keeping JIT on for %@. Quit it first, then try again.":
        "iLoader X, %@ için JIT'i açık tutuyor. Önce onu kapat, sonra yeniden dene.",
    "iLoader X will download this .ipa, then sign it with your certificate and install it. Only go ahead if you trust where the link came from.":
        "iLoader X bu .ipa'yı indirir, sertifikanla imzalar ve yükler. Yalnızca bağlantının geldiği yere güveniyorsan devam et.",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "“%@” ve sağlama profili bu iPhone'dan silinecek. Bununla imzalanmış uygulamalar süresi dolana kadar çalışmaya devam eder.",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "“%@” süresi doldu. Ayarlar › İmzalama bölümünden yeni bir sertifika ve profil içe aktar ya da orada Apple kimliğini seç.",
    "Delete the old copy of %@.":
        "Eski kopyayı sil: %@.",
    "Delete the old copies of %@.":
        "Eski kopyaları sil: %@.",
    "Signed by another team, so installed as a new copy without its data, beside the old one: %@.":
        "Başka bir ekip imzaladığı için eskisinin yanına, verileri olmadan yeni bir kopya olarak yüklenecek: %@.",

    // MARK: - Direct Connection
    "Answers at %@":
        "%@ adresinde yanıt veriyor",
    "Didn't open; tried again in a few minutes":
        "Açılmadı; birkaç dakika sonra yeniden denenecek",
    "Direct Connection won't use it until you import one again. The pairing iLoader X uses for the rest stays.":
        "Yeniden bir tane içe aktarana kadar Doğrudan Bağlantı bunu kullanmaz. iLoader X'in geri kalanı için kullandığı eşleme kalır.",
    "Import Lockdown pairing file":
        "Lockdown eşleme dosyasını içe aktar",
    "Imported":
        "İçe aktarıldı",
    "Lockdown file":
        "Lockdown dosyası",
    "Needs a Lockdown file":
        "Lockdown dosyası gerekli",
    "Personal Hotspot":
        "Kişisel Erişim Noktası",
    "Remove Lockdown file":
        "Lockdown dosyasını kaldır",
    "Remove the Lockdown file?":
        "Lockdown dosyası kaldırılsın mı?",
    "Replace Lockdown pairing file":
        "Lockdown eşleme dosyasını değiştir",
    "The pairing iLoader X uses now stays.":
        "iLoader X'in şu anda kullandığı eşleme kalır.",
    "This iPhone can't pair with itself: that takes iOS 27. Import a pairing file made on a computer instead.":
        "Bu iPhone kendisiyle eşlenemez: bunun için iOS 27 gerekir. Bunun yerine bilgisayarda oluşturulmuş bir eşleme dosyasını içe aktar.",
    "Tried first, before Loopback.":
        "Loopback'ten önce, ilk olarak denenir.",
    "Use Direct Connection":
        "Doğrudan Bağlantı'yı kullan",
    "Add these actions, in this order: Set Personal Hotspot to Off, Wait 1 second, Set Personal Hotspot to On.":
        "Şu eylemleri bu sırayla ekle: Kişisel Erişim Noktası'nı Kapalı yap, 1 saniye bekle, Kişisel Erişim Noktası'nı Açık yap.",
    "Check Direct Connection":
        "Doğrudan Bağlantı'yı denetle",
    "Come back here and turn on the switch below.":
        "Buraya dön ve aşağıdaki anahtarı aç.",
    "Connect this iPhone to a computer with a cable and tap Trust. In Finder, iTunes or Apple Devices, turn on “Show this iPhone when on Wi-Fi” and click Apply.":
        "Bu iPhone'u kabloyla bir bilgisayara bağla ve Güven'e dokun. Finder, iTunes veya Apple Aygıtları'nda “Wi-Fi üzerindeyken bu iPhone'u göster” seçeneğini aç ve Uygula'yı tıkla.",
    "Direct Connection":
        "Doğrudan Bağlantı",
    "Direct Connection reached this iPhone, but the connection didn't open. Keep the iPhone unlocked and try again. If it still fails, turn on Loopback, or make a new lockdown pairing file on a computer.":
        "Doğrudan Bağlantı bu iPhone'a ulaştı, ama bağlantı açılmadı. iPhone'un kilidini açık tut ve yeniden dene. Yine olmazsa Loopback'i aç veya bilgisayarda yeni bir lockdown eşleme dosyası oluştur.",
    "In Shortcuts, tap + and name the new shortcut exactly “%@”.":
        "Kestirmeler'de + simgesine dokun ve yeni kestirmenin adını tam olarak “%@” yap.",
    "No answer":
        "Yanıt yok",
    "On mobile data, without Wi-Fi":
        "Mobil veride, Wi-Fi olmadan",
    "Open Shortcuts":
        "Kestirmeler'i aç",
    "Open idevice_pair on the computer, pick this iPhone, choose “Lockdown”, and save the file. A pairing file exported from iLoader works too.":
        "Bilgisayarda idevice_pair'i aç, bu iPhone'u seç, “Lockdown” seçeneğini belirle ve dosyayı kaydet. iLoader'dan dışa aktarılan bir eşleme dosyası da olur.",
    "Or connect without a VPN, with a pairing file made once on a computer.":
        "Veya bilgisayarda bir kez oluşturulan eşleme dosyasıyla VPN olmadan bağlan.",
    "Ready, with Personal Hotspot":
        "Kişisel Erişim Noktası ile hazır",
    "Send the file to this iPhone, then import it here.":
        "Dosyayı bu iPhone'a gönder, sonra buradan içe aktar.",
    "Set up Direct Connection":
        "Doğrudan Bağlantı'yı ayarla",
    "Status":
        "Durum",
    "This iPhone doesn't answer on its own address. In Finder, iTunes or Apple Devices on your computer, turn on “Show this iPhone when on Wi-Fi”, then check again.":
        "Bu iPhone kendi adresinde yanıt vermiyor. Bilgisayarındaki Finder, iTunes veya Apple Aygıtları'nda “Wi-Fi üzerindeyken bu iPhone'u göster” seçeneğini aç, sonra yeniden denetle.",
    "This iPhone doesn't know the lockdown pairing file Direct Connection uses: it's for another iPhone, or this one was erased or its computers' trust reset since. Make a new one on a computer and import it under Tools › Pairing.":
        "Bu iPhone, Doğrudan Bağlantı'nın kullandığı lockdown eşleme dosyasını tanımıyor: dosya başka bir iPhone'a ait ya da bu iPhone o zamandan beri silindi veya bilgisayar güvenleri sıfırlandı. Bilgisayarda yeni bir tane oluştur ve Araçlar › Eşleme'den içe aktar.",
    "This iPhone has no Wi-Fi or Personal Hotspot address now. Join any Wi-Fi, or turn on Personal Hotspot.":
        "Bu iPhone'un şu anda Wi-Fi veya Kişisel Erişim Noktası adresi yok. Herhangi bir Wi-Fi'a katıl veya Kişisel Erişim Noktası'nı aç.",
    "This iPhone is locked, so Direct Connection couldn't open. Unlock it, then try again.":
        "Bu iPhone kilitli olduğundan Doğrudan Bağlantı açılamadı. Kilidini aç, sonra yeniden dene.",
    "This iPhone is on mobile data. Continue in iLoader X to turn on Personal Hotspot.":
        "Bu iPhone mobil veri kullanıyor. Kişisel Erişim Noktası'nı açmak için iLoader X'te devam et.",
    "Turn on Personal Hotspot when needed":
        "Gerektiğinde Kişisel Erişim Noktası'nı aç",
    "Without Wi-Fi, this iPhone needs Personal Hotspot on for an address of its own. A shortcut turns it on when iLoader X needs it. Your plan has to include Personal Hotspot.":
        "Wi-Fi yokken bu iPhone'un kendine ait bir adresi olması için Kişisel Erişim Noktası'nın açık olması gerekir. iLoader X gerek duyduğunda bir kestirme onu açar. Tarifen Kişisel Erişim Noktası'nı içermelidir.",
    "iLoader X can reach this iPhone on its own Wi-Fi or Personal Hotspot address, with no VPN. It needs a lockdown pairing file, made once on a computer. After that, the computer isn't needed again.":
        "iLoader X bu iPhone'a kendi Wi-Fi veya Kişisel Erişim Noktası adresinden, VPN olmadan ulaşabilir. Bunun için bilgisayarda bir kez oluşturulan bir lockdown eşleme dosyası gerekir. Sonrasında bilgisayara yeniden gerek olmaz.",
    "iLoader X leaves Personal Hotspot on. Turn it off in Control Center when you're done.":
        "iLoader X, Kişisel Erişim Noktası'nı açık bırakır. İşin bitince Denetim Merkezi'nden kapat.",
    "iOS blocked the connection. Turn on Local Network for iLoader X in Settings › Privacy & Security › Local Network, then check again.":
        "iOS bağlantıyı engelledi. Ayarlar › Gizlilik ve Güvenlik › Yerel Ağ bölümünde iLoader X'i aç, sonra yeniden denetle.",
    "%@ is a Remote pairing file, which the rest of iLoader X uses. Tap “Check Direct Connection” to see whether this iPhone opens with it too. If it doesn't, make a Lockdown one.":
        "%@, iLoader X'in geri kalanının kullandığı türden bir Remote pairing dosyası. Bu iPhone'un onunla da açılıp açılmadığını görmek için “Doğrudan Bağlantı'yı denetle”ye dokun. Açılmazsa bir Lockdown dosyası oluştur.",
    "Remote pairing file: iOS closed the connection before reading it, as it does when the iPhone connects to itself. The file still works through Loopback.":
        "Remote pairing dosyası: iOS dosyayı okumadan bağlantıyı kapattı; iPhone kendisine bağlandığında böyle yapar. Dosya Loopback üzerinden çalışmaya devam eder.",
    "Remote pairing file: the pairing service answered, but the connection didn't open.":
        "Remote pairing dosyası: eşleme hizmeti yanıt verdi, ama bağlantı açılmadı.",
    "Remote pairing file: not tried, because this iPhone's pairing service didn't answer.":
        "Remote pairing dosyası: bu iPhone'un eşleme hizmeti yanıt vermediği için denenmedi.",
    "%@ isn't used: iLoader X already has a Remote pairing file, and checks Direct Connection with that one. To change it, use “Import pairing file” in Tools › Pairing.":
        "%@ kullanılmıyor: iLoader X'in zaten bir Remote pairing dosyası var ve Doğrudan Bağlantı'yı onunla denetliyor. Değiştirmek için Araçlar › Eşleme'deki “Eşleme dosyasını içe aktar”ı kullan.",
    "Direct Connection works with the Lockdown file: iLoader X reached this iPhone without a VPN.":
        "Doğrudan Bağlantı Lockdown dosyasıyla çalışıyor: iLoader X bu iPhone'a VPN olmadan ulaştı.",
    "Direct Connection works with the Remote pairing file: iLoader X reached this iPhone without a VPN.":
        "Doğrudan Bağlantı Remote pairing dosyasıyla çalışıyor: iLoader X bu iPhone'a VPN olmadan ulaştı.",
    "%@ is a Remote pairing file. Direct Connection doesn't need it: it keeps using the Lockdown file it already has.":
        "%@ bir Remote pairing dosyası. Doğrudan Bağlantı'nın buna ihtiyacı yok: zaten sahip olduğu Lockdown dosyasını kullanmaya devam ediyor.",
    "This iPhone answers without a VPN, but doesn't open Direct Connection with a Remote pairing file. Make a Lockdown one with the steps above, then import it.":
        "Bu iPhone VPN olmadan yanıt veriyor, ama Remote pairing dosyasıyla Doğrudan Bağlantı'yı açmıyor. Yukarıdaki adımlarla bir Lockdown dosyası oluştur, sonra içe aktar.",
    "This iPhone answers without a VPN. Now it needs a Lockdown pairing file: make it with the steps above, then import it.":
        "Bu iPhone VPN olmadan yanıt veriyor. Şimdi bir Lockdown eşleme dosyası gerekiyor: yukarıdaki adımlarla oluştur, sonra içe aktar.",
    "Until it opens, installing and refreshing work with Loopback on.":
        "Açılana kadar yükleme ve yenileme, Loopback açıkken çalışır.",
    "its Lockdown record is incomplete. Save the file again with idevice_pair.":
        "Lockdown kaydı eksik. Dosyayı idevice_pair ile yeniden kaydedin.",
    "The look of the tool tiles and app tiles inside iLoader X: iLoader X's glass, or siboot X's white glyphs on a pattern, both in the main color. The apps' own icons stay the same.":
        "iLoader X içindeki araç ve uygulama karolarının görünümü: iLoader X'in camı ya da siboot X'in desen üzerindeki beyaz simgeleri; ikisi de ana renkte. Uygulamaların kendi simgeleri aynı kalır.",
    "The page, cards, popups and quiet buttons use a faint shade of it.":
        "Arka plan, kartlar, açılır pencereler ve ikincil düğmeler bu rengin hafif bir tonunu kullanır.",
    "Garnet": "Lal",
    "Pause to switch VPNs":
        "VPN değiştirmek için duraklat",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. Install then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "Apple'a yalnızca başka bir VPN üzerinden ulaşılabilen yerler için: iOS aynı anda tek VPN çalıştırır. Yükleme; Apple oturumu, indirme ve imzalama için kendi VPN'ine geçmeni, ardından yüklemek için Loopback'e dönmeni bekler.",
    "Switch to your VPN":
        "Kendi VPN'ine geç",
    "iLoader X has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "iLoader X şimdilik bu iPhone'dan ihtiyacı olanı aldı. Şimdi Apple'da oturum açacak, uygulamayı indirecek ve Apple'a imzalatacak.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Apple'a ulaşmak için kullandığın VPN'i aç. iOS, Loopback'i kendiliğinden kapatır.",
    "Come back here and tap Continue. iLoader X asks for Loopback again when it's time to install.":
        "Buraya dön ve Devam et'e dokun. Yükleme zamanı geldiğinde iLoader X yeniden Loopback'i ister.",
    "Turn on your own VPN, then open iLoader X and tap Continue.":
        "Kendi VPN'ini aç, sonra iLoader X'ı açıp Devam et'e dokun.",
    "Add Loopback to it from iLoader X: Settings › Backup connection.":
        "iLoader X'dan ona Loopback'i ekle: Ayarlar › Yedek bağlantı.",
    "Backup connection on": "Yedek bağlantı açık",
    "Backup connection": "Yedek bağlantı",
    "Check the connection": "Bağlantıyı denetle",
    "Couldn't connect to this iPhone": "Bu iPhone'a bağlanılamadı",
    "Couldn't connect": "Bağlanılamadı",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "Cihaz IP %@ — bu iPhone'un kendi adreslerinden biri ve iOS bir uygulamanın bunlara bağlanmasına izin vermez. Ayarlar › Yedek bağlantı'da Cihaz IP'yi varsayılan 10.7.0.1 değerine geri al: tünelin kendi ucu değil, öbür ucu.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only iLoader X's connection, not your internet traffic.":
        "Ücretsiz WireGuard uygulamasında açtığın bir VPN olan Loopback üzerinden geçer. Bu iPhone'da kalır ve internet trafiğini değil, yalnızca iLoader X'ın bağlantısını taşır.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: iLoader X's Settings show how, under Backup connection.":
        "LocalDevVPN yüklü değil ve App Store'dan kaldırıldı. Bunun yerine WireGuard'da Loopback'i kullan: iLoader X'ın Ayarlar'ı, Yedek bağlantı altında nasıl yapılacağını gösterir.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "Yakında Wi-Fi yok mu? Ayarlar uygulamasında Kişisel Erişim Noktası'nı aç ve “Diğerleri Katılabilsin”i etkinleştir. Kimsenin katılması gerekmez.",
    "No Wi-Fi or hotspot": "Wi-Fi veya erişim noktası yok",
    "Still not connecting? Use the backup connection:":
        "Hâlâ bağlanmıyor mu? Yedek bağlantıyı kullan:",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "Ayarlar › Yedek bağlantı › Cihaz IP'deki adres bu iPhone'un zaten sahip olduğu bir adres; diğer uçta bağlanacak bir şey yok.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "Önce diğer ağı dene: Wi-Fi'daysan Kişisel Erişim Noktası'nı, Kişisel Erişim Noktası'ndaysan Wi-Fi'ı.",
    "Use the backup connection": "Yedek bağlantıyı kullan",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard açık ama oradan hiçbir şey geri gelmiyor. İçindeki Loopback adlı tüneli aç, sonra yeniden dene.",
    "You only need this when iLoader X can't connect to this iPhone by itself.":
        "Buna yalnızca iLoader X bu iPhone'a kendi başına bağlanamadığında ihtiyacın olur.",
    "iLoader X connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "iLoader X bu iPhone'a Wi-Fi üzerinden bağlanır. Ayarlar uygulamasında Wi-Fi'ı aç ve bir ağa katıl.",
    "iLoader X connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "iLoader X bu iPhone'a Wi-Fi üzerinden bağlanır. Bir ağa katıl ya da Kişisel Erişim Noktası'nı aç, sonra yeniden dene.",
    "iLoader X connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "iLoader X bu iPhone'a Wi-Fi üzerinden bağlanır. Yakında Wi-Fi yok mu? Bunun yerine Kişisel Erişim Noktası'nı aç: kimsenin katılması gerekmez.",
    "iLoader X couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in iLoader X's Settings, under Backup connection.":
        "iLoader X bu iPhone'a bağlanamadı. Diğer ağı dene: Wi-Fi'daysan Kişisel Erişim Noktası'nı, Kişisel Erişim Noktası'ndaysan Wi-Fi'ı. O da olmazsa yedek bağlantıyı kur: iLoader X'ın Ayarlar'ında, Yedek bağlantı altında.",
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS, bu iPhone'da %@ adresine bağlantıyı bir şey gönderilmeden reddetti. Bunu bu iPhone'un kendi adresleri için yapar; örneğin tünelin kendi ucu. Ayarlar › Yedek bağlantı'daki Cihaz IP, tünelin öbür ucu olmalı: varsayılan 10.7.0.1. Zaten öyleyse Loopback'i kapatıp aç, sonra yeniden dene.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS aynı anda tek VPN çalıştırır, bu yüzden Loopback'i açmak diğer VPN'leri kapatır.",
    "Checking": "Denetleniyor",
    "Loopback, for when Direct Connection doesn't open. Leave it off otherwise.":
        "Direct Connection açılmadığında kullanılan Loopback. Diğer zamanlarda kapalı bırakın.",
    "Loopback, which iLoader X connects through until Direct Connection is set up.":
        "Loopback: Direct Connection kurulana kadar iLoader X bunun üzerinden bağlanır.",
    "Reaches this iPhone without a VPN, on Wi-Fi or with Personal Hotspot on. The backup connection is used when it doesn't answer.":
        "Bu iPhone'a VPN olmadan, Wi-Fi'da veya Kişisel Erişim Noktası açıkken ulaşır. Yanıt vermediğinde yedek bağlantı kullanılır.",
    "iLoader X connects to this iPhone through Loopback: a VPN in WireGuard that hands this iPhone's connections back to it.":
        "iLoader X bu iPhone'a Loopback üzerinden bağlanır: WireGuard'da, bu iPhone'un bağlantılarını kendisine geri veren bir VPN.",
    "Connection": "Bağlantı",
    "iOS hands iLoader X its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "iOS, iLoader X'ın kendi çökmelerini bir sonraki açılışta iletir. SideStore, LiveContainer ve Madeira çökme günlükleri bu iPhone'dan okunur.",

    // MARK: - Developer portal, expiry, store sign-in

    "%@ created.": "%@ oluşturuldu.",
    "%@ deleted.": "%@ silindi.",
    "%@ is registered. Apps signed from now on can be installed on it.":
        "%@ kaydedildi. Bundan sonra imzalanan uygulamalar ona yüklenebilir.",
    "%@: open iLoader X and refresh to keep using them.": "%@: kullanmaya devam etmek için iLoader X'ı aç ve yenile.",
    "%d days before": "%d gün önce",
    "%d more": "%d tane daha",
    "1 day before": "1 gün önce",
    "A free Apple ID makes 10 App IDs in 7 days, and deleting one doesn't give its place back sooner.":
        "Ücretsiz bir Apple ID 7 günde 10 App ID oluşturur ve birini silmek yerini daha erken boşaltmaz.",
    "A team's profiles hold every device registered with it. A free Apple ID can't take one off again.":
        "Bir ekibin profilleri, ona kayıtlı tüm aygıtları içerir. Ücretsiz bir Apple ID kayıtlı bir aygıtı sonradan çıkaramaz.",
    "App expiry": "Uygulama süreleri",
    "App groups": "Uygulama grupları",
    "Apple's answer has no profile in it.": "Apple'ın yanıtında profil yok.",
    "Apps of the same team that share a group can share files.": "Aynı ekibin ortak bir grubu olan uygulamaları dosya paylaşabilir.",
    "Apps that expire in %d days": "%d gün içinde süresi dolan uygulamalar",
    "Apps that expire tomorrow": "Süresi yarın dolan uygulamalar",
    "Apps that share files through it can't be refreshed until it's made again.":
        "Onun üzerinden dosya paylaşan uygulamalar, yeniden oluşturulana kadar yenilenemez.",
    "Couldn't refresh in the background": "Arka planda yenilenemedi",
    "Create": "Oluştur",
    "Creating": "Oluşturuluyor",
    "Delete %@?": "%@ silinsin mi?",
    "Delete app": "Uygulamayı sil",
    "Deleting": "Siliniyor",
    "Developer portal": "Geliştirici portalı",
    "Download profile": "Profili indir",
    "Downloading the profile": "Profil indiriliyor",
    "Expires in %d days": "%d gün içinde sona eriyor",
    "In the background, iLoader X refreshes the apps with less than 3 days left when iOS lets it, usually while the iPhone charges. Direct Connection or Loopback has to be on then, and iOS doesn't promise when, or whether, it runs.":
        "Arka planda iLoader X, 3 günden az süresi kalan uygulamaları iOS izin verdiğinde, genellikle iPhone şarj olurken yeniler. O sırada Direct Connection ya da Loopback açık olmalıdır ve iOS bunun ne zaman çalışacağını, hatta çalışıp çalışmayacağını garanti etmez.",
    "New App ID": "Yeni App ID",
    "New app group": "Yeni uygulama grubu",
    "No app groups yet.": "Henüz uygulama grubu yok.",
    "No devices registered yet.": "Henüz kayıtlı aygıt yok.",
    "Notifications are off for iLoader X. Turn them on in Settings › Notifications.":
        "iLoader X için bildirimler kapalı. Ayarlar › Bildirimler'den aç.",
    "Open them signed in": "Oturumu açık olarak başlat",
    "Options for %@": "%@ seçenekleri",
    "Read the portal": "Portalı oku",
    "Reading the portal": "Portal okunuyor",
    "Refresh in the background": "Arka planda yenile",
    "Register": "Kaydet",
    "Register a device": "Aygıt kaydet",
    "Registering": "Kaydediliyor",
    "Remind me": "Hatırlat",
    "Remind me before apps expire": "Uygulamaların süresi dolmadan hatırlat",
    "Hand over the password without asking": "Parolayı sormadan ver",
    "SideStore installed with your Apple ID opens already signed in. It gets a sign-in of its own, which Apple sends a code for the first time, and your certificate, not your password. AltStore and older SideStore builds sign in only with the password: you're asked before they get it, unless the second switch is on. A small library added to the store moves all this into its Keychain the first time it opens, then deletes the file it came in. Open the store right after installing it.":
        "Apple ID'nizle yüklenen SideStore, oturumu açılmış olarak açılır. Apple'ın ilk seferde kod gönderdiği kendine ait bir oturum ve sertifikanızı alır, parolanızı değil. AltStore ve eski SideStore sürümleri yalnızca parolayla oturum açar: ikinci anahtar açık değilse, verilmeden önce size sorulur. Mağazaya eklenen küçük bir kitaplık, ilk açılışta bunların hepsini mağazanın Anahtar Zinciri'ne taşır, sonra geldiği dosyayı siler. Mağazayı yükledikten hemen sonra açın.",
    "Sign in for %@?": "%@ için oturum açılsın mı?",
    "%@ can't use iLoader X's own sign-in, so it needs one of its own to open signed in. Apple sends a code, and it's asked for only this once. Without it, the app is installed all the same and asks for your Apple ID when it opens.":
        "%@, iLoader X'in kendi oturumunu kullanamaz; oturumu açılmış olarak açılması için kendine ait bir oturum gerekir. Apple bir kod gönderir ve bu yalnızca bu sefer istenir. Bu olmadan da uygulama yüklenir ve açıldığında Apple ID'nizi ister.",
    "Sign in for %@": "%@ için oturum aç",
    "Not now": "Şimdi değil",
    "Open %@ signed in?": "%@ oturumu açılmış olarak açılsın mı?",
    "%@ signs in only with your Apple ID's password. iLoader X can put it in its Keychain, where %@ would keep it anyway.":
        "%@ yalnızca Apple ID parolanızla oturum açar. iLoader X parolayı onun Anahtar Zinciri'ne koyabilir; %@ zaten orada saklardı.",
    "Hand it over": "Ver",
    "It asks for it itself": "Kendisi istesin",
    "Open iLoader X to answer.": "Yanıtlamak için iLoader X'i açın.",
    "Open AltStore from your Home Screen: it signs in with your Apple ID by itself.":
        "AltStore'u Ana Ekran'dan açın: Apple ID'nizle kendiliğinden oturum açar.",
    "SideStore has an Account.sideconf you exported, and asks for its file password. Delete it in the Files app to stop that.":
        "SideStore'da dışa aktardığınız bir Account.sideconf var ve dosya parolasını istiyor. Bunu durdurmak için dosyayı Dosyalar uygulamasında silin.",
    "iLoader X couldn't sign in for %@ (%@), so it asks for your Apple ID when it opens. Install it again to try once more.":
        "iLoader X, %@ için oturum açamadı (%@); bu yüzden açıldığında Apple ID'nizi ister. Yeniden denemek için tekrar yükleyin.",
    "That isn't a UDID. It's 40 letters and digits, or 8 and 16 with a dash between them.":
        "Bu bir UDID değil. 40 harf ve rakamdan ya da aralarında tire olan 8 ve 16 karakterden oluşur.",
    "That isn't an identifier. It's two or more parts with dots between them, such as com.example.app, in letters, digits and dashes.":
        "Bu bir tanımlayıcı değil. com.example.app gibi, noktalarla ayrılmış iki ya da daha çok bölümden, harf, rakam ve tirelerden oluşur.",
    "The App expiry widgets, for the Home Screen and the Lock Screen, show the same dates.":
        "Ana Ekran ve Kilit Ekranı için App expiry araç takımları aynı tarihleri gösterir.",
    "The Home Screen and Lock Screen widgets need an app group, which this copy of iLoader X wasn't signed with. Install it with siboot X or iLoader X to use them.":
        "Ana Ekran ve Kilit Ekranı araç takımları bir uygulama grubu gerektirir; iLoader X'ın bu kopyası öyle imzalanmamış. Kullanmak için siboot X ya da iLoader X ile yükle.",
    "The app that uses it opens until its profile runs out, but can't be refreshed: it needs a new App ID.":
        "Onu kullanan uygulama profilinin süresi dolana kadar açılır ama yenilenemez: yeni bir App ID gerekir.",
    "This deletes the app and its data from the iPhone. Its App ID stays with your Apple ID.":
        "Uygulama ve verileri iPhone'dan silinir. App ID'si Apple ID'nde kalır.",
    "the file isn't the one its source describes (its SHA-256 differs), so it wasn't kept":
        "dosya, kaynağının tanımladığı dosya değil (SHA-256'sı farklı), bu yüzden saklanmadı",

    // MARK: - Anisette client configuration

    "An empty field goes back to iLoader X's own value. Another client info, device identifier or local user ID is another Mac to Apple: it gets an identity and a sign-in of its own, and the ones of before come back with their values.":
        "Boş bir alan iLoader X'in kendi değerine döner. Başka bir istemci bilgisi, aygıt tanımlayıcısı veya yerel kullanıcı kimliği Apple için başka bir Mac demektir: kendi kimliğini ve oturumunu alır, öncekiler de değerleriyle birlikte geri gelir.",
    "Apple sees another Mac now: the next sign-in may ask for a verification code.":
        "Apple artık başka bir Mac görüyor: bir sonraki giriş doğrulama kodu isteyebilir.",
    "As Apple gives it": "Apple'ın verdiği gibi",
    "Ask the server": "Sunucuya sor",
    "Asking the server…": "Sunucuya soruluyor…",
    "Changed: %@": "Değiştirilenler: %@",
    "Client configuration": "İstemci yapılandırması",
    "Configuration file": "Yapılandırma dosyası",
    "Device and identity": "Aygıt ve kimlik",
    "Device identifier": "Aygıt tanımlayıcısı",
    "Environment": "Ortam",
    "Every value goes back to iLoader X's own.": "Tüm değerler iLoader X'inkine döner.",
    "From an anisette server": "Bir anisette sunucusundan",
    "Interactive": "Etkileşimli",
    "It's used from the next request on.": "Bir sonraki istekten itibaren kullanılır.",
    "It's used when anisette is made on this iPhone.": "Anisette bu iPhone'da oluşturulduğunda kullanılır.",
    "Language and region": "Dil ve bölge",
    "Local user ID": "Yerel kullanıcı kimliği",
    "Made for each request": "Her istek için oluşturulanlar",
    "Made on this iPhone each time. It can't be set.": "Her seferinde bu iPhone'da oluşturulur. Ayarlanamaz.",
    "Made with the identity": "Kimlikle oluşturulur",
    "No anisette server answered: %@": "Hiçbir anisette sunucusu yanıt vermedi: %@",
    "Not sent": "Gönderilmez",
    "Nothing changed.": "Hiçbir şey değişmedi.",
    "Primary client headers": "Ana istemci başlıkları",
    "Reset and sign out": "Sıfırla ve çıkış yap",
    "Reset to defaults": "Varsayılanlara sıfırla",
    "Reset to defaults?": "Varsayılanlara sıfırlansın mı?",
    "Routing info": "Yönlendirme bilgisi",
    "Saved": "Kaydedildi",
    "Serial number": "Seri numarası",
    "That didn't work": "İşe yaramadı",
    "That isn't a client configuration.": "Bu bir istemci yapılandırması değil.",
    "The time of the request, sent along with a time zone.": "İsteğin saati; bir saat dilimiyle birlikte gönderilir.",
    "These are the values in use.": "Kullanılan değerler bunlar.",
    "This %1$@ can't be sent. It should look like %2$@.": "Bu değer gönderilemez (%1$@). Şuna benzemeli: %2$@.",
    "This iPhone's identity, as Apple made it. It can't be set.": "Apple'ın oluşturduğu haliyle bu iPhone'un kimliği. Ayarlanamaz.",
    "Time zone": "Saat dilimi",
    "Use these values": "Bu değerleri kullan",
    "Used only while anisette is made on this iPhone: a server says itself what it is.":
        "Yalnızca anisette bu iPhone'da oluşturulurken kullanılır: bir sunucu ne olduğunu kendisi söyler.",
    "What this iPhone tells Apple it is when it makes the anisette.":
        "Bu iPhone'un anisette oluştururken Apple'a kendini ne olarak tanıttığı.",
    "What your anisette server says it is, or the first that answers.":
        "Anisette sunucunun, ya da ilk yanıt verenin, kendini ne olarak tanıttığı.",
    "Xcode version": "Xcode sürümü",
    "iLoader X's own values are in use.": "iLoader X'in kendi değerleri kullanılıyor.",
    "Back to the default configuration": "Varsayılan yapılandırmaya dönüldü",
    "Clear the anisette data kept on this iPhone": "Bu iPhone'da tutulan anisette verilerini sil",
    "This signs you out of your Apple ID and clears the anisette data (adi.pb) in use now. Your signing certificate stays, and so does the Apple ID saved in iLoader X.":
        "Apple ID oturumun kapatılır ve şu anda kullanılan anisette verileri (adi.pb) silinir. İmzalama sertifikan ve iLoader X'te kayıtlı Apple ID kalır.",
    "Keep the client configuration": "İstemci yapılandırmasını koru",
    "adi.pb cleared": "adi.pb silindi",
    "Signed out. The next sign-in makes a new identity and may ask for a verification code.":
        "Oturum kapatıldı. Bir sonraki giriş yeni bir kimlik oluşturur ve doğrulama kodu isteyebilir.",
    "Apple refused every anisette identity made on this iPhone (error -29004, “possible environment mismatch”) before checking your password. It isn't about your Apple ID or your password: Apple takes only a few new identities, at random. Try again: iLoader X goes on with new ones, and keeps the first one Apple takes.":
        "Apple, parolanı denetlemeden önce bu iPhone'da oluşturulan tüm anisette kimliklerini reddetti (hata -29004, “possible environment mismatch”). Sorun Apple ID'nde ya da parolanda değil: Apple yeni kimliklerden yalnızca birkaçını, rastgele kabul ediyor. Yeniden dene: iLoader X yenileriyle devam eder ve Apple'ın kabul ettiği ilk kimliği saklar.",

    // MARK: - SideInstaller 2.7.2

    "My apps|Refresh":
        "Yenile",
    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "%@ artık LiveContainer'da yok ya da gizli veya kilitli. Uygulamaları yeniden yükle.",
    "“%@” (%@) will be removed. iLoader X can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "“%@” (%@) kaldırılacak. iLoader X bu dosyadan yüklenen bir uygulamayı yeni bir sağlama profiliyle yenilemeye devam edebilir, ama bu dosya olmadan onu yeniden imzalayamaz.",
    "Refresh every day":
        "Her gün yenile",
    "In the Shortcuts app, make a new shortcut.":
        "Kestirmeler uygulamasında yeni bir kestirme oluştur.",
    "Add “Set VPN”, and have it connect to Loopback.":
        "“VPN’i Ayarla” ekle ve Loopback'e bağlanmasını sağla.",
    "Add iLoader X's “Refresh All Apps”, then “Show Notification” with its result.":
        "iLoader X'ın “Refresh All Apps” eylemini, ardından sonucuyla “Bildirimi Göster” eylemini ekle.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "Otomasyon bölümünde “Günün belirli bir saati” ekle: Her gün ve Hemen Çalıştır. Sonra kestirmeyi seç.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: iLoader X signs with that one too, and nothing is revoked.":
        "SideStore'da bu Apple kimliğiyle oturum açtıysan yukarıda “SideStore'un sertifikasını kullan”a dokun: iLoader X de onunla imzalar ve hiçbir şey iptal edilmez.",
    "it has new entitlements":
        "yeni yetkileri var",
    "its IPA here is another version":
        "buradaki IPA'sı başka bir sürüm",
    "its customization has changed":
        "özelleştirmesi değişti",
    "its extensions have profiles of their own":
        "uzantılarının kendi profilleri var",
    "Refresh them every day with Shortcuts":
        "Kestirmeler ile her gün yenile",
    "%@ has to be signed again this time, and iLoader X doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "%@ bu kez yeniden imzalanmalı, ama iLoader X'da onun yüklendiği IPA yok. Yükle sekmesinden o IPA'yla ya da daha yeni bir IPA'yla yeniden yükle. Verileri korunur.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ Apple'dan yeni bir sağlama profili alacak ve yedi günü yeniden başlayacak. Bu yetmezse yeniden imzalanıp yüklenir. Verileri korunur.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d uygulama Apple'dan yeni sağlama profilleri alacak ve yedi günleri yeniden başlayacak. Bunun yetmediği uygulama yeniden imzalanıp yüklenir. Verileri korunur.",
    "%d app can be refreshed from this page.":
        "%d uygulama bu sayfadan yenilenebilir.",
    "%d apps can be refreshed from this page.":
        "%d uygulama bu sayfadan yenilenebilir.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore sertifikasını göndermedi. SideStore'da henüz oturum açmadıysan sertifikası yoktur: orada bu Apple kimliğiyle oturum aç, sonra yeniden dene.",
    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "Bu, sürümden önceki bir derlemedir, bu yüzden kararsız olabilir. Bu iPhone'daki kopyanın üzerine yüklenir ve onun verileri korunur.",
    "Beta builds":
        "Beta derlemeleri",
    "Builds from before a release. They may be unstable.":
        "Sürümden önceki derlemeler. Kararsız olabilirler.",
    "Screenshots":
        "Ekran görüntüleri",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, iLoader X can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple bu Apple kimliği için ikinci bir imzalama sertifikası vermez. SideStore'da bu Apple kimliğiyle oturum açtıysan iLoader X de SideStore'un sertifikasıyla imzalayabilir ve hiçbir şey iptal edilmez. Açmadıysan zaten olanı iptal et: yükleme sürer, ama bu geri alınamaz.",
    "Apple kept %d of %d: %@":
        "Apple %d / %d tanesini tuttu: %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "Kaydedildi. %@, yeniden imzalanıp yüklendiğinde uygulama gruplarını alacak.",
    "Remove this device?":
        "Bu cihaz kaldırılsın mı?",
    "Delete this profile?":
        "Bu profil silinsin mi?",
    "Delete all %d profiles?":
        "%d profilin tümü silinsin mi?",
    "Delete all":
        "Tümünü sil",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "“%@” için yapılan profiller artık onun için geçerli olmaz. Apple onu listede devre dışı olarak tutabilir ve ücretli bir ekipte bu üyelik yılı boyunca yerini kaplamaya devam eder.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "“%@” Apple'ın portalından kalkar. Yüklü uygulamalar süreleri dolana kadar açılmaya devam eder.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "Elle yapılanlar da dahil. Yüklü uygulamalar süreleri dolana kadar açılmaya devam eder ve Apple bir sonraki yükleme veya yenilemede yeni bir profil oluşturur.",
    "Disabled":
        "Devre dışı",
    "Add capabilities":
        "Yetenek ekle",
    "Provisioning profiles":
        "Sağlama profilleri",
    "No provisioning profiles yet.":
        "Henüz provizyon profili yok.",
    "Your team has no app groups yet. Add one under App groups.":
        "Ekibinin henüz uygulama grubu yok. Uygulama grupları bölümünden bir tane ekle.",
    "Saving puts these in place of the ones it has.":
        "Kaydettiğinde bunlar elindekilerin yerini alır.",
    "It has app groups on. Apple tells which only in its profile.":
        "Uygulama grupları açık. Apple hangileri olduğunu yalnızca profilinde söyler.",
    "Read its app groups":
        "Uygulama gruplarını oku",
    "In LiveContainer":
        "LiveContainer'da",
    "LiveContainer's apps couldn't be read: %@":
        "LiveContainer'ın uygulamaları okunamadı: %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "Listelenecek uygulama yok. Gizli ve kilitli uygulamalar ile LiveContainer'ın kopyalarıyla paylaştığı uygulamalar gösterilmez.",
    "Each opens straight in LiveContainer, with JIT on.":
        "Her biri JIT açık olarak doğrudan LiveContainer'da açılır.",

    // MARK: - Extensions, App IDs, LiveContainer's copies and Update all

    "An App ID for each extension": "Her uzantı için bir App ID",
    "An App ID for each extension (%d more)": "Her uzantı için bir App ID (%d tane daha)",
    "An install is already running. Wait for it to finish, then update.":
        "Bir yükleme zaten sürüyor. Bitmesini bekle, sonra güncelle.",
    "Another LiveContainer": "Başka bir LiveContainer",
    "Couldn't make %@: %@": "%@ oluşturulamadı: %@",
    "Downloading %@": "%@ indiriliyor",
    "Each extension is signed with a profile of its own, and takes one more of your Apple ID's App IDs: %d here.":
        "Her uzantı kendi profiliyle imzalanır ve Apple kimliğinin App ID'lerinden birini daha kullanır: burada %d.",
    "Extensions": "Uzantılar",
    "Extensions are signed with the app's profile and take no App IDs. If iOS refuses the app that way, or an extension doesn't work, give each its own.":
        "Uzantılar uygulamanın profiliyle imzalanır ve App ID kullanmaz. iOS uygulamayı bu şekilde reddederse ya da bir uzantı çalışmazsa her birine ayrı bir App ID ver.",
    "Extensions refused": "Uzantılar reddedildi",
    "Install without extensions": "Uzantılar olmadan yükle",
    "Its Apple Watch app is left out: it can't be sideloaded with the app.":
        "Apple Watch uygulaması dışarıda bırakılır: uygulamayla birlikte yüklenemez.",
    "Its widgets, share sheets and other extensions aren't installed.":
        "Araç takımları, paylaşım menüleri ve diğer uzantıları yüklenmez.",
    "Leave out all extensions": "Tüm uzantıları dışarıda bırak",
    "Nothing was updated.": "Hiçbir şey güncellenmedi.",
    "Runs more of LiveContainer's apps at once: a copy with its own name and icon, without SideStore, that shares its apps. It's made from this LiveContainer and picked as your .ipa. Then tap Install.":
        "LiveContainer'ın daha çok uygulamasını aynı anda çalıştırır: kendi adı ve simgesi olan, SideStore içermeyen ve uygulamalarını paylaşan bir kopya. Bu LiveContainer'dan oluşturulur ve .ipa dosyan olarak seçilir. Ardından Yükle'ye dokun.",
    "Show your App IDs": "App ID'lerini göster",
    "Signed as an App ID you have already, the app takes no new one. It replaces the app installed with it, and opens that app's data.":
        "Zaten sahip olduğun bir App ID ile imzalanan uygulama yeni bir tane kullanmaz. O App ID ile yüklü uygulamanın yerine geçer ve onun verilerini açar.",
    "Signed as the App ID %@, chosen under App IDs, it installs as that.":
        "App ID'ler bölümünde seçilen %@ App ID'siyle imzalanır ve onunla yüklenir.",
    "Signing registers an App ID for the app and one for each extension, as set under Customize. Each counts for 7 days.":
        "İmzalama, Özelleştir'de ayarlandığı gibi uygulama için bir, her uzantı için de birer App ID kaydeder. Her biri 7 gün sayılır.",
    "The app's own": "Uygulamanın kendisininki",
    "These are downloaded, signed with your Apple ID and installed over the copies on this device, keeping their data: %@.":
        "Bu uygulamalar indirilecek, Apple kimliğinle imzalanacak ve verileri korunarak bu cihazdaki kopyaların üzerine yüklenecek: %@.",
    "These are downloaded, signed with your certificate and installed over the copies on this device, keeping their data: %@.":
        "Bu uygulamalar indirilecek, sertifikanla imzalanacak ve verileri korunarak bu cihazdaki kopyaların üzerine yüklenecek: %@.",
    "This Apple ID has no App IDs yet.": "Bu Apple kimliğinin henüz App ID'si yok.",
    "Update all": "Tümünü güncelle",
    "Update all apps?": "Tüm uygulamalar güncellensin mi?",
    "Updated %d of %d apps.": "%d / %d uygulama güncellendi.",
    "Updated.": "Güncellendi.",
    "Updating %@": "%@ güncelleniyor",
    "Your choice for %@ is saved. Tap Install again to sign it that way.":
        "%@ için seçimin kaydedildi. Bu şekilde imzalamak için Yükle'ye yeniden dokun.",
    "iOS refused %@ with its extensions (%@). Install it from the Install tab: under Advanced › Customize › Extensions, give each extension an App ID or leave them out.":
        "iOS, %@ uygulamasını uzantılarıyla reddetti (%@). Yükle sekmesinden yükle: Gelişmiş › Özelleştir › Uzantılar altında her uzantıya bir App ID ver ya da onları dışarıda bırak.",
    "iOS refused %@ with its extensions signed with the app's profile. Sign it again another way? Your choice is kept for this app's refreshes.":
        "iOS, uzantıları uygulamanın profiliyle imzalanan %@ uygulamasını reddetti. Başka bir şekilde yeniden imzalansın mı? Seçimin bu uygulamanın yenilemeleri için saklanır.",
    "iOS refused %@ with its extensions. Open iLoader X and choose how to go on.":
        "iOS, %@ uygulamasını uzantılarıyla reddetti. iLoader X'i aç ve nasıl devam edileceğini seç.",
    "iOS refused %@ with its extensions. Sign it again without them? Your choice is kept for this app's refreshes.":
        "iOS, %@ uygulamasını uzantılarıyla reddetti. Uzantılar olmadan yeniden imzalansın mı? Seçimin bu uygulamanın yenilemeleri için saklanır.",
    "the file its source has isn't this app, so it wasn't kept":
        "kaynağındaki dosya bu uygulama değil, bu yüzden saklanmadı",
]
