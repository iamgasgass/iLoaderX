import Darwin
import Foundation
import Testing
@testable import iLoaderX

/// Direct Connection's rules that don't need an iPhone: which addresses are
/// tried, which pair record is used, and the links to and from Shortcuts.
@Suite("Direct Connection")
struct DirectLinkTests {

    private func address(_ interface: String, _ ipv4: String, _ flags: Int32 = IFF_UP) -> DirectLink.Address {
        DirectLink.Address(interface: interface, ipv4: ipv4, flags: flags)
    }

    private func plist(_ dict: [String: Any]) throws -> Data {
        try PropertyListSerialization.data(fromPropertyList: dict, format: .xml, options: 0)
    }

    private let lockdown: [String: Any] = [
        "HostCertificate": Data("host".utf8),
        "HostPrivateKey": Data("key".utf8),
        "DeviceCertificate": Data("device".utf8),
        "HostID": "HOST-1",
        "SystemBUID": "BUID",
        "UDID": "00008140-000000000000001C",
    ]

    private let remote: [String: Any] = [
        "public_key": Data(repeating: 1, count: 32),
        "private_key": Data(repeating: 2, count: 32),
        "identifier": "5A1D3C0E-0000-4000-8000-000000000000",
        "alt_irk": Data(repeating: 3, count: 16),
    ]

