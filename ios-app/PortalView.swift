import SwiftUI

// MARK: - Models

/// What the developer portal holds for the team, decoded from `si_portal`'s
/// overview.
struct PortalOverview: Decodable, Equatable {
    struct Device: Decodable, Equatable, Identifiable {
        let name, udid, status: String
        var id: String { udid }
    }

    struct Group: Decodable, Equatable, Identifiable {
        let id, identifier, name: String
    }

    let team_id: String
    let team_name: String
    let devices: [Device]
    let app_ids: [AppIdentifier]
    let groups: [Group]
    /// How many App IDs the team can still make, of how many; nil when Apple
    /// doesn't say (a paid team's).
    let app_ids_left: Int?
    let app_ids_max: Int?
    /// Why the groups couldn't be listed, which leaves the rest usable.
    let groups_error: String?
}

/// A profile downloaded from the portal, decoded from `si_portal`.
struct PortalProfile: Decodable, Equatable {
    let name, uuid: String
    /// The .mobileprovision, in base64.
    let data: String
}

/// What the portal's forms take, checked before Apple is asked. Static, so
/// it's tested without an Apple ID.
enum PortalInput {
    /// A UDID as Apple registers it: 40 hexadecimal digits, or 8 and 16 with
    /// a dash (iPhone XS and later). Nil for anything else.
    static func udid(_ text: String) -> String? {
        let text = text.trimmingCharacters(in: .whitespacesAndNewlines)
        let isHex = { (part: Substring) in part.allSatisfy { $0.isASCII && $0.isHexDigit } }
        if text.count == 40, isHex(text[...]) { return text.lowercased() }
        let parts = text.split(separator: "-", omittingEmptySubsequences: false)
        guard parts.count == 2, parts[0].count == 8, parts[1].count == 16, parts.allSatisfy(isHex) else { return nil }
        return text.uppercased()
    }

    /// A bundle identifier (letters, digits, dashes and dots, two parts or
    /// more); nil for anything else.
    static func identifier(_ text: String) -> String? {
        let text = text.trimmingCharacters(in: .whitespacesAndNewlines)
        let parts = text.split(separator: ".", omittingEmptySubsequences: false)
        guard text.count <= 200, parts.count >= 2, parts.allSatisfy({ part in
            !part.isEmpty && part.allSatisfy { $0.isASCII && ($0.isLetter || $0.isNumber || $0 == "-") }
        }) else { return nil }
        return text
    }

    /// A group's identifier, with the "group." it starts with.
    static func group(_ text: String) -> String? {
        let text = text.trimmingCharacters(in: .whitespacesAndNewlines)
        return identifier(text.hasPrefix("group.") ? text : "group." + text)
    }
}

// MARK: - Manager

/// Drives Tools › Developer portal: the devices, App IDs and app groups
/// registered for the team that signs, what can be added and deleted there,
/// and the App IDs' provisioning profiles. Signs in with Tools ›
/// Entitlements' manager, so both use one sign-in.
@MainActor
final class PortalManager: ObservableObject {

    @Published private(set) var overview: PortalOverview?
    /// What's being asked of Apple right now, shown on the button; nil when
    /// nothing is.
    @Published private(set) var status: String?
    @Published var lastError: String?
    @Published var lastSuccess: String?

    private var engine: Engine { Engine.shared }
    private var didAutoLoad = false

    var isWorking: Bool { status != nil }

    var popups: [ToolPopup] {
        lastError.map { [.error($0)] } ?? lastSuccess.map { [.success($0)] } ?? []
    }

    func closePopup(_ popup: ToolPopup) {
        switch popup {
        case .error:   lastError = nil
        case .success: lastSuccess = nil
        }
    }

    /// The Apple ID changed: what was read is another account's.
    func signOut() {
        overview = nil
        didAutoLoad = false
    }

    /// Reads once when the page opens with an Apple ID saved.
    func autoLoad(_ account: EntitlementsManager) {
        guard !didAutoLoad, overview == nil, !isWorking,
              !engine.normalizedAppleID.isEmpty, !engine.applePassword.isEmpty else { return }
        didAutoLoad = true
        load(account)
    }

    func load(_ account: EntitlementsManager) {
        run(L("Reading the portal"), account, log: "reading the team's devices, App IDs and groups") { }
    }

    func addDevice(name: String, udid: String, _ account: EntitlementsManager) {
        guard let udid = PortalInput.udid(udid) else {
            lastError = L("That isn't a UDID. It's 40 letters and digits, or 8 and 16 with a dash between them.")
            return
        }
        let name = named(name, or: "iPhone")
        run(L("Registering"), account, log: "registering a device") { [self] in
            _ = try await account.portal(["do": "add_device", "name": name, "udid": udid])
            lastSuccess = L("%@ is registered. Apps signed from now on can be installed on it.", name)
        }
    }

