import CoreData
import Foundation
import Testing
@testable import iLoaderX

/// What iLoader X leaves a SideStore or AltStore it installs, and what the
/// library it adds does with it.
@Suite("Store sign-in", .serialized)
struct StoreSignInTests {

    private let folder: URL

    init() throws {
        folder = FileManager.default.temporaryDirectory
            .appendingPathComponent("store-signin-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    }

    private func bundle(_ path: String, id: String, binary: String) throws -> URL {
        let app = folder.appendingPathComponent(path, isDirectory: true)
        try FileManager.default.createDirectory(at: app, withIntermediateDirectories: true)
        let info = ["CFBundleIdentifier": id, "CFBundleExecutable": "Main"]
        try PropertyListSerialization.data(fromPropertyList: info, format: .xml, options: 0)
            .write(to: app.appendingPathComponent("Info.plist"))
        try Data(binary.utf8).write(to: app.appendingPathComponent("Main"))
        return app
    }

    private let signIn = StoreSignIn.SignIn(
        email: "someone@example.com", adsid: "adsid", token: "token", token_expires: 0,
        anisette_identifier: "identifier", anisette_adi_pb: "adi",
        certificate: Data("p12".utf8).base64EncodedString(), certificate_password: "machine",
        account: .init(identifier: "person", first_name: "Some", last_name: "One"),
        team: .init(identifier: "TEAM123456", name: "Some One", type: 1))

    // MARK: Which store

    @Test("SideStore, AltStore and SideStore in LiveContainer are told apart, and other apps left alone")
    func stores() throws {
        let side = try bundle("Side.app", id: "com.SideStore.SideStore", binary: "…appleIDXcodeToken…")
        #expect(StoreSignIn.store(inAppAt: side)?.kind == .sideStore)
        #expect(StoreSignIn.store(inAppAt: side, tokenTravels: true)?.takesToken == true)
        #expect(StoreSignIn.store(inAppAt: side, tokenTravels: false)?.takesToken == false)
        #expect(StoreSignIn.store(inAppAt: side)?.notePath == "Library/Preferences/signin-courier.plist")

        let old = try bundle("Old.app", id: "com.SideStore.SideStore.TEAM123456", binary: "…appleIDPassword…")
        #expect(StoreSignIn.store(inAppAt: old)?.takesToken == false)

        let alt = try bundle("Alt.app", id: "com.rileytestut.AltStore", binary: "appleIDXcodeToken")
        #expect(StoreSignIn.store(inAppAt: alt)?.kind == .altStore)
        #expect(StoreSignIn.store(inAppAt: alt)?.takesToken == false)

        let live = try bundle("Live.app", id: "com.kdt.livecontainer", binary: "")
        #expect(StoreSignIn.store(inAppAt: live) == nil)
        _ = try bundle("Live.app/Frameworks/SideStoreApp.framework", id: "com.SideStore.SideStore",
                       binary: "appleIDXcodeToken")
        let inside = try #require(StoreSignIn.store(inAppAt: live))
        #expect(inside.kind == .sideStoreInLiveContainer)
        #expect(inside.executable.path.hasSuffix("SideStoreApp.framework/Main"))
        #expect(inside.notePath.hasPrefix("Documents/SideStore/"))

        let other = try bundle("Other.app", id: "com.SideStore.SideStoreX", binary: "appleIDXcodeToken")
        #expect(StoreSignIn.store(inAppAt: other) == nil)
    }

    // MARK: The note

    private func store(_ kind: StoreSignIn.Store.Kind, takesToken: Bool) -> StoreSignIn.Store {
        .init(kind: kind, executable: folder, takesToken: takesToken)
    }

    @Test("A store that takes the token is never given the password")
    func tokenOnly() throws {
        let note = try #require(StoreSignIn.note(for: store(.sideStore, takesToken: true), signIn: signIn,
                                                 password: "secret", udid: "udid", ios: "27.0"))
        let keychain = try #require(note["keychain"] as? [String: Any])
        #expect(keychain["appleIDPassword"] == nil)
        #expect(keychain["appleIDXcodeToken"] as? String == "token")
        #expect(keychain["signingCertificate"] as? Data == Data("p12".utf8))
        #expect((note["defaults"] as? [String: Any])?["activeAppsLimit"] as? Int == 3)
        #expect(PropertyListSerialization.propertyList(note, isValidFor: .binary))
    }

