import Darwin
import Observation
import SideInstallerFFI
import SwiftUI
import UIKit
import UniformTypeIdentifiers

// MARK: - Direct Connection
//
// This iPhone's own lockdownd, reached without a loopback VPN: a socket bound
// to the loopback interface dials the iPhone's own Wi-Fi or Personal Hotspot
// address (rust-core/src/direct.rs), which iOS refuses to a plain socket. A
// lockdown pair record then opens the same tunnel the loopback does
// (CoreDeviceProxy), so installing, refreshing, app management, JIT and the
// rest go over it unchanged.
//
// It needs two things:
//
// - a pairing file. A lockdown one, made once on a computer, is the way
//   that's known: from iOS 27 on, iOS doesn't give an app one. A Remote
//   pairing one, which this iPhone makes by pairing with itself, has a route
//   of its own through the remote-pairing listener. iOS has been seen to close
//   such a tunnel to itself, so it's used only once the check under Settings
//   has opened it (`remotePairingWorks`);
// - an address of the iPhone's own on a network. Wi-Fi gives one, whether or
//   not it reaches the internet. On mobile data alone Personal Hotspot does,
//   which `HotspotWake` turns on through a shortcut.
//
// It's tried first wherever this iPhone is connected to
// (`DeviceConnection.connect`), and everything that worked before is still
// there when it doesn't answer: Loopback, and Mobile Data Mode.

enum DirectLink {

    /// What a look at one address found (`si_direct_probe`).
    enum Answer: Int32, Equatable {
        case answered = 0
        case refused = 1
        case timedOut = 2
        /// iOS didn't let the app connect: no Local Network permission, or an
        /// iOS where the socket isn't allowed what it is today.
        case blocked = 3
        /// lockdownd took the connection and hung up.
        case hungUp = 4
        case failed = 5
        case invalid = -1
    }

    /// One look at every address this iPhone could be reached at.
    struct Finding: Equatable {
        /// The address lockdownd answered at.
        let host: String?
        /// What the last address tried said, when none answered. Nil when
        /// there was no address to try.
        let answer: Answer?

        static let noAddress = Finding(host: nil, answer: nil)
    }

    // MARK: The setting

    static let enabledKey = "directConnection"

    /// Settings › Direct Connection. On by default: without a lockdown record
    /// it changes nothing.
    static var isEnabled: Bool {
        (UserDefaults.standard.object(forKey: enabledKey) as? Bool) ?? true
    }

    // MARK: The pair record

    /// The lockdown pair record to connect with, nil without one: the one kept
    /// for this, else the pairing file in use when it holds one, else the one
    /// lockdownd gave the app (below iOS 26.4). Not one this iPhone said it
    /// doesn't know (`refuse`). Reads the files, a few KB each.
    static func recordPath() -> String? {
        let refused = UserDefaults.standard.string(forKey: refusedHostKey)
        return [PrivateStore.directPairRecord, PrivateStore.pairingFile, PrivateStore.lockdownPairRecord]
            .first { url in
                guard let data = try? Data(contentsOf: url) else { return false }
                return isUsable(data, refused: refused)
            }?.path
    }

    /// Whether `data` holds a lockdown record other than the one of the
    /// `refused` HostID.
    static func isUsable(_ data: Data, refused: String?) -> Bool {
        guard PairingFileKind.of(data: data).hasLockdown else { return false }
        guard let refused else { return true }
        return hostID(of: data) != refused
    }

    /// The HostID of the record this iPhone said it doesn't know. lockdownd
    /// never takes that one again, so nothing dials with it any more.
    private static let refusedHostKey = "directRefusedHostID"

    static func hostID(of data: Data) -> String? {
        let dict = (try? PropertyListSerialization.propertyList(from: data, options: [], format: nil)) as? [String: Any]
        return dict?["HostID"] as? String
    }

