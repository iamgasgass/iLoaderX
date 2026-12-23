import Foundation
import Observation
import Security
import SideInstallerFFI

// Signing with a certificate and provisioning profile the user imported, in
// place of the Apple ID: a paid developer account's development or
// distribution certificate, which lasts a year, or an enterprise one. They're
// imported in Settings › Signing. Signing with one asks Apple nothing (`si_sign_ipa_with_identity`): there's no
// sign-in, App ID or device to register, and an app lasts until the profile or
// the certificate runs out, not seven days.

/// What `si_identity_inspect` reads off a certificate archive and a profile.
struct SigningIdentityInfo: Codable, Hashable {
    struct Certificate: Codable, Hashable {
        let name: String
        let teamID: String
        let teamName: String
        let serial: String
        let notBefore: Date
        let notAfter: Date
        let sha256: String

        enum CodingKeys: String, CodingKey {
            case name, serial, sha256
            case teamID = "team_id"
            case teamName = "team_name"
            case notBefore = "not_before"
            case notAfter = "not_after"
        }
    }

    /// What a profile lets apps signed with it be installed through.
    enum Kind: String, Codable {
        /// The devices it lists, debuggable.
        case development
        /// The devices it lists.
        case adhoc
        /// Any device: in-house distribution.
        case enterprise
        /// The App Store and TestFlight only, which iLoader X can't use.
        case appstore

        var title: String {
            switch self {
            case .development: return L("Development")
            case .adhoc:       return L("Ad Hoc")
            case .enterprise:  return L("Enterprise")
            case .appstore:    return L("App Store")
            }
        }
    }

    struct Profile: Codable, Hashable {
        let name: String
        let uuid: String
        let teamID: String
        let teamName: String
        let appID: String
        /// The App ID without its team: `*`, `com.example.*` or one bundle ID.
        let bundleID: String
        let kind: Kind
        let created: Date?
        let expires: Date?
        let devices: [String]
        let allDevices: Bool
        let platforms: [String]
        let entitlements: [String]
        /// The app groups it grants. Nil for a certificate imported before
        /// they were recorded, or when the profile doesn't list them by name.
        let appGroups: [String]?

        enum CodingKeys: String, CodingKey {
            case name, uuid, kind, created, expires, devices, platforms, entitlements
            case appGroups = "app_groups"
            case teamID = "team_id"
            case teamName = "team_name"
            case appID = "app_id"
            case bundleID = "bundle_id"
            case allDevices = "all_devices"
        }
    }

    /// Why a pair can't sign anything iOS installs.
    enum Problem: String, Codable {
        case certificateNotInProfile = "certificate_not_in_profile"
        case appStoreProfile = "app_store_profile"
        case otherPlatform = "other_platform"
        case profileExpired = "profile_expired"
        case certificateExpired = "certificate_expired"
        case unknownIssuer = "unknown_issuer"

        var explanation: String {
            switch self {
            case .certificateNotInProfile:
                return L("This provisioning profile wasn't made for this certificate. Use the profile that lists it.")
            case .appStoreProfile:
                return L("This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.")
            case .otherPlatform:
                return L("This provisioning profile isn't for iOS.")
            case .profileExpired:
                return L("This provisioning profile has expired.")
            case .certificateExpired:
                return L("This certificate has expired.")
            case .unknownIssuer:
                return L("iLoader X can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.")
            }
        }
    }

    let certificate: Certificate
    let profile: Profile
    let problem: Problem?

    /// When signing with it stops working: whichever runs out first.
    var expires: Date {
        min(certificate.notAfter, profile.expires ?? certificate.notAfter)
    }

    var isExpired: Bool { expires <= Date() }

    /// True when apps signed with it can be installed on the device `udid`.
    func covers(udid: String) -> Bool {
        profile.allDevices || profile.devices.contains { $0.caseInsensitiveCompare(udid) == .orderedSame }
    }

    /// True for a free Apple ID's seven-day profile, which a certificate
    /// exported from another app may come with: its apps need trusting the
    /// same way as iLoader X's own.
    var isFreeAccountProfile: Bool {
        guard profile.kind == .development, let created = profile.created,
              let expires = profile.expires else { return false }
        return expires.timeIntervalSince(created) < 8 * 86_400
    }

