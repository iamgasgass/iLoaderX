import Foundation

/// Quick refresh (Settings › Refresh), as AltStore, SideStore, BariStore 1.5.3
/// and siboot X renew: an app whose App ID is still there gets a new
/// provisioning profile only (rust-core quick.rs asks Apple for it, misagent
/// installs it), in seconds and without signing and sending it again. The new
/// profile has to grant everything the app was signed with, and keep every
/// certificate its current profile allows; anything else is signed again in
/// full, as before, and the refresh's answer says why in a few words
/// (BariStore's issue 56).
enum QuickRefresh {
    /// The UserDefaults key `@AppStorage` reads; on unless turned off.
    static let key = "quickRefresh"

    static var isOn: Bool {
        UserDefaults.standard.object(forKey: key) as? Bool ?? true
    }

    static let appGroups = "com.apple.security.application-groups"

    /// What an app's new profile has to grant, from the entitlements it was
    /// signed with (as the iPhone lists them): its app groups, and every
    /// capability (`com.apple.developer.*`) it has on. The keys signing adds
    /// itself (the team, the application identifier, keychain groups) are no
    /// capability.
    static func wanted(by entitlements: [String: Any]) -> (groups: [String], caps: [String]) {
        let groups = (entitlements[appGroups] as? [Any] ?? []).compactMap { $0 as? String }
        let caps = entitlements.compactMap { (key, value) -> String? in
            guard key.hasPrefix("com.apple.developer."), key != "com.apple.developer.team-identifier",
                  enabled(value) else { return nil }
            return key
        }.sorted()
        return (groups, caps)
    }

    private static func enabled(_ value: Any) -> Bool {
        switch value {
        case let b as Bool: return b
        case let s as String: return !s.isEmpty
        case let a as [Any]: return !a.isEmpty
        case let n as NSNumber: return n.boolValue
        default: return true
        }
    }

    /// Why an app was signed again, as Rust says it in short, in the app's
    /// language; Rust's own words for anything else.
    static func reason(_ short: String) -> String {
        switch short {
        case "it was signed with another certificate": return L("it was signed with another certificate")
        case "its App ID had expired": return L("its App ID had expired")
        case "its new profile could not be installed": return L("its new profile could not be installed")
        default: return short
        }
    }

    /// The apps signed again in full and why, grouped by reason, one sentence
    /// each: "SideStore was signed again: it was signed with another
    /// certificate." Empty when there were none. Only apps a refresh did
    /// refresh are named (`again`: name and reason, in order).
    static func againLine(_ again: [(name: String, why: String)]) -> String {
        var order: [String] = []
        var names: [String: [String]] = [:]
        for (name, why) in again {
            if names[why] == nil { order.append(why) }
            names[why, default: []].append(name)
        }
        return order.map { why in
            let who = names[why] ?? []
            return who.count == 1
                ? L("%@ was signed again: %@.", who[0], reason(why))
                : L("%@ were signed again: %@.", who.joined(separator: ", "), reason(why))
        }.joined(separator: " ")
    }
}