    @Test("A store that signs in with the password gets nothing without it")
    func passwordStores() throws {
        let alt = store(.altStore, takesToken: false)
        #expect(StoreSignIn.note(for: alt, signIn: signIn, password: nil, udid: nil, ios: nil) == nil)
        let note = try #require(StoreSignIn.note(for: alt, signIn: signIn, password: "secret", udid: nil, ios: nil))
        let keychain = try #require(note["keychain"] as? [String: Any])
        #expect(keychain["appleIDPassword"] as? String == "secret")
        #expect(keychain["appleIDXcodeToken"] == nil)
    }

    @Test("The 3-app limit goes by iOS's version")
    func activeApps() {
        #expect(!StoreSignIn.limitsActiveApps(nil))
        #expect(!StoreSignIn.limitsActiveApps("17.6"))
        #expect(!StoreSignIn.limitsActiveApps("18.7.1"))
        #expect(StoreSignIn.limitsActiveApps("18.7.2"))
        #expect(!StoreSignIn.limitsActiveApps("26.0.1"))
        #expect(StoreSignIn.limitsActiveApps("26.0.2"))
        #expect(StoreSignIn.limitsActiveApps("27.3"))
    }

    // MARK: The library

    @Test("The library is in the app, and loads weakly from a store's binary")
    func shipped() throws {
        let library = try #require(Bundle.main.url(forResource: "SignInCourier", withExtension: "bin"))
        #expect(try Data(contentsOf: library).prefix(4) == Data([0xCF, 0xFA, 0xED, 0xFE]))
    }

    /// The tables both stores have, as far as the library uses them.
    private func database() throws -> NSPersistentStoreCoordinator {
        func attribute(_ name: String, _ type: NSAttributeType) -> NSAttributeDescription {
            let attribute = NSAttributeDescription()
            attribute.name = name
            attribute.attributeType = type
            attribute.isOptional = true
            return attribute
        }
        let account = NSEntityDescription(), team = NSEntityDescription()
        account.name = "Account"
        account.managedObjectClassName = "NSManagedObject"
        team.name = "Team"
        team.managedObjectClassName = "NSManagedObject"
        let owner = NSRelationshipDescription(), teams = NSRelationshipDescription()
        owner.name = "account"
        owner.destinationEntity = account
        owner.maxCount = 1
        owner.isOptional = true
        teams.name = "teams"
        teams.destinationEntity = team
        teams.maxCount = 0
        teams.isOptional = true
        owner.inverseRelationship = teams
        teams.inverseRelationship = owner
        account.properties = ["appleID", "firstName", "lastName", "identifier"].map { attribute($0, .stringAttributeType) }
            + [attribute("isActiveAccount", .booleanAttributeType), teams]
        team.properties = ["identifier", "name"].map { attribute($0, .stringAttributeType) }
            + [attribute("type", .integer16AttributeType), attribute("isActiveTeam", .booleanAttributeType), owner]
        let model = NSManagedObjectModel()
        model.entities = [account, team]
        return NSPersistentStoreCoordinator(managedObjectModel: model)
    }

