import Foundation
import Testing
@testable import iLoaderX

private typealias Field = AnisetteClientConfig.Field

@Suite("Anisette client configuration")
struct AnisetteClientTests {
    private let mac = "<Mac15,3> <Mac OS X;15.1;24B83> <com.apple.AuthKit/1 (com.apple.dt.Xcode/3594.4.19)>"

    private func folder() throws -> URL {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("client-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }

    @Test("Only what differs from iLoader X's own is kept")
    func ownValues() throws {
        let own = Dictionary(uniqueKeysWithValues: Field.allCases.map { ($0, $0.ownValue) })
        #expect(try AnisetteClientConfig(own).values.isEmpty)
        #expect(try AnisetteClientConfig([.userAgent: " ", .locale: " it_IT "]).values == [.locale: "it_IT"])
    }

    @Test("The client info goes on one line, in the spelling Apple takes")
    func clientInfo() throws {
        let typed = mac.replacingOccurrences(of: "Mac OS X", with: "macOS").replacingOccurrences(of: "> <", with: ">\n <")
        #expect(try AnisetteClientConfig([.clientInfo: typed]).values == [.clientInfo: mac])
    }

    @Test("What can't be sent is refused", arguments: [
        (Field.clientInfo, "MacBookPro18,3"), (.clientInfo, "<Màc> <Mac OS X;15.1;24B83> <x>"),
        (.userAgent, "a\nb"), (.deviceID, "1234"), (.localUserID, "a b"), (.serialNumber, "C0-1"),
        (.routingInfo, "x"), (.locale, "Italian language"), (.timeZone, "UTC;"), (.xcodeVersion, "26\n"  + "0"),
    ] as [(AnisetteClientConfig.Field, String)])
    func refused(field: AnisetteClientConfig.Field, value: String) {
        #expect(throws: EngineError.self) { try AnisetteClientConfig([field: value]) }
    }

    @Test("SideStore's file, an older one's names and a server's answer are read")
    func names() throws {
        let sideStore = #"{"clientInfo": "\#(mac)", "userAgent": "akd/1.0", "customLocalUserID": "7", "customLocale": null}"#
        #expect(try AnisetteClientConfig(json: Data(sideStore.utf8)).values
                == [.clientInfo: mac, .userAgent: "akd/1.0", .localUserID: "7"])
        let older = #"{"client_info": "\#(mac)", "X-Apple-I-SRL-NO": "0", "timeZone": "EDT", "other": 1}"#
        #expect(try AnisetteClientConfig(json: Data(older.utf8)).values == [.clientInfo: mac, .serialNumber: "0", .timeZone: "EDT"])
        #expect(try AnisetteClientConfig(json: Data("{}".utf8)).values.isEmpty)
        for wrong in ["", "[]", #"{"a": 1}"#, #"{"clientInfo": 1}"#] {
            #expect(throws: EngineError.self) { try AnisetteClientConfig(json: Data(wrong.utf8)) }
        }
    }

    @Test("A server's answer goes over the values it names only")
    func adding() throws {
        let set = try AnisetteClientConfig([.clientInfo: mac, .userAgent: "akd/1.0", .locale: "it_IT"])
        let answer = #"{"client_info": "\#(AnisetteClientConfig.ownClientInfo)", "user_agent": "akd/2.0"}"#
        #expect(try set.adding(json: Data(answer.utf8)).values == [.userAgent: "akd/2.0", .locale: "it_IT"])
    }

    @Test("What's exported reads back, with the client info and user agent always in it")
    func export() throws {
        #expect(try AnisetteClientConfig.named(in: Data(AnisetteClientConfig().json.utf8))
                == [.clientInfo: AnisetteClientConfig.ownClientInfo, .userAgent: AnisetteClientConfig.ownUserAgent])
        let set = try AnisetteClientConfig([.clientInfo: mac, .timeZone: "UTC"])
        #expect(try AnisetteClientConfig(json: Data(set.json.utf8)) == set)
    }

    @Test("Only what Apple is told when an identity is made makes another Mac")
    func anotherMac() throws {
        let own = AnisetteClientConfig()
        #expect(try AnisetteClientConfig([.localUserID: "7"]).isAnotherMac(than: own))
        #expect(try AnisetteClientConfig([.clientInfo: mac]).isAnotherMac(than: own))
        #expect(try !AnisetteClientConfig([.userAgent: "akd/1.0", .xcodeVersion: "26.0 (26A242)"]).isAnotherMac(than: own))
    }

    @Test("Saved for isideload, which reads it by SideStore's names")
    func saving() throws {
        let folder = try folder()
        defer { try? FileManager.default.removeItem(at: folder) }
        #expect(AnisetteClientConfig.saved(in: folder).values.isEmpty)
        let set = try AnisetteClientConfig([.deviceID: "01234567-89AB-CDEF-0123-456789ABCDEF", .routingInfo: "42"])
        try set.save(in: folder)
        let file = folder.appendingPathComponent("anisette_client.json")
        #expect(try JSONDecoder().decode([String: String].self, from: Data(contentsOf: file))
                == ["customDeviceID": "01234567-89AB-CDEF-0123-456789ABCDEF", "customRoutingInfo": "42"])
        #expect(AnisetteClientConfig.saved(in: folder) == set)
        // A value that couldn't be sent leaves the others.
        try Data(#"{"customRoutingInfo": "x", "customLocale": "it_IT"}"#.utf8).write(to: file)
        #expect(AnisetteClientConfig.saved(in: folder).values == [.locale: "it_IT"])
        try AnisetteClientConfig().save(in: folder)
        #expect(!FileManager.default.fileExists(atPath: file.path))
    }

    @Test("Resetting adi.pb is for the engine in use, and leaves the certificate's key", arguments: [true, false])
    func reset(onDevice: Bool) throws {
        let folder = try folder()
        defer { try? FileManager.default.removeItem(at: folder) }
        let account = folder.appendingPathComponent("abc", isDirectory: true)
        try FileManager.default.createDirectory(at: account, withIntermediateDirectories: true)
        let here = ["anisette_on_this_device.json", "anisette_on_this_device-01234567.json",
                    "abc/developer_session_on_device.json", "abc/developer_session_on_device-01234567.json"]
        let servers = ["anisette_state", "anisette_state_2", "anisette_slots.json", "abc/developer_session.json"]
        let gone = onDevice ? here : servers
        let kept = (onDevice ? servers : here) + ["macos_adid_0123", "anisette_client.json", "abc/key"]
        for name in gone + kept { try Data("x".utf8).write(to: folder.appendingPathComponent(name)) }
        try AnisetteClientConfig.resetIdentities(onDevice: onDevice, in: folder)
        for name in gone { #expect(!FileManager.default.fileExists(atPath: folder.appendingPathComponent(name).path), "\(name)") }
        for name in kept { #expect(FileManager.default.fileExists(atPath: folder.appendingPathComponent(name).path), "\(name)") }
    }
}
