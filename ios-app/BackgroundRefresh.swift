import BackgroundTasks
import UIKit

/// Refreshes the apps about to expire with iLoader X closed (Settings ›
/// Refresh › Refresh in the background), when iOS lets it: a processing task,
/// which iOS runs at a time it picks, as a rule with the iPhone charging and
/// idle. It needs what any refresh does (the saved Apple ID, and this iPhone
/// reachable by Direct Connection or a loopback that's on), and can't answer
/// a question from Apple; when it can't go on it says so in a notification.
@MainActor
enum BackgroundRefresh {

    static let key = "backgroundRefresh"
    /// In Info.plist's BGTaskSchedulerPermittedIdentifiers.
    nonisolated static let identifier = "com.iamgasgass.iloaderx.refresh"
    /// An app is refreshed once this little is left of its profile.
    nonisolated static let margin: TimeInterval = 3 * 86_400

    static var isOn: Bool { UserDefaults.standard.bool(forKey: key) }

    /// At launch, before the app has finished launching, as iOS requires.
    static func register() {
        let permitted = Bundle.main.object(forInfoDictionaryKey: "BGTaskSchedulerPermittedIdentifiers") as? [String] ?? []
        // Inside LiveContainer the Info.plist iOS goes by is another app's.
        guard permitted.contains(identifier), !Engine.runsInLiveContainer else { return }
        BGTaskScheduler.shared.register(forTaskWithIdentifier: identifier, using: .main) { task in
            MainActor.assumeIsolated { run(task) }
        }
    }

    /// When the next run is worth it: once the first app is within the
    /// margin, and no sooner than an hour from now. Nil with nothing to
    /// refresh.
    nonisolated static func next(for apps: [ExpirySnapshot.App], now: Date) -> Date? {
        apps.map(\.expires).min().map { max($0.addingTimeInterval(-margin), now.addingTimeInterval(3600)) }
    }

    /// Asks iOS for the next run, in place of any asked for before.
    static func schedule() {
        BGTaskScheduler.shared.cancel(taskRequestWithIdentifier: identifier)
        guard isOn, let date = next(for: ExpiryCenter.apps(), now: Date()) else { return }
        let request = BGProcessingTaskRequest(identifier: identifier)
        request.requiresNetworkConnectivity = true
        request.requiresExternalPower = false
        request.earliestBeginDate = date
        do {
            try BGTaskScheduler.shared.submit(request)
        } catch {
            Engine.shared.log("Background refresh: iOS didn't take the request (\(error.localizedDescription)).")
        }
    }

    private static func run(_ task: BGTask) {
        let work = Task { @MainActor in
            let ok = await refresh()
            schedule()
            task.setTaskCompleted(success: ok)
        }
        // The app being refreshed is finished; the next one isn't started.
        task.expirationHandler = { work.cancel() }
    }

    /// Refreshes the apps within the margin. True when there was nothing to do
    /// or all of it was done.
    private static func refresh() async -> Bool {
        let engine = Engine.shared
        let soon = ExpiryCenter.apps().filter { $0.expires.timeIntervalSinceNow < margin }
        guard isOn, !soon.isEmpty, UserDefaults.standard.bool(forKey: SetupView.acceptedTermsKey) else { return true }
        // Tools › Devices has another iPhone selected: leave it be.
        guard InstalledAppsLedger.currentDevice == nil, !engine.isRunning else { return false }
        engine.log("=== Background refresh: \(soon.count) app(s) about to expire ===")
        let names = soon.map(\.name).formatted(.list(type: .and).locale(Localizer.locale))
        await engine.settleNetworkStatus()
        guard engine.readsDeviceQuietly else {
            engine.log("Background refresh: this iPhone can't be reached now.")
            ExpiryCenter.notify(title: L("Couldn't refresh in the background"),
                                body: L("%@: open iLoader X and refresh to keep using them.", names))
            return false
        }
        // Nobody is there to answer Apple.
        let unattended = Task { @MainActor in
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(500))
                guard UIApplication.shared.applicationState == .background else { continue }
                if let phase = engine.twoFactor, phase.isAsking { engine.cancelTwoFactor(phase) }
                if let question = engine.teamQuestion { engine.cancelTeamQuestion(question) }
            }
        }
        defer { unattended.cancel() }
        do {
            let outcome = try await SideloadedAppsManager.shared.refreshForShortcut(Set(soon.map(\.bundleID)))
            if outcome.failure == nil, outcome.refreshed == outcome.jobs.count { return true }
        } catch {
            engine.log("⛔️ Background refresh: \(SideloadedAppsManager.text(for: error))")
        }
        if !Task.isCancelled {
            ExpiryCenter.notify(title: L("Couldn't refresh in the background"),
                                body: L("%@: open iLoader X and refresh to keep using them.", names))
        }
        return false
    }
}