    /// Leaves out the record at `path` from now on (lockdownd's
    /// `InvalidHostID`).
    static func refuse(recordAt path: String) {
        guard let data = FileManager.default.contents(atPath: path), let host = hostID(of: data) else { return }
        UserDefaults.standard.set(host, forKey: refusedHostKey)
        Task { @MainActor in Engine.shared.reloadDirectRecord() }
    }

    static func isInvalidHost(_ message: String) -> Bool {
        message.lowercased().contains("invalidhostid")
    }

    /// Keeps the lockdown half of a pairing file, so pairing this iPhone with
    /// itself later, which replaces the pairing file, doesn't lose it. False
    /// when the file has none.
    @discardableResult
    static func keepRecord(from data: Data) throws -> Bool {
        guard let record = lockdownHalf(of: data) else { return false }
        try record.write(to: PrivateStore.directPairRecord,
                         options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
        // The user picked it: it's tried again whatever was said before.
        UserDefaults.standard.removeObject(forKey: refusedHostKey)
        return true
    }

    /// The keys of a lockdown pair record: the ones idevice reads
    /// (`RawPairingFile`).
    static let recordKeys: Set<String> = [
        "DeviceCertificate", "HostPrivateKey", "HostCertificate", "RootPrivateKey",
        "RootCertificate", "SystemBUID", "HostID", "EscrowBag", "WiFiMACAddress", "UDID",
    ]

    /// `data`'s lockdown record on its own, nil when it isn't a pairing file
    /// that holds one.
    static func lockdownHalf(of data: Data) -> Data? {
        guard PairingFileKind.of(data: data).hasLockdown,
              let dict = (try? PropertyListSerialization.propertyList(from: data, options: [], format: nil))
                as? [String: Any]
        else { return nil }
        return try? PropertyListSerialization.data(fromPropertyList: dict.filter { recordKeys.contains($0.key) },
                                                   format: .xml, options: 0)
    }

    // MARK: Ways in

    /// How a direct tunnel is opened, with the pairing file it takes.
    enum Route: Equatable {
        case lockdown(record: String)
        case remotePairing(file: String)

        var name: String {
            switch self {
            case .lockdown: "lockdown"
            case .remotePairing: "Remote pairing"
            }
        }
    }

    private static let remotePairingWorksKey = "directRemotePairingWorks"

    /// The check has opened a tunnel with a Remote pairing file on this iPhone.
    static var remotePairingWorks: Bool {
        get { UserDefaults.standard.bool(forKey: remotePairingWorksKey) }
        set { UserDefaults.standard.set(newValue, forKey: remotePairingWorksKey) }
    }

    private static let remotePairingPortKey = "directRemotePairingPort"

    /// The remote-pairing listener's port: 49152, unless the check found it on
    /// another. It moves with a restart, and the check looks again then.
    static var remotePairingPort: UInt16 {
        get { UInt16(exactly: UserDefaults.standard.integer(forKey: remotePairingPortKey)).flatMap { $0 == 0 ? nil : $0 }
            ?? DeviceConnection.rsdPort }
        set { UserDefaults.standard.set(Int(newValue), forKey: remotePairingPortKey) }
    }

    /// Looks for the remote-pairing listener at `host` where it isn't on
    /// `remotePairingPort`: on 49152, on the port this iPhone advertises, then
    /// on every other when it advertises none. True once it answers, and
    /// `remotePairingPort` is its port. Blocks for seconds, half a minute at
    /// worst.
    private static func findRemotePairing(at host: String) -> Bool {
        let log = { (line: String) in Engine.shared.log("Direct Connection check: \(line)") }
        func answers(_ port: UInt16) -> Bool {
            var summary: UnsafeMutablePointer<CChar>?
            let (answer, text) = said(si_direct_probe_pairing(host, port, probeWait, &summary), summary)
            log("the pairing port \(port) at \(host): \(text).")
            return answer == .answered
        }
        var tried: [UInt16] = []
        for port in [remotePairingPort, DeviceConnection.rsdPort] where !tried.contains(port) {
            tried.append(port)
            if answers(port) { remotePairingPort = port; return true }
        }
        let advert = NetworkStatus.ownRemotePairingAdvert()
        log("this iPhone's remote pairing advertisement: \(advert.summary).")
        if let port = advert.port {
            // That's the listener, so there's no other to look for.
            guard !tried.contains(port), answers(port) else { return false }
            remotePairingPort = port
            return true
        }
        var port: UInt16 = 0
        var summary: UnsafeMutablePointer<CChar>?
        let code = tried.withUnsafeBufferPointer {
            si_direct_find_pairing_port(host, $0.baseAddress, $0.count, &port, &summary)
        }
        log("knocking on the other ports at \(host): \(summary.map { String(cString: $0) } ?? "result \(code)").")
        if let summary { si_string_free(summary) }
        guard code == 0, port != 0 else { return false }
        remotePairingPort = port
        return true
    }

    /// When the listener was last looked for because it had moved.
    private static let movedLock = NSLock()
    private static var lastMoved: Date?

    /// Asks this iPhone's advertisement for the listener's port again, once a
    /// minute at most: a restart moves it. True when it's another port.
    private static func followRemotePairing() -> Bool {
        movedLock.lock()
        let due = lastMoved.map { Date().timeIntervalSince($0) > 60 } ?? true
        if due { lastMoved = Date() }
        movedLock.unlock()
        guard due, let port = NetworkStatus.ownRemotePairingAdvert().port, port != remotePairingPort else { return false }
        Engine.shared.log("Direct Connection: the pairing port moved from \(remotePairingPort) to \(port).")
        remotePairingPort = port
        return true
    }

    /// This iPhone's own pairing file, when it holds a Remote pairing record.
    static func remotePairingFile() -> String? {
        let path = PrivateStore.pairingFile.path
        return PairingFileKind.of(path: path).hasRemotePairing ? path : nil
    }

    /// The ways to try, best first. Empty when there's none, and Direct
    /// Connection then changes nothing.
    static func routes() -> [Route] {
        routes(record: recordPath(), remotePairing: remotePairingFile(), works: remotePairingWorks)
    }

    static func routes(record: String?, remotePairing: String?, works: Bool) -> [Route] {
        var routes: [Route] = []
        if let record { routes.append(.lockdown(record: record)) }
        if works, let remotePairing { routes.append(.remotePairing(file: remotePairing)) }
        return routes
    }

    // MARK: Addresses

    /// An interface's IPv4 address, with the interface's flags.
    struct Address: Equatable {
        let interface: String
        let ipv4: String
        let flags: Int32
    }

    /// The addresses lockdownd may serve among `all`, Wi-Fi's first: those of
    /// an interface that's up on a network of its own (Wi-Fi, Personal
    /// Hotspot, a USB link). Not loopback's; not a point-to-point link's,
    /// which leaves out mobile data (`pdp_ip`) and every VPN; not AirDrop's
    /// (`awdl`, `llw`); and not a link-local one. Pure, so tests can feed it
    /// interfaces.
    static func hosts(among all: [Address]) -> [String] {
        let usable = all.filter { address in
            address.flags & IFF_UP != 0
                && address.flags & (IFF_LOOPBACK | IFF_POINTOPOINT) == 0
                && !["utun", "ipsec", "pdp_ip", "awdl", "llw"].contains { address.interface.hasPrefix($0) }
                && !["127.", "0.", "169.254."].contains { address.ipv4.hasPrefix($0) }
        }
        let wifi = usable.filter { NetworkStatus.isLAN(name: $0.interface, ipv4: $0.ipv4) }
        let rest = usable.filter { !NetworkStatus.isLAN(name: $0.interface, ipv4: $0.ipv4) }
        var seen = Set<String>()
        return (wifi + rest).map(\.ipv4).filter { seen.insert($0).inserted }
    }

    /// `hosts(among:)` of this iPhone's interfaces now.
    static func hosts() -> [String] {
        var all: [Address] = []
        var list: UnsafeMutablePointer<ifaddrs>?
        guard getifaddrs(&list) == 0 else { return [] }
        defer { freeifaddrs(list) }
        var next = list
        while let entry = next?.pointee {
            next = entry.ifa_next
            guard let addr = entry.ifa_addr, Int32(addr.pointee.sa_family) == AF_INET,
                  let host = NetworkStatus.numericHost(addr, length: socklen_t(MemoryLayout<sockaddr_in>.size))
            else { continue }
            all.append(Address(interface: String(cString: entry.ifa_name), ipv4: host,
                               flags: Int32(bitPattern: entry.ifa_flags)))
        }
        return hosts(among: all)
    }

    // MARK: Looking

    /// How long one address has to connect, and again to answer. Nothing
    /// leaves the iPhone, so lockdownd answers within milliseconds.
    private static let probeWait: Int32 = 1_500

    /// Asks lockdownd at `host` whether it's there. Blocks: never on the main
    /// thread. The second value is for the log.
    static func probe(_ host: String) -> (answer: Answer, summary: String) {
        var summary: UnsafeMutablePointer<CChar>?
        return said(si_direct_probe(host, probeWait, &summary), summary)
    }

    /// Asks what `route` connects to at `host` whether it's there. Blocks.
    static func probe(_ host: String, for route: Route) -> (answer: Answer, summary: String) {
        guard case .remotePairing = route else { return probe(host) }
        func ask() -> (answer: Answer, summary: String) {
            var summary: UnsafeMutablePointer<CChar>?
            return said(si_direct_probe_pairing(host, remotePairingPort, probeWait, &summary), summary)
        }
        let first = ask()
        guard first.answer != .answered, !Thread.isMainThread, followRemotePairing() else { return first }
        return ask()
    }

    /// A probe's result, with its line for the log, which is freed.
    private static func said(_ code: Int32, _ summary: UnsafeMutablePointer<CChar>?)
        -> (answer: Answer, summary: String) {
        let said = summary.map { String(cString: $0) } ?? "result \(code)"
        if let summary { si_string_free(summary) }
        return (Answer(rawValue: code) ?? .failed, said)
    }

    /// Looks at `hosts` in turn, up to the first that answers one of the ways
    /// there are (`routes()`), or lockdownd's when there are none. Blocks.
    static func look(at hosts: [String]) -> Finding {
        let routes = Self.routes()
        // The first way's answer is the one to tell about.
        var first: Answer?
        for host in hosts {
            for route in routes.isEmpty ? [.lockdown(record: "")] : routes {
                let answer = probe(host, for: route).answer
                if answer == .answered { return Finding(host: host, answer: .answered) }
                first = first ?? answer
            }
        }
        return Finding(host: nil, answer: first)
    }

    // MARK: The check

    /// What the check under Settings › Direct Connection came to.
    struct Check: Equatable {
        /// A tunnel opened, so the rest of iLoader X can use it.
        let works: Bool
        /// The same, for the user.
        let message: String
    }

    /// Opens a tunnel each way there's a file for, at each of this iPhone's
    /// addresses, on a connection of its own that's closed again. Unlike a
    /// look, which only asks whether something answers, it says whether the
    /// pairing file is taken. Blocks for up to two minutes at worst, most of
    /// it for the user to answer the Trust prompt.
    ///
    /// `loopbackIP` is where the loopback VPN would reach this iPhone: when
    /// it's up, what `Pair` needs is read through it (`DeviceKey`).
    static func check(loopbackIP: String) -> Check {
        let hosts = Self.hosts()
        Engine.shared.log("Direct Connection check: \(NetworkStatus.links().summary); addresses to try: \(hosts.isEmpty ? "none" : hosts.joined(separator: ", ")).")
        guard !hosts.isEmpty else { return Check(works: false, message: explanation(of: .noAddress)) }
        let record = recordPath()
        let pairing = Self.remotePairingFile()
        var finding = Finding.noAddress
        var failure: String?
        // The first address lockdownd answered at.
        var lockdownHost: String?
        for host in hosts {
            let (answer, summary) = probe(host)
            Engine.shared.log("Direct Connection check: lockdownd at \(host) \(answer == .answered ? "answered" : summary).")
            if finding.answer == nil { finding = Finding(host: nil, answer: answer) }
            guard answer == .answered else { continue }
            lockdownHost = lockdownHost ?? host
            guard let record, failure == nil else { continue }
            guard let error = DeviceConnection.tryDirect(.lockdown(record: record), at: host) else {
                return Check(works: true, message: L("Direct Connection works: iLoader X reached this iPhone without a VPN."))
            }
            if isInvalidHost(error) { refuse(recordAt: record) }
            failure = error
        }
        if let pairing {
            for host in hosts {
                let route = Route.remotePairing(file: pairing)
                guard findRemotePairing(at: host) else { continue }
                if DeviceConnection.tryDirect(route, at: host) == nil {
                    remotePairingWorks = true
                    return Check(works: true, message: L("Direct Connection works: iLoader X reached this iPhone without a VPN."))
                }
                remotePairingWorks = false
            }
        }
        // Without a record this iPhone takes, it's asked for one of its own.
        var lacksKey = false
        if let host = lockdownHost, recordPath() == nil {
            if let pairing, let key = DeviceConnection.deviceKey(loopbackIP: loopbackIP, pairingFilePath: pairing) {
                DeviceKey.kept = key
            }
            lacksKey = DeviceKey.kept == nil
        }
        if let host = lockdownHost, recordPath() == nil, askForRecord(at: host, key: DeviceKey.kept),
           let record = recordPath() {
            guard let error = DeviceConnection.tryDirect(.lockdown(record: record), at: host) else {
                return Check(works: true, message: L("Direct Connection works: iLoader X reached this iPhone without a VPN."))
            }
            failure = error
        }
        if let failure { return Check(works: false, message: advice(for: failure)) }
        guard lockdownHost != nil else { return Check(works: false, message: explanation(of: finding)) }
        if lacksKey, pairing != nil {
            return Check(works: false, message: L("This iPhone answers without a VPN, but has no Lockdown pairing file yet. Turn on Loopback once and check again: iLoader X then asks this iPhone for one. If that doesn't work, make it on a computer with the steps above."))
        }
        return Check(works: false, message: pairing == nil
            ? L("This iPhone answers without a VPN. Now it needs a Lockdown pairing file: make it with the steps above, then import it.")
            : L("This iPhone answers without a VPN, but doesn't open Direct Connection with a Remote pairing file. Make a Lockdown one with the steps above, then import it."))
    }

    /// What lockdownd wants signed into a pair record. On iOS 27 it doesn't
    /// give it out on a direct connection (`GetProhibited`), only through a
    /// tunnel this iPhone trusts, so it's read through the loopback once and
    /// kept. Neither is a secret.
    struct DeviceKey: Equatable {
        /// `DevicePublicKey`, in PEM.
        let publicKey: String
        /// `WiFiAddress`.
        let wifi: String

        private static let publicKeyKey = "directDevicePublicKey"
        private static let wifiKey = "directDeviceWiFiAddress"

        static var kept: DeviceKey? {
            get {
                let defaults = UserDefaults.standard
                guard let publicKey = defaults.string(forKey: publicKeyKey), !publicKey.isEmpty,
                      let wifi = defaults.string(forKey: wifiKey) else { return nil }
                return DeviceKey(publicKey: publicKey, wifi: wifi)
            }
            set {
                UserDefaults.standard.set(newValue?.publicKey, forKey: publicKeyKey)
                UserDefaults.standard.set(newValue?.wifi, forKey: wifiKey)
            }
        }
    }

    /// How long the user has to answer the Trust prompt.
    private static let trustWait: Int32 = 60_000

    /// Has lockdownd at `host` pair with iLoader X, as it does with a computer,
    /// and keeps the record. This iPhone may ask whether to trust it. Not every
    /// iOS lets an app: where it doesn't, the log says what it answered, and a
    /// computer has to make the record. Blocks for up to `trustWait`.
    private static func askForRecord(at host: String, key: DeviceKey?) -> Bool {
        let log = { (line: String) in Engine.shared.log("Direct Connection check: \(line)") }
        log("asking lockdownd at \(host) for a pair record, \(key == nil ? "without" : "with") this iPhone's public key. If this iPhone asks, tap Trust …")
        var record: UnsafeMutablePointer<CChar>?
        var reason: UnsafeMutablePointer<CChar>?
        let code = si_direct_lockdown_record(host, CompositePairingFile.hostID, CompositePairingFile.systemBUID,
                                             "iLoader X", key?.publicKey, key?.wifi,
                                             trustWait, &record, &reason)
        defer {
            if let record { si_string_free(record) }
            if let reason { si_string_free(reason) }
        }
        guard code == 0, let record else {
            log("lockdownd gave no pair record (\(reason.map { String(cString: $0) } ?? "result \(code)")).")
            return false
        }
        do {
            guard try keepRecord(from: Data(String(cString: record).utf8)) else {
                log("lockdownd paired, but the record can't be used.")
                return false
            }
        } catch {
            log("couldn't keep the pair record (\(error)).")
            return false
        }
        log("lockdownd gave a pair record.")
        return true
    }

    // MARK: What to say

    /// Why a direct connection that lockdownd answered didn't open, for the
    /// user: from the raw idevice error.
    static func advice(for message: String) -> String {
        let text = message.lowercased()
        if isInvalidHost(message) {
            return L("This iPhone doesn't know the lockdown pairing file Direct Connection uses: it's for another iPhone, or this one was erased or its computers' trust reset since. Make a new one on a computer and import it under Settings › Direct Connection.")
        }
        if text.contains("passwordprotected") || text.contains("devicelocked") {
            return L("This iPhone is locked, so Direct Connection couldn't open. Unlock it, then try again.")
        }
        return L("Direct Connection reached this iPhone, but the connection didn't open. Keep the iPhone unlocked and try again. If it still fails, turn on Loopback, or make a new lockdown pairing file on a computer.")
    }

    /// Why a look found nothing, for the user.
    static func explanation(of finding: Finding) -> String {
        switch finding.answer {
        case nil:
            L("This iPhone has no Wi-Fi or Personal Hotspot address now. Join any Wi-Fi, or turn on Personal Hotspot.")
        case .blocked?:
            L("iOS blocked the connection. Turn on Local Network for iLoader X in Settings › Privacy & Security › Local Network, then check again.")
        default:
            L("This iPhone doesn't answer on its own address. In Finder, iTunes or Apple Devices on your computer, turn on “Show this iPhone when on Wi-Fi”, then check again.")
        }
    }
}

// MARK: - Personal Hotspot

/// Turns Personal Hotspot on through a shortcut, for an address of the
/// iPhone's own when it's on mobile data alone. An app can't turn it on
/// itself; the Shortcuts app can, and comes back through
/// `iloaderx://hotspot`. iLoader X has to be on screen to open it.
@MainActor
final class HotspotWake {

