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
//   such a tunnel to itself, so it's used only once the check in Tools ›
//   Pairing has opened it with that very file (`remotePairingOpens`), and
//   goes first then;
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

    /// Tools › Pairing › Direct Connection. On by default: without a lockdown record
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
        let removed = UserDefaults.standard.stringArray(forKey: removedHostsKey) ?? []
        return [PrivateStore.directPairRecord, PrivateStore.pairingFile, PrivateStore.lockdownPairRecord]
            .first { url in
                guard let data = try? Data(contentsOf: url) else { return false }
                return isUsable(data, refused: refused, removed: removed)
            }?.path
    }

    /// Whether `data` holds a lockdown record other than the one of the
    /// `refused` HostID, or of one the user `removed`.
    static func isUsable(_ data: Data, refused: String?, removed: [String] = []) -> Bool {
        guard PairingFileKind.of(data: data).hasLockdown else { return false }
        guard let host = hostID(of: data) else { return true }
        return host != refused && !removed.contains(host)
    }

    /// The HostIDs of the records removed in Tools › Pairing: the pairing file
    /// in use may hold the same one, and stays.
    private static let removedHostsKey = "directRemovedHostIDs"

    private static let recordNameKey = "directRecordName"

    /// The name of the file `recordPath` came from, for the user: empty when
    /// it isn't known, nil without a record.
    static func recordName() -> String? {
        guard let path = recordPath() else { return nil }
        let key = switch path {
        case PrivateStore.directPairRecord.path: recordNameKey
        case PrivateStore.pairingFile.path: Engine.importedPairingNameKey
        default: ""
        }
        return (key.isEmpty ? nil : UserDefaults.standard.string(forKey: key)) ?? ""
    }

    /// Removes the Lockdown file. Another copy of a record, in the pairing file
    /// in use or made over the loopback, stays there for the rest of the app
    /// and is left out here, until a file is imported again (`keepRecord`).
    static func removeRecord() {
        let copies = [PrivateStore.directPairRecord, PrivateStore.pairingFile, PrivateStore.lockdownPairRecord]
        let hosts = copies.compactMap { (try? Data(contentsOf: $0)).flatMap(hostID(of:)) }
        try? FileManager.default.removeItem(at: PrivateStore.directPairRecord)
        UserDefaults.standard.set(Array(Set(hosts)).sorted(), forKey: removedHostsKey)
        UserDefaults.standard.removeObject(forKey: recordNameKey)
        goAhead()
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
    /// when the file has none. Throws for one idevice can't read, which would
    /// never open anything.
    @discardableResult
    static func keepRecord(from data: Data, name: String? = nil) throws -> Bool {
        guard let record = lockdownHalf(of: data) else { return false }
        guard isReadable(record) else { throw UnreadableRecord() }
        try record.write(to: PrivateStore.directPairRecord,
                         options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
        // The user picked it: it's tried again whatever was said before.
        UserDefaults.standard.removeObject(forKey: refusedHostKey)
        UserDefaults.standard.removeObject(forKey: removedHostsKey)
        UserDefaults.standard.set(name, forKey: recordNameKey)
        goAhead()
        return true
    }

    /// A lockdown record with a part missing or damaged.
    struct UnreadableRecord: LocalizedError {
        var errorDescription: String? {
            L("its Lockdown record is incomplete. Save the file again with idevice_pair.")
        }
    }

    /// Whether idevice takes `record`. It wants more of it than
    /// `PairingFileKind` looks for: the root certificate, say.
    static func isReadable(_ record: Data) -> Bool {
        var file: OpaquePointer?
        let error = record.withUnsafeBytes { bytes in
            idevice_pairing_file_from_bytes(bytes.bindMemory(to: UInt8.self).baseAddress,
                                            UInt(bytes.count), &file)
        }
        if let error { idevice_error_free(error) }
        guard let file else { return false }
        idevice_pairing_file_free(file)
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

    /// The public key of the Remote pairing record the check opened a tunnel
    /// with.
    private static let remotePairingOpenedKey = "directRemotePairingOpenedKey"

    /// Whether the check has opened a tunnel on this iPhone with the record in
    /// `file`. Another record, from pairing again or an import, is checked anew.
    static func remotePairingOpens(_ file: String) -> Bool {
        guard let opened = UserDefaults.standard.data(forKey: remotePairingOpenedKey),
              let data = FileManager.default.contents(atPath: file) else { return false }
        return remoteKey(of: data) == opened
    }

    /// Remembers that the record in `file` opened a tunnel.
    private static func rememberRemotePairing(_ file: String) {
        let key = FileManager.default.contents(atPath: file).flatMap(remoteKey(of:))
        UserDefaults.standard.set(key, forKey: remotePairingOpenedKey)
    }

    /// Leaves the Remote pairing file out until a check opens with it again.
    static func forgetRemotePairing() {
        UserDefaults.standard.removeObject(forKey: remotePairingOpenedKey)
    }

    /// The public key of `data`'s Remote pairing record, nil without one.
    static func remoteKey(of data: Data) -> Data? {
        guard PairingFileKind.of(data: data).hasRemotePairing else { return nil }
        let dict = (try? PropertyListSerialization.propertyList(from: data, options: [], format: nil)) as? [String: Any]
        return dict?["public_key"] as? Data
    }

    /// `current`, this iPhone's pairing file, with the Remote pairing record of
    /// `data` beside its own lockdown one. Nil when it has a Remote pairing
    /// record already, which is never replaced, when `data` has none, or when
    /// the two name different iPhones.
    static func addingRemoteHalf(of data: Data, to current: Data) -> Data? {
        let (new, old) = (PairingFileKind.of(data: data), PairingFileKind.of(data: current))
        guard new.hasRemotePairing, old.hasLockdown, !old.hasRemotePairing,
              new.udid == nil || old.udid == nil || new.udid == old.udid,
              let dict = (try? PropertyListSerialization.propertyList(from: data, options: [], format: nil))
                as? [String: Any],
              let remote = try? PropertyListSerialization.data(
                fromPropertyList: dict.filter { Engine.remotePairingKeys.contains($0.key) }, format: .xml, options: 0)
        else { return nil }
        return try? CompositePairingFile.merge(lockdown: current, rpPairing: remote, udid: nil)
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
    /// on every other when it advertises none. `answered` once it does, and
    /// `remotePairingPort` is its port; `hungUp` when it took the connection
    /// and closed it on the first message, as iOS does to one from this iPhone
    /// itself; else what the last port said. Blocks for seconds, half a minute
    /// at worst.
    private static func findRemotePairing(at host: String) -> Answer {
        let log = { (line: String) in Engine.shared.log("Direct Connection check: \(line)") }
        var last = Answer.failed
        func answers(_ port: UInt16) -> Bool {
            var summary: UnsafeMutablePointer<CChar>?
            let (answer, text) = said(si_direct_probe_pairing(host, port, probeWait, &summary), summary)
            log("the pairing port \(port) at \(host): \(text).")
            if last != .hungUp { last = answer }
            return answer == .answered
        }
        var tried: [UInt16] = []
        for port in [remotePairingPort, DeviceConnection.rsdPort] where !tried.contains(port) {
            tried.append(port)
            if answers(port) { remotePairingPort = port; return .answered }
        }
        let advert = NetworkStatus.ownRemotePairingAdvert()
        log("this iPhone's remote pairing advertisement: \(advert.summary).")
        if let port = advert.port {
            // That's the listener, so there's no other to look for.
            guard !tried.contains(port), answers(port) else { return last }
            remotePairingPort = port
            return .answered
        }
        var port: UInt16 = 0
        var summary: UnsafeMutablePointer<CChar>?
        let code = tried.withUnsafeBufferPointer {
            si_direct_find_pairing_port(host, $0.baseAddress, $0.count, &port, &summary)
        }
        log("knocking on the other ports at \(host): \(summary.map { String(cString: $0) } ?? "result \(code)").")
        if let summary { si_string_free(summary) }
        guard code == 0, port != 0 else { return last }
        remotePairingPort = port
        return .answered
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
        let file = remotePairingFile()
        return routes(record: recordPath(), remotePairing: file, works: file.map(remotePairingOpens) ?? false)
    }

    /// The ways `DeviceConnection.connect` tries before the loopback: none
    /// while the setting is off, or after one just didn't open (`isHeldOff`).
    static func routesNow() -> [Route] {
        isEnabled && !isHeldOff ? routes() : []
    }

    /// The Remote pairing file, which this iPhone makes itself, goes first once
    /// it has opened a tunnel; the lockdown record is there if it stops.
    static func routes(record: String?, remotePairing: String?, works: Bool) -> [Route] {
        var routes: [Route] = []
        if works, let remotePairing { routes.append(.remotePairing(file: remotePairing)) }
        if let record { routes.append(.lockdown(record: record)) }
        return routes
    }

    /// The one thing to tell about among what several ways said: the lockdown
    /// record's, which the advice is about, else the first.
    struct Telling<Said> {
        private(set) var said: Said?
        private var fromLockdown = false

        mutating func note(_ new: Said, by route: Route) {
            var lockdown = false
            if case .lockdown = route { lockdown = true }
            guard said == nil || (lockdown && !fromLockdown) else { return }
            said = new
            fromLockdown = lockdown
        }
    }

    // MARK: A tunnel that didn't open

    /// lockdownd answers a look whether or not it then opens a tunnel, so one
    /// that didn't open is remembered: for a while, at the same addresses,
    /// Direct Connection counts as not there, and what's needed goes through
    /// Loopback, which is asked for or started as without it. Otherwise every
    /// install would stop at the same place.
    struct Setback: Equatable {
        let hosts: [String]
        let date: Date

        static let lifetime: TimeInterval = 5 * 60

        func holds(at hosts: [String], now: Date) -> Bool {
            self.hosts == hosts && (0..<Self.lifetime).contains(now.timeIntervalSince(date))
        }
    }

    private static let setbackLock = NSLock()
    private static var setback: Setback?

    /// True while a tunnel that didn't open keeps Direct Connection from being
    /// used. A check that opens one, a new pairing file, or another network
    /// ends it.
    static var isHeldOff: Bool {
        setbackLock.lock()
        let last = setback
        setbackLock.unlock()
        guard let last else { return false }
        return last.holds(at: hosts(), now: Date())
    }

    /// lockdownd answered at one of `hosts`, and no tunnel opened.
    static func holdOff(at hosts: [String]) {
        setbackLock.lock()
        setback = Setback(hosts: hosts, date: Date())
        setbackLock.unlock()
        Task { @MainActor in Engine.shared.reloadDirectRecord() }
    }

    /// Direct Connection may be used again.
    static func goAhead() {
        setbackLock.lock()
        setback = nil
        setbackLock.unlock()
    }

    /// The iPhone is locked, which says nothing about the pairing file.
    static func isLocked(_ message: String) -> Bool {
        let text = message.lowercased()
        return text.contains("passwordprotected") || text.contains("devicelocked")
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
        var telling = Telling<Answer>()
        for host in hosts {
            for route in routes.isEmpty ? [.lockdown(record: "")] : routes {
                let answer = probe(host, for: route).answer
                if answer == .answered { return Finding(host: host, answer: .answered) }
                telling.note(answer, by: route)
            }
        }
        return Finding(host: nil, answer: telling.said)
    }

    // MARK: The check

    /// What the check under Tools › Pairing › Direct Connection came to.
    struct Check: Equatable {
        /// The way a tunnel opened, nil when none did.
        let opened: Route?
        /// The same, for the user.
        let message: String
        /// What came of the Remote pairing file, nil without one.
        var remote: RemoteOutcome?

        /// A tunnel opened, so the rest of iLoader X can use it.
        var works: Bool { opened != nil }

        /// It opened by `route`. The message names the file: with both kinds
        /// there, nothing else tells which one opened it.
        static func opened(by route: Route, remote: RemoteOutcome? = nil) -> Check {
            let message = switch route {
            case .lockdown:
                L("Direct Connection works with the Lockdown file: iLoader X reached this iPhone without a VPN.")
            case .remotePairing:
                L("Direct Connection works with the Remote pairing file: iLoader X reached this iPhone without a VPN.")
            }
            return Check(opened: route, message: message, remote: remote)
        }

        static func failed(_ message: String, remote: RemoteOutcome? = nil) -> Check {
            Check(opened: nil, message: message, remote: remote)
        }
    }

    /// How far the check got with the Remote pairing file.
    enum RemoteOutcome: Equatable {
        case opened
        /// The listener closed the connection on the first message, before
        /// anything of the file was sent.
        case turnedAway
        /// The listener answered, and the tunnel didn't open.
        case didNotOpen
        /// This iPhone is locked, which says nothing about the file.
        case locked
        /// The listener didn't answer, or wasn't found.
        case notReached

        /// The same for the user, nil when it opened: the message says that.
        var note: String? {
            switch self {
            case .opened:
                nil
            case .turnedAway:
                L("Remote pairing file: iOS closed the connection before reading it, as it does when the iPhone connects to itself. The file still works through Loopback.")
            case .didNotOpen:
                L("Remote pairing file: the pairing service answered, but the connection didn't open.")
            case .locked:
                L("This iPhone is locked, so Direct Connection couldn't open. Unlock it, then try again.")
            case .notReached:
                L("Remote pairing file: not tried, because this iPhone's pairing service didn't answer.")
            }
        }
    }

    /// Tries the Remote pairing `file` at each of `hosts`, and remembers
    /// whether it opened (`remotePairingOpens`). Blocks.
    private static func tryRemotePairing(_ file: String, at hosts: [String]) -> RemoteOutcome {
        var outcome = RemoteOutcome.notReached
        for host in hosts {
            switch findRemotePairing(at: host) {
            case .answered:
                guard let error = DeviceConnection.tryDirect(.remotePairing(file: file), at: host) else {
                    rememberRemotePairing(file)
                    return .opened
                }
                outcome = isLocked(error) ? .locked : .didNotOpen
            case .hungUp where outcome == .notReached:
                outcome = .turnedAway
            default:
                break
            }
        }
        // Nothing counts on a way that was just seen not to open.
        if outcome == .turnedAway || outcome == .didNotOpen { forgetRemotePairing() }
        return outcome
    }

    /// Opens a tunnel each way there's a file for, at each of this iPhone's
    /// addresses, on a connection of its own that's closed again. Unlike a
    /// look, which only asks whether something answers, it says whether the
    /// pairing file is taken. Both kinds of file are tried whatever the other
    /// does, so it also says what came of the Remote pairing one.
    /// It doesn't ask lockdownd to pair: iOS answers
    /// `PairingProhibitedOverThisConnection`, so a computer makes the record.
    /// Blocks for up to a minute at worst.
    static func check() -> Check {
        let hosts = Self.hosts()
        Engine.shared.log("Direct Connection check: \(NetworkStatus.links().summary); addresses to try: \(hosts.isEmpty ? "none" : hosts.joined(separator: ", ")).")
        guard !hosts.isEmpty else { return .failed(explanation(of: .noAddress)) }
        let record = recordPath()
        let pairing = Self.remotePairingFile()
        var finding = Finding.noAddress
        var failure: String?
        // The first address lockdownd answered at.
        var lockdownHost: String?
        var opened: Route?
        for host in hosts where opened == nil {
            let (answer, summary) = probe(host)
            Engine.shared.log("Direct Connection check: lockdownd at \(host) \(answer == .answered ? "answered" : summary).")
            if finding.answer == nil { finding = Finding(host: nil, answer: answer) }
            guard answer == .answered else { continue }
            lockdownHost = lockdownHost ?? host
            guard let record, failure == nil else { continue }
            let route = Route.lockdown(record: record)
            guard let error = DeviceConnection.tryDirect(route, at: host) else {
                opened = route
                break
            }
            if isInvalidHost(error) { refuse(recordAt: record) }
            failure = error
        }
        let remote = pairing.map { tryRemotePairing($0, at: hosts) }
        // It goes first from now on when it opened (`routes`).
        if let pairing, remote == .opened { opened = .remotePairing(file: pairing) }
        if let opened {
            goAhead()
            return .opened(by: opened, remote: remote)
        }
        if let failure {
            // Nothing counts on a way that was just seen not to open.
            if !isLocked(failure) { holdOff(at: hosts) }
            return .failed(advice(for: failure), remote: remote)
        }
        guard lockdownHost != nil else { return .failed(explanation(of: finding), remote: remote) }
        return .failed(pairing == nil
            ? L("This iPhone answers without a VPN. Now it needs a Lockdown pairing file: make it with the steps above, then import it.")
            : L("This iPhone answers without a VPN, but doesn't open Direct Connection with a Remote pairing file. Make a Lockdown one with the steps above, then import it."),
            remote: remote)
    }

    // MARK: What to say

    /// Why a direct connection that lockdownd answered didn't open, for the
    /// user: from the raw idevice error.
    static func advice(for message: String) -> String {
        if isInvalidHost(message) {
            return L("This iPhone doesn't know the lockdown pairing file Direct Connection uses: it's for another iPhone, or this one was erased or its computers' trust reset since. Make a new one on a computer and import it under Tools › Pairing.")
        }
        if isLocked(message) {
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

/// Direct Connection as siboot X has it in Tools › Pairing: how it stands, the
/// Lockdown pairing file (import, replace, remove), the check, and the shortcut
/// for mobile data. For this iPhone only: another one is reached over Wi-Fi.
struct DirectLinkSetup: View {
    @Environment(Engine.self) private var engine
    @Environment(\.openURL) private var openURL
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @ObservedObject private var pairing = PairingManager.shared
    @State private var showImporter = false
    @State private var confirmingRemoval = false
    @State private var checking = false
    /// What the last check came to.
    @State private var result: DirectLink.Check?
    /// What the last import came to, when there's more to say or do.
    @State private var importNote: Engine.DirectImport?

    private var busy: Bool { checking || engine.isRunning || pairing.isBusy }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SetupText(engine.directRecordExists
                ? L("Reaches this iPhone without a VPN, on Wi-Fi or with Personal Hotspot on. The backup connection is used when it doesn't answer.")
                : L("iLoader X can reach this iPhone on its own Wi-Fi or Personal Hotspot address, with no VPN. It needs a lockdown pairing file, made once on a computer. After that, the computer isn't needed again."))
            if !engine.directRecordExists { steps }
            DeviceDetailsRows(rows: rows)
            Toggle(isOn: Bindable(engine).directConnection) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(L("Use Direct Connection"))
                        .font(.subheadline)
                    Text(L("Tried first, before Loopback."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            if let why = engine.directSilence, !checking, result == nil, !engine.wakesHotspotWhenNeeded {
                SetupNote(text: DirectLink.explanation(of: why), systemImage: "info.circle")
            }
            fileButtons
            checkButton
            if engine.directLockdownFile != nil { removeButton }
            hotspotLink
        }
        .sheet(isPresented: $showImporter) {
            FileImporterRepresentableView(allowedContentTypes: UTType.pairingFileTypes) { urls in
                guard let url = urls.first else { return }
                importNote = engine.importDirectRecord(from: url)
                result = nil
                // Without a pairing yet, the file is this iPhone's pairing too.
                pairing.refresh()
            }
            .ignoresSafeArea()
        }
        .alert(L("Remove the Lockdown file?"), isPresented: $confirmingRemoval) {
            Button(L("Remove"), role: .destructive) {
                engine.removeDirectRecord()
                importNote = nil
                result = nil
            }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("Direct Connection won't use it until you import one again. The pairing iLoader X uses for the rest stays."))
        }
        // Off, or on again: what the last check said is of before.
        .onChange(of: engine.directConnection) { result = nil }
        // Nor does "it works" hold once this iPhone stops answering.
        .onChange(of: engine.directSilence) { _, silence in
            if silence != nil, result?.works == true { result = nil }
        }
    }

    // MARK: How it stands

    private var rows: [(String, String)] {
        var rows = [(L("Status"), status)]
        if let file = engine.directLockdownFile {
            rows.append((L("Lockdown file"), file.isEmpty ? L("Imported") : file))
        }
        return rows
    }

    private var status: String {
        guard engine.directRecordExists else { return L("Needs a Lockdown file") }
        guard engine.directConnection else { return L("Off") }
        if DirectLink.isHeldOff { return L("Didn't open; tried again in a few minutes") }
        if let host = engine.directHost { return L("Answers at %@", host) }
        if engine.wakesHotspotWhenNeeded { return L("Ready, with Personal Hotspot") }
        return engine.directSilence == nil ? L("Checking") : L("No answer")
    }

    // MARK: The Lockdown pairing file

    private var steps: some View {
        VStack(alignment: .leading, spacing: 12) {
            NumberedSteps(steps: [
                L("Connect this iPhone to a computer with a cable and tap Trust. In Finder, iTunes or Apple Devices, turn on “Show this iPhone when on Wi-Fi” and click Apply."),
                L("Open idevice_pair on the computer, pick this iPhone, choose “Lockdown”, and save the file. A pairing file exported from iLoader works too."),
                L("Send the file to this iPhone, then import it here."),
            ])
            if pairing.pairingFileExists {
                SetupNote(text: L("The pairing iLoader X uses now stays."), systemImage: "info.circle")
            }
        }
    }

    @ViewBuilder private var fileButtons: some View {
        if engine.directLockdownFile != nil {
            Button { showImporter = true } label: {
                wide(L("Replace Lockdown pairing file"), systemImage: "square.and.arrow.down")
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .disabled(busy)
        } else if engine.directRecordExists {
            // It opens with the Remote pairing file: a Lockdown one is optional.
            Button { showImporter = true } label: {
                wide(L("Import Lockdown pairing file"), systemImage: "square.and.arrow.down")
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .disabled(busy)
        } else {
            Button { showImporter = true } label: {
                Label(L("Import Lockdown pairing file"), systemImage: "square.and.arrow.down")
            }
            .buttonStyle(PrimaryButtonStyle())
            .disabled(busy)
        }
        switch importNote {
        case .failed(let text)?:
            SetupNote(text: text, systemImage: "exclamationmark.triangle", color: Theme.negative)
        case .needsCheck(let text)?, .notNeeded(let text)?:
            SetupNote(text: text, systemImage: "info.circle")
        case .kept?, nil:
            EmptyView()
        }
        if engine.directLockdownFile == nil {
            Button { openURL(Self.idevicePair) } label: {
                wide(L("Get idevice_pair"), systemImage: "arrow.up.right")
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        }
    }

    private var removeButton: some View {
        Button(role: .destructive) { confirmingRemoval = true } label: {
            wide(L("Remove Lockdown file"), systemImage: "trash")
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        .disabled(busy)
    }

    // MARK: The check

    @ViewBuilder private var checkButton: some View {
        Button {
            checking = true
            importNote = nil
            Task {
                result = await engine.checkDirectConnection()
                checking = false
            }
        } label: {
            HStack(spacing: 8) {
                if checking {
                    ProgressView().controlSize(.small)
                } else {
                    Image(systemName: "iphone.radiowaves.left.and.right")
                }
                Text(L("Check Direct Connection"))
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        // It opens a tunnel of its own, which a run's needn't share.
        .disabled(busy)
        if !checking, let result {
            SetupNote(text: result.message,
                      systemImage: result.works ? "checkmark.circle" : "exclamationmark.triangle",
                      color: result.works ? Theme.positive : Theme.warning)
            if let note = result.remote?.note, note != result.message {
                SetupNote(text: note, systemImage: "info.circle")
            }
            if !result.works {
                SetupNote(text: L("Until it opens, installing and refreshing work with Loopback on."),
                          systemImage: "info.circle")
            }
        }
    }

    // MARK: Mobile data

    private var hotspotLink: some View {
        NavigationLink {
            HotspotSetup()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "personalhotspot")
                Text(L("On mobile data, without Wi-Fi"))
                Spacer(minLength: 8)
                if engine.wakesHotspot {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(Theme.positive)
                }
                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
            }
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
    }

    private func wide(_ title: String, systemImage: String) -> some View {
        Label(title, systemImage: systemImage)
            .frame(maxWidth: .infinity)
    }

    private static let idevicePair = URL(string: "https://github.com/jkcoxson/idevice_pair/releases/latest")!
}

/// Direct Connection › On mobile data, without Wi-Fi: the shortcut that turns
/// on Personal Hotspot (`HotspotWake`).
private struct HotspotSetup: View {
    @Environment(Engine.self) private var engine
    @Environment(\.openURL) private var openURL
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                SetupText(L("Without Wi-Fi, this iPhone needs Personal Hotspot on for an address of its own. A shortcut turns it on when iLoader X needs it. Your plan has to include Personal Hotspot."))
                NumberedSteps(steps: [
                    L("In Shortcuts, tap + and name the new shortcut exactly “%@”.", HotspotWake.shortcutName),
                    L("Add these actions, in this order: Set Personal Hotspot to Off, Wait 1 second, Set Personal Hotspot to On."),
                    L("Come back here and turn on the switch below."),
                ])
                Button {
                    if let url = URL(string: "shortcuts://create-shortcut") { openURL(url) }
                } label: {
                    Label(L("Open Shortcuts"), systemImage: "arrow.up.right")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                Toggle(L("Turn on Personal Hotspot when needed"), isOn: Bindable(engine).wakesHotspot)
                    .font(.subheadline)
                SetupNote(text: L("iLoader X leaves Personal Hotspot on. Turn it off in Control Center when you're done."),
                          systemImage: "info.circle")
            }
            .padding(20)
            .pageColumn()
        }
        .background(AppBackground())
        .navigationTitle(L("Personal Hotspot"))
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// What a part of the setup is for.
private struct SetupText: View {
    let text: String

    init(_ text: String) { self.text = text }

    var body: some View {
        Text(text)
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }
}

/// How something came out, or what to know about it, after a small icon.
private struct SetupNote: View {
    let text: String
    let systemImage: String
    var color: Color = .secondary

    var body: some View {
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
