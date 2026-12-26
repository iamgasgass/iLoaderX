import SwiftUI
import UniformTypeIdentifiers

// MARK: - Configuration

/// What this iPhone tells Apple it is when it makes its own anisette, as the
/// user set it: the values of SideStore's Anisette Client Configuration, under
/// its names. One left out is iLoader X's own. An anisette server says itself
/// what it is, so none of this reaches a sign-in made through one.
///
/// Kept in isideload's storage, where its on-device engine reads it
/// (`client_config.rs`).
struct AnisetteClientConfig: Equatable {

    enum Field: String, CaseIterable, Identifiable {
        case clientInfo, userAgent
        case deviceID = "customDeviceID"
        case localUserID = "customLocalUserID"
        case serialNumber = "customSerialNumber"
        case routingInfo = "customRoutingInfo"
        case locale = "customLocale"
        case timeZone = "customTimeZone"
        case xcodeVersion = "customXcodeVersion"

        var id: String { rawValue }

        /// The other names it goes by in a configuration: an older
        /// SideStore's, an anisette server's, and the header's.
        var otherNames: [String] {
            switch self {
            case .clientInfo:   ["client_info", "X-Mme-Client-Info", "X-MMe-Client-Info"]
            case .userAgent:    ["user_agent", "User-Agent"]
            case .deviceID:     ["custom_device_id", "deviceUniqueIdentifier", "X-Mme-Device-Id"]
            case .localUserID:  ["custom_local_user_id", "localUserID", "X-Apple-I-MD-LU"]
            case .serialNumber: ["custom_serial_number", "serialNumber", "X-Apple-I-SRL-NO"]
            case .routingInfo:  ["custom_routing_info", "routingInfo", "X-Apple-I-MD-RINFO"]
            case .locale:       ["custom_locale", "locale", "X-Apple-Locale"]
            case .timeZone:     ["custom_time_zone", "timeZone", "X-Apple-I-TimeZone"]
            case .xcodeVersion: ["custom_xcode_version", "xcodeVersion", "X-Xcode-Version"]
            }
        }

        /// The header it's sent in.
        var header: String {
            switch self {
            case .clientInfo: "X-Mme-Client-Info"
            default: otherNames.last ?? rawValue
            }
        }

        var title: String {
            switch self {
            case .clientInfo:   "Client Info"
            case .userAgent:    "User Agent"
            case .deviceID:     L("Device identifier")
            case .localUserID:  L("Local user ID")
            case .serialNumber: L("Serial number")
            case .routingInfo:  L("Routing info")
            case .locale:       L("Language and region")
            case .timeZone:     L("Time zone")
            case .xcodeVersion: L("Xcode version")
            }
        }

        /// What a value has to look like, whole.
        fileprivate var shape: String {
            switch self {
            case .clientInfo:
                "<[^<>;]{1,64}> <[^<>;]{1,32};[^<>;]{1,32};[^<>;]{1,32}> <[^<>]{1,256}>"
            case .userAgent:    "[ -~]{1,256}"
            case .deviceID:     "[0-9A-Fa-f]{8}(-[0-9A-Fa-f]{4}){3}-[0-9A-Fa-f]{12}"
            case .localUserID:  "[!-~]{1,128}"
            case .serialNumber: "[A-Za-z0-9]{1,32}"
            case .routingInfo:  "[0-9]{1,19}"
            case .locale:       "[A-Za-z]{2,3}([_-][A-Za-z0-9]{2,8}){0,3}"
            case .timeZone:     "[A-Za-z0-9_+:/ -]{1,64}"
            case .xcodeVersion: "[A-Za-z0-9.() ]{1,64}"
            }
        }

        /// One that Apple takes, for the message about one that can't be sent.
        fileprivate var example: String {
            switch self {
            case .clientInfo:
                "<MacBookPro18,3> <Mac OS X;15.1;24B83> <com.apple.AuthKit/1 (com.apple.dt.Xcode/3594.4.19)>"
            case .userAgent:    AnisetteClientConfig.ownUserAgent
            case .deviceID:     "01234567-89AB-CDEF-0123-456789ABCDEF"
            case .localUserID:  "0123456789ABCDEF"
            case .serialNumber: "C02XL0XXJGH5"
            case .routingInfo:  "17106176"
            case .locale:       "en_US"
            case .timeZone:     "UTC"
            case .xcodeVersion: "26.0 (26A242)"
            }
        }