    static let shared = HotspotWake()
    private init() {}

    /// The name the shortcut has to have.
    nonisolated static let shortcutName = "iLoader X Hotspot"
    nonisolated static let enabledKey = "wakesHotspot"

    /// How Shortcuts came back.
    enum Reply: String {
        case done, cancelled, failed
    }

    /// The link that comes back, as `iloaderx://hotspot?state=done`.
    /// (Shortcuts adds a `result` of its own.)
    private static let host = "hotspot"
    private var waiting = false
    private var reply: Reply?

    /// The link that runs the shortcut and comes back.
    static func runLink() -> URL? {
        func back(_ reply: Reply) -> String { "\(DeepLink.scheme)://\(host)?state=\(reply.rawValue)" }
        var link = URLComponents()
        link.scheme = "shortcuts"
        link.host = "x-callback-url"
        link.path = "/run-shortcut"
        link.queryItems = [
            URLQueryItem(name: "name", value: shortcutName),
            URLQueryItem(name: "x-success", value: back(.done)),
            URLQueryItem(name: "x-cancel", value: back(.cancelled)),
            URLQueryItem(name: "x-error", value: back(.failed)),
        ]
        return link.url
    }

    /// The answer in a link Shortcuts came back with; nil for any other link.
    static func reply(in url: URL) -> Reply? {
        guard url.scheme?.lowercased() == DeepLink.scheme, url.host?.lowercased() == host else { return nil }
        let items = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems ?? []
        return items.first { $0.name == "state" }?.value.flatMap(Reply.init(rawValue:)) ?? .failed
    }

