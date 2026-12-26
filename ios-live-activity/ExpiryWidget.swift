import SwiftUI
import WidgetKit

/// The Home Screen and Lock Screen widgets that say when the apps iLoader X
/// installed expire. The app writes what they show (`ExpirySnapshot`); they
/// count the days themselves, so they stay right while it isn't opened.
struct ExpiryWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "iLoaderXExpiry", provider: ExpiryProvider()) { entry in
            ExpiryWidgetView(entry: entry)
                .widgetURL(URL(string: "iloaderx://myapps"))
        }
        // Shown in the widget gallery, which the app can't translate.
        .configurationDisplayName("App expiry")
        .description("How long the apps iLoader X installed have left.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge,
                            .accessoryCircular, .accessoryRectangular, .accessoryInline])
    }
}

struct ExpiryEntry: TimelineEntry {
    let date: Date
    /// Nil when the app hasn't been able to share anything.
    let snapshot: ExpirySnapshot?
}

struct ExpiryProvider: TimelineProvider {
    func placeholder(in context: Context) -> ExpiryEntry { .sample }

    func getSnapshot(in context: Context, completion: @escaping (ExpiryEntry) -> Void) {
        let snapshot = ExpirySnapshot.read()
        completion(context.isPreview && snapshot?.apps.isEmpty != false
                   ? .sample : ExpiryEntry(date: .now, snapshot: snapshot))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ExpiryEntry>) -> Void) {
        let snapshot = ExpirySnapshot.read()
        let dates = [Date.now] + (snapshot?.changes(after: .now) ?? [])
        completion(Timeline(entries: dates.map { ExpiryEntry(date: $0, snapshot: snapshot) }, policy: .atEnd))
    }
}

private extension ExpiryEntry {
    static var sample: ExpiryEntry {
        let day: TimeInterval = 86_400
        return ExpiryEntry(date: .now, snapshot: ExpirySnapshot(apps: [
            .init(bundleID: "1", name: "SideStore", expires: .now + 2 * day),
            .init(bundleID: "2", name: "LiveContainer", expires: .now + 5 * day),
            .init(bundleID: "3", name: "iLoader X", expires: .now + 7 * day),
        ]))
    }
}

// MARK: - Views

private struct ExpiryWidgetView: View {
    @Environment(\.widgetFamily) private var family
    let entry: ExpiryEntry

    private var apps: [ExpirySnapshot.App] { entry.snapshot?.apps ?? [] }
    private var texts: ExpirySnapshot.Texts { entry.snapshot?.texts ?? .init() }
    private var accent: Color { AccentPalette(entry.snapshot?.color ?? .standardAccent).accent.color }

    var body: some View {
        Group {
            switch family {
            case .accessoryCircular:    circular
            case .accessoryRectangular: rectangular
            case .accessoryInline:      inline
            case .systemSmall:          small
            case .systemLarge:          list(rows: 7)
            default:                    list(rows: 3)
            }
        }
        .containerBackground(for: .widget) {
            switch family {
            case .accessoryCircular, .accessoryRectangular, .accessoryInline: Color.clear
            default: Brand.backdrop
            }
        }
    }

    // MARK: Lock Screen

    @ViewBuilder
    private var circular: some View {
        if let app = apps.first {
            let days = days(app)
            Gauge(value: Double(min(max(days, 0), 7)), in: 0...7) {
                Image(systemName: "clock")
            } currentValueLabel: {
                if days < 0 { Image(systemName: "exclamationmark") } else { Text("\(days)") }
            }
            .gaugeStyle(.accessoryCircular)
            .accessibilityLabel(app.name)
            .accessibilityValue(text(app))
        } else {
            ZStack {
                AccessoryWidgetBackground()
                Image(systemName: "square.grid.2x2")
            }
            .accessibilityLabel(texts.empty)
        }
    }

    private var rectangular: some View {
        VStack(alignment: .leading, spacing: 1) {
            if let app = apps.first {
                Text(app.name)
                    .font(.headline)
                    .widgetAccentable()
                    .lineLimit(1)
                Text(text(app)).lineLimit(1).minimumScaleFactor(0.8)
                if apps.count > 1 {
                    Text(String(format: texts.more, apps.count - 1)).foregroundStyle(.secondary)
                }
            } else {
                Text("iLoader X").font(.headline).widgetAccentable()
                Text(texts.empty)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var inline: some View {
        Label {
            Text(apps.first.map { "\($0.name): \(text($0))" } ?? texts.empty)
        } icon: {
            Image(systemName: "clock")
        }
    }

    // MARK: Home Screen

    private var small: some View {
        VStack(alignment: .leading, spacing: 4) {
            title
            Spacer(minLength: 0)
            if let app = apps.first {
                let days = days(app)
                Group {
                    if days < 0 {
                        Image(systemName: "exclamationmark.triangle.fill")
                    } else {
                        Text("\(days)")
                    }
                }
                .font(.system(size: 40, weight: .semibold, design: .rounded))
                .foregroundStyle(tint(days))
                .accessibilityHidden(true)
                Text(app.name)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text(text(app))
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.75))
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
            } else {
                emptyText
                Spacer(minLength: 0)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }

    private func list(rows: Int) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                title
                Spacer(minLength: 8)
                if apps.count > rows {
                    Text(String(format: texts.more, apps.count - rows))
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.6))
                }
            }
            if apps.isEmpty {
                Spacer(minLength: 0)
                emptyText.frame(maxWidth: .infinity)
            }
            ForEach(apps.prefix(rows), id: \.bundleID) { app in
                HStack(spacing: 8) {
                    Circle().fill(tint(days(app))).frame(width: 8, height: 8)
                        .accessibilityHidden(true)
                    Text(app.name)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                    Spacer(minLength: 8)
                    Text(text(app))
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.75))
                        .lineLimit(1)
                        .layoutPriority(1)
                }
                .accessibilityElement(children: .combine)
            }
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    private var title: some View {
        Label(texts.title, systemImage: "clock")
            .font(.caption.weight(.semibold))
            .foregroundStyle(accent)
            .lineLimit(1)
            .widgetAccentable()
    }

    private var emptyText: some View {
        Text(texts.empty)
            .font(.subheadline)
            .foregroundStyle(.white.opacity(0.75))
    }

    // MARK: Helpers

    private func days(_ app: ExpirySnapshot.App) -> Int {
        ExpirySnapshot.days(until: app.expires, now: entry.date)
    }

    private func text(_ app: ExpirySnapshot.App) -> String {
        entry.snapshot?.text(for: app, now: entry.date) ?? ""
    }

    /// As My apps colours them (`ExpiryUrgency`).
    private func tint(_ days: Int) -> Color {
        switch days {
        case ...1:  Brand.negative
        case 2...3: Brand.warning
        default:    Brand.positive
        }
    }
}