    func addAppID(name: String, identifier: String, _ account: EntitlementsManager) {
        guard let identifier = PortalInput.identifier(identifier) else { return refuseIdentifier() }
        run(L("Creating"), account, log: "creating App ID \(identifier)") { [self] in
            _ = try await account.portal(["do": "add_app_id", "name": named(name, or: identifier), "identifier": identifier])
            lastSuccess = L("%@ created.", identifier)
        }
    }

    func addGroup(name: String, identifier: String, _ account: EntitlementsManager) {
        guard let identifier = PortalInput.group(identifier) else { return refuseIdentifier() }
        run(L("Creating"), account, log: "creating \(identifier)") { [self] in
            _ = try await account.portal(["do": "add_group", "name": named(name, or: identifier), "identifier": identifier])
            lastSuccess = L("%@ created.", identifier)
        }
    }

    func delete(_ appID: AppIdentifier, _ account: EntitlementsManager) {
        run(L("Deleting"), account, log: "deleting App ID \(appID.identifier)") { [self] in
            _ = try await account.portal(["do": "delete_app_id", "id": appID.appIdId])
            lastSuccess = L("%@ deleted.", appID.identifier)
        }
    }

    func delete(_ group: PortalOverview.Group, _ account: EntitlementsManager) {
        run(L("Deleting"), account, log: "deleting \(group.identifier)") { [self] in
            _ = try await account.portal(["do": "delete_group", "id": group.id])
            lastSuccess = L("%@ deleted.", group.identifier)
        }
    }

    /// Downloads the App ID's profile and offers it to Files, AirDrop or
    /// another app.
    func shareProfile(of appID: AppIdentifier, _ account: EntitlementsManager) {
        run(L("Downloading the profile"), account, log: "downloading \(appID.identifier)'s profile", reloads: false) {
            let answer = try await account.portal(["do": "profile", "id": appID.appIdId])
            let profile = try JSONDecoder().decode(PortalProfile.self, from: answer)
            guard let data = Data(base64Encoded: profile.data), !data.isEmpty else {
                throw EngineError.message(L("Apple's answer has no profile in it."))
            }
            let folder = FileManager.default.temporaryDirectory
                .appendingPathComponent("profile-\(UUID().uuidString)", isDirectory: true)
            try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
            // The identifier is Apple's, letters, digits, dots, dashes and
            // a wildcard's star.
            let file = folder.appendingPathComponent(
                appID.identifier.replacingOccurrences(of: "/", with: "-") + ".mobileprovision")
            try data.write(to: file, options: .atomic)
            ShareOnce.present(file)
        }
    }

    // MARK: Helpers

    /// One request at a time, and the lists read again after it, so the page
    /// shows what the portal holds rather than what was asked of it.
    private func run(_ status: String, _ account: EntitlementsManager, log: String, reloads: Bool = true,
                     _ work: @escaping @MainActor () async throws -> Void) {
        guard !isWorking else { return }
        self.status = status
        lastError = nil
        lastSuccess = nil
        engine.log("Portal: \(log) …")
        Task {
            do {
                try await work()
                if reloads {
                    self.status = L("Reading the portal")
                    let answer = try await account.portal(["do": "overview"])
                    overview = try JSONDecoder().decode(PortalOverview.self, from: answer)
                }
                engine.log("Portal: done.")
            } catch is CancellationError {
                // Another Apple ID now: nothing to report.
                lastSuccess = nil
            } catch {
                lastSuccess = nil
                lastError = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
                engine.log("⛔️ Portal: \(lastError ?? "failed")")
            }
            self.status = nil
        }
    }

    private func named(_ name: String, or fallback: String) -> String {
        let name = name.trimmingCharacters(in: .whitespacesAndNewlines)
        return name.isEmpty ? fallback : name
    }

    private func refuseIdentifier() {
        lastError = L("That isn't an identifier. It's two or more parts with dots between them, such as com.example.app, in letters, digits and dashes.")
    }
}

// MARK: - View

/// Tools › Developer portal. Pushed from Tools, whose `NavigationStack` this
/// relies on.
struct PortalView: View {
    @Environment(Engine.self) private var engine
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @ObservedObject var manager: PortalManager
    let account: EntitlementsManager

    @State private var showSettings = false
    @State private var form: Form?
    @State private var name = ""
    @State private var value = ""
    @State private var deletion: Deletion?

    /// What's being added.
    private enum Form: Identifiable {
        case device, appID, group
        var id: Self { self }

        var title: String {
            switch self {
            case .device: L("Register a device")
            case .appID:  L("New App ID")
            case .group:  L("New app group")
            }
        }