        /// iLoader X's own value; empty for one the identity or Apple gives,
        /// or that isn't sent.
        var ownValue: String {
            switch self {
            case .clientInfo:   AnisetteClientConfig.ownClientInfo
            case .userAgent:    AnisetteClientConfig.ownUserAgent
            case .locale:       "en_US"
            case .xcodeVersion: "14.2 (14C18)"
            case .deviceID, .localUserID, .serialNumber, .routingInfo, .timeZone: ""
            }
        }

        /// Shown in the empty field.
        var placeholder: String {
            switch self {
            case .deviceID, .localUserID:   L("Made with the identity")
            case .routingInfo:              L("As Apple gives it")
            case .serialNumber, .timeZone:  L("Not sent")
            case .clientInfo, .userAgent, .locale, .xcodeVersion: ownValue
            }
        }
    }

    /// `CURRENT_MAC_CLIENT_INFO` and `CURRENT_MAC_USER_AGENT` of isideload's
    /// `remote_v3`.
    static let ownClientInfo = "<MacBookPro18,3> <Mac OS X;26.6;25F84> <com.apple.AuthKit/1 (com.apple.akd/1.0)>"
    static let ownUserAgent = "AuthKit/1 (Macintosh; OS X 26.6) (com.apple.akd/1.0)"

    /// Only what differs from iLoader X's own.
    private(set) var values: [Field: String] = [:]

    init() { }

    /// Checks what was typed or read. Throws the message about the first value
    /// that can't be sent.
    init(_ given: [Field: String]) throws {
        for field in Field.allCases {
            guard var value = given[field] else { continue }
            value = value.trimmingCharacters(in: .whitespacesAndNewlines)
            if field == .clientInfo {
                // On one line, and in the spelling of Apple's own frameworks:
                // Apple's edge refuses the other since November 2026.
                value = value.split(whereSeparator: \.isWhitespace).joined(separator: " ")
                    .replacingOccurrences(of: "<macOS;", with: "<Mac OS X;")
            }
            if value.isEmpty || value == field.ownValue { continue }
            guard Self.matches(value, "[ -~]+"), Self.matches(value, field.shape) else {
                throw EngineError.message(L("This %1$@ can't be sent. It should look like %2$@.", field.title, field.example))
            }
            values[field] = value
        }
    }

    /// A configuration as JSON: SideStore's file, one iLoader X or siboot X
    /// exported, or what an anisette server answers.
    init(json: Data) throws {
        try self.init(Self.named(in: json))
    }

    /// The values `json` gives, iLoader X's own or not.
    static func named(in json: Data) throws -> [Field: String] {
        guard let given = try? JSONSerialization.jsonObject(with: json) as? [String: Any] else {
            throw EngineError.message(L("That isn't a client configuration."))
        }
        var found: [Field: String] = [:]
        for field in Field.allCases {
            let names = [field.rawValue] + field.otherNames
            guard let value = names.lazy.compactMap({ given[$0] }).first(where: { !($0 is NSNull) }) else { continue }
            guard let text = value as? String else {
                throw EngineError.message(L("This %1$@ can't be sent. It should look like %2$@.", field.title, field.example))
            }
            found[field] = text
        }
        if found.isEmpty, !given.isEmpty {
            throw EngineError.message(L("That isn't a client configuration."))
        }
        return found
    }

    /// What a server says of itself goes over the values it names; the others
    /// stay as they are.
    func adding(json: Data) throws -> AnisetteClientConfig {
        let named = try Self.named(in: json)
        return try AnisetteClientConfig(values.merging(named) { $1 })
    }

    /// As SideStore exports it: the client info and user agent always, the
    /// others only when set.
    var json: String {
        var all = Dictionary(uniqueKeysWithValues: values.map { ($0.rawValue, $1) })
        for field in [Field.clientInfo, .userAgent] { all[field.rawValue] = value(field) }
        return Self.text(all)
    }

    /// The value sent, "" where the identity's or none is.
    func value(_ field: Field) -> String { values[field] ?? field.ownValue }

    /// Whether Apple sees another Mac than with `other`, which has an identity
    /// and a sign-in of its own.
    func isAnotherMac(than other: AnisetteClientConfig) -> Bool {
        [Field.clientInfo, .deviceID, .localUserID].contains { values[$0] != other.values[$0] }
    }

