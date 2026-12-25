import SwiftUI

// MARK: - How this iPhone is reached

/// How iLoader X gets to this iPhone now, or what's missing for it: what every
/// page shows.
enum Reach: Equatable {
    /// Direct Connection is set up, and hasn't answered or failed yet.
    case checking
    /// By itself, on this iPhone's own Wi-Fi or Personal Hotspot address.
    case direct
    /// Over the loopback, which is on. For another iPhone (Tools › Devices),
    /// over Wi-Fi.
    case loopback
    /// Direct Connection has no address: neither Wi-Fi nor Personal Hotspot is
    /// on. For another iPhone, Wi-Fi isn't.
    case needsNetwork
    /// No pairing file connects directly, and the loopback isn't on.
    case needsLoopback
    /// Direct Connection didn't answer or didn't open here, and the loopback
    /// isn't on.
    case needsBackup

    /// `opensDirectly` is whether there's a pairing file for Direct Connection,
    /// `hasAddress` whether this iPhone has an address to be reached at,
    /// `failed` whether it was tried there and didn't come to anything.
    static func now(opensDirectly: Bool, answers: Bool, hasAddress: Bool, failed: Bool, loopback: Bool) -> Reach {
        if answers { return .direct }
        if loopback { return .loopback }
        guard opensDirectly else { return .needsLoopback }
        guard hasAddress else { return .needsNetwork }
        return failed ? .needsBackup : .checking
    }
}

/// The words every page uses for it. Where a pairing file connects directly,
/// Loopback is the backup connection, and nothing mentions it until that didn't
/// work. Where none does, it's the way in, and it's asked for first.
enum ConnectionHelp {
    /// The state in a few words, for the status dot and the report.
    static func status(_ reach: Reach, opensDirectly: Bool) -> String {
        switch reach {
        case .checking:      L("Checking")
        case .direct:        L("Direct Connection")
        case .loopback:      opensDirectly ? L("Backup connection on") : L("Tunnel connected")
        case .needsNetwork:  L("No Wi-Fi or hotspot")
        case .needsLoopback: L("Loopback is off")
        case .needsBackup:   L("Couldn't connect")
        }
    }

    /// What to try before the backup connection.
    static var tryOtherNetwork: String {
        L("Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.")
    }

    static var joinNetwork: String {
        L("iLoader X connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.")
    }

    /// Why something that has to connect can't go on, and what's left.
    static func advice(_ reach: Reach) -> String {
        switch reach {
        case .needsNetwork:
            ErrorHelp.explained(L("iLoader X connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again."))
        case .needsBackup, .checking:
            ErrorHelp.explained(L("iLoader X couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in iLoader X's Settings, under Backup connection."))
        case .direct, .loopback, .needsLoopback:
            ErrorHelp.explained(L("Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, iLoader X's Settings show how, under Backup connection."))
        }
    }
}

// MARK: - The note on a page

/// What a page shows while this iPhone can't be reached: the network to join,
/// Loopback where nothing connects without it, or, once Direct Connection was
/// tried and didn't do, the other network and then the backup connection.
/// Nothing while `Engine.showsConnectionNote` is off.
struct ConnectionNote: View {
    @Environment(Engine.self) private var engine
    @EnvironmentObject private var loc: Localizer
    @State private var showLoopback = false
    @State private var showDirect = false

    var body: some View {
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .sheet(isPresented: $showLoopback) { LoopbackSetupSheet() }
            .sheet(isPresented: $showDirect) { DirectLinkSetupSheet() }
    }

    @ViewBuilder private var content: some View {
        if let other = engine.otherDevice {
            note(L("Join Wi-Fi"), systemImage: "wifi.exclamationmark", tint: Theme.negative,
                 text: L("iLoader X reaches %@ over Wi-Fi, without Loopback: join the same Wi-Fi it's on.", other.title)) {
                EmptyView()
            }
        } else if engine.reach == .needsNetwork {
            note(L("Join Wi-Fi"), systemImage: "wifi", tint: Theme.warning, text: ConnectionHelp.joinNetwork) {
                StartLocalDevVPNButton()
            }
        } else if engine.reach == .needsBackup {
            note(L("Couldn't connect to this iPhone"), systemImage: "exclamationmark.triangle", tint: Theme.negative,
                 text: engine.directIsBlocked ? DirectLink.explanation(of: .init(host: nil, answer: .blocked))
                                              : ConnectionHelp.tryOtherNetwork) {
                button(L("Use the backup connection"), systemImage: "arrow.triangle.branch") { showLoopback = true }
            }
        } else {
            note(L("Turn on Loopback"), systemImage: "arrow.triangle.branch", tint: Theme.warning,
                 text: L("iLoader X connects to this iPhone through Loopback: a VPN in WireGuard that hands this iPhone's connections back to it.")) {
                VStack(alignment: .leading, spacing: 8) {
                    button(L("Set up Loopback"), systemImage: "link") { showLoopback = true }
                    Text(L("Or connect without a VPN, with a pairing file made once on a computer."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    button(L("Set up Direct Connection"), systemImage: "iphone.radiowaves.left.and.right") {
                        showDirect = true
                    }
                }
            }
        }
    }

    private func button(_ title: String, systemImage: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: systemImage)
                .font(.footnote.weight(.medium))
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        .controlSize(.small)
    }

    private func note(_ title: String, systemImage: String, tint: Color, text: String,
                      @ViewBuilder action: () -> some View) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: systemImage)
                .font(.title3)
                .foregroundStyle(tint)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.medium))
                Text(text)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                action()
                    .padding(.top, 8)
            }
        }
    }
}

/// Connects LocalDevVPN, where it's still installed: the way on without Wi-Fi
/// or Personal Hotspot, through Mobile Data Mode.
struct StartLocalDevVPNButton: View {
    @Environment(Engine.self) private var engine

    var body: some View {
        if engine.localDevVPNInstalled {
            Button { Task { await engine.startLocalDevVPN() } } label: {
                Label(L("Start LocalDevVPN now"), systemImage: "bolt.horizontal.circle")
                    .font(.footnote.weight(.medium))
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .controlSize(.small)
        }
    }
}
