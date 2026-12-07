import Foundation
import Testing
@testable import iLoaderX

@Suite("My apps › App IDs")
struct AppIDsTests {

    private let team = "ABCDE12345"

    private func id(_ identifier: String, _ name: String, expires: TimeInterval? = nil) -> AppIdentifier {
        AppIdentifier(appIdId: "id-" + identifier, identifier: identifier, name: name,
                      expires: expires.map { Date(timeIntervalSince1970: $0) })
    }

    @Test("Each App ID is named after the app on this iPhone that holds it, an extension's after its app")
    func labels() {
        let app = "com.example.game.\(team)"
        let ids = [
            id(app, "XC com example game", expires: 300),
            id(app + ".widget", "XC com example game widget", expires: 200),
            id("com.example.old.\(team)", "Old App", expires: 100),
            id("com.example.old.\(team).share", "Old App share", expires: 400),
        ]
        let rows = AppIDLabels.label(ids, apps: [(bundleID: app, name: "Game")])

        // Soonest to expire first.
        #expect(rows.map(\.appID.identifier) == [
            "com.example.old.\(team)", app + ".widget", app, "com.example.old.\(team).share",
        ])
        let byID = Dictionary(uniqueKeysWithValues: rows.map { ($0.appID.identifier, $0) })
        #expect(byID[app]?.title == "Game")
        #expect(byID[app]?.note == nil)
        #expect(byID[app]?.holder == app)
        #expect(byID[app + ".widget"]?.title == "Game")
        #expect(byID[app + ".widget"]?.note == L("Extension"))
        // No app holds these any more: their own names, the second under the first.
        #expect(byID["com.example.old.\(team)"]?.holder == nil)
        #expect(byID["com.example.old.\(team)"]?.title == "Old App")
        #expect(byID["com.example.old.\(team).share"]?.note == L("Under %@", "Old App"))
    }

    @Test("The longest bundle ID that holds an App ID wins")
    func nestedApps() {
        let outer = "com.example.\(team)", inner = "com.example.\(team).helper"
        let rows = AppIDLabels.label([id(inner, "Helper")],
                                     apps: [(bundleID: outer, name: "Outer"), (bundleID: inner, name: "Helper app")])
        #expect(rows.first?.title == "Helper app")
        #expect(rows.first?.note == nil)
    }

    @Test("A free team has 10, a paid one no count")
    func left() {
        let free = (0..<3).map { id("com.example.a\($0)", "A\($0)", expires: 100) }
        #expect(AppIDLabels.left(free) == 7)
        #expect(AppIDLabels.left(free + (0..<9).map { id("com.example.b\($0)", "B\($0)", expires: 100) }) == 0)
        #expect(AppIDLabels.left([id("com.example.paid", "Paid")]) == nil)
        #expect(AppIDLabels.left([]) == nil)
    }

    @Test("The Rust core's expiry is read as a date, 0 as none")
    func decodesExpiry() throws {
        let json = #"[{"app_id_id":"X1","identifier":"com.example.a","name":"A","expires":1796000000},"#
            + #"{"app_id_id":"X2","identifier":"com.example.b","name":"B","expires":0},"#
            + #"{"app_id_id":"X3","identifier":"com.example.c","name":"C"}]"#
        let ids = try JSONDecoder().decode([AppIdentifier].self, from: Data(json.utf8))
        #expect(ids[0].expires == Date(timeIntervalSince1970: 1_796_000_000))
        #expect(ids[1].expires == nil)
        #expect(ids[2].expires == nil)
    }
}

@Suite("Tools › Pairing › This iPhone")
struct DeviceDetailsTests {

    @Test("Lockdown's values become the page's rows, and are kept")
    func fromLockdown() throws {
        let details = DeviceDetails(lockdown: [
            "DeviceName": "iPhone", "ProductType": "iPhone15,2", "ProductVersion": "27.0.1",
            "BuildVersion": "24A101", "UniqueDeviceID": "00008120-001045A034EBC01E", "HardwareModel": "D73AP",
        ])
        #expect(details == DeviceDetails(name: "iPhone", model: "iPhone15,2", ios: "27.0.1", build: "24A101",
                                         udid: "00008120-001045A034EBC01E"))
        #expect(DeviceDetails(lockdown: ["DeviceName": ""]).name == nil)

        let defaults = try #require(UserDefaults(suiteName: "DeviceDetailsTests"))
        defaults.removePersistentDomain(forName: "DeviceDetailsTests")
        #expect(DeviceDetails.saved(defaults) == nil)
        details.save(defaults)
        #expect(DeviceDetails.saved(defaults) == details)
        defaults.removePersistentDomain(forName: "DeviceDetailsTests")
    }
}