    /// Takes a link that is Shortcuts coming back. It only says so to a run
    /// that's waiting: from anywhere else it does nothing.
    func takes(_ url: URL) -> Bool {
        guard let answer = Self.reply(in: url) else { return false }
        if waiting { reply = answer }
        return true
    }

    /// Runs the shortcut and waits until iLoader X is back on screen, for up
    /// to `limit` seconds once it is. False when it didn't run to its end.
    func run(limit: TimeInterval = 10) async -> Bool {
        let engine = Engine.shared
        guard !waiting, UIApplication.shared.applicationState == .active, let link = Self.runLink()
        else { return false }
        waiting = true
        reply = nil
        defer { waiting = false }
        engine.log("Direct Connection: on mobile data alone, so running the shortcut “\(Self.shortcutName)” to turn on Personal Hotspot …")
        guard await UIApplication.shared.open(link) else {
            engine.log("⚠️ Direct Connection: the Shortcuts app didn't open.")
            return false
        }
        // Only time back in iLoader X counts: Shortcuts may ask first.
        var back = 0.0
        while reply == nil, back < limit {
            try? await Task.sleep(for: .milliseconds(200))
            if Task.isCancelled { return false }
            if UIApplication.shared.applicationState == .active { back += 0.2 }
        }
        guard reply == .done else {
            engine.log("⚠️ Direct Connection: the shortcut “\(Self.shortcutName)” \(reply.map { "was \($0.rawValue)" } ?? "didn't come back"). Is it in Shortcuts, under exactly that name?")
            return false
        }
        return true
    }
}

// MARK: - Setting it up

/// Settings › Direct Connection › Set up: the pairing file, the check, and
/// the shortcut for mobile data.
struct DirectLinkSetup: View {
    @Environment(Engine.self) private var engine
    @Environment(\.openURL) private var openURL
    @State private var showImporter = false
    @State private var checking = false
    /// What the last check came to.
    @State private var result: DirectLink.Check?
    /// What the last import came to, when there's more to say or do.
    @State private var importNote: Engine.DirectImport?

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            paragraph(L("iLoader X can reach this iPhone on its own Wi-Fi or Personal Hotspot address, with no VPN. It needs a lockdown pairing file, made once on a computer. After that, the computer isn't needed again."))
            pairing
            check
            hotspot
        }
        .sheet(isPresented: $showImporter) {
            FileImporterRepresentableView(allowedContentTypes: UTType.pairingFileTypes) { urls in
                guard let url = urls.first else { return }
                importNote = engine.importDirectRecord(from: url)
                result = nil
            }
            .ignoresSafeArea()
        }
    }

