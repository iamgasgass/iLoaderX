import CryptoKit
import Foundation
import Testing
@testable import iLoaderX

/// Whether an app is on the device after all, when iOS's answer to its install
/// was lost.
@Suite("An install whose answer was lost")
struct InstallConfirmTests {

    private func sent(over oldPath: String?) -> DeviceConnection.SentInstall {
        .init(bundleID: "com.example.app", version: "1.2", build: "7", oldPath: oldPath, size: 0)
    }

    private func app(_ changes: [String: Any] = [:]) -> [String: Any] {
        ["CFBundleIdentifier": "com.example.app", "CFBundleShortVersionString": "1.2", "CFBundleVersion": "7",
         "ProfileValidated": true, "Path": "/private/var/containers/Bundle/Application/B/App.app"]
            .merging(changes) { _, new in new }
    }

    @Test("A new app is there once iOS lists that version, validated")
    func newApp() {
        #expect(sent(over: nil).isInstalled(app()))
        #expect(!sent(over: nil).isInstalled(nil))
        #expect(!sent(over: nil).isInstalled(app(["CFBundleVersion": "6"])))
        #expect(!sent(over: nil).isInstalled(app(["CFBundleShortVersionString": "1.1"])))
        #expect(!sent(over: nil).isInstalled(app(["ProfileValidated": false])))
    }

    @Test("The copy that was there isn't taken for the one sent")
    func refreshed() {
        #expect(!sent(over: "/private/var/containers/Bundle/Application/B/App.app").isInstalled(app()))
        #expect(sent(over: "/private/var/containers/Bundle/Application/A/App.app").isInstalled(app()))
        #expect(!sent(over: "/private/var/containers/Bundle/Application/A/App.app").isInstalled(app(["Path": ""])))
    }

    @Test("What was sent is read off the bundle; without the old copy's place nothing can tell")
    func readOffTheBundle() throws {
        let fm = FileManager.default
        let folder = fm.temporaryDirectory.appendingPathComponent("InstallConfirmTests-\(UUID().uuidString).app")
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: folder) }
        try PropertyListSerialization.data(
            fromPropertyList: ["CFBundleIdentifier": "com.example.app", "CFBundleShortVersionString": "1.2",
                               "CFBundleVersion": "7"], format: .xml, options: 0)
            .write(to: folder.appendingPathComponent("Info.plist"))
        let new = DeviceConnection.SentInstall(bundlePath: folder.path, size: 1) { _ in nil }
        #expect(new?.bundleID == "com.example.app" && new?.oldPath == nil)
        let over = DeviceConnection.SentInstall(bundlePath: folder.path, size: 1) { _ in ["Path": "/A"] }
        #expect(over?.oldPath == "/A")
        #expect(DeviceConnection.SentInstall(bundlePath: folder.path, size: 1) { _ in [:] } == nil)
        #expect(DeviceConnection.SentInstall(bundlePath: folder.path, size: 1) { _ in throw CancellationError() } == nil)
    }
}

/// The developer disk image's files against its manifest.
@Suite("Developer disk image")
struct DeveloperDiskImageTests {

    @Test("A file is whole when the manifest signs it, in any of its builds")
    func digests() throws {
        let image = Data("image".utf8), other = Data("other".utf8)
        func identity(_ data: Data) -> [String: Any] {
            ["Manifest": ["PersonalizedDMG": ["Digest": Data(SHA384.hash(data: data)),
                                              "Info": ["Path": "Image.dmg"]]]]
        }
        let manifest = try PropertyListSerialization.data(
            fromPropertyList: ["BuildIdentities": [identity(other), identity(image)]], format: .xml, options: 0)
        let digests = try #require(DeveloperDiskImage.digests(inManifest: manifest))
        #expect(digests["Image.dmg"]?.count == 2)

        let file = FileManager.default.temporaryDirectory.appendingPathComponent("DDITests-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: file) }
        try image.write(to: file)
        #expect(DeveloperDiskImage.isWhole(file, digests: digests["Image.dmg"]))
        #expect(DeveloperDiskImage.isWhole(file, digests: nil))
        // Cut short, or empty.
        try image.dropLast().write(to: file)
        #expect(!DeveloperDiskImage.isWhole(file, digests: digests["Image.dmg"]))
        try Data().write(to: file)
        #expect(!DeveloperDiskImage.isWhole(file, digests: nil))
    }

    @Test("What isn't a manifest is told from one")
    func notAManifest() {
        #expect(DeveloperDiskImage.digests(inManifest: Data()) == nil)
        #expect(DeveloperDiskImage.digests(inManifest: Data("<html></html>".utf8)) == nil)
    }
}
