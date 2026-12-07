import SwiftUI

// MARK: - What each App ID is for

/// An App ID as My apps › App IDs shows it (siboot X's, after BariStore's
/// My Apps › App IDs): named after the app on this iPhone that holds it, an
/// extension's under its app, and "Not on this iPhone" when no app holds it
/// any more.
struct LabelledAppID: Identifiable, Equatable {
    let appID: AppIdentifier
    /// The app's name, or the App ID's own when no app holds it.
    let title: String
    /// "Extension", or the App ID it was made under.
    let note: String?
    /// The bundle ID of the app on this iPhone that holds it; nil when none does.
    let holder: String?

    var id: String { appID.id }
}

/// Labels and counts the team's App IDs. Static, so it's tested without an
/// Apple ID or a device.
enum AppIDLabels {
    /// What a free team may hold at once; each frees up 7 days after it was made.
    static let freeLimit = 10

    /// Each App ID with the app that holds it, soonest to expire first. `apps`:
    /// the apps on this iPhone (bundle ID as installed, name).
    static func label(_ ids: [AppIdentifier], apps: [(bundleID: String, name: String)]) -> [LabelledAppID] {
        func holder(_ identifier: String) -> (bundleID: String, name: String)? {
            apps.filter { identifier == $0.bundleID || identifier.hasPrefix($0.bundleID + ".") }
                .max { $0.bundleID.count < $1.bundleID.count }
        }
        let labelled = ids.map { id -> LabelledAppID in
            if let app = holder(id.identifier) {
                let isExtension = app.bundleID != id.identifier
                return LabelledAppID(appID: id, title: app.name, note: isExtension ? L("Extension") : nil,
                                     holder: app.bundleID)
            }
            // Gone from this iPhone: under the App ID it was made under, if any.
            let parent = ids.filter { id.identifier.hasPrefix($0.identifier + ".") }
                .max { $0.identifier.count < $1.identifier.count }
            return LabelledAppID(appID: id, title: id.displayName,
                                 note: parent.map { L("Under %@", $0.displayName) }, holder: nil)
        }
        return labelled.enumerated().sorted { a, b in
            let x = a.element.appID.expires ?? .distantFuture, y = b.element.appID.expires ?? .distantFuture
            return x == y ? a.offset < b.offset : x < y
        }.map(\.element)
    }

    /// How many a free team has left this week; nil for a paid team, whose
    /// App IDs don't expire (so none of them has a date).
    static func left(_ ids: [AppIdentifier]) -> Int? {
        guard ids.contains(where: { $0.expires != nil }) else { return nil }
        return max(freeLimit - ids.count, 0)
    }
}

// MARK: - View