    private static func text(_ object: Any) -> String {
        let options: JSONSerialization.WritingOptions = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        return (try? JSONSerialization.data(withJSONObject: object, options: options))
            .map { String(decoding: $0, as: UTF8.self) } ?? "{}"
    }

    /// `json` laid out to be read.
    static func pretty(_ json: Data) -> String {
        (try? JSONSerialization.jsonObject(with: json)).map(text) ?? String(decoding: json, as: UTF8.self)
    }

    private static func matches(_ text: String, _ shape: String) -> Bool {
        text.range(of: "\\A(?:\(shape))\\z", options: .regularExpression) != nil
    }
}

// MARK: - Saving

extension AnisetteClientConfig {
    private static let fileName = "anisette_client.json"

    /// What's saved. A value that couldn't be sent counts as left out, as in
    /// isideload.
    static func saved(in folder: URL = PrivateStore.isideload) -> AnisetteClientConfig {
        guard let data = try? Data(contentsOf: folder.appendingPathComponent(fileName)),
              let given = try? JSONDecoder().decode([String: String].self, from: data) else { return AnisetteClientConfig() }
        var config = AnisetteClientConfig()
        for field in Field.allCases {
            guard let value = given[field.rawValue],
                  let one = try? AnisetteClientConfig([field: value]) else { continue }
            config.values.merge(one.values) { $1 }
        }
        return config
    }

    func save(in folder: URL = PrivateStore.isideload) throws {
        let file = folder.appendingPathComponent(Self.fileName)
        if values.isEmpty {
            if FileManager.default.fileExists(atPath: file.path) { try FileManager.default.removeItem(at: file) }
            return
        }
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let set = Dictionary(uniqueKeysWithValues: values.map { ($0.rawValue, $1) })
        try Data(Self.text(set).utf8).write(to: file, options: .atomic)
    }

    /// SideStore's "Reset adi.pb": deletes the identities made on this iPhone,
    /// whatever Mac each one is, or the ones made with the servers, and the
    /// sign-ins saved with them. The signing keys and the other engine's stay.
    static func resetIdentities(onDevice: Bool, in folder: URL = PrivateStore.isideload) throws {
        let files = FileManager.default
        guard files.fileExists(atPath: folder.path) else { return }
        for name in try files.contentsOfDirectory(atPath: folder.path) {
            let entry = folder.appendingPathComponent(name)
            if onDevice ? name.hasPrefix("anisette_on_this_device") : name.hasPrefix("anisette_state") || name == "anisette_slots.json" {
                try files.removeItem(at: entry)
            } else if let inside = try? files.contentsOfDirectory(atPath: entry.path) {
                // An account's folder.
                for name in inside where onDevice ? name.hasPrefix("developer_session_on_device") : name == "developer_session.json" {
                    try files.removeItem(at: entry.appendingPathComponent(name))
                }
            }
        }
    }

    /// The first of `servers` that says what it is, and what it says.
    static func fetch(from servers: [String]) async throws -> (server: String, json: Data) {
        var why = ""
        for server in servers {
            guard let url = URL(string: server)?.appendingPathComponent("v3/client_info") else { continue }
            var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 15)
            request.setValue("iLoaderX", forHTTPHeaderField: "User-Agent")
            do {
                let (data, response) = try await URLSession.shared.data(for: request)
                let status = (response as? HTTPURLResponse)?.statusCode ?? 0
                guard status == 200 else { throw EngineError.message("HTTP \(status)") }
                guard data.count <= 16_384 else { throw EngineError.message(L("That isn't a client configuration.")) }
                _ = try AnisetteClientConfig(json: data)
                return (server, data)
            } catch {
                why = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
            }
        }
        throw EngineError.message(L("No anisette server answered: %@", why))
    }
}

// MARK: - Page

/// Developer portal › Client configuration (and Settings › Anisette):
/// SideStore's Anisette Client Configuration, for this iPhone's own engine.
/// Pushed, so it relies on the `NavigationStack` it's in.
struct AnisetteClientView: View {
    @Environment(Engine.self) private var engine
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer

    private typealias Field = AnisetteClientConfig.Field
    private enum Mode { case fields, raw }
    private struct Notice { let title, text: String }