    /// The bundle ID an app identified as `original` is signed as, as the
    /// Rust core decides it: its own, except under `com.example.*` for an app
    /// outside it, which goes under it whole. An explicit App ID keeps it too
    /// (signed with the profile's application-identifier, as Feather does).
    func bundleID(for original: String) -> String {
        let pattern = profile.bundleID
        guard pattern.hasSuffix("*") else { return original }
        let prefix = String(pattern.dropLast())
        if prefix.isEmpty || (original.hasPrefix(prefix) && original.count > prefix.count) { return original }
        return prefix + original
    }

    /// False when the profile is known to grant no app group SideStore takes
    /// as its own, one whose name contains "group.com.SideStore.SideStore":
    /// an app is signed with the profile's groups as they are, and SideStore
    /// won't start without that one. True whenever that can't be told.
    var canSignSideStore: Bool {
        guard let groups = profile.appGroups else {
            return profile.entitlements.contains("com.apple.security.application-groups")
        }
        return groups.contains { $0.contains("group.com.SideStore.SideStore") || $0.contains("*") }
    }

    /// The team, as Settings shows it.
    var teamText: String {
        profile.teamName.isEmpty ? profile.teamID : "\(profile.teamName) (\(profile.teamID))"
    }
}

/// A certificate and profile kept in `SigningIdentityStore`.
struct ImportedCertificate: Codable, Identifiable, Hashable {
    let id: UUID
    let info: SigningIdentityInfo
    let added: Date
}

/// What a run signs with: an imported certificate's files and password, read
/// once when it starts.
struct SigningFiles {
    let id: UUID
    let info: SigningIdentityInfo
    let p12Path: String
    let profilePath: String
    let password: String
}

enum SigningIdentityError: LocalizedError {
    case wrongPassword
    case unusable(SigningIdentityInfo.Problem?, String)
    case unreadable(String)
    case storage(String)
    /// A kept certificate's files or password are gone.
    case missing(String)

    var errorDescription: String? {
        switch self {
        case .wrongPassword:
            return L("That password doesn't open the .p12 file.")
        case .unusable(let problem, let raw):
            return problem?.explanation ?? raw
        case .unreadable(let raw):
            return L("Couldn't read the files: %@", raw)
        case .storage(let raw):
            return L("Couldn't save the certificate: %@", raw)
        case .missing(let name):
            return L("The certificate “%@” can't be read anymore. Import it again under Settings › Signing.", name)
        }
    }
}

/// The certificates imported to sign with, and which one Install and
/// refreshes use. Each is a folder under Application Support, which is kept
/// out of backups, holding the .p12 and the profile; its password is in the
/// Keychain, on this iPhone only. Used on the main thread.
@Observable
final class SigningIdentityStore {
    static let shared = SigningIdentityStore()

    private(set) var certificates: [ImportedCertificate] = []

    /// The certificate Install and refreshes sign with; nil for the Apple ID.
    var selectedID: UUID? {
        didSet {
            UserDefaults.standard.set(selectedID?.uuidString, forKey: Self.selectionKey)
        }
    }

    var selected: ImportedCertificate? {
        selectedID.flatMap { id in certificates.first { $0.id == id } }
    }

    private static let selectionKey = "signingCertificateID"
    private static let service = "com.iamgasgass.iloaderx.signingCertificate"
    private static let accessibility = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly

    private init() {
        if let data = try? Data(contentsOf: Self.index),
           let saved = try? Self.decoder.decode([ImportedCertificate].self, from: data) {
            certificates = saved
        }
        let saved = UserDefaults.standard.string(forKey: Self.selectionKey).flatMap(UUID.init(uuidString:))
        selectedID = saved.flatMap { id in certificates.contains { $0.id == id } ? id : nil }
    }

    // MARK: Reading a pair

