import Foundation
import Testing
@testable import iLoaderX

/// What the expiry widgets, the reminders and the background refresh go by.
@Suite("App expiry")
struct ExpiryTests {

    private var calendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "Europe/Rome")!
        return calendar
    }

    private func date(_ text: String) -> Date {
        let format = DateFormatter()
        format.locale = Locale(identifier: "en_US_POSIX")
        format.timeZone = calendar.timeZone
        format.dateFormat = "yyyy-MM-dd HH:mm"
        return format.date(from: text)!
    }

    private func app(_ name: String, _ expires: String) -> ExpirySnapshot.App {
        .init(bundleID: name, name: name, expires: date(expires))
    }

    @Test("Days are counted by the calendar, as My apps does")
    func days() {
        let snapshot = ExpirySnapshot(apps: [])
        let expiring = app("A", "2026-12-28 09:00")
        func text(_ now: String) -> String { snapshot.text(for: expiring, now: date(now), calendar: calendar) }
        #expect(text("2026-12-26 23:59") == "Expires in 2 days")
        #expect(text("2026-12-27 00:00") == "Expires tomorrow")
        #expect(text("2026-12-28 08:59") == "Expires today")
        #expect(text("2026-12-28 09:00") == "Expired")
    }

    @Test("A widget changes at midnight and as an app expires")
    func changes() {
        let snapshot = ExpirySnapshot(apps: [app("A", "2026-12-28 09:00"), app("B", "2027-03-01 09:00")])
        let changes = snapshot.changes(after: date("2026-12-26 12:00"), calendar: calendar)
        #expect(changes.count == 8)
        #expect(changes.prefix(3) == [date("2026-12-27 00:00"), date("2026-12-28 00:00"), date("2026-12-28 09:00")])
    }

    @Test("What's written is what's read")
    func coding() throws {
        let snapshot = ExpirySnapshot(apps: [app("A", "2026-12-28 09:00")])
        #expect(try JSONDecoder().decode(ExpirySnapshot.self, from: JSONEncoder().encode(snapshot)) == snapshot)
    }

    @Test("The app group is read from the profile, the app's own first")
    func groups() throws {
        let plist = try PropertyListSerialization.data(fromPropertyList: [
            "Entitlements": ["com.apple.security.application-groups": ["group.a", "group.com.iamgasgass.iloaderx.T"]],
        ], format: .xml, options: 0)
        let profile = Data([0x30, 0x82, 0xFF]) + plist + Data([0x00, 0x31])
        let groups = ExpirySnapshot.groups(inProfile: profile)
        #expect(ExpirySnapshot.preferred(among: groups, for: "com.iamgasgass.iloaderx.T")
                == ["group.com.iamgasgass.iloaderx.T", "group.a"])
        #expect(ExpirySnapshot.groups(inProfile: Data("nothing".utf8)).isEmpty)
    }

    @Test("Apps that expire on one day share a reminder, and a time gone by has none")
    func reminders() {
        let apps = [app("A", "2026-12-28 09:00"), app("B", "2026-12-28 20:00"), app("C", "2026-12-27 09:00"),
                    app("D", "2026-12-20 09:00")]
        #expect(ExpiryCenter.reminders(for: apps, lead: 1, now: date("2026-12-26 12:00"), calendar: calendar)
                == [.init(at: date("2026-12-27 10:00"), names: ["A", "B"])])
    }

    @Test("The background refresh waits until 3 days are left")
    func background() {
        let now = date("2026-12-20 12:00")
        #expect(BackgroundRefresh.next(for: [], now: now) == nil)
        #expect(BackgroundRefresh.next(for: [app("A", "2026-12-27 12:00")], now: now) == date("2026-12-24 12:00"))
        #expect(BackgroundRefresh.next(for: [app("A", "2026-12-21 12:00")], now: now) == date("2026-12-20 13:00"))
    }

    @Test("Info.plist allows the background refresh")
    func permitted() {
        let ids = Bundle.main.object(forInfoDictionaryKey: "BGTaskSchedulerPermittedIdentifiers") as? [String]
        #expect(ids?.contains(BackgroundRefresh.identifier) == true)
        #expect((Bundle.main.object(forInfoDictionaryKey: "UIBackgroundModes") as? [String])?.contains("processing") == true)
    }

    @Test("A new install's expiry is known at once")
    func ledger() throws {
        let defaults = try #require(UserDefaults(suiteName: "expiry-\(UUID().uuidString)"))
        InstalledAppsLedger.record("a.b", defaults: defaults, device: nil)
        #expect(InstalledAppsLedger.entries(defaults, device: nil).first?.expires == nil)
        InstalledAppsLedger.note("a.b", name: "A", expires: date("2026-12-28 09:00"), defaults: defaults, device: nil)
        #expect(InstalledAppsLedger.entries(defaults, device: nil).first?.expires == date("2026-12-28 09:00"))
        #expect(InstalledAppsLedger.entries(defaults, device: nil).first?.name == "A")
    }
}

/// Tools › Developer portal: what its forms take, and what Apple's answer
/// reads as.
@Suite("Developer portal")
struct PortalTests {

    @Test("A UDID is 40 digits, or 8 and 16")
    func udids() {
        let old = String(repeating: "aB", count: 20)
        #expect(PortalInput.udid(" \(old)\n") == old.lowercased())
        #expect(PortalInput.udid("00008110-000a1b2c3d4e5f60") == "00008110-000A1B2C3D4E5F60")
        #expect(PortalInput.udid("00008110-000A1B2C3D4E5F6") == nil)
        #expect(PortalInput.udid(String(repeating: "g", count: 40)) == nil)
        #expect(PortalInput.udid("") == nil)
    }

    @Test("Identifiers have two parts or more, and a group starts with group.")
    func identifiers() {
        #expect(PortalInput.identifier(" com.example.my-app ") == "com.example.my-app")
        for wrong in ["app", "com..app", "com.example.", "com.exa mple", "com.example.*", "com.exàmple.app"] {
            #expect(PortalInput.identifier(wrong) == nil)
        }
        #expect(PortalInput.group("com.example") == "group.com.example")
        #expect(PortalInput.group("group.com.example") == "group.com.example")
    }

    @Test("The portal's answer reads whole")
    func overview() throws {
        let json = """
        {"team_id":"T","team_name":"Me","devices":[{"name":"iPhone","udid":"u","status":"c"}],
         "app_ids":[{"app_id_id":"1","identifier":"a.b","name":"A","expires":1798000000}],
         "groups":[{"id":"g","identifier":"group.a","name":"G"}],
         "app_ids_left":null,"app_ids_max":null,"groups_error":""}
        """
        let overview = try JSONDecoder().decode(PortalOverview.self, from: Data(json.utf8))
        #expect(overview.devices.map(\.name) == ["iPhone"])
        #expect(overview.app_ids.first?.expires == Date(timeIntervalSince1970: 1_798_000_000))
        #expect(overview.app_ids_left == nil)
    }

    @Test("A source's SHA-256 is read in any case, and anything else left out")
    func sourceHash() {
        let hash = String(repeating: "AB", count: 32)
        #expect(SourceVersion.hash(hash) == hash.lowercased())
        #expect(SourceVersion.hash("sha256:" + hash) == nil)
        #expect(SourceVersion.hash("") == nil)
    }
}