    @State private var saved = AnisetteClientConfig()
    @State private var typed: [AnisetteClientConfig.Field: String] = [:]
    @State private var raw = ""
    @State private var mode = Mode.fields
    @State private var fetched: (server: String, json: Data)?
    @State private var isFetching = false
    @State private var isImporting = false
    @State private var notice: Notice?
    @State private var asksToReset = false
    @FocusState private var isTyping: Bool

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                summaryCard
                switch mode {
                case .fields: fieldCards
                case .raw:    rawCard
                }
                tokensCard
                // SideStore's order. The JSON's card has a Save of its own.
                if mode == .fields { saveCard }
                serverCard
                actionsCard
            }
            .padding(20)
            .pageColumn()
            .animation(.smooth(duration: 0.3), value: mode)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(AppBackground())
        .navigationTitle(L("Client configuration"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button(L("Done")) { isTyping = false }
            }
        }
        .onAppear { read() }
        .sheet(isPresented: $isImporting) {
            FileImporterRepresentableView(allowedContentTypes: [.json, .plainText]) { urls in
                guard let url = urls.first else { return }   // empty means cancelled
                importFile(url)
            }
            .ignoresSafeArea()
        }
        .alert(notice?.title ?? "", isPresented: Binding(get: { notice != nil }, set: { if !$0 { notice = nil } }),
               presenting: notice) { _ in
            Button(L("OK"), role: .cancel) { }
        } message: { notice in
            Text(notice.text)
        }
        .alert(L("Reset to defaults?"), isPresented: $asksToReset) {
            Button(L("Reset"), role: .destructive) { resetToDefaults() }
            Button(L("Cancel"), role: .cancel) { }
        } message: {
            Text(L("Every value goes back to iLoader X's own."))
        }
    }

    // MARK: Cards

    private var summaryCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                note(engine.usesOnDeviceAnisette
                     ? L("What this iPhone tells Apple it is when it makes the anisette.")
                     : L("Used only while anisette is made on this iPhone: a server says itself what it is."))
                Text(saved.values.isEmpty
                     ? L("iLoader X's own values are in use.")
                     : L("Changed: %@", Field.allCases.filter { saved.values[$0] != nil }.map(\.title).joined(separator: ", ")))
                    .font(.subheadline.weight(.medium))
                    .fixedSize(horizontal: false, vertical: true)
                Picker(L("Client configuration"), selection: $mode) {
                    Text(L("Interactive")).tag(Mode.fields)
                    Text("JSON").tag(Mode.raw)
                }
                .pickerStyle(.segmented)
                .labelsHidden()
            }
        }
    }

    @ViewBuilder
    private var fieldCards: some View {
        fieldCard(L("Primary client headers"), "person.text.rectangle", [.clientInfo, .userAgent])
        fieldCard(L("Device and identity"), "iphone", [.deviceID, .localUserID, .serialNumber, .routingInfo])
        fieldCard(L("Environment"), "globe", [.locale, .timeZone, .xcodeVersion])
    }

    private var saveCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                note(L("An empty field goes back to iLoader X's own value. Another client info, device identifier or local user ID is another Mac to Apple: it gets an identity and a sign-in of its own, and the ones of before come back with their values."))
                Button { save { try AnisetteClientConfig(typed) } } label: {
                    Text(L("Save")).frame(maxWidth: .infinity)
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(engine.isRunning)
            }
        }
    }

    private func fieldCard(_ title: String, _ symbol: String, _ fields: [AnisetteClientConfig.Field]) -> some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 16) {
                SectionTitle(title: title, systemImage: symbol)
                ForEach(fields) { field in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(field.title).font(.subheadline.weight(.medium))
                        Text(field.header)
                            .font(.caption.monospaced())
                            .foregroundStyle(Theme.muted)
                        TextField(field.placeholder, text: Binding(get: { typed[field] ?? "" }, set: { typed[field] = $0 }),
                                  axis: .vertical)
                            .font(.footnote.monospaced())
                            .keyboardType(field == .routingInfo ? .numberPad : .asciiCapable)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .focused($isTyping)
                            .accessibilityLabel(field.title)
                            .padding(12)
                            .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Theme.control))
                    }
                }
            }
        }
    }

    private var rawCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                SectionTitle(title: "JSON", systemImage: "curlybraces")
                TextEditor(text: $raw)
                    .font(.footnote.monospaced())
                    .keyboardType(.asciiCapable)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .focused($isTyping)
                    .scrollContentBackground(.hidden)
                    .frame(minHeight: 220)
                    .padding(8)
                    .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Theme.control))
                Button { save { try AnisetteClientConfig(json: Data(straightQuotes(raw).utf8)) } } label: {
                    Text(L("Save")).frame(maxWidth: .infinity)
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(engine.isRunning)
            }
        }
    }

    private var tokensCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                SectionTitle(title: L("Made for each request"), systemImage: "lock")
                token("One-Time Password", "X-Apple-I-MD", L("Made on this iPhone each time. It can't be set."))
                token("Machine ID", "X-Apple-I-MD-M", L("This iPhone's identity, as Apple made it. It can't be set."))
                token("Client Time", "X-Apple-I-Client-Time", L("The time of the request, sent along with a time zone."))
            }
        }
    }

    private func token(_ title: String, _ header: String, _ text: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title).font(.subheadline.weight(.medium))
            Text(header)
                .font(.caption.monospaced())
                .foregroundStyle(Theme.muted)
            note(text)
        }
    }

    private var serverCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                SectionTitle(title: L("From an anisette server"), systemImage: "server.rack")
                note(L("What your anisette server says it is, or the first that answers."))
                if let fetched {
                    Text(engine.anisetteServers.first { $0.address == fetched.server }?.name ?? fetched.server)
                        .font(.subheadline.weight(.medium))
                    Text(AnisetteClientConfig.pretty(fetched.json))
                        .font(.caption.monospaced())
                        .textSelection(.enabled)
                        .fixedSize(horizontal: false, vertical: true)
                }
                button(isFetching ? L("Asking the server…") : L("Ask the server"), "arrow.down.circle") { fetch() }
                    .disabled(isFetching)
                if let fetched {
                    button(L("Copy"), "doc.on.doc") {
                        UIPasteboard.general.string = AnisetteClientConfig.pretty(fetched.json)
                    }
                    button(L("Use these values"), "checkmark") { save { try saved.adding(json: fetched.json) } }
                        .disabled(engine.isRunning)
                }
            }
        }
    }

    /// SideStore's Actions.
    private var actionsCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 4) {
                SectionTitle(title: L("Configuration file"), systemImage: "doc")
                action(L("Import"), "square.and.arrow.down") { isImporting = true }
                    .disabled(engine.isRunning)
                Rectangle().fill(Theme.hairline).frame(height: 1)
                action(L("Export"), "square.and.arrow.up") { export() }
                Rectangle().fill(Theme.hairline).frame(height: 1)
                action(L("Reset to defaults"), "arrow.circlepath", isReset: true) { asksToReset = true }
                    .disabled(engine.isRunning)
            }
        }
    }

    private func action(_ title: String, _ symbol: String, isReset: Bool = false,
                        action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: symbol).frame(width: 24)
                Text(title).font(.body.weight(.semibold))
                Spacer(minLength: 8)
                if !isReset {
                    Image(systemName: "chevron.right")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(Theme.muted)
                }
            }
            .foregroundStyle(isReset ? Theme.negative : Color.primary)
            .frame(minHeight: 48)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func note(_ text: String) -> some View {
        Text(text)
            .font(.footnote)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }

    private func button(_ title: String, _ symbol: String, tint: Color? = nil,
                        action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: symbol).frame(maxWidth: .infinity)
        }
        .buttonStyle(SecondaryButtonStyle(tint: tint), sound: .tap)
        .controlSize(.regular)
    }

    // MARK: Actions

    private func read() {
        saved = .saved()
        typed = saved.values
        for field in [Field.clientInfo, .userAgent] { typed[field] = saved.value(field) }
        raw = saved.json
    }

    /// The keyboard may turn a typed quote into a curly one, which JSON doesn't
    /// take and no value here holds.
    private func straightQuotes(_ text: String) -> String {
        String(text.map { "“”„«»".contains($0) ? "\"" : $0 })
    }

    private func save(_ make: () throws -> AnisetteClientConfig) {
        isTyping = false
        do {
            let config = try make()
            let before = saved
            guard config != before else {
                read()
                notice = Notice(title: L("Nothing changed."), text: L("These are the values in use."))
                return
            }
            try config.save()
            engine.anisetteClientChanged()
            engine.log("Anisette: client configuration: "
                       + (config.values.isEmpty ? "iLoader X's own" : config.values.keys.map(\.rawValue).sorted().joined(separator: ", ")))
            read()
            let text = if !engine.usesOnDeviceAnisette {
                L("It's used when anisette is made on this iPhone.")
            } else if config.isAnotherMac(than: before) {
                L("Apple sees another Mac now: the next sign-in may ask for a verification code.")
            } else {
                L("It's used from the next request on.")
            }
            notice = Notice(title: L("Saved"), text: text)
        } catch {
            fail(error)
        }
    }

    private func importFile(_ url: URL) {
        let size = (try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0
        guard size <= 65_536, let data = try? Data(contentsOf: url) else {
            return fail(EngineError.message(L("That isn't a client configuration.")))
        }
        // After the picker has gone, so the answer can show.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            save { try AnisetteClientConfig(json: data) }
        }
    }

    private func export() {
        do {
            let folder = FileManager.default.temporaryDirectory
                .appendingPathComponent("anisette-\(UUID().uuidString)", isDirectory: true)
            try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
            let file = folder.appendingPathComponent("anisette-config.json")
            try Data(saved.json.utf8).write(to: file, options: .atomic)
            ShareOnce.present(file)
        } catch {
            fail(error)
        }
    }

    private func fetch() {
        isFetching = true
        let servers = engine.anisetteServersToAsk
        Task {
            do { fetched = try await AnisetteClientConfig.fetch(from: servers) } catch { fail(error) }
            isFetching = false
        }
    }

    /// SideStore's "Reset to Defaults": every value, typed or saved, goes back.
    /// The identities (adi.pb) and the sign-ins stay.
    private func resetToDefaults() {
        isTyping = false
        do {
            let before = saved
            let own = AnisetteClientConfig()
            try own.save()
            if before != own {
                engine.anisetteClientChanged()
                engine.log("Anisette: client configuration: reset to defaults")
            }
            read()
            let isAnotherMac = engine.usesOnDeviceAnisette && own.isAnotherMac(than: before)
            notice = Notice(title: L("Back to the default configuration"),
                            text: isAnotherMac ? L("Apple sees another Mac now: the next sign-in may ask for a verification code.") : "")
        } catch {
            fail(error)
        }
    }

    private func fail(_ error: Error) {
        notice = Notice(title: L("That didn't work"),
                        text: (error as? LocalizedError)?.errorDescription ?? error.localizedDescription)
    }
}