    /// Reads `p12`, opened with `password`, and `profile` as signing would,
    /// refusing a pair iOS wouldn't install anything signed with. Blocks
    /// briefly: call it off the main thread.
    static func inspect(p12: Data, password: String, profile: Data) throws -> SigningIdentityInfo {
        var json: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = p12.withUnsafeBytes { p12Bytes in
            profile.withUnsafeBytes { profileBytes in
                si_identity_inspect(p12Bytes.bindMemory(to: UInt8.self).baseAddress, p12.count, password,
                                    profileBytes.bindMemory(to: UInt8.self).baseAddress, profile.count,
                                    &json, &error)
            }
        }
        let text = json.map { String(cString: $0) }
        json.map { si_string_free($0) }
        let message = error.map { String(cString: $0) } ?? "rc=\(rc)"
        error.map { si_string_free($0) }
        let info = text.flatMap { try? decoder.decode(SigningIdentityInfo.self, from: Data($0.utf8)) }
        switch rc {
        case 0:
            guard let info else { throw SigningIdentityError.unreadable(message) }
            return info
        case 3:
            throw SigningIdentityError.wrongPassword
        case 4:
            throw SigningIdentityError.unusable(info?.problem, message)
        default:
            throw SigningIdentityError.unreadable(message)
        }
    }

    // MARK: Keeping them

    /// Keeps a pair `inspect` accepted, as `info`, and picks it to sign with.
    /// The same certificate imported again with a profile for the same App ID,
    /// a renewed one say, takes the earlier one's place.
    @discardableResult
    func add(p12: Data, password: String, profile: Data, info: SigningIdentityInfo) throws -> ImportedCertificate {
        let earlier = certificates.first {
            $0.info.certificate.sha256 == info.certificate.sha256 && $0.info.profile.appID == info.profile.appID
        }
        let id = earlier?.id ?? UUID()
        let folder = Self.folder(id)
        do {
            try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
            try p12.write(to: Self.p12URL(id), options: .atomic)
            try profile.write(to: Self.profileURL(id), options: .atomic)
        } catch {
            if earlier == nil { try? FileManager.default.removeItem(at: folder) }
            throw SigningIdentityError.storage(error.localizedDescription)
        }
        if let status = Self.keychainWrite(password, for: id) {
            if earlier == nil { try? FileManager.default.removeItem(at: folder) }
            throw SigningIdentityError.storage("Keychain error \(status)")
        }
        let entry = ImportedCertificate(id: id, info: info, added: Date())
        certificates.removeAll { $0.id == id }
        certificates.insert(entry, at: 0)
        persist()
        selectedID = id
        return entry
    }

    func remove(_ certificate: ImportedCertificate) {
        try? FileManager.default.removeItem(at: Self.folder(certificate.id))
        Self.keychainDelete(certificate.id)
        certificates.removeAll { $0.id == certificate.id }
        persist()
        if selectedID == certificate.id { selectedID = nil }
    }

    /// The files to sign with `certificate`, and its password.
    func files(for certificate: ImportedCertificate) throws -> SigningFiles {
        let p12 = Self.p12URL(certificate.id), profile = Self.profileURL(certificate.id)
        let fm = FileManager.default
        guard fm.fileExists(atPath: p12.path), fm.fileExists(atPath: profile.path),
              let password = Self.keychainRead(certificate.id) else {
            throw SigningIdentityError.missing(certificate.info.certificate.name)
        }
        return SigningFiles(id: certificate.id, info: certificate.info, p12Path: p12.path,
                            profilePath: profile.path, password: password)
    }

    private func persist() {
        guard let data = try? Self.encoder.encode(certificates) else { return }
        try? data.write(to: Self.index, options: .atomic)
    }

    private static var index: URL {
        PrivateStore.signingCertificates.appendingPathComponent("certificates.json")
    }

    private static func folder(_ id: UUID) -> URL {
        PrivateStore.signingCertificates.appendingPathComponent(id.uuidString, isDirectory: true)
    }

    private static func p12URL(_ id: UUID) -> URL {
        folder(id).appendingPathComponent("certificate.p12")
    }

    private static func profileURL(_ id: UUID) -> URL {
        folder(id).appendingPathComponent("profile.mobileprovision")
    }

