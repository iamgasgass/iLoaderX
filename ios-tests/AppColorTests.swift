import CoreGraphics
import Foundation
import Testing
import UIKit
@testable import iLoaderX

/// Settings' main and secondary colours: reading a hex code, the shades and
/// surfaces drawn from them in dark and in light mode, and recolouring the logo
/// tiles without touching their greys.
@Suite("App color")
@MainActor
struct AppColorTests {

    /// Colours no preset covers, the hardest to keep readable among them.
    private nonisolated static let awkward = ["000000", "FFFFFF", "000080", "8B0000", "FFFF00", "00FF00", "808080", "14060A", "F8F1F3"]
        .compactMap(RGBColor.init(hex:))

    private nonisolated static let all = AccentPreset.allCases.map(\.color) + awkward

    @Test("A hex code is read with or without the #, short or full")
    func hexCodes() {
        #expect(RGBColor(hex: "#AC1A32") == .standardAccent)
        #expect(RGBColor(hex: " ac1a32\n") == .standardAccent)
        #expect(RGBColor(hex: "#f0a") == RGBColor(255, 0, 170))
        #expect(RGBColor(255, 0, 170).hexDigits == "FF00AA")
        #expect(RGBColor(0, 0, 9).hexDigits == "000009")
        for bad in ["", "#", "12", "12345", "1234567", "GGGGGG", "+12345", "-1", "１２３４５６"] {
            #expect(RGBColor(hex: bad) == nil, "\(bad)")
        }
    }

    @Test("Garnet keeps the app's own shades")
    func standardShades() {
        let palette = AccentPalette(.standardAccent)
        #expect(palette.fill.hexDigits == "AC1A32")
        #expect(palette.onFill == .white)
        #expect(palette.lightFill == palette.fill)
        #expect(palette.accent.hexDigits == "FF7082")
        #expect(palette.lightAccent == palette.fill)
        #expect(palette.shade.hexDigits == "700E22")
        #expect(palette.wash.hexDigits == "700E22")
    }

    @Test("Every colour's shades can be read where they're used", arguments: all)
    func contrast(color: RGBColor) {
        let palette = AccentPalette(color)
        #expect(palette.fill.contrast(with: .card) >= 2)
        #expect(palette.onFill.contrast(with: palette.fill) >= 3)
        for surface in [RGBColor.page, .card, .raised] {
            #expect(palette.accent.contrast(with: surface) >= 4.5)
        }
        #expect(palette.lightFill.contrast(with: .lightPage) >= 2)
        #expect(palette.onLightFill.contrast(with: palette.lightFill) >= 3)
        for surface in [RGBColor.lightPage, .white] {
            #expect(palette.lightAccent.contrast(with: surface) >= 4.5)
        }
        #expect(palette.shade.contrast(with: .white) >= 4.5)
        // The page behind the wash still reads as black.
        #expect(palette.wash.contrast(with: .page) <= 2.2)
    }

    @Test("Garnet keeps the app's own surfaces")
    func standardSurfaces() {
        let surfaces = SurfacePalette(.standardAccent)
        #expect(surfaces == .standard)
        #expect(surfaces.page.hexDigits == "14060A")
        #expect(surfaces.card.hexDigits == "210C11")
        #expect(surfaces.raised.hexDigits == "2E1218")
        #expect(surfaces.ice.hexDigits == "FACCD4")
        #expect(surfaces.muted.hexDigits == "B08C94")
        #expect(surfaces.lightPage.hexDigits == "F8F1F3")
        #expect(surfaces.lightIce.hexDigits == "700E22")
        #expect(surfaces.lightMuted.hexDigits == "7B5A62")
    }