        var message: String {
            switch self {
            case .device: L("A team's profiles hold every device registered with it. A free Apple ID can't take one off again.")
            case .appID:  L("A free Apple ID makes 10 App IDs in 7 days, and deleting one doesn't give its place back sooner.")
            case .group:  L("Apps of the same team that share a group can share files.")
            }
        }

        /// What the second field takes.
        var prompt: String {
            switch self {
            case .device: "UDID"
            case .appID:  "com.example.app"
            case .group:  "group.com.example.app"
            }
        }
    }

    private enum Deletion {
        case appID(AppIdentifier), group(PortalOverview.Group)

        var identifier: String {
            switch self {
            case .appID(let appID): appID.identifier
            case .group(let group): group.identifier
            }
        }

        var message: String {
            switch self {
            case .appID: L("The app that uses it opens until its profile runs out, but can't be refreshed: it needs a new App ID.")
            case .group: L("Apps that share files through it can't be refreshed until it's made again.")
            }
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                header.cascadeItem(0)
                loadButton.cascadeItem(1)
                if let overview = manager.overview {
                    devicesCard(overview).cascadeItem(2)
                    appIDsCard(overview).cascadeItem(3)
                    groupsCard(overview).cascadeItem(4)
                }
                anisetteCard.cascadeItem(5)
            }
            .padding(20)
            .pageColumn()
            .animation(.smooth(duration: 0.35), value: manager.overview)
            .animation(.smooth(duration: 0.3), value: manager.status)
        }
        .background(AppBackground())
        .toolbar { settingsToolbarItem(isPresented: $showSettings) }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .onAppear { manager.autoLoad(account) }
        .alert(form?.title ?? "", isPresented: Binding(get: { form != nil }, set: { if !$0 { form = nil } }),
               presenting: form) { form in
            TextField(L("Name"), text: $name)
            TextField(form.prompt, text: $value)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            Button(form == .device ? L("Register") : L("Create")) { submit(form) }
            Button(L("Cancel"), role: .cancel) { }
        } message: { form in
            Text(form.message)
        }
        .alert(L("Delete %@?", deletion?.identifier ?? ""),
               isPresented: Binding(get: { deletion != nil }, set: { if !$0 { deletion = nil } }),
               presenting: deletion) { deletion in
            Button(L("Delete"), role: .destructive) {
                switch deletion {
                case .appID(let appID): manager.delete(appID, account)
                case .group(let group): manager.delete(group, account)
                }
            }
            Button(L("Cancel"), role: .cancel) { }
        } message: { deletion in
            Text(deletion.message)
        }
    }

    private func open(_ form: Form, name: String = "", value: String = "") {
        self.name = name
        self.value = value
        self.form = form
    }

    private func submit(_ form: Form) {
        switch form {
        case .device: manager.addDevice(name: name, udid: value, account)
        case .appID:  manager.addAppID(name: name, identifier: value, account)
        case .group:  manager.addGroup(name: name, identifier: value, account)
        }
    }

    // MARK: Header

    private var header: some View {
        BrandHeader(icon: "person.text.rectangle", image: "PortalLogo", title: L("Developer portal")) {
            if let overview = manager.overview {
                StatusDot(text: "\(overview.team_name) (\(overview.team_id))", color: Theme.positive)
                    .transition(.opacity)
            }
        }
    }

    private var loadButton: some View {
        Button { manager.load(account) } label: {
            HStack(spacing: 8) {
                if let status = manager.status {
                    ProgressView()
                    SignInTitle(title: status)
                } else {
                    Image(systemName: manager.overview == nil ? "person.text.rectangle" : "arrow.clockwise")
                        .contentTransition(.symbolEffect(.replace))
                    Text(manager.overview == nil ? L("Read the portal") : L("Reload"))
                }
            }
        }
        .buttonStyle(PrimaryButtonStyle())
        .disabled(manager.isWorking || engine.isRunning)
    }

    // MARK: Anisette

    /// The same switch as Settings › Anisette Server's, where the portal's
    /// sign-in is made.
    private var anisetteCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                SectionTitle(title: L("Anisette"), systemImage: "desktopcomputer")
                Toggle(L("Make anisette on this iPhone"), isOn: Binding(
                    get: { engine.usesOnDeviceAnisette },
                    set: { on in
                        engine.setOnDeviceAnisette(on)
                        // The page's session is with the other's identity.
                        account.signOut()
                        manager.signOut()
                    }))
                    .font(.subheadline)
                Text(engine.usesOnDeviceAnisette
                     ? L("With macOS's own code, downloaded from Apple. No anisette server is used.")
                     : L("Anisette comes from the servers in Settings."))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                NavigationLink {
                    AnisetteClientView()
                } label: {
                    Label(L("Client configuration"), systemImage: "slider.horizontal.3").frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .controlSize(.regular)
                ResetAdiRow()
            }
        }
        .disabled(manager.isWorking || engine.isRunning)
    }

    // MARK: Cards

    private func devicesCard(_ overview: PortalOverview) -> some View {
        let mine = engine.deviceUDID ?? DeviceDetails.saved?.udid
        let isMissing = mine.map { udid in
            !overview.devices.contains { $0.udid.caseInsensitiveCompare(udid) == .orderedSame }
        } ?? false
        return card(L("Devices"), "iphone", count: "\(overview.devices.count)", add: {
            // This iPhone, when the team doesn't have it yet.
            open(.device, name: isMissing ? engine.deviceName ?? DeviceDetails.saved?.name ?? "" : "",
                 value: isMissing ? mine ?? "" : "")
        }) {
            rows(overview.devices, empty: L("No devices registered yet.")) { device in
                row(device.name, device.udid,
                    note: mine?.caseInsensitiveCompare(device.udid) == .orderedSame ? L("This iPhone") : nil) {
                    Button { UIPasteboard.general.string = device.udid } label: {
                        Label(L("Copy"), systemImage: "doc.on.doc")
                    }
                }
            }
        }
    }

    private func appIDsCard(_ overview: PortalOverview) -> some View {
        let count = if let left = overview.app_ids_left, let max = overview.app_ids_max {
            L("%1$d of %2$d left", left, max)
        } else {
            "\(overview.app_ids.count)"
        }
        return card(L("App IDs"), "checkmark.seal", count: count, add: { open(.appID) }) {
            rows(overview.app_ids, empty: L("No App IDs yet.")) { appID in
                row(appID.displayName, appID.identifier,
                    note: appID.expires.map { L("until %@", $0.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted)
                        .locale(Localizer.locale))) }) {
                    Button { manager.shareProfile(of: appID, account) } label: {
                        Label(L("Download profile"), systemImage: "square.and.arrow.down")
                    }
                    Button { UIPasteboard.general.string = appID.identifier } label: {
                        Label(L("Copy"), systemImage: "doc.on.doc")
                    }
                    Button(role: .destructive) { deletion = .appID(appID) } label: {
                        Label(L("Delete"), systemImage: "trash")
                    }
                }
            }
        }
    }

    private func groupsCard(_ overview: PortalOverview) -> some View {
        card(L("App groups"), "folder.badge.person.crop", count: "\(overview.groups.count)", add: { open(.group) }) {
            if let error = overview.groups_error, !error.isEmpty {
                Text(error)
                    .font(.footnote)
                    .foregroundStyle(Theme.warning)
                    .fixedSize(horizontal: false, vertical: true)
            } else {
                rows(overview.groups, empty: L("No app groups yet.")) { group in
                    row(group.name, group.identifier, note: nil) {
                        Button { UIPasteboard.general.string = group.identifier } label: {
                            Label(L("Copy"), systemImage: "doc.on.doc")
                        }
                        Button(role: .destructive) { deletion = .group(group) } label: {
                            Label(L("Delete"), systemImage: "trash")
                        }
                    }
                }
            }
        }
    }

    private func card(_ title: String, _ symbol: String, count: String, add: @escaping () -> Void,
                      @ViewBuilder content: @escaping () -> some View) -> some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    SectionTitle(title: title, systemImage: symbol)
                    Spacer()
                    Text(count)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(Theme.control))
                }
                content()
                Button(action: add) {
                    Label(L("Add"), systemImage: "plus").frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .controlSize(.regular)
                .disabled(manager.isWorking)
            }
        }
        .transition(.cardAppear)
    }

    @ViewBuilder
    private func rows<Item: Identifiable>(_ items: [Item], empty: String,
                                          @ViewBuilder row: @escaping (Item) -> some View) -> some View {
        if items.isEmpty {
            Text(empty)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        } else {
            VStack(spacing: 0) {
                ForEach(items) { item in
                    if item.id != items.first?.id {
                        Rectangle().fill(Theme.hairline).frame(height: 1)
                    }
                    row(item)
                }
            }
        }
    }

    private func row(_ title: String, _ detail: String, note: String?,
                     @ViewBuilder menu: () -> some View) -> some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.subheadline.weight(.medium))
                    .lineLimit(1)
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(Theme.muted)
                    .lineLimit(1)
                    .truncationMode(.middle)
                if let note {
                    Text(note)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer(minLength: 8)
            Menu(content: menu) {
                Image(systemName: "ellipsis.circle")
                    .font(.title3)
                    .foregroundStyle(Theme.accent)
                    .frame(width: 44, height: 44)
            }
            .accessibilityLabel(L("Options for %@", title))
            .disabled(manager.isWorking)
        }
        .padding(.vertical, 6)
    }
}