// MARK: - Reset adi.pb

/// SideStore's "Reset adi.pb", a row under the client configuration in the
/// Developer portal and in Settings: signs out of the Apple ID and clears the
/// anisette data of the engine in use, this iPhone's or the servers'.
struct ResetAdiRow: View {
    @Environment(Engine.self) private var engine
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @AppStorage("keepsAnisetteClientConfiguration") private var keepsConfiguration = true
    @State private var isAsking = false
    @State private var outcome: String?
    @State private var showsOutcome = false
    @State private var failed = false

    var body: some View {
        Button { isAsking = true } label: {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(verbatim: "Reset adi.pb")
                        .font(.body.weight(.semibold))
                        .foregroundStyle(Theme.negative)
                    Text(L("Clear the anisette data kept on this iPhone"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 8)
                Image(systemName: "trash").foregroundStyle(Theme.negative)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(engine.isRunning)
        .sheet(isPresented: $isAsking, onDismiss: { showsOutcome = outcome != nil }) { question }
        .alert(failed ? L("That didn't work") : L("adi.pb cleared"), isPresented: $showsOutcome) {
            Button(L("OK"), role: .cancel) { outcome = nil }
        } message: {
            Text(outcome ?? "")
        }
    }

    /// An alert can't hold a switch, so it's a small sheet.
    private var question: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text(verbatim: "Reset adi.pb").font(.headline)
                Text(L("This signs you out of your Apple ID and clears the anisette data (adi.pb) in use now. Your signing certificate stays, and so does the Apple ID saved in iLoader X."))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                Toggle(L("Keep the client configuration"), isOn: $keepsConfiguration)
                    .font(.subheadline)
                Button(role: .destructive) { reset() } label: {
                    Text(L("Reset and sign out")).frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(tint: Theme.negative), sound: .press)
                Button { isAsking = false } label: {
                    Text(L("Cancel")).frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            }
            .padding(24)
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }

    private func reset() {
        do {
            try engine.resetAnisetteIdentity(keepsConfiguration: keepsConfiguration)
            failed = false
            outcome = L("Signed out. The next sign-in makes a new identity and may ask for a verification code.")
        } catch {
            failed = true
            outcome = error.localizedDescription
        }
        isAsking = false
    }
}
