import Foundation
import SideInstallerFFI

/// Installs SideStore and AltStore already signed in with the Apple ID that
/// signs them.
///
/// Neither has a way to be told an account that doesn't end in a question, so
/// iLoader X adds a small library of its own to the store it signs,
/// SignInCourier (signin-courier/), and leaves a note in the store's container
/// once it's installed. The first time the store opens, the library moves the
/// note into the store's Keychain, marks the account active in its database,
/// and deletes the note.
///
/// SideStore takes the developer-portal token of this sign-in in place of the
/// password, so it's never given the password. AltStore, and SideStore builds
/// from before it kept tokens, sign in with the password only: they get it
/// when Settings › Refresh allows it, and otherwise ask for it as ever.
enum StoreSignIn {

    /// Settings: SideStore opens signed in. On unless turned off.
    static let key = "signsIntoStores"
    /// Settings: a store that needs the password for that gets it. Off
    /// unless turned on.
    static let passwordKey = "handsStoresPassword"

    static var isOn: Bool { UserDefaults.standard.object(forKey: key) as? Bool ?? true }
    static var tokenTravels: Bool {
        !AnisetteServer.isOnDevice(UserDefaults.standard.string(forKey: Engine.anisetteURLKey) ?? "")
    }
    static var mayHandPassword: Bool { UserDefaults.standard.bool(forKey: passwordKey) }

    /// The library's name in the store's Frameworks folder, and how the
    /// store's binary asks for it.
    static let libraryName = "SignInCourier.dylib"
    static let loadPath = "@executable_path/Frameworks/SignInCourier.dylib"
    /// In every SideStore build that signs in with a token: the Keychain name
    /// it keeps it under.
    private static let tokenMarker = Data("appleIDXcodeToken".utf8)
    /// How long a store that isn't opened keeps its note. The library throws
    /// away an older one unread.
    static let noteLifetime: TimeInterval = 7 * 86_400

    /// A store as found in an unpacked app.
    struct Store: Equatable {
        enum Kind: Equatable { case sideStore, sideStoreInLiveContainer, altStore }
        let kind: Kind
        /// The binary to load the library, inside the app.
        let executable: URL
        /// It signs in with a token.
        let takesToken: Bool

        /// The Keychain services it may keep its sign-in under: SideStore uses
        /// LiveContainer's bundle ID inside it, and its own in older builds.
        var services: [String] {
            switch kind {
            case .sideStore:                ["com.SideStore.SideStore"]
            case .sideStoreInLiveContainer: ["com.kdt.livecontainer", "com.SideStore.SideStore"]
            case .altStore:                 ["com.rileytestut.AltStore"]
            }
        }

        /// Where the note goes, relative to the installed app's container: the
        /// store's own Library, which isn't shown in the Files app (in
        /// LiveContainer it's inside Documents, which is).
        var notePath: String {
            let home = kind == .sideStoreInLiveContainer ? "Documents/SideStore/" : ""
            return home + "Library/Preferences/signin-courier.plist"
        }
    }

    // MARK: Before signing

    /// The store in the unpacked app at `app`, nil for any other app.
    ///
    /// `tokenTravels`: a token can be handed over. One signed in with this
    /// iPhone's own anisette can't, since it only works with an identity that
    /// SideStore has no way to use; a store is then treated as one that wants
    /// the password.
    static func store(inAppAt app: URL, tokenTravels: Bool = StoreSignIn.tokenTravels) -> Store? {
        func plist(_ bundle: URL) -> [String: Any]? {
            guard let data = try? Data(contentsOf: bundle.appendingPathComponent("Info.plist")) else { return nil }
            return (try? PropertyListSerialization.propertyList(from: data, format: nil)) as? [String: Any]
        }
        /// As published, or with the team an earlier signing added.
        func named(_ id: String, _ base: String) -> Bool { id == base || id.hasPrefix(base + ".") }
        guard let info = plist(app), let id = info["CFBundleIdentifier"] as? String,
              let name = info["CFBundleExecutable"] as? String else { return nil }

        let kind: Store.Kind
        let executable: URL
        if named(id, "com.SideStore.SideStore") {
            (kind, executable) = (.sideStore, app.appendingPathComponent(name))
        } else if AltStorePairingHandoff.isAltStore(bundleID: id) {
            (kind, executable) = (.altStore, app.appendingPathComponent(name))
        } else {
            let framework = app.appendingPathComponent("Frameworks/SideStoreApp.framework", isDirectory: true)
            guard let guest = plist(framework), named(guest["CFBundleIdentifier"] as? String ?? "", "com.SideStore.SideStore"),
                  let guestName = guest["CFBundleExecutable"] as? String else { return nil }
            (kind, executable) = (.sideStoreInLiveContainer, framework.appendingPathComponent(guestName))
        }
        guard let binary = try? Data(contentsOf: executable, options: .mappedIfSafe) else { return nil }
        return Store(kind: kind, executable: executable,
                     takesToken: kind != .altStore && tokenTravels && binary.range(of: tokenMarker) != nil)
    }

    /// True when the app at `path`, unpacked or signed, carries the library.
    static func isCarried(byAppAt path: String) -> Bool {
        FileManager.default.fileExists(atPath: path + "/Frameworks/" + libraryName)
    }