    /// Dates as the Rust core writes them, unix seconds.
    private static var decoder: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .secondsSince1970
        return decoder
    }

    private static var encoder: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .secondsSince1970
        return encoder
    }

    // MARK: Keychain

    private static func query(_ id: UUID) -> [String: Any] {
        [kSecClass as String: kSecClassGenericPassword,
         kSecAttrService as String: service,
         kSecAttrAccount as String: id.uuidString]
    }

    private static func keychainRead(_ id: UUID) -> String? {
        var q = query(id)
        q[kSecReturnData as String] = true
        q[kSecMatchLimit as String] = kSecMatchLimitOne
        var out: CFTypeRef?
        guard SecItemCopyMatching(q as CFDictionary, &out) == errSecSuccess,
              let data = out as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    /// Returns nil on success, or the `OSStatus` that stopped the write.
    private static func keychainWrite(_ password: String, for id: UUID) -> OSStatus? {
        let data = Data(password.utf8)
        let update = SecItemUpdate(query(id) as CFDictionary,
                                   [kSecValueData as String: data,
                                    kSecAttrAccessible as String: accessibility] as CFDictionary)
        if update == errSecSuccess { return nil }
        guard update == errSecItemNotFound else { return update }
        var add = query(id)
        add[kSecValueData as String] = data
        add[kSecAttrAccessible as String] = accessibility
        let status = SecItemAdd(add as CFDictionary, nil)
        return status == errSecSuccess ? nil : status
    }

    private static func keychainDelete(_ id: UUID) {
        SecItemDelete(query(id) as CFDictionary)
    }
}

// MARK: - Certificate zips

/// The .p12 and .mobileprovision a zip holds, the way certificate sellers hand
/// them out (often with a `readme.txt` naming the password), and the passwords
/// worth trying.
struct CertificateZip {
    let p12: Data
    let p12Name: String
    let profile: Data
    let profileName: String
    /// The password the readme names, if it names one.
    var passwords: [String]

    /// Reads the zip at `url`. Nil when it doesn't hold both files.
    static func read(at url: URL) -> CertificateZip? {
        guard let files = IPALibrary.archiveFiles(at: url) else { return nil }
        // macOS metadata and hidden files aside; nothing here is megabytes.
        let usable = files.filter { file in
            let name = (file.path as NSString).lastPathComponent
            return !file.path.hasPrefix("__MACOSX/") && !name.hasPrefix(".")
                && file.size > 0 && file.size <= 4 << 20
        }
        func first(_ extensions: Set<String>) -> IPALibrary.ArchiveFile? {
            usable.first { extensions.contains(($0.path as NSString).pathExtension.lowercased()) }
        }
        guard let p12File = first(["p12", "pfx"]), let profileFile = first(["mobileprovision"]),
              let p12 = IPALibrary.contents(of: p12File, in: url),
              let profile = IPALibrary.contents(of: profileFile, in: url)
        else { return nil }
        var passwords: [String] = []
        if let readme = first(["txt"]).flatMap({ IPALibrary.contents(of: $0, in: url) }),
           let text = String(data: readme, encoding: .utf8),
           let named = password(inReadme: text) {
            passwords.append(named)
        }
        return CertificateZip(p12: p12, p12Name: (p12File.path as NSString).lastPathComponent,
                              profile: profile, profileName: (profileFile.path as NSString).lastPathComponent,
                              passwords: passwords)
    }

    /// The password a seller's readme names, on a line such as
    /// "Password is secret", "Password: x" or "p12 password = x".
    static func password(inReadme text: String) -> String? {
        for line in text.split(whereSeparator: \.isNewline) {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            guard let label = trimmed.range(of: #"^(?:p12\s+|certificate\s+)?password\s*(?:is\b|:|=)\s*"#,
                                            options: [.regularExpression, .caseInsensitive])
            else { continue }
            var value = trimmed[label.upperBound...].trimmingCharacters(in: .whitespaces)
            for quote in ["\"", "'", "`", "“"] where value.hasPrefix(quote) {
                value = String(value.dropFirst())
                for end in ["\"", "'", "`", "”"] where value.hasSuffix(end) { value = String(value.dropLast()) }
            }
            if !value.isEmpty { return value }
        }
        return nil
    }
}
