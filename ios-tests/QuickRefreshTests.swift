import Foundation
import Testing
@testable import iLoaderX

@Suite("Quick refresh")
struct QuickRefreshTests {

    @Test("What a new profile has to grant: the app's groups and the capabilities it has on")
    func wanted() {
        let signed: [String: Any] = [
            "application-identifier": "T1.com.a.T1",
            "com.apple.developer.team-identifier": "T1",
            "keychain-access-groups": ["T1.*"],
            "get-task-allow": true,
            "com.apple.security.application-groups": ["group.a", "group.b"],
            "com.apple.developer.kernel.increased-memory-limit": true,
            "com.apple.developer.kernel.extended-virtual-addressing": false,
            "com.apple.developer.associated-domains": [String](),
            "com.apple.developer.ubiquity-kvstore-identifier": "T1.com.a",
        ]
        let w = QuickRefresh.wanted(by: signed)
        #expect(w.groups == ["group.a", "group.b"])
        #expect(w.caps == ["com.apple.developer.kernel.increased-memory-limit",
                           "com.apple.developer.ubiquity-kvstore-identifier"])
        let none = QuickRefresh.wanted(by: [:])
        #expect(none.groups.isEmpty && none.caps.isEmpty)
    }

    @Test("The answer says which apps were signed again, and why, one sentence per reason")
    func againLine() {
        #expect(QuickRefresh.againLine([]) == "")
        let line = QuickRefresh.againLine([
            ("SideStore", "it was signed with another certificate"),
            ("Feather", "its App ID had expired"),
            ("LiveContainer", "it was signed with another certificate"),
        ])
        #expect(line == "SideStore, LiveContainer were signed again: it was signed with another certificate. "
                + "Feather was signed again: its App ID had expired.")
    }

    @Test("Quick refresh is on unless turned off")
    func onByDefault() {
        let saved = UserDefaults.standard.object(forKey: QuickRefresh.key)
        defer { UserDefaults.standard.set(saved, forKey: QuickRefresh.key) }
        UserDefaults.standard.removeObject(forKey: QuickRefresh.key)
        #expect(QuickRefresh.isOn)
        UserDefaults.standard.set(false, forKey: QuickRefresh.key)
        #expect(!QuickRefresh.isOn)
    }
}
