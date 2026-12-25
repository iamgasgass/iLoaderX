import SwiftUI

/// An opaque sRGB colour, a byte a channel: what a hex code can say, and what
/// contrast is worked out from.
struct RGBColor: Codable, Hashable, Sendable {
    var red: UInt8
    var green: UInt8
    var blue: UInt8

    init(_ red: UInt8, _ green: UInt8, _ blue: UInt8) {
        self.red = red
        self.green = green
        self.blue = blue
    }

    /// Reads "#2669ED" or "26e", with or without the "#"; nil for anything
    /// else.
    init?(hex: String) {
        var digits = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if digits.hasPrefix("#") { digits.removeFirst() }
        // `UInt32(_:radix:)` alone would take a sign.
        guard digits.allSatisfy({ $0.isASCII && $0.isHexDigit }) else { return nil }
        if digits.count == 3 { digits = digits.map { "\($0)\($0)" }.joined() }
        guard digits.count == 6, let value = UInt32(digits, radix: 16) else { return nil }
        self.init(UInt8(value >> 16 & 0xFF), UInt8(value >> 8 & 0xFF), UInt8(value & 0xFF))
    }

    /// Six digits, without the "#".
    var hexDigits: String { String(format: "%02X%02X%02X", red, green, blue) }

    var color: Color {
        Color(red: Double(red) / 255, green: Double(green) / 255, blue: Double(blue) / 255)
    }

