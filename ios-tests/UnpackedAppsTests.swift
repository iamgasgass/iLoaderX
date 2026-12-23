import Foundation
import Testing
@testable import iLoaderX

/// The folders apps are unpacked into to be signed, the copies files arrive as,
/// and the iOS an IPA needs.
@Suite("Unpacked apps")
struct UnpackedAppsTests {

    private func ipa(_ info: [String: Any]) throws -> URL {
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("UnpackedAppsTests-\(UUID().uuidString).ipa")
        let plist = try PropertyListSerialization.data(fromPropertyList: info, format: .xml, options: 0)
        try storedZip([("Payload/App.app/Info.plist", plist)]).write(to: url)
        return url
    }

    @Test("Only a folder the signer unpacked an app into is taken for one")
    func unpackFolders() {
        let temp = FileManager.default.temporaryDirectory
        let folder = temp.appendingPathComponent("7D4B_extracted")
        #expect(Engine.unpackFolder(of: folder.appendingPathComponent("Payload/App.app").path)?.path
                == folder.standardizedFileURL.path)
        // Another folder of the temporary one, and an app not in a Payload.
        #expect(Engine.unpackFolder(of: temp.appendingPathComponent("Copy/Payload/App.app").path) == nil)
        #expect(Engine.unpackFolder(of: folder.appendingPathComponent("App.app").path) == nil)
        // The same names anywhere else, where the user's own files are.
        let documents = URL.documentsDirectory.appendingPathComponent("7D4B_extracted/Payload/App.app")
        #expect(Engine.unpackFolder(of: documents.path) == nil)
        #expect(Engine.unpackFolder(of: URL.documentsDirectory.appendingPathComponent("App.ipa").path) == nil)
    }

    @Test("Once a file is taken in, only the copy iOS made of it is deleted")
    func arrivedCopies() throws {
        let fm = FileManager.default
        let name = "UnpackedAppsTests-\(UUID().uuidString).ipa"
        let inbox = URL.documentsDirectory.appendingPathComponent("Inbox")
        try fm.createDirectory(at: inbox, withIntermediateDirectories: true)
        let copies = [fm.temporaryDirectory, inbox].map { $0.appendingPathComponent(name) }
        // Opened in place: the user's own file.
        let original = URL.documentsDirectory.appendingPathComponent(name)
        defer { try? fm.removeItem(at: original) }
        for file in copies + [original] {
            try Data("ipa".utf8).write(to: file)
            Engine.discardInboxCopy(file)
        }
        #expect(copies.allSatisfy { !fm.fileExists(atPath: $0.path) })
        #expect(fm.fileExists(atPath: original.path))
    }

    @Test("The iOS an app needs is its Info.plist's, or what Customize sets instead")
    func minimumOS() throws {
        let fm = FileManager.default
        let file = try ipa(["CFBundleIdentifier": "com.example.app", "MinimumOSVersion": "99.0"])
        let store = IPACustomizationStore(
            folder: fm.temporaryDirectory.appendingPathComponent("UnpackedAppsTests-\(UUID().uuidString)"),
            forKnownBuilds: false)
        defer {
            try? fm.removeItem(at: file)
            try? fm.removeItem(at: store.folder)
        }
        let info = try #require(IPALibrary.appInfo(at: file))
        #expect(info.minimumOS == "99.0")
        #expect(store.effectiveInfo(of: info, ipa: file).minimumOS == "99.0")

        var lowered = IPACustomization()
        lowered.minimumOS = "15.0"
        try store.save(lowered, icon: nil, bundleID: "com.example.app")
        #expect(store.effectiveInfo(of: info, ipa: file).minimumOS == "15.0")
    }

    @Test("An iOS is in a range by its numbers, and a bound that isn't a version is none")
    func ranges() {
        let iOS = OperatingSystemVersion(majorVersion: 26, minorVersion: 4, patchVersion: 1)
        #expect(SideStoreDownloader.runs(on: iOS, from: nil, to: nil))
        #expect(SideStoreDownloader.runs(on: iOS, from: "9.0", to: nil))
        #expect(SideStoreDownloader.runs(on: iOS, from: "26.4.1", to: "26.4.1"))
        #expect(!SideStoreDownloader.runs(on: iOS, from: "26.10", to: nil))
        #expect(!SideStoreDownloader.runs(on: iOS, from: nil, to: "26.4"))
        #expect(SideStoreDownloader.runs(on: iOS, from: "any", to: ""))
    }
}

/// A zip of `files`, stored rather than compressed, with no CRCs: the
/// reader doesn't check them.
/// CRC-32 as zip files carry it, which the Rust unpacker checks.
private func crc32(_ data: Data) -> UInt32 {
    var crc: UInt32 = 0xFFFF_FFFF
    for byte in data {
        crc ^= UInt32(byte)
        for _ in 0..<8 {
            let low: UInt32 = crc & 1
            crc = (crc >> 1) ^ (low == 1 ? 0xEDB8_8320 : 0)
        }
    }
    return ~crc
}

/// A zip of `files` by name, stored uncompressed.
func storedZip(_ files: [(String, Data)]) -> Data {
    var locals = Data(), central = Data()
    func put16(_ v: Int, _ data: inout Data) { withUnsafeBytes(of: UInt16(v).littleEndian) { data.append(contentsOf: $0) } }
    func put32(_ v: Int, _ data: inout Data) { withUnsafeBytes(of: UInt32(v).littleEndian) { data.append(contentsOf: $0) } }
    for (name, data) in files {
        let nameData = Data(name.utf8)
        let offset = locals.count
        let crc = Int(crc32(data))
        // Local header: signature, version, flags, stored, time, date, CRC,
        // sizes, name length, no extra field.
        for v in [0x0403_4B50] { put32(v, &locals) }
        for v in [20, 0, 0, 0, 0x21] { put16(v, &locals) }
        for v in [crc, data.count, data.count] { put32(v, &locals) }
        for v in [nameData.count, 0] { put16(v, &locals) }
        locals.append(nameData)
        locals.append(data)
        // Central directory entry for it.
        put32(0x0201_4B50, &central)
        for v in [0x0314, 20, 0, 0, 0, 0x21] { put16(v, &central) }
        for v in [crc, data.count, data.count] { put32(v, &central) }
        for v in [nameData.count, 0, 0, 0, 0] { put16(v, &central) }
        for v in [0o100644 << 16, offset] { put32(v, &central) }
        central.append(nameData)
    }
    var end = Data()
    put32(0x0605_4B50, &end)
    for v in [0, 0, files.count, files.count] { put16(v, &end) }
    for v in [central.count, locals.count] { put32(v, &end) }
    put16(0, &end)
    return locals + central + end
}