    private var pairing: some View {
        VStack(alignment: .leading, spacing: 12) {
            heading(L("Pairing file"), done: engine.directRecordExists)
            NumberedSteps(steps: [
                L("Connect this iPhone to a computer with a cable and tap Trust. In Finder, iTunes or Apple Devices, turn on “Show this iPhone when on Wi-Fi” and click Apply."),
                L("Open idevice_pair on the computer, pick this iPhone, choose “Lockdown”, and save the file. A pairing file exported from iLoader works too."),
                L("Send the file to this iPhone, then import it here."),
            ])
            // Side by side where both fit on one line each, as in English.
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 8) { pairingButtons }
                VStack(alignment: .leading, spacing: 8) { pairingButtons }
            }
            .controlSize(.small)
            switch importNote {
            case .failed(let text)?:
                note(text, systemImage: "exclamationmark.triangle", color: Theme.negative)
            case .needsCheck(let text)?:
                note(text, systemImage: "info.circle", color: .secondary)
            case .kept?, nil:
                EmptyView()
            }
        }
    }

    @ViewBuilder private var pairingButtons: some View {
        Button { showImporter = true } label: {
            Label(engine.directRecordExists ? L("Replace") : L("Import pairing file"),
                  systemImage: "square.and.arrow.down")
                .lineLimit(1)
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        .disabled(engine.isRunning || checking)
        Button { openURL(Self.idevicePair) } label: {
            Label(L("Get idevice_pair"), systemImage: "arrow.up.right")
                .lineLimit(1)
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
    }

    private var check: some View {
        VStack(alignment: .leading, spacing: 12) {
            heading(L("Check"), done: result?.works == true)
            Button {
                checking = true
                Task {
                    result = await engine.checkDirectConnection()
                    checking = false
                }
            } label: {
                HStack(spacing: 8) {
                    if checking { ProgressView().controlSize(.small) }
                    Text(L("Check Direct Connection"))
                }
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .controlSize(.small)
            // It opens a tunnel of its own, which a run's needn't share.
            .disabled(checking || engine.isRunning)
            if checking {
                note(L("If this iPhone asks whether to trust iLoader X, tap Trust and enter the passcode."),
                     systemImage: "info.circle", color: .secondary)
            } else if let result {
                note(result.message,
                     systemImage: result.works ? "checkmark.circle" : "exclamationmark.triangle",
                     color: result.works ? Theme.positive : Theme.warning)
            }
        }
    }

    private var hotspot: some View {
        VStack(alignment: .leading, spacing: 12) {
            heading(L("On mobile data, without Wi-Fi"), done: engine.wakesHotspot)
            paragraph(L("Without Wi-Fi, this iPhone needs Personal Hotspot on for an address of its own. A shortcut turns it on when iLoader X needs it. Your plan has to include Personal Hotspot."))
            NumberedSteps(steps: [
                L("In Shortcuts, tap + and name the new shortcut exactly “%@”.", HotspotWake.shortcutName),
                L("Add these actions, in this order: Set Personal Hotspot to Off, Wait 1 second, Set Personal Hotspot to On."),
                L("Come back here and turn on the switch below."),
            ])
            Button {
                if let url = URL(string: "shortcuts://create-shortcut") { openURL(url) }
            } label: {
                Label(L("Open Shortcuts"), systemImage: "arrow.up.right")
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .controlSize(.small)
            Toggle(L("Turn on Personal Hotspot when needed"), isOn: Bindable(engine).wakesHotspot)
            note(L("iLoader X leaves Personal Hotspot on. Turn it off in Control Center when you're done."),
                 systemImage: "info.circle", color: .secondary)
        }
    }

    private static let idevicePair = URL(string: "https://github.com/jkcoxson/idevice_pair/releases/latest")!

    private func heading(_ text: String, done: Bool) -> some View {
        HStack(spacing: 8) {
            Text(text).font(.headline)
            if done {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(Theme.positive)
            }
        }
    }

    private func paragraph(_ text: String) -> some View {
        Text(text)
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }

    private func note(_ text: String, systemImage: String, color: Color) -> some View {
        Label {
            Text(text).fixedSize(horizontal: false, vertical: true)
        } icon: {
            Image(systemName: systemImage)
        }
        .font(.footnote)
        .foregroundStyle(color)
    }
}

/// `DirectLinkSetup` as a sheet of its own.
struct DirectLinkSetupSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                DirectLinkSetup()
                    .padding(20)
            }
            .navigationTitle(L("Direct Connection"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(L("Done")) { dismiss() }
                }
            }
        }
    }
}
