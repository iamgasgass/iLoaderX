import Foundation
import UIKit
import UserNotifications
import WidgetKit

/// Says when the apps iLoader X installed expire without opening it: hands
/// their dates to the Home Screen and Lock Screen widgets, and schedules the
/// reminders (Settings › Reminders). Only this iPhone's apps: another one's
/// (Tools › Devices) are opened there.
@MainActor
enum ExpiryCenter {

    /// Settings: remind before apps expire. Off until turned on, which is
    /// when iOS asks to allow notifications.
    static let remindersKey = "expiryReminders"
    /// How many days before.
    static let leadKey = "expiryReminderDays"
    static let leads = 1...3

    static var remindersOn: Bool { UserDefaults.standard.bool(forKey: remindersKey) }
    static var lead: Int {
        let days = UserDefaults.standard.integer(forKey: leadKey)
        return leads.contains(days) ? days : leads.lowerBound
    }

    /// The reminders' identifiers start with this.
    nonisolated static let prefix = "expiry."

    private static var shown: ExpirySnapshot?

    /// This iPhone's apps whose expiry is known, the soonest first, and
    /// iLoader X itself by its own profile when another tool installed it.
    static func apps() -> [ExpirySnapshot.App] {
        var apps = InstalledAppsLedger.entries(device: nil).compactMap { entry in
            entry.expires.map { ExpirySnapshot.App(bundleID: entry.bundleID, name: entry.name, expires: $0) }
        }
        if let own = Bundle.main.bundleIdentifier, !apps.contains(where: { $0.bundleID == own }),
           let data = try? Data(contentsOf: Bundle.main.bundleURL.appendingPathComponent("embedded.mobileprovision")),
           let expires = ProvisioningProfile(data: data)?.expirationDate {
            apps.append(.init(bundleID: own, name: "iLoader X", expires: expires))
            apps.sort { $0.expires < $1.expires }
        }
        return apps
    }

    /// Brings the widgets and the reminders up to date with the ledger, the
    /// language and the colour. Cheap when nothing changed.
    static func update() {
        let snapshot = ExpirySnapshot(apps: apps(), texts: texts, color: AppColor.shared.color)
        guard snapshot != shown else { return }
        shown = snapshot
        if snapshot.write() { WidgetCenter.shared.reloadAllTimelines() }
        scheduleReminders(for: snapshot.apps)
    }

    private static var texts: ExpirySnapshot.Texts {
        .init(title: L("My apps"), empty: L("No apps yet"), expired: L("Expired"),
              today: L("Expires today"), tomorrow: L("Expires tomorrow"), days: L("Expires in %d days"),
              more: L("%d more"), locale: Localizer.locale.identifier)
    }

    // MARK: Reminders

    /// Turns the reminders on or off; false when iOS doesn't let iLoader X
    /// notify.
    static func setReminders(_ on: Bool) async -> Bool {
        if on {
            let allowed = (try? await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .sound])) ?? false
            guard allowed else { return false }
        }
        UserDefaults.standard.set(on, forKey: remindersKey)
        scheduleReminders(for: apps())
        return true
    }

    /// One reminder: when, and the apps it names.
    struct Reminder: Equatable {
        let at: Date
        let names: [String]
    }

    /// One reminder for the apps that expire on the same day, `lead` days
    /// before at 10 in the morning. One whose time has gone by is left out:
    /// My apps shows it.
    nonisolated static func reminders(for apps: [ExpirySnapshot.App], lead: Int, now: Date,
                                      calendar: Calendar = .current) -> [Reminder] {
        Dictionary(grouping: apps.filter { $0.expires > now }) { calendar.startOfDay(for: $0.expires) }
            .compactMap { day, apps -> Reminder? in
                guard let before = calendar.date(byAdding: .day, value: -lead, to: day),
                      let at = calendar.date(bySettingHour: 10, minute: 0, second: 0, of: before), at > now
                else { return nil }
                return Reminder(at: at, names: apps.map(\.name))
            }
            .sorted { $0.at < $1.at }
    }

    static func scheduleReminders() { scheduleReminders(for: apps()) }

    private static func scheduleReminders(for apps: [ExpirySnapshot.App]) {
        let lead = Self.lead
        let wanted = remindersOn ? reminders(for: apps, lead: lead, now: Date()) : []
        let requests = wanted.prefix(20).enumerated().map { index, reminder in
            UNNotificationRequest(
                identifier: "\(prefix)\(index)",
                content: content(names: reminder.names, days: lead),
                trigger: UNCalendarNotificationTrigger(
                    dateMatching: Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: reminder.at),
                    repeats: false))
        }
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: (0..<20).map { "\(prefix)\($0)" })
        for request in requests { center.add(request) }
    }

    private static func content(names: [String], days: Int) -> UNMutableNotificationContent {
        let content = UNMutableNotificationContent()
        let names = names.formatted(.list(type: .and).locale(Localizer.locale))
        content.title = days == 1 ? L("Apps that expire tomorrow") : L("Apps that expire in %d days", days)
        content.body = L("%@: open iLoader X and refresh to keep using them.", names)
        content.sound = .default
        return content
    }

    /// Says at once that a background refresh couldn't go on, when reminders
    /// are allowed.
    static func notify(title: String, body: String) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        UNUserNotificationCenter.current().add(
            UNNotificationRequest(identifier: prefix + "background", content: content, trigger: nil))
    }
}

/// Opens My apps when a reminder is tapped. The notification centre holds it
/// weakly, so it's kept here.
final class ExpiryNotificationDelegate: NSObject, UNUserNotificationCenterDelegate {
    static let shared = ExpiryNotificationDelegate()

    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse) async {
        guard response.notification.request.identifier.hasPrefix(ExpiryCenter.prefix) else { return }
        await MainActor.run { Engine.shared.myAppsWanted = true }
    }
}
