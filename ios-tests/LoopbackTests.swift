import Foundation
import Testing
@testable import iLoaderX

/// Loopback's rules that don't need an iPhone: which app a tunnel address
/// belongs to, Loopback.conf's text, and the card that shows how to turn it on.
@Suite("Loopback")
@MainActor
struct LoopbackTests {

    @Test("The tunnel's own address tells WireGuard from LocalDevVPN")
    func appFromAddress() {
        #expect(Loopback.app(source: "10.7.0.10") == .wireGuard)
        #expect(Loopback.app(source: "10.7.0.0") == .localDevVPN)
        #expect(Loopback.app(source: "10.7.1.1") == .localDevVPN)
        // Another VPN that loops Device IP back: not told apart, still works.
        #expect(Loopback.app(source: "10.7.0.2") == nil)
        #expect(Loopback.app(source: nil) == nil)
        #expect(Loopback.App.wireGuard.name == "WireGuard")
    }

    @Test("Loopback.conf is SideStore.conf's tunnel, to iLoader X's server")
    func config() {
        let text = WireGuardServer.config
        #expect(text.contains("[Interface]"))
        #expect(text.contains("Address = 10.7.0.10/24"))
        #expect(text.contains("[Peer]"))
        #expect(text.contains("AllowedIPs = 10.7.0.1/32"))
        #expect(text.contains("Endpoint = 127.0.0.1:51820"))
        #expect(Loopback.configName == "Loopback.conf")
        #expect(Loopback.wireGuardStore.absoluteString == "https://apps.apple.com/app/id1441195209")
    }

    @Test("Loopback.conf is written where the share sheet can take it")
    func configFile() throws {
        let url = try Loopback.configFile()
        #expect(url.lastPathComponent == "Loopback.conf")
        #expect(try String(contentsOf: url, encoding: .utf8) == WireGuardServer.config)
    }

    @Test("The Turn on Loopback card shows the setup and names only WireGuard")
    func guide() {
        let guide = Guides.vpn
        #expect(guide.showsLoopbackSetup)
        #expect(guide.steps.contains { $0.contains("WireGuard") })
        #expect(!guide.steps.contains { $0.lowercased().contains("sing-box") })
    }

    @Test("Once connecting directly failed, the card has the other network first, then the setup")
    func backupGuide() {
        let guide = Guides.missing(for: .needsBackup)
        #expect(guide.showsLoopbackSetup && guide.afterDirectFailed)
        #expect(guide.steps.first == ConnectionHelp.tryOtherNetwork)
        #expect(Guides.missing(for: .needsLoopback) == Guides.vpn)
    }

    @Test("With no network, the card asks for Wi-Fi or Personal Hotspot and says nothing of a VPN")
    func networkGuide() {
        let guide = Guides.missing(for: .needsNetwork)
        #expect(!guide.showsLoopbackSetup)
        #expect(!guide.steps.contains { $0.contains("WireGuard") || $0.contains("Loopback") })
    }

    @Test("Loopback is asked for only once connecting directly failed, or where no pairing file does it")
    func reach() {
        func now(_ opens: Bool, answers: Bool = false, address: Bool = true, failed: Bool = false,
                 loopback: Bool = false) -> Reach {
            Reach.now(opensDirectly: opens, answers: answers, hasAddress: address, failed: failed, loopback: loopback)
        }
        #expect(now(true) == .checking)
        #expect(now(true, answers: true, loopback: true) == .direct)
        #expect(now(true, failed: true) == .needsBackup)
        #expect(now(true, failed: true, loopback: true) == .loopback)
        #expect(now(true, address: false) == .needsNetwork)
        #expect(now(false) == .needsLoopback)
        #expect(now(false, address: false) == .needsLoopback)
        #expect(now(false, loopback: true) == .loopback)
    }

    @Test("A code typed wrong has its own steps")
    func refusedCode() {
        #expect(Guides.pairing(codeRefused: true) != Guides.pairing())
    }
}