    @Test("Wi-Fi comes before Personal Hotspot, each address once")
    func order() {
        #expect(DirectLink.hosts(among: [
            address("bridge100", "172.20.10.1"),
            address("en0", "192.168.1.20"),
            address("en0", "192.168.1.20"),
        ]) == ["192.168.1.20", "172.20.10.1"])
    }

    @Test("Personal Hotspot alone is enough on mobile data")
    func hotspot() {
        #expect(DirectLink.hosts(among: [
            address("lo0", "127.0.0.1", IFF_UP | IFF_LOOPBACK),
            address("pdp_ip0", "10.44.1.2", IFF_UP | IFF_POINTOPOINT),
            address("bridge100", "172.20.10.1"),
        ]) == ["172.20.10.1"])
    }

    @Test("Mobile data, VPNs, AirDrop, link-local and interfaces that are down aren't tried")
    func leftOut() {
        #expect(DirectLink.hosts(among: [
            address("lo0", "127.0.0.1", IFF_UP | IFF_LOOPBACK),
            address("pdp_ip0", "10.44.1.2"),
            address("utun4", "10.7.1.1"),
            address("ipsec0", "10.8.0.2"),
            address("awdl0", "192.168.9.9"),
            address("llw0", "192.168.9.8"),
            address("en5", "192.168.9.7", IFF_UP | IFF_POINTOPOINT),
            address("en2", "169.254.10.1"),
            address("en0", "0.0.0.0"),
            address("en0", "192.168.1.20", 0),
        ]).isEmpty)
    }

    @Test("Only the lockdown half of a pairing file is kept")
    func half() throws {
        let merged = try plist(lockdown.merging(remote) { a, _ in a })
        let half = try #require(DirectLink.lockdownHalf(of: merged))
        let kind = PairingFileKind.of(data: half)
        #expect(kind.hasLockdown)
        #expect(!kind.hasRemotePairing)
        #expect(DirectLink.hostID(of: half) == "HOST-1")
        #expect(DirectLink.lockdownHalf(of: try plist(remote)) == nil)
        #expect(DirectLink.lockdownHalf(of: Data("no".utf8)) == nil)
    }

    @Test("A record this iPhone refused isn't used again; another is")
    func refused() throws {
        let data = try plist(lockdown)
        #expect(DirectLink.isUsable(data, refused: nil))
        #expect(!DirectLink.isUsable(data, refused: "HOST-1"))
        #expect(DirectLink.isUsable(data, refused: "HOST-2"))
        #expect(!DirectLink.isUsable(try plist(remote), refused: nil))
    }

    @Test("A removed record is left out wherever a copy of it is; another isn't")
    func removed() throws {
        let data = try plist(lockdown)
        let merged = try plist(lockdown.merging(remote) { a, _ in a })
        #expect(!DirectLink.isUsable(data, refused: nil, removed: ["HOST-1"]))
        #expect(!DirectLink.isUsable(merged, refused: nil, removed: ["HOST-0", "HOST-1"]))
        #expect(DirectLink.isUsable(data, refused: nil, removed: ["HOST-2"]))
        #expect(DirectLink.isUsable(data, refused: nil, removed: []))
    }

    @Test("A record idevice can't read isn't kept")
    func incomplete() throws {
        // No root certificate, among others.
        let data = try plist(lockdown)
        #expect(!DirectLink.isReadable(data))
        #expect(!DirectLink.isReadable(Data()))
        #expect(throws: DirectLink.UnreadableRecord.self) { try DirectLink.keepRecord(from: data) }
        // One with no lockdown half isn't an error: there's nothing to keep.
        #expect(try !DirectLink.keepRecord(from: try plist(remote)))
    }

    @Test("A tunnel that didn't open counts for a while, at the same addresses")
    func setback() {
        let then = Date(timeIntervalSince1970: 1_000_000)
        let setback = DirectLink.Setback(hosts: ["192.168.1.20"], date: then)
        #expect(setback.holds(at: ["192.168.1.20"], now: then))
        #expect(setback.holds(at: ["192.168.1.20"], now: then.addingTimeInterval(DirectLink.Setback.lifetime - 1)))
        #expect(!setback.holds(at: ["192.168.1.20"], now: then.addingTimeInterval(DirectLink.Setback.lifetime)))
        // The clock was set back.
        #expect(!setback.holds(at: ["192.168.1.20"], now: then.addingTimeInterval(-1)))
        #expect(!setback.holds(at: ["172.20.10.1"], now: then))
        #expect(!setback.holds(at: [], now: then))
    }

    @Test("A locked iPhone isn't a pairing file that doesn't open")
    func locked() {
        #expect(DirectLink.isLocked("PasswordProtected"))
        #expect(DirectLink.isLocked("DeviceLocked"))
        #expect(!DirectLink.isLocked("InvalidHostID"))
        #expect(!DirectLink.isLocked("no answer within 20 s"))
    }

    @Test("Lockdown goes first; Remote pairing only once the check has opened with it")
    func routes() {
        #expect(DirectLink.routes(record: nil, remotePairing: nil, works: true).isEmpty)
        #expect(DirectLink.routes(record: nil, remotePairing: "/r", works: false).isEmpty)
        #expect(DirectLink.routes(record: nil, remotePairing: "/r", works: true) == [.remotePairing(file: "/r")])
        #expect(DirectLink.routes(record: "/l", remotePairing: "/r", works: false) == [.lockdown(record: "/l")])
        #expect(DirectLink.routes(record: "/l", remotePairing: "/r", works: true)
            == [.lockdown(record: "/l"), .remotePairing(file: "/r")])
    }

    @Test("The check names the file that opened the tunnel")
    func opened() {
        let lockdown = DirectLink.Check.opened(by: .lockdown(record: "/l"))
        let remote = DirectLink.Check.opened(by: .remotePairing(file: "/r"))
        #expect(lockdown.works && lockdown.opened?.name == "lockdown")
        #expect(remote.works && remote.opened?.name == "Remote pairing")
        #expect(lockdown.message != remote.message)
        let failed = DirectLink.Check.failed("no")
        #expect(!failed.works && failed.message == "no")
    }

    @Test("A Remote pairing file doesn't take the lockdown record's place")
    func remoteOnlyImport() {
        guard case .notNeeded(let kept) = Engine.DirectImport.remotePairingOnly("rp.plist", hasRecord: true),
              case .needsCheck(let check) = Engine.DirectImport.remotePairingOnly("rp.plist", hasRecord: false)
        else { Issue.record("not what the import should say"); return }
        #expect(kept.contains("rp.plist") && check.contains("rp.plist"))
        #expect(kept != check)
    }

    @Test("The shortcut is run by name and comes back to iLoader X")
    @MainActor
    func shortcutLink() throws {
        let link = try #require(HotspotWake.runLink())
        #expect(link.scheme == "shortcuts")
        #expect(link.host == "x-callback-url")
        #expect(link.path == "/run-shortcut")
        let items = try #require(URLComponents(url: link, resolvingAgainstBaseURL: false)?.queryItems)
        func value(_ name: String) -> String? { items.first { $0.name == name }?.value }
        #expect(value("name") == "iLoader X Hotspot")
        let expected: [(String, HotspotWake.Reply)] = [
            ("x-success", .done), ("x-cancel", .cancelled), ("x-error", .failed),
        ]
        for (name, reply) in expected {
            let back = try #require(value(name).flatMap(URL.init(string:)))
            #expect(HotspotWake.reply(in: back) == reply)
        }
    }

    @Test("Only iloaderx://hotspot is Shortcuts coming back")
    @MainActor
    func reply() throws {
        // Shortcuts adds what the shortcut ended with, or its error.
        #expect(HotspotWake.reply(in: try #require(URL(string: "iloaderx://hotspot?state=done&result="))) == .done)
        #expect(HotspotWake.reply(in: try #require(URL(string: "iloaderx://hotspot"))) == .failed)
        #expect(HotspotWake.reply(in: try #require(URL(string: "iloaderx://"))) == nil)
        #expect(HotspotWake.reply(in: try #require(URL(string: "iloaderx://install?url=x"))) == nil)
        #expect(HotspotWake.reply(in: try #require(URL(string: "other://hotspot?state=done"))) == nil)
    }

    @Test("A direct failure never pairs this iPhone again")
    func noRepair() {
        let error = DeviceConnection.TunnelError.direct(
            advice: "", underlying: DeviceConnection.FFIError(code: -1, subCode: 0, message: "InvalidHostID"))
        #expect(!error.repairingCouldHelp)
        #expect(!Engine.pairingFileRefused(error))
    }
}
