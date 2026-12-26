import Foundation

/// What the expiry widgets show: written by the app (`ExpiryCenter`) and read
/// by the widget extension, so this file is in both.
struct ExpirySnapshot: Codable, Equatable {
    struct App: Codable, Equatable {
        let bundleID: String
        let name: String
        let expires: Date
    }

    /// The widgets' words, in the app's language: the extension has no
    /// translations of its own.
    struct Texts: Codable, Equatable {
        var title = "My apps"
        var empty = "No apps yet"
        var expired = "Expired"
        var today = "Expires today"
        var tomorrow = "Expires tomorrow"
        /// With the number of days in it.
        var days = "Expires in %d days"
        /// With the number of apps left out in it.
        var more = "%d more"
        var locale = "en"
    }

    /// The soonest to expire first.
    var apps: [App] = []
    var texts = Texts()
    /// The colour picked in the app.
    var color = RGBColor.standardAccent

    // MARK: Days

    /// Whole days left, by the calendar, as My apps counts them; negative
    /// once it has expired.
    static func days(until expires: Date, now: Date, calendar: Calendar = .current) -> Int {
        if expires <= now { return -1 }
        return calendar.dateComponents([.day], from: calendar.startOfDay(for: now),
                                       to: calendar.startOfDay(for: expires)).day ?? 0
    }

    func text(for app: App, now: Date, calendar: Calendar = .current) -> String {
        switch Self.days(until: app.expires, now: now, calendar: calendar) {
        case ..<0:          texts.expired
        case 0:             texts.today
        case 1:             texts.tomorrow
        case let days:      String(format: texts.days, days)
        }
    }

    /// When what's shown changes after `now`: at each midnight of the coming
    /// week, and as an app expires.
    func changes(after now: Date, calendar: Calendar = .current) -> [Date] {
        let today = calendar.startOfDay(for: now)
        let midnights = (1...7).compactMap { calendar.date(byAdding: .day, value: $0, to: today) }
        let end = midnights.last ?? now
        return Set(midnights + apps.map(\.expires).filter { $0 > now && $0 < end }).sorted()
    }

    // MARK: Where it's kept

    private static let fileName = "expiry-widget.json"

    /// The app group iLoader X and its extension were both signed with, nil
    /// when there's none. Which one depends on who signed them, so it's read
    /// from the profile rather than fixed: iLoader X and siboot X name it
    /// after the app's bundle ID.
    static let group: String? = {
        // The extension is in the app's PlugIns.
        var bundle = Bundle.main.bundleURL
        if bundle.pathExtension == "appex" {
            bundle = bundle.deletingLastPathComponent().deletingLastPathComponent()
        }
        let app = Bundle(url: bundle)?.bundleIdentifier ?? ""
        let profile = Bundle.main.bundleURL.appendingPathComponent("embedded.mobileprovision")
        guard let data = try? Data(contentsOf: profile) else { return nil }
        return preferred(among: groups(inProfile: data), for: app).first {
            FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: $0) != nil
        }
    }()

    /// The groups a provisioning profile grants: its plist sits in the clear
    /// inside the signed message.
    static func groups(inProfile data: Data) -> [String] {
        guard let start = data.range(of: Data("<?xml".utf8)),
              let end = data.range(of: Data("</plist>".utf8), in: start.lowerBound..<data.endIndex),
              let plist = try? PropertyListSerialization.propertyList(
                from: data.subdata(in: start.lowerBound..<end.upperBound), format: nil) as? [String: Any],
              let entitlements = plist["Entitlements"] as? [String: Any]
        else { return [] }
        return entitlements["com.apple.security.application-groups"] as? [String] ?? []
    }

    /// The groups in an order the app and the extension agree on: the one
    /// named after the app first.
    static func preferred(among groups: [String], for app: String) -> [String] {
        groups.sorted { a, b in
            let (x, y) = (a == "group." + app, b == "group." + app)
            return x == y ? a < b : x
        }
    }

    private static var file: URL? {
        group.flatMap { FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: $0) }?
            .appendingPathComponent(fileName)
    }

    static func read() -> ExpirySnapshot? {
        file.flatMap { try? Data(contentsOf: $0) }.flatMap { try? JSONDecoder().decode(Self.self, from: $0) }
    }

    /// True when it was written.
    @discardableResult
    func write() -> Bool {
        guard let file = Self.file, let data = try? JSONEncoder().encode(self) else { return false }
        return (try? data.write(to: file, options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])) != nil
    }
}
