import SwiftUI
import UIKit

/// Settings › Appearance, as siboot X has it (its Settings › Appearance,
/// after BariStore's Options › Appearance): System, Light or Dark, and a
/// black background for dark mode on OLED screens. The light look is
/// iLoader X's garnet on a pale rose page; the colours are siboot X's
/// (`Theme`'s light and black values).
enum AppearanceTheme: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    /// The UserDefaults keys `@AppStorage` reads.
    static let key = "appearanceTheme"
    static let blackKey = "appearanceBlackBackground"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: return L("System")
        case .light: return L("Light")
        case .dark: return L("Dark")
        }
    }

    /// What `preferredColorScheme` takes: nil follows the system.
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

// MARK: - Black background, as a trait

/// Dark mode on pure black: a UIKit trait, so `Theme`'s colours (resolved by
/// UIKit from a trait collection) read it, bridged to SwiftUI's environment
/// so setting it on the root redraws every colour at once.
struct BlackBackgroundTrait: UITraitDefinition {
    static let defaultValue = false
    static let affectsColorAppearance = true
}

extension UITraitCollection {
    var blackBackground: Bool { self[BlackBackgroundTrait.self] }
}

extension UIMutableTraits {
    var blackBackground: Bool {
        get { self[BlackBackgroundTrait.self] }
        set { self[BlackBackgroundTrait.self] = newValue }
    }
}

struct BlackBackgroundKey: EnvironmentKey {
    static let defaultValue = false
}

extension BlackBackgroundKey: UITraitBridgedEnvironmentKey {
    static func read(from traitCollection: UITraitCollection) -> Bool {
        traitCollection.blackBackground
    }

    static func write(to mutableTraits: inout UIMutableTraits, value: Bool) {
        mutableTraits.blackBackground = value
    }
}

extension EnvironmentValues {
    var blackBackground: Bool {
        get { self[BlackBackgroundKey.self] }
        set { self[BlackBackgroundKey.self] = newValue }
    }
}

extension View {
    /// Applies Settings › Appearance to a whole screen: its colour scheme,
    /// and the black background for the colours under it.
    func appAppearance() -> some View {
        modifier(AppAppearance())
    }
}

private struct AppAppearance: ViewModifier {
    @AppStorage(AppearanceTheme.key) private var theme: AppearanceTheme = .system
    @AppStorage(AppearanceTheme.blackKey) private var black = false

    func body(content: Content) -> some View {
        content
            .environment(\.blackBackground, black)
            .preferredColorScheme(theme.colorScheme)
            .onAppear { applyToWindows() }
            .onChange(of: theme) { _, _ in applyToWindows() }
            .onChange(of: black) { _, _ in applyToWindows() }
    }

    /// The same on every window, for what UIKit draws outside SwiftUI's
    /// environment (alerts, the share sheet, a document picker).
    private func applyToWindows() {
        let style: UIUserInterfaceStyle = switch theme {
        case .system: .unspecified
        case .light: .light
        case .dark: .dark
        }
        for case let scene as UIWindowScene in UIApplication.shared.connectedScenes {
            for window in scene.windows {
                window.overrideUserInterfaceStyle = style
                window.traitOverrides.blackBackground = black
            }
        }
    }
}

// MARK: - Settings › Appearance

/// Settings › Appearance: System, Light or Dark, and Black background, as
/// siboot X's Settings › Appearance has them.
struct AppearanceSection: View {
    @EnvironmentObject private var loc: Localizer
    @AppStorage(AppearanceTheme.key) private var theme: AppearanceTheme = .system
    @AppStorage(AppearanceTheme.blackKey) private var black = false

    var body: some View {
        Section {
            Picker(L("Appearance"), selection: $theme.animation(.easeInOut(duration: 0.2))) {
                ForEach(AppearanceTheme.allCases) { Text($0.title).tag($0) }
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            Toggle(isOn: $black.animation(.easeInOut(duration: 0.2))) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(L("Black background"))
                    Text(L("Dark mode on pure black, for OLED screens."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .tint(Theme.blue)
        } header: {
            Label(L("Appearance"), systemImage: "sun.max")
        }
    }
}