    @Test("Every secondary colour's surfaces are as dark or as pale as the garnet, under any main colour", arguments: all)
    func surfaces(secondary: RGBColor) {
        let surfaces = SurfacePalette(secondary)
        let own = SurfacePalette.standard
        for (tone, model) in [(surfaces.page, own.page), (surfaces.card, own.card), (surfaces.raised, own.raised),
                              (surfaces.muted, own.muted), (surfaces.blackCard, own.blackCard),
                              (surfaces.blackRaised, own.blackRaised), (surfaces.lightPage, own.lightPage),
                              (surfaces.lightMuted, own.lightMuted)] {
            #expect(tone.luminance <= model.luminance)
            #expect(tone.contrast(with: model) < 1.02)
        }
        // Drawn faintly, under no text. A violet runs out of brightness before
        // it's as pale as the garnet's.
        #expect(surfaces.ice.luminance <= own.ice.luminance)
        #expect(surfaces.ice.contrast(with: own.ice) < 1.2)
        // A popup is still a step above a card, and a card above the page.
        #expect(surfaces.raised.luminance > surfaces.card.luminance)
        #expect(surfaces.card.luminance > surfaces.page.luminance)
        #expect(surfaces.blackRaised.luminance > surfaces.blackCard.luminance)
        #expect(surfaces.blackCard.luminance > 0)
        #expect(surfaces.muted.contrast(with: surfaces.raised) >= 4.5)
        #expect(surfaces.lightMuted.contrast(with: surfaces.lightPage) >= 4.5)
        for main in Self.all {
            let palette = AccentPalette(main)
            #expect(palette.accent.contrast(with: surfaces.raised) >= 4.5)
            #expect(palette.accent.contrast(with: surfaces.card) >= 4.5)
            #expect(palette.fill.contrast(with: surfaces.card) >= 1.95)
            #expect(palette.lightAccent.contrast(with: surfaces.lightPage) >= 4.5)
        }
    }

    @Test("A secondary colour's surfaces take its hue, and a grey's have none")
    func surfaceHues() {
        let red = SurfacePalette(RGBColor(219, 43, 51)).card
        #expect(red.red > red.green && red.red > red.blue)
        let green = SurfacePalette(RGBColor(17, 138, 65)).card
        #expect(green.green > green.red && green.green > green.blue)
        for grey in [RGBColor.black, .white, RGBColor(128, 128, 128)] {
            #expect(SurfacePalette(grey).card.saturation == 0)
            #expect(SurfacePalette(grey).muted.saturation == 0)
        }
        #expect(Set(AccentPreset.allCases.map { SurfacePalette($0.color).card }).count == AccentPreset.allCases.count)
    }

    @Test("A preset fills the buttons exactly as it is")
    func presetsAreExact() {
        for preset in AccentPreset.allCases {
            #expect(AccentPalette(preset.color).fill == preset.color)
        }
        #expect(Set(AccentPreset.allCases.map(\.color)).count == AccentPreset.allCases.count)
    }

    @Test("The picked colours are kept, and the app's own stores nothing")
    func storage() throws {
        let suite = "AppColorTests"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defaults.removePersistentDomain(forName: suite)
        defer { defaults.removePersistentDomain(forName: suite) }

        let appColor = AppColor(defaults: defaults)
        #expect(appColor.color == .standardAccent)
        appColor.choose(RGBColor(219, 43, 51))
        #expect(appColor.palette == AccentPalette(RGBColor(219, 43, 51)))
        #expect(AppColor(defaults: defaults).color == RGBColor(219, 43, 51))
        appColor.choose(.standardAccent)
        #expect(defaults.string(forKey: AppColor.defaultsKey) == nil)

        // The secondary colour is kept apart from the main one.
        appColor.chooseSecondary(RGBColor(17, 138, 65))
        #expect(appColor.color == .standardAccent)
        #expect(appColor.surfaces == SurfacePalette(RGBColor(17, 138, 65)))
        #expect(AppColor(defaults: defaults).secondary == RGBColor(17, 138, 65))
        #expect(AppColor(defaults: defaults).color == .standardAccent)
        appColor.chooseSecondary(.standardAccent)
        #expect(defaults.string(forKey: AppColor.secondaryDefaultsKey) == nil)

        defaults.set("not a color", forKey: AppColor.defaultsKey)
        defaults.set("12", forKey: AppColor.secondaryDefaultsKey)
        #expect(AppColor(defaults: defaults).color == .standardAccent)
        #expect(AppColor(defaults: defaults).secondary == .standardAccent)
    }