/// My apps › App IDs: the team's App IDs, soonest to expire first, each
/// named after the app that holds it, when it frees up, and how many of the
/// 10 a free Apple ID has left. Read with Tools › Entitlements' manager, so
/// both show the same list.
struct AppIDsSection: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @ObservedObject var manager: EntitlementsManager
    @ObservedObject var apps: SideloadedAppsManager

    var body: some View {
        VStack(spacing: 16) {
            if manager.hasLoaded {
                listCard
            } else {
                loadCard
            }
        }
        .onAppear { manager.autoLoad() }
    }

    /// The apps on this iPhone once My apps has read them, else the ones
    /// iLoader X can refresh.
    private var appsOnDevice: [(bundleID: String, name: String)] {
        apps.hasLoaded ? apps.entries.map { ($0.id, $0.app.name) }
                       : apps.refreshable.map { ($0.bundleID, $0.name) }
    }

    private var loadCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 16) {
                SectionTitle(title: L("App IDs"), systemImage: "checkmark.seal")
                Text(L("Each app you install, and each extension it keeps, takes an App ID."))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                Button { manager.loadApps() } label: { loadLabel(spinner: .white) }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(manager.isBusy)
            }
        }
        .transition(.cardAppear)
    }

    private var listCard: some View {
        let rows = AppIDLabels.label(manager.apps, apps: appsOnDevice)
        let left = AppIDLabels.left(manager.apps)
        return PanelCard {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    SectionTitle(title: L("App IDs"), systemImage: "checkmark.seal")
                    Spacer()
                    if let left {
                        Text(L("%1$d of %2$d left", left, AppIDLabels.freeLimit))
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(left > 0 ? Theme.accent : Theme.warning)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Capsule().fill(Theme.control))
                    }
                }
                if rows.isEmpty {
                    Text(L("No App IDs yet."))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                } else {
                    VStack(spacing: 0) {
                        ForEach(Array(rows.enumerated()), id: \.element.id) { index, row in
                            if index > 0 {
                                Rectangle().fill(Theme.hairline).frame(height: 1)
                            }
                            appIDRow(row)
                        }
                    }
                }
                Text(left != nil
                     ? L("Each app and each of its extensions needs one. They free up 7 days after they were made.")
                     : L("Each app and each of its extensions needs one."))
                    .font(.caption)
                    .foregroundStyle(Theme.muted)
                    .fixedSize(horizontal: false, vertical: true)
                HStack(spacing: 8) {
                    Button { manager.loadApps() } label: {
                        loadLabel(spinner: Theme.accent).frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    .controlSize(.regular)
                    .disabled(manager.isBusy)
                    NavigationLink {
                        EntitlementsView(manager: manager)
                    } label: {
                        Label(L("Capabilities"), systemImage: "chevron.right")
                            .labelStyle(TrailingIconLabelStyle())
                            .font(.subheadline.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tick)
                    .controlSize(.regular)
                }
            }
        }
        .transition(.cardAppear)
    }

    private func appIDRow(_ row: LabelledAppID) -> some View {
        HStack(alignment: .center, spacing: 12) {
            if let holder = row.holder {
                AppArtTile(bundleID: holder, side: 36)
            } else {
                Image(systemName: "seal")
                    .font(.title3)
                    .foregroundStyle(Theme.muted)
                    .frame(width: 36, height: 36)
                    .accessibilityHidden(true)
            }
            VStack(alignment: .leading, spacing: 3) {
                Text(row.title)
                    .font(.subheadline.weight(.medium))
                    .lineLimit(1)
                if let note = row.note {
                    Text(note)
                        .font(.caption2.weight(.medium))
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 2)
                        .background(Capsule().fill(Theme.control))
                        .lineLimit(1)
                }
                Text(row.appID.identifier)
                    .font(.caption)
                    .foregroundStyle(Theme.muted)
                    .lineLimit(1)
                    .truncationMode(.middle)
            }
            Spacer(minLength: 8)
            VStack(alignment: .trailing, spacing: 3) {
                if row.holder == nil {
                    Text(L("Not on this iPhone"))
                        .font(.caption.weight(.medium))
                        .foregroundStyle(Theme.warning)
                }
                if let expires = row.appID.expires {
                    Text(L("until %@", expires.formatted(date: .abbreviated, time: .omitted)))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .multilineTextAlignment(.trailing)
        }
        .padding(.vertical, 10)
        .accessibilityElement(children: .combine)
    }

    private func loadLabel(spinner: Color) -> some View {
        HStack(spacing: 8) {
            if manager.isWorking {
                ProgressView().tint(spinner)
                Text(L("Reading the App IDs"))
            } else {
                Image(systemName: manager.hasLoaded ? "arrow.clockwise" : "checkmark.seal")
                    .contentTransition(.symbolEffect(.replace))
                Text(manager.hasLoaded ? L("Reload") : L("Load App IDs"))
            }
        }
    }
}

/// A label with its icon after the title (a "Capabilities ›" link).
private struct TrailingIconLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 6) {
            configuration.title
            configuration.icon.font(.caption.weight(.semibold))
        }
    }
}