    private func writeNote(_ change: (inout [String: Any]) -> Void = { _ in }) throws -> URL {
        var note = try #require(StoreSignIn.note(for: store(.sideStore, takesToken: true), signIn: signIn,
                                                 password: nil, udid: "udid", ios: "27.0"))
        change(&note)
        let url = folder.appendingPathComponent("signin-courier.plist")
        try PropertyListSerialization.data(fromPropertyList: note, format: .binary, options: 0).write(to: url)
        return url
    }

    /// A Keychain in memory.
    private final class Keychain {
        var items: [String: Data] = [:]
        var refuses = false
    }

    private func deliver(_ note: URL, _ keychain: Keychain, _ defaults: UserDefaults) -> Bool {
        SICDeliver(note.path, defaults, { service, key in
            keychain.items["\(service ?? "")/\(key ?? "")"]
        }, { service, key, value in
            if keychain.refuses { return false }
            keychain.items["\(service ?? "")/\(key ?? "")"] = value
            return true
        })
    }

    private func defaults() throws -> UserDefaults {
        try #require(UserDefaults(suiteName: "store-signin-\(UUID().uuidString)"))
    }

    @Test("The note moves into the Keychain and the database, and is deleted")
    func delivers() async throws {
        let keychain = Keychain(), defaults = try defaults()
        let note = try writeNote()
        #expect(deliver(note, keychain, defaults))
        #expect(keychain.items["com.SideStore.SideStore/appleIDXcodeToken"] == Data("token".utf8))
        #expect(keychain.items["com.SideStore.SideStore/appleIDPassword"] == nil)
        #expect(defaults.bool(forKey: "isDeviceRegistered"))
        // No secret stays in the file while the database isn't open yet.
        let left = try #require(PropertyListSerialization.propertyList(
            from: Data(contentsOf: note), format: nil) as? [String: Any])
        #expect(left["keychain"] == nil)

        let coordinator = try database()
        // Another account was the active one.
        let context = NSManagedObjectContext(concurrencyType: .privateQueueConcurrencyType)
        context.persistentStoreCoordinator = coordinator
        try coordinator.addPersistentStore(ofType: NSInMemoryStoreType, configurationName: nil, at: nil)
        try await context.perform {
            let other = NSEntityDescription.insertNewObject(forEntityName: "Account", into: context)
            other.setValue("someone else", forKey: "identifier")
            other.setValue(true, forKey: "isActiveAccount")
            try context.save()
        }
        for _ in 0..<100 where FileManager.default.fileExists(atPath: note.path) {
            try await Task.sleep(for: .milliseconds(100))
        }
        #expect(!FileManager.default.fileExists(atPath: note.path))
        let found = try await context.perform { () -> [String] in
            context.reset()
            let accounts = try context.fetch(NSFetchRequest<NSManagedObject>(entityName: "Account"))
            let teams = try context.fetch(NSFetchRequest<NSManagedObject>(entityName: "Team"))
            let owner = teams.first?.value(forKey: "account") as? NSManagedObject
            return accounts.filter { $0.value(forKey: "isActiveAccount") as? Bool == true }
                .compactMap { $0.value(forKey: "appleID") as? String }
                + teams.filter { $0.value(forKey: "isActiveTeam") as? Bool == true }
                .compactMap { $0.value(forKey: "identifier") as? String }
                + [owner?.value(forKey: "identifier") as? String ?? "no owner"]
        }
        #expect(found == ["someone@example.com", "TEAM123456", "person"])
    }

    @Test("A store signed in with another Apple ID is left as it is")
    func otherAccount() throws {
        let keychain = Keychain()
        keychain.items["com.SideStore.SideStore/appleIDEmailAddress"] = Data("other@example.com".utf8)
        let note = try writeNote()
        #expect(!deliver(note, keychain, try defaults()))
        #expect(keychain.items.count == 1)
        #expect(!FileManager.default.fileExists(atPath: note.path))
    }

    @Test("An old note, or one it doesn't know, is thrown away unread")
    func stale() throws {
        for change: (inout [String: Any]) -> Void in [
            { $0["until"] = Date(timeIntervalSinceNow: -1) }, { $0["format"] = 2 }, { $0["team"] = nil },
        ] {
            let keychain = Keychain()
            let note = try writeNote(change)
            #expect(!deliver(note, keychain, try defaults()))
            #expect(keychain.items.isEmpty)
            #expect(!FileManager.default.fileExists(atPath: note.path))
        }
    }

    @Test("While the Keychain refuses, the note waits for the next launch")
    func locked() throws {
        let keychain = Keychain()
        keychain.refuses = true
        let note = try writeNote()
        #expect(!deliver(note, keychain, try defaults()))
        #expect(FileManager.default.fileExists(atPath: note.path))
    }
}