    /// WCAG's relative luminance, 0 for black to 1 for white.
    var luminance: Double {
        func linear(_ byte: UInt8) -> Double {
            let value = Double(byte) / 255
            return value <= 0.04045 ? value / 12.92 : pow((value + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * linear(red) + 0.7152 * linear(green) + 0.0722 * linear(blue)
    }

    /// WCAG's contrast ratio, from 1 to 21.
    func contrast(with other: RGBColor) -> Double {
        let (a, b) = (luminance, other.luminance)
        return (max(a, b) + 0.05) / (min(a, b) + 0.05)
    }

    /// This colour, `share` (0…1) of the way to `other`.
    func mixed(with other: RGBColor, by share: Double) -> RGBColor {
        func mix(_ from: UInt8, _ to: UInt8) -> UInt8 {
            UInt8((Double(from) + (Double(to) - Double(from)) * share).rounded())
        }
        return RGBColor(mix(red, other.red), mix(green, other.green), mix(blue, other.blue))
    }

    /// This colour, mixed with white only until it stands out from `surface`
    /// by `ratio`.
    func lightened(toContrast ratio: Double, on surface: RGBColor) -> RGBColor {
        for share in stride(from: 0, to: 1, by: 0.01) {
            let mixed = mixed(with: .white, by: share)
            if mixed.contrast(with: surface) >= ratio { return mixed }
        }
        return .white
    }

    /// How much colour is in it, 0 for a grey to 1.
    var saturation: Double {
        let (high, low) = (max(red, green, blue), min(red, green, blue))
        return high == 0 ? 0 : Double(high - low) / Double(high)
    }

    /// This colour's hue, as bright as `model` and as strong: a pale colour
    /// comes out weaker, a grey as a grey.
    func toned(like model: RGBColor) -> RGBColor {
        let (high, low) = (max(red, green, blue), min(red, green, blue))
        let strength = model.saturation * min(saturation / 0.6, 1)
        func channel(_ byte: UInt8, at value: Double) -> UInt8 {
            let hue = high == low ? 1 : Double(byte - low) / Double(high - low)
            return UInt8((value * (1 - strength * (1 - hue))).rounded())
        }
        for value in stride(from: 255.0, through: 0, by: -1) {
            let toned = RGBColor(channel(red, at: value), channel(green, at: value), channel(blue, at: value))
            if toned.luminance <= model.luminance { return toned }
        }
        return .black
    }

    /// This colour, mixed with black by `share` or more, until `isEnough`.
    func darkened(from share: Double = 0, until isEnough: (RGBColor) -> Bool) -> RGBColor {
        for share in stride(from: share, to: 1, by: 0.01) {
            let mixed = mixed(with: .black, by: share)
            if isEnough(mixed) { return mixed }
        }
        return .black
    }
}

extension RGBColor {
    static let white = RGBColor(255, 255, 255)
    static let black = RGBColor(0, 0, 0)

    /// The page behind everything in dark mode: a garnet so deep it reads as
    /// black until a card sits on it.
    static let page = RGBColor(20, 6, 10)
    /// A card on the page, in the app's own garnet.
    static let card = RGBColor(33, 12, 17)
    /// One step above a card: popups, which float over the dimmed app.
    static let raised = RGBColor(46, 18, 24)
    /// The page in light mode, a pale rose.
    static let lightPage = RGBColor(248, 241, 243)

    /// The app's own colour, main and secondary, until another is picked in
    /// Settings: iLoader X's garnet, which its logo art is drawn in too.
    static let standardAccent = RGBColor(172, 26, 50)
    /// The deep garnet of siboot X's patterns and of the wash.
    static let artGarnet = RGBColor(112, 14, 34)
}

/// The shades the app draws from the main colour picked in Settings, a job
/// each. The picked colour fills the buttons as it is; the others come from
/// it, moved just far enough to be readable where they're used, in dark mode
/// and in light mode. The surfaces behind them are `SurfacePalette`'s, as
/// bright as the app's own whatever their colour, so what's readable on those
/// is readable on all of them.
///
/// Compiled into the widget extension too, so a Live Activity matches.
struct AccentPalette: Hashable, Sendable {
    /// Filled areas: the main button and a ticked box.
    let fill: RGBColor
    /// What's drawn on `fill`: white, or the page's near-black on a fill too
    /// light for white, such as yellow.
    let onFill: RGBColor
    /// The same two in light mode, where a pale colour would hide its buttons.
    let lightFill: RGBColor
    let onLightFill: RGBColor
    /// Text, icons and lines on the dark: at least 4.5:1 on every surface.
    let accent: RGBColor
    /// The same on light mode's surfaces.
    let lightAccent: RGBColor
    /// The deep shade: a drawn tile, and siboot X's patterns. White art on it
    /// reads at 4.5:1 at least.
    let shade: RGBColor
    /// The wash at the top of every page in dark mode: `shade`, toned down for
    /// a bright colour such as yellow, so the page still reads as black.
    let wash: RGBColor

    init(_ color: RGBColor) {
        // The app's own garnets were picked by hand.
        if color == .standardAccent {
            fill = color
            onFill = .white
            lightFill = color
            onLightFill = .white
            accent = RGBColor(255, 112, 130)
            lightAccent = color
            shade = .artGarnet
            wash = .artGarnet
            return
        }
        // A colour as dark as the page would hide its buttons.
        let fill = color.lightened(toContrast: 2, on: .card)
        self.fill = fill
        onFill = Self.ink(on: fill)
        accent = fill.lightened(toContrast: 4.5, on: .raised)
        let lightFill = color.darkened { $0.contrast(with: .lightPage) >= 2 }
        self.lightFill = lightFill
        onLightFill = Self.ink(on: lightFill)
        // A little past 4.5, for a page that another secondary colour tints.
        lightAccent = lightFill.darkened { $0.contrast(with: .lightPage) >= 4.6 }
        // Six tenths of the colour's strength, or less for one so light that
        // the white art wouldn't show on it.
        shade = fill.darkened(from: 0.4) { $0.contrast(with: .white) >= 4.5 }
        wash = shade.darkened { $0.contrast(with: .page) <= 2.2 }
    }

    private static func ink(on fill: RGBColor) -> RGBColor {
        fill.contrast(with: .white) >= 3 ? .white : .page
    }
}

/// What the app's page, cards, popups and quiet controls are drawn in, from
/// the secondary colour picked in Settings: a set for dark mode, one for light
/// mode, and the darker page, card and popup of Settings › Appearance › Black
/// background. Always as dark, or as pale, as the app's own garnet ramp, with
/// only the hue changed, so text reads the same on any of them.
struct SurfacePalette: Hashable, Sendable {
    /// The page behind everything. With a black background it's black.
    let page: RGBColor
    /// A card on the page.
    let card: RGBColor
    /// One step above a card: popups.
    let raised: RGBColor
    /// The pale tone that controls and edges are drawn in, faintly.
    let ice: RGBColor
    /// Captions, meta and quiet icons: at least 4.5:1 on a popup.
    let muted: RGBColor
    /// A card and a popup with a black background.
    let blackCard: RGBColor
    let blackRaised: RGBColor
    /// Light mode's: the page (cards and popups are white on it), the deep
    /// tone that controls and edges are drawn in, and captions.
    let lightPage: RGBColor
    let lightIce: RGBColor
    let lightMuted: RGBColor

    /// The app's own garnet, picked by hand.
    static let standard = SurfacePalette()

    private init() {
        page = .page
        card = .card
        raised = .raised
        ice = RGBColor(250, 204, 212)
        muted = RGBColor(176, 140, 148)
        blackCard = RGBColor(14, 7, 9)
        blackRaised = RGBColor(21, 10, 13)
        lightPage = .lightPage
        lightIce = .artGarnet
        lightMuted = RGBColor(123, 90, 98)
    }

    init(_ color: RGBColor) {
        let own = Self.standard
        guard color != .standardAccent else { self = own; return }
        page = color.toned(like: own.page)
        card = color.toned(like: own.card)
        raised = color.toned(like: own.raised)
        ice = color.toned(like: own.ice)
        muted = color.toned(like: own.muted)
        blackCard = color.toned(like: own.blackCard)
        blackRaised = color.toned(like: own.blackRaised)
        lightPage = color.toned(like: own.lightPage)
        lightIce = color.toned(like: own.lightIce)
        lightMuted = color.toned(like: own.lightMuted)
    }
}
