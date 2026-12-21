import Foundation
import Testing
@testable import iLoaderX

/// Which interfaces count as this iPhone's Wi-Fi, from names and addresses
/// alone.
@Suite("Network status")
struct NetworkStatusTests {

    private func iface(_ name: String, _ ipv4: String) -> NetworkStatus.Interface {
        NetworkStatus.Interface(name: name, ipv4: ipv4, netmask: nil)
    }

    @Test("en0 counts as Wi-Fi, as it always did")
    func en0() {
        #expect(NetworkStatus.isLAN(name: "en0", ipv4: "192.168.1.20"))
        // Unchanged: en0 counted whatever its address.
        #expect(NetworkStatus.isLAN(name: "en0", ipv4: "169.254.3.4"))
    }

    @Test("Another en interface counts when its address isn't link-local")
    func otherEn() {
        // An iPhone14,5 had its Wi-Fi address on en2 and none on en0.
        #expect(NetworkStatus.isLAN(name: "en2", ipv4: "192.168.1.20"))
        #expect(NetworkStatus.isLAN(name: "en10", ipv4: "10.0.0.5"))
        // The USB link to a computer.
        #expect(!NetworkStatus.isLAN(name: "en2", ipv4: "169.254.20.1"))
    }

    @Test("Other interfaces never count")
    func notEn() {
        for name in ["pdp_ip0", "utun4", "lo0", "bridge100", "awdl0", "llw0", "ap1", "en", "enx0", "en0a"] {
            #expect(!NetworkStatus.isLAN(name: name, ipv4: "192.168.1.20"), "\(name)")
        }
    }

    @Test("Wi-Fi comes first, en0 ahead, the rest keep their order")
    func order() {
        let ifs = [iface("pdp_ip0", "10.1.2.3"), iface("en2", "192.168.1.20"),
                   iface("en3", "169.254.1.1"), iface("en0", "192.168.1.21"),
                   iface("bridge100", "172.20.10.1")]
        #expect(NetworkStatus.lanFirst(ifs).map(\.name) == ["en0", "en2", "pdp_ip0", "en3", "bridge100"])
        // Without en0, the other Wi-Fi interface leads.
        #expect(NetworkStatus.lanFirst(ifs.filter { $0.name != "en0" }).first?.name == "en2")
    }

    @Test("Of another iPhone's addresses, the one on this Wi-Fi")
    func pickAddress() {
        let wifi = [NetworkStatus.Interface(name: "en0", ipv4: "10.0.4.9", netmask: "255.255.252.0")]
        // The mask decides, not /24: 10.0.5.20 is on 10.0.4.0/22.
        #expect(NetworkStatus.pickAddress(["172.20.10.1", "10.0.5.20"], wifi: wifi) == "10.0.5.20")
        #expect(!NetworkStatus.onWiFi("10.0.8.1", wifi: wifi))
        // Where it answered from wins, when it's one of them.
        #expect(NetworkStatus.pickAddress(["10.0.5.20", "172.20.10.1"], answered: "172.20.10.1", wifi: wifi) == "172.20.10.1")
        // An answer from elsewhere doesn't count.
        #expect(NetworkStatus.pickAddress(["10.0.5.20"], answered: "8.8.8.8", wifi: wifi) == "10.0.5.20")
        // None on this Wi-Fi: the first; nothing valid: none.
        #expect(NetworkStatus.pickAddress(["172.20.10.1", "192.168.9.9"], wifi: wifi) == "172.20.10.1")
        #expect(NetworkStatus.pickAddress(["127.0.0.1", "nope"], wifi: wifi) == nil)
        // Without a mask, /24.
        #expect(NetworkStatus.pickAddress(["192.168.2.1", "192.168.1.30"], wifi: [iface("en0", "192.168.1.20")]) == "192.168.1.30")
        // Never this iPhone's own address, even where it answered from.
        #expect(NetworkStatus.pickAddress(["10.0.4.9", "10.0.5.20"], wifi: wifi) == "10.0.5.20")
        #expect(NetworkStatus.pickAddress(["10.0.4.9", "10.0.5.20"], answered: "10.0.4.9", wifi: wifi) == "10.0.5.20")
        #expect(NetworkStatus.pickAddress(["10.0.4.9"], wifi: wifi) == nil)
        // A comma typed on a keypad that has no dot.
        #expect(DeviceTargets.typedAddress(" 192,168,1,42 ") == "192.168.1.42")
    }

    @Test("What Look on this Wi-Fi asks: the broadcast address, then the subnet nearest first")
    func sweepAddresses() {
        let home = NetworkStatus.sweepAddresses(wifi: [NetworkStatus.Interface(name: "en0", ipv4: "192.168.1.127", netmask: "255.255.255.0")])
        #expect(home.count == 254)
        #expect(Array(home.prefix(4)) == ["192.168.1.255", "192.168.1.126", "192.168.1.128", "192.168.1.125"])
        #expect(!home.dropFirst().contains { ["192.168.1.0", "192.168.1.127", "192.168.1.255"].contains($0) })
        // A wider subnet: a /22's worth around this iPhone's address.
        let wide = NetworkStatus.sweepAddresses(wifi: [NetworkStatus.Interface(name: "en0", ipv4: "10.0.0.5", netmask: "255.255.0.0")])
        #expect(wide.count == 1023 && Array(wide.prefix(3)) == ["10.0.255.255", "10.0.0.4", "10.0.0.6"])
        #expect(NetworkStatus.sweepAddresses(wifi: [iface("en0", "192.168.1.1")], limit: 3)
                == ["192.168.1.255", "192.168.1.2", "192.168.1.3", "192.168.1.4"])
        for mask in ["255.0.255.0", "255.255.255.255", "255.255.255.254"] {
            #expect(NetworkStatus.sweepAddresses(wifi: [NetworkStatus.Interface(name: "en0", ipv4: "1.2.3.4", netmask: mask)]).isEmpty)
        }
        #expect(NetworkStatus.sweepAddresses(wifi: []).isEmpty)
    }
}