    @Test("Recolouring moves the garnet, and leaves greys alone")
    func recolouring() throws {
        let new = RGBColor(17, 138, 65)
        let grey = RGBColor(128, 128, 128)
        let half = RGBColor.standardAccent.mixed(with: .white, by: 0.5)
        let result = try #require(LogoTiles.recoloured(image([.black, .white, grey, .standardAccent, half]),
                                                       from: .standardAccent, to: new)).pixels()
        #expect(result[0] == .black)
        #expect(result[1] == .white)
        #expect(result[2] == grey)
        #expect(result[3] == new)
        #expect(isClose(result[4], new.mixed(with: .white, by: 0.5)))
    }

    @Test("Every tile of the app's own is there, and changes", arguments: LogoTiles.own.sorted())
    func tiles(name: String) throws {
        let green = AccentPalette(RGBColor(17, 138, 65))
        for dark in [true, false] {
            let look = UITraitCollection(userInterfaceStyle: dark ? .dark : .light)
            let art = try #require(UIImage(named: name, in: nil, compatibleWith: look)?.cgImage)
            let recoloured = try #require(LogoTiles.recoloured(name, palette: green, dark: dark)?.cgImage)
            let (before, after) = (try art.pixels(), try recoloured.pixels())
            #expect(before.count == after.count)
            // What was garnet is green, everywhere it shows.
            #expect(before.contains { Int($0.red) - Int($0.green) > 60 })
            #expect(!after.contains { Int($0.red) - Int($0.green) > 60 })
            // A grey stays the grey it was.
            let moved = zip(before, after).filter { $0.saturation == 0 && $0 != $1 }
            #expect(moved.isEmpty)
        }
    }

    @Test("Another app's icon, and the app's own garnet, stay as they are")
    func untouched() {
        #expect(LogoTiles.recoloured("SideStoreLogo", palette: AccentPalette(RGBColor(17, 138, 65)), dark: true) == nil)
        #expect(LogoTiles.recoloured("AppLogo", palette: AccentPalette(.standardAccent), dark: true) == nil)
    }

    @Test("A Live Activity from before the colour was picked still reads")
    func oldActivityState() throws {
        let old = Data(#"{"stage":"running","title":"Installing","detail":"","progress":0.5}"#.utf8)
        let state = try JSONDecoder().decode(InstallActivityAttributes.ContentState.self, from: old)
        #expect(state.accent == nil)
    }

    // MARK: Pixels

    private func isClose(_ a: RGBColor, _ b: RGBColor) -> Bool {
        [(a.red, b.red), (a.green, b.green), (a.blue, b.blue)].allSatisfy { abs(Int($0) - Int($1)) <= 2 }
    }

    /// A one-pixel-high image of `colors`.
    private func image(_ colors: [RGBColor]) throws -> CGImage {
        let bytes: [UInt8] = colors.flatMap { [$0.red, $0.green, $0.blue, 255] as [UInt8] }
        let provider = try #require(CGDataProvider(data: Data(bytes) as CFData))
        let space = try #require(CGColorSpace(name: CGColorSpace.sRGB))
        return try #require(CGImage(width: colors.count, height: 1, bitsPerComponent: 8, bitsPerPixel: 32,
                                    bytesPerRow: colors.count * 4, space: space,
                                    bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue),
                                    provider: provider, decode: nil, shouldInterpolate: false,
                                    intent: .defaultIntent))
    }
}

private extension CGImage {
    /// The image's pixels in sRGB, row by row.
    func pixels() throws -> [RGBColor] {
        let space = try #require(CGColorSpace(name: CGColorSpace.sRGB))
        let context = try #require(CGContext(data: nil, width: width, height: height, bitsPerComponent: 8,
                                             bytesPerRow: width * 4, space: space,
                                             bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue))
        context.draw(self, in: CGRect(x: 0, y: 0, width: width, height: height))
        let bytes = try #require(context.data).bindMemory(to: UInt8.self, capacity: width * height * 4)
        return stride(from: 0, to: width * height * 4, by: 4).map {
            RGBColor(bytes[$0], bytes[$0 + 1], bytes[$0 + 2])
        }
    }
}
