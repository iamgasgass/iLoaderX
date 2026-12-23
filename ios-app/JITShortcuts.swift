import AppIntents
import Foundation

// MARK: - JIT action
//
// The JIT page as a Shortcuts action: opens an app with JIT on, so one tap on
// a Home Screen shortcut, or an automation, does what the page does. It runs
// in the background like the rest; the app it opens is what comes to the front.

/// An app on this iPhone that can have JIT, as the JIT page lists it.
struct JITAppEntity: AppEntity {
    static let typeDisplayRepresentation: TypeDisplayRepresentation = "App with JIT"
    static let defaultQuery = JITAppQuery()

    /// The bundle identifier.
    let id: String

    @Property(title: "Name")
    var name: String

    @Property(title: "Bundle ID")
    var bundleID: String

    init(_ app: JITApp) {
        id = app.bundleID
        name = app.name
        bundleID = app.bundleID
    }

    /// Stands in for an app chosen in a shortcut before the device was read
    /// in this run; the action reads it then.
    init(placeholder bundleID: String) {
        id = bundleID
        name = bundleID
        self.bundleID = bundleID
    }

    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(title: "\(name)",
                              subtitle: name == id ? nil : "\(id)",
                              image: DisplayRepresentation.Image(systemName: "bolt.fill"))
    }
}

struct JITAppQuery: EntityQuery {
    @MainActor
    func entities(for identifiers: [JITAppEntity.ID]) async throws -> [JITAppEntity] {
        let known = JITManager.shared.apps
        return identifiers.map { id in
            known.first { $0.bundleID == id }.map { JITAppEntity($0) } ?? JITAppEntity(placeholder: id)
        }
    }

    @MainActor
    func suggestedEntities() async throws -> [JITAppEntity] {
        let manager = JITManager.shared
        do {
            try await Shortcuts.run("List apps for JIT") {
                try await manager.loadForShortcut()
            }
        } catch {
            // The last list read is better than none.
            guard manager.hasLoaded else { throw error }
        }
        return manager.apps.map { JITAppEntity($0) }
    }
}

struct EnableJITIntent: AppIntent, ForegroundContinuableIntent {
    static let title: LocalizedStringResource = "Enable JIT"
    static let description = IntentDescription(
        "Opens an app with JIT on, as the JIT page does, with the mode picked for it there. A copy already running is quit first, unless iLoader X is keeping its JIT on: then it's only opened. Some apps need iLoader X to stay in the background while they run. Needs Developer Mode, and runs over Loopback.",
        categoryName: "JIT",
        searchKeywords: ["jit", "debug", "stikdebug", "emulator", "open", "launch"])

    @Parameter(title: "App", requestValueDialog: "Which app?")
    var app: JITAppEntity

    static var parameterSummary: some ParameterSummary {
        Summary("Open \(\.$app) with JIT")
    }

    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        let bundleID = app.id
        let name = try await Shortcuts.run("Enable JIT") { () -> String in
            if let name = await JITManager.shared.reopenForShortcut(bundleID) { return name }
            try Shortcuts.requireNoInstall()
            try await Shortcuts.ensureTunnel(for: self, opensNew: true)
            // Pairing puts up a code and popups, which only the app shows.
            let engine = Engine.shared
            if engine.otherDevice == nil, !engine.hasPairingFile, Engine.deviceCanSelfPair,
               !Shortcuts.isInForeground {
                try await requestToContinueInForeground(
                    Shortcuts.dialog(L("This iPhone isn't paired yet. Continue in iLoader X to pair it.")))
            }
            return try await JITManager.shared.enableForShortcut(bundleID)
        }
        return .result(dialog: Shortcuts.dialog(L("JIT is on for %@ until it quits.", name)))
    }
}