    /// The app to sign for `ipa`, an IPA or an app already unpacked: when it's
    /// a store that can open signed in, unpacked and carrying the library.
    /// Anything that stops that leaves the store as it was, and it asks for
    /// the Apple ID as ever. Blocking: the sign queues call it.
    static func prepare(ipa: String, log: (String) -> Void) -> String {
        guard isOn else { return ipa }
        let isUnpacked = (ipa as NSString).pathExtension == "app"
        if !isUnpacked {
            // Unpacking takes a while: only for an app that can be a store.
            guard let id = IPALibrary.appInfo(at: URL(fileURLWithPath: ipa))?.bundleID,
                  ["com.SideStore.SideStore", "com.rileytestut.AltStore", "com.kdt.livecontainer"]
                    .contains(where: { id == $0 || id.hasPrefix($0 + ".") }) else { return ipa }
        }
        var app = ipa
        if !isUnpacked {
            var unpacked: UnsafeMutablePointer<CChar>?
            var error: UnsafeMutablePointer<CChar>?
            guard si_extract_ipa(ipa, &unpacked, &error) == 0, let unpacked else {
                log("Couldn't unpack the store to have it open signed in (\(error.map { String(cString: $0) } ?? "no reason")).")
                error.map { si_string_free($0) }
                return ipa
            }
            app = String(cString: unpacked)
            si_string_free(unpacked)
        }
        let url = URL(fileURLWithPath: app)
        guard let store = store(inAppAt: url) else { return app }
        guard store.takesToken || mayHandPassword else {
            guard tokenTravels else {
                log("This sign-in uses this iPhone's own anisette, which another app can't use, so the store asks for the Apple ID when it opens. To have it open signed in, turn off Settings › Anisette Server › Make anisette on this iPhone.")
                return app
            }
            log("This store signs in with the password only, which iLoader X doesn't hand over unless Settings says so. It asks for it when it opens.")
            return app
        }
        do {
            try add(to: store, inAppAt: url)
            log("Added SignInCourier to the store, so it opens signed in.")
        } catch {
            try? FileManager.default.removeItem(at: url.appendingPathComponent("Frameworks/" + libraryName))
            log("⚠️ Couldn't have the store open signed in (\(error.localizedDescription)). It asks for the Apple ID instead.")
        }
        return app
    }

    static func add(to store: Store, inAppAt app: URL) throws {
        guard let library = Bundle.main.url(forResource: "SignInCourier", withExtension: "bin") else {
            throw EngineError.message("SignInCourier is missing from this build of iLoader X")
        }
        let frameworks = app.appendingPathComponent("Frameworks", isDirectory: true)
        try FileManager.default.createDirectory(at: frameworks, withIntermediateDirectories: true)
        try Data(contentsOf: library).write(to: frameworks.appendingPathComponent(libraryName))
        // Weakly: should the library ever go missing, the store still opens.
        try MachOEditor.addDylib(loadPath, to: store.executable, weak: true)
    }

    // MARK: After the install

    /// What `si_store_signin` reads off the session.
    struct SignIn: Decodable {
        struct Account: Decodable { let identifier, first_name, last_name: String }
        struct Team: Decodable { let identifier, name: String; let type: Int }
        let email, adsid, token: String
        let token_expires: Double
        let anisette_identifier, anisette_adi_pb: String
        let certificate, certificate_password: String
        let account: Account
        let team: Team
    }

    /// The note for `store` (its format is in SignInCourier.m); nil when the
    /// sign-in lacks what that store needs. `ios`: the version on the device
    /// it goes on, when known.
    static func note(for store: Store, signIn: SignIn, password: String?, udid: String?, ios: String?,
                     now: Date = Date()) -> [String: Any]? {
        guard !signIn.email.isEmpty, !signIn.team.identifier.isEmpty else { return nil }
        var keychain: [String: Any] = ["appleIDEmailAddress": signIn.email]
        var until = now.addingTimeInterval(noteLifetime)
        if store.takesToken {
            guard !signIn.adsid.isEmpty, !signIn.token.isEmpty,
                  !signIn.anisette_identifier.isEmpty, !signIn.anisette_adi_pb.isEmpty else { return nil }
            keychain["appleIDAdsid"] = signIn.adsid
            keychain["appleIDXcodeToken"] = signIn.token
            // The token goes with the identity it was issued to.
            keychain["identifier"] = signIn.anisette_identifier
            keychain["adiPb"] = signIn.anisette_adi_pb
            if let udid, !udid.isEmpty { keychain["deviceUDID"] = udid }
            if signIn.token_expires > 0 {
                until = min(until, Date(timeIntervalSince1970: signIn.token_expires))
            }
        } else {
            guard let password, !password.isEmpty else { return nil }
            keychain["appleIDPassword"] = password
        }
        if let p12 = Data(base64Encoded: signIn.certificate), !p12.isEmpty {
            keychain["signingCertificate"] = p12
            keychain["signingCertificatePassword"] = signIn.certificate_password
        }
        var defaults: [String: Any] = [:]
        // Signing has just registered the device with this team.
        if store.takesToken { defaults["isDeviceRegistered"] = true }
        if signIn.team.type == 1, store.kind == .altStore || limitsActiveApps(ios) { defaults["activeAppsLimit"] = 3 }
        return [
            "format": 1,
            "until": until,
            "services": store.services,
            "keychain": keychain,
            "defaults": defaults,
            "account": ["identifier": signIn.account.identifier, "appleID": signIn.email,
                        "firstName": signIn.account.first_name, "lastName": signIn.account.last_name],
            "team": ["identifier": signIn.team.identifier, "name": signIn.team.name, "type": signIn.team.type],
        ]
    }

    /// Whether SideStore keeps to iOS's 3 apps for a free Apple ID on `ios`:
    /// it doesn't where the limit could be lifted, before 18.7.2 and on
    /// 26.0 and 26.0.1.
    static func limitsActiveApps(_ ios: String?) -> Bool {
        guard let ios else { return false }
        let first = ios.hasPrefix("18.") ? "18.7.2" : "26.0.2"
        return ios.compare(first, options: .numeric) != .orderedAscending
    }
}
