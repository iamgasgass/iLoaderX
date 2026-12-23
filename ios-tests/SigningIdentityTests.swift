import Foundation
import Testing
@testable import iLoaderX

/// rust-core's test pair: testdata/p12/openssl.p12, a self-signed
/// “Apple Development: Test (TEST000000)” certificate of team TEAM123456 whose
/// password is its serial, and testdata/identity/adhoc.mobileprovision, an ad
/// hoc profile for TEAM123456.* that lists it and two made-up devices, good
/// until 2036.
private let p12 = Data(base64Encoded: """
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
""", options: .ignoreUnknownCharacters)!

private let profile = Data(base64Encoded: """
MIIRKwYJKoZIhvcNAQcCoIIRHDCCERgCAQExDzANBglghkgBZQMEAgEFADCCCrYGCSqGSIb3DQEH
AaCCCqcEggqjPD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiPz4KPCFET0NUWVBF
IHBsaXN0IFBVQkxJQyAiLS8vQXBwbGUvL0RURCBQTElTVCAxLjAvL0VOIiAiaHR0cDovL3d3dy5h
cHBsZS5jb20vRFREcy9Qcm9wZXJ0eUxpc3QtMS4wLmR0ZCI+CjxwbGlzdCB2ZXJzaW9uPSIxLjAi
Pgo8ZGljdD4KCTxrZXk+QXBwSUROYW1lPC9rZXk+Cgk8c3RyaW5nPlRlc3QgV2lsZGNhcmQ8L3N0
cmluZz4KCTxrZXk+QXBwbGljYXRpb25JZGVudGlmaWVyUHJlZml4PC9rZXk+Cgk8YXJyYXk+CgkJ
PHN0cmluZz5URUFNMTIzNDU2PC9zdHJpbmc+Cgk8L2FycmF5PgoJPGtleT5DcmVhdGlvbkRhdGU8
L2tleT4KCTxkYXRlPjIwMjYtMTAtMTdUMTg6MDA6MDBaPC9kYXRlPgoJPGtleT5EZXZlbG9wZXJD
ZXJ0aWZpY2F0ZXM8L2tleT4KCTxhcnJheT4KCQk8ZGF0YT4KCQlNSUlEY3pDQ0Fsc0NDRm84bndI
UzVMYW9NQTBHQ1NxR1NJYjNEUUVCQ3dVQU1Id3hHakFZQmdvSmtpYUoKCQlrL0lzWkFFQkRBcFVS
Vk5VTURBd01EQXdNUzB3S3dZRFZRUUREQ1JCY0hCc1pTQkVaWFpsYkc5d2JXVnUKCQlkRG9nVkdW
emRDQW9WRVZUVkRBd01EQXdNQ2t4RXpBUkJnTlZCQXNNQ2xSRlFVMHhNak0wTlRZeERUQUwKCQlC
Z05WQkFvTUJGUmxjM1F4Q3pBSkJnTlZCQVlUQWxWVE1CNFhEVEkyTVRBeE56RTNOVGt4TWxvWERU
TTIKCQlNVEF4TkRFM05Ua3hNbG93ZkRFYU1CZ0dDZ21TSm9tVDhpeGtBUUVNQ2xSRlUxUXdNREF3
TURBeExUQXIKCQlCZ05WQkFNTUpFRndjR3hsSUVSbGRtVnNiM0J0Wlc1ME9pQlVaWE4wSUNoVVJW
TlVNREF3TURBd0tURVQKCQlNQkVHQTFVRUN3d0tWRVZCVFRFeU16UTFOakVOTUFzR0ExVUVDZ3dF
VkdWemRERUxNQWtHQTFVRUJoTUMKCQlWVk13Z2dFaU1BMEdDU3FHU0liM0RRRUJBUVVBQTRJQkR3
QXdnZ0VLQW9JQkFRREQzTlk3M1NVTVB4VS8KCQlKMnFLWWZCUkVUTFYyZzRwVW1qN2ZRdjBTNk1O
OTNWWGpqN0U5dW5oM3RuUVJxYkxaUGloRkdOMjVsd0sKCQlNb2JBdDdPN0F6SnArWHBaME40ZDNj
Z2FnelRBeit5UWxPY0haZFZONzRueGRIbGkreitKOWlrMjBQa2wKCQk2UjNvUW93bE84TEdpRHJo
THNudk9HNHRITXpHWEVhTVI5QUl4VEl2WUFQYmZHbXVzWWl5cmNCNi91WVcKCQlyM0pkRzQ1UEpu
RXVqUElMeDNabXBlNFBibnBsT1FuSWZucHVKNmpVcHFKOWFqV01zUkk4M2RPSGVqUEEKCQlDWU1k
bitna2UwV1k3R05WNTE2cWtqQlcxZjEvZFRBRVZtbTdqZjlFSldZT1YwalVVT2krRG5zaUpBTzMK
CQlRbTZ6bzU0d2tUYWRVOU1CejBHM3d4cEJVZ0JSQWdNQkFBRXdEUVlKS29aSWh2Y05BUUVMQlFB
RGdnRUIKCQlBSXJQYnRyUHJhVk1WM3RKT2s4c0tnVlNmbVJDdE5yRkVoa21BYk0wblZZOG5FOXBF
VzhPKytVT0VIK0gKCQlTUks0akMveEQxZ1d1NC94dURyNEFvTGxrUUpLYzNYVHJaSG5KSzk5cWdz
ZHpJc1ZtZnlueC9YdWhyN1IKCQlOSXBaazJLeUNiRCtJd3RRa3hwNjh1NUJnV2hoQ2h5NnFIYjQz
bkttMmJDakx3OHd0eTFkdUt0eTNFaXUKCQl3MDMrZ0lCL2NxUWt5Q0dEQUNWQWx3a3dZdHlTVHdG
S2JSb2txODgzQ3ZoTWgwUjVMSkE2VGlGV1ZnQ1kKCQliYVVmd0FaUFBUTWtzRzI0Y3Y3aG5xK3Vi
aGlrL2I0blk5SlJsN1A4VWo4TU44NnFVbm5ubEt5ZXFhcHQKCQlaQjVOb0ZVWEd6cVRITnp2OWRL
Q01MWmdiM1MvdDMvTXpuZ1ZkMlhjRjY4PQoJCTwvZGF0YT4KCTwvYXJyYXk+Cgk8a2V5PkVudGl0
bGVtZW50czwva2V5PgoJPGRpY3Q+CgkJPGtleT5hcHBsaWNhdGlvbi1pZGVudGlmaWVyPC9rZXk+
CgkJPHN0cmluZz5URUFNMTIzNDU2Lio8L3N0cmluZz4KCQk8a2V5PmNvbS5hcHBsZS5kZXZlbG9w
ZXIudGVhbS1pZGVudGlmaWVyPC9rZXk+CgkJPHN0cmluZz5URUFNMTIzNDU2PC9zdHJpbmc+CgkJ
PGtleT5nZXQtdGFzay1hbGxvdzwva2V5PgoJCTxmYWxzZS8+CgkJPGtleT5rZXljaGFpbi1hY2Nl
c3MtZ3JvdXBzPC9rZXk+CgkJPGFycmF5PgoJCQk8c3RyaW5nPlRFQU0xMjM0NTYuKjwvc3RyaW5n
PgoJCTwvYXJyYXk+Cgk8L2RpY3Q+Cgk8a2V5PkV4cGlyYXRpb25EYXRlPC9rZXk+Cgk8ZGF0ZT4y
MDM2LTEwLTAxVDE4OjAwOjAwWjwvZGF0ZT4KCTxrZXk+SXNYY29kZU1hbmFnZWQ8L2tleT4KCTxm
YWxzZS8+Cgk8a2V5Pk5hbWU8L2tleT4KCTxzdHJpbmc+VGVzdCBBZCBIb2M8L3N0cmluZz4KCTxr
ZXk+UGxhdGZvcm08L2tleT4KCTxhcnJheT4KCQk8c3RyaW5nPmlPUzwvc3RyaW5nPgoJCTxzdHJp
bmc+eHJPUzwvc3RyaW5nPgoJCTxzdHJpbmc+dmlzaW9uT1M8L3N0cmluZz4KCTwvYXJyYXk+Cgk8
a2V5PlByb3Zpc2lvbmVkRGV2aWNlczwva2V5PgoJPGFycmF5PgoJCTxzdHJpbmc+MDAwMDgxMDEt
MDAwQTFCMkMzRDRFNUY2MDwvc3RyaW5nPgoJCTxzdHJpbmc+MDEyMzQ1Njc4OWFiY2RlZjAxMjM0
NTY3ODlhYmNkZWYwMTIzNDU2Nzwvc3RyaW5nPgoJPC9hcnJheT4KCTxrZXk+VGVhbUlkZW50aWZp
ZXI8L2tleT4KCTxhcnJheT4KCQk8c3RyaW5nPlRFQU0xMjM0NTY8L3N0cmluZz4KCTwvYXJyYXk+
Cgk8a2V5PlRlYW1OYW1lPC9rZXk+Cgk8c3RyaW5nPlRlc3Q8L3N0cmluZz4KCTxrZXk+VGltZVRv
TGl2ZTwva2V5PgoJPGludGVnZXI+MzYzNjwvaW50ZWdlcj4KCTxrZXk+VVVJRDwva2V5PgoJPHN0
cmluZz44RDFDMUYwRS0xMjM0LTRBQkMtOURFRi0wMTIzNDU2Nzg5QUI8L3N0cmluZz4KCTxrZXk+
VmVyc2lvbjwva2V5PgoJPGludGVnZXI+MTwvaW50ZWdlcj4KPC9kaWN0Pgo8L3BsaXN0PgqgggN3
MIIDczCCAlsCCFo8nwHS5LaoMA0GCSqGSIb3DQEBCwUAMHwxGjAYBgoJkiaJk/IsZAEBDApURVNU
MDAwMDAwMS0wKwYDVQQDDCRBcHBsZSBEZXZlbG9wbWVudDogVGVzdCAoVEVTVDAwMDAwMCkxEzAR
BgNVBAsMClRFQU0xMjM0NTYxDTALBgNVBAoMBFRlc3QxCzAJBgNVBAYTAlVTMB4XDTI2MTAxNzE3
NTkxMloXDTM2MTAxNDE3NTkxMlowfDEaMBgGCgmSJomT8ixkAQEMClRFU1QwMDAwMDAxLTArBgNV
BAMMJEFwcGxlIERldmVsb3BtZW50OiBUZXN0IChURVNUMDAwMDAwKTETMBEGA1UECwwKVEVBTTEy
MzQ1NjENMAsGA1UECgwEVGVzdDELMAkGA1UEBhMCVVMwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAw
ggEKAoIBAQDD3NY73SUMPxU/J2qKYfBRETLV2g4pUmj7fQv0S6MN93VXjj7E9unh3tnQRqbLZPih
FGN25lwKMobAt7O7AzJp+XpZ0N4d3cgagzTAz+yQlOcHZdVN74nxdHli+z+J9ik20Pkl6R3oQowl
O8LGiDrhLsnvOG4tHMzGXEaMR9AIxTIvYAPbfGmusYiyrcB6/uYWr3JdG45PJnEujPILx3Zmpe4P
bnplOQnIfnpuJ6jUpqJ9ajWMsRI83dOHejPACYMdn+gke0WY7GNV516qkjBW1f1/dTAEVmm7jf9E
JWYOV0jUUOi+DnsiJAO3Qm6zo54wkTadU9MBz0G3wxpBUgBRAgMBAAEwDQYJKoZIhvcNAQELBQAD
ggEBAIrPbtrPraVMV3tJOk8sKgVSfmRCtNrFEhkmAbM0nVY8nE9pEW8O++UOEH+HSRK4jC/xD1gW
u4/xuDr4AoLlkQJKc3XTrZHnJK99qgsdzIsVmfynx/Xuhr7RNIpZk2KyCbD+IwtQkxp68u5BgWhh
Chy6qHb43nKm2bCjLw8wty1duKty3Eiuw03+gIB/cqQkyCGDACVAlwkwYtySTwFKbRokq883CvhM
h0R5LJA6TiFWVgCYbaUfwAZPPTMksG24cv7hnq+ubhik/b4nY9JRl7P8Uj8MN86qUnnnlKyeqapt
ZB5NoFUXGzqTHNzv9dKCMLZgb3S/t3/MzngVd2XcF68xggLLMIICxwIBATCBiDB8MRowGAYKCZIm
iZPyLGQBAQwKVEVTVDAwMDAwMDEtMCsGA1UEAwwkQXBwbGUgRGV2ZWxvcG1lbnQ6IFRlc3QgKFRF
U1QwMDAwMDApMRMwEQYDVQQLDApURUFNMTIzNDU2MQ0wCwYDVQQKDARUZXN0MQswCQYDVQQGEwJV
UwIIWjyfAdLktqgwDQYJYIZIAWUDBAIBBQCgggETMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEw
HAYJKoZIhvcNAQkFMQ8XDTI2MTIxNTExMzM0M1owLwYJKoZIhvcNAQkEMSIEIKvarFaYXdZ+BPIY
FwbY++2f0oVYB2vNPsbPAdps99VtMIGnBgkqhkiG9w0BCQ8xgZkwgZYwCwYJYIZIAWUDBAEqMAgG
BiqFAwICCTAKBggqhQMHAQECAjAKBggqhQMHAQECAzAIBgYqhQMCAhUwCwYJYIZIAWUDBAEWMAsG
CWCGSAFlAwQBAjAKBggqhkiG9w0DBzAOBggqhkiG9w0DAgICAIAwDQYIKoZIhvcNAwICAUAwBwYF
Kw4DAgcwDQYIKoZIhvcNAwICASgwDQYJKoZIhvcNAQEBBQAEggEAS4C2Q/Yl6e9pMDl2HgQHtOJT
tmVjVHnUh2/yt8cBnG+LtDQGTFVj39yakJKgjgR42vpn41P776St08VmVSpnc/xTuQeEOH3eCQxY
Yq9QKvSgtmu7pRl1hyM+I90S696ZvhCCfHqEEEwq11lbnHSTdrOTMbm7DDejWh+g52yu8++Dh4AB
hIww25AePpUk3ApWlDikna5aXBh8hl6gam9o35zPJX/1sMTqj8rZftWB/s6P5NfuVi0nrFemXmYo
/s5IRwUAzfz7dswtJa17HwRux5lIC7aLCfu3eArroNrXD8g0DMf7B0KzCuw8dcQu+kCJmGkGErPg
czAML6MUFZeo3w==
""", options: .ignoreUnknownCharacters)!

private let password = "5A3C9F01D2E4B6A8"

/// Certificates imported to sign with in place of the Apple ID: what the Rust
/// core reads off them, the bundle ID an app gets under a profile's App ID, and
/// which installed apps a refresh with one replaces.
@Suite("Imported signing certificates")
struct SigningIdentityTests {

    @Test("The Rust core reads the pair, and what it reports decodes")
    func inspectsThePair() throws {
        let info = try SigningIdentityStore.inspect(p12: p12, password: password, profile: profile)
        #expect(info.certificate.name == "Apple Development: Test (TEST000000)")
        #expect(info.certificate.teamID == "TEAM123456")
        #expect(info.certificate.serial == password)
        #expect(info.profile.name == "Test Ad Hoc")
        #expect(info.profile.kind == .adhoc)
        #expect(info.profile.appID == "TEAM123456.*")
        #expect(info.profile.bundleID == "*")
        #expect(info.profile.devices.count == 2)
        #expect(info.problem == nil)
        #expect(!info.isExpired)
        #expect(!info.isFreeAccountProfile)
        // The profile runs out before the certificate does.
        #expect(info.expires == info.profile.expires)
        #expect(info.covers(udid: "00008101-000a1b2c3d4e5f60"))
        #expect(!info.covers(udid: "00008140-000000000000001E"))
        // It grants no app group, so SideStore signed with it wouldn't start.
        #expect(info.profile.appGroups == [String]())
        #expect(!info.canSignSideStore)
    }

    @Test("A wrong password is told apart from files that can't be read")
    func refusals() {
        do {
            _ = try SigningIdentityStore.inspect(p12: p12, password: "wrong", profile: profile)
            Issue.record("a wrong password opened the archive")
        } catch SigningIdentityError.wrongPassword {
        } catch {
            Issue.record("unexpected \(error)")
        }
        do {
            _ = try SigningIdentityStore.inspect(p12: p12, password: password, profile: Data("nope".utf8))
            Issue.record("read a profile that isn't one")
        } catch SigningIdentityError.unreadable {
        } catch {
            Issue.record("unexpected \(error)")
        }
    }

    @Test("A seller's readme names the password in a few ways")
    func readmePasswords() {
        #expect(CertificateZip.password(inReadme: "Password is secret\n\nYour private certificate…") == "secret")
        #expect(CertificateZip.password(inReadme: "Certificate\nP12 password: \"abc 123\"") == "abc 123")
        #expect(CertificateZip.password(inReadme: "password = x") == "x")
        #expect(CertificateZip.password(inReadme: "Import the .p12 (its password is above)") == nil)
    }

    @Test("A certificate zip gives the .p12, the profile and the readme's password")
    func certificateZip() throws {
        let zip = storedZip([("Distribution/A.mobileprovision", profile),
                             ("Distribution/A.p12", p12),
                             ("__MACOSX/Distribution/._A.p12", Data("junk".utf8)),
                             ("readme.txt", Data("Password is \(password)\n\nYour private certificate.".utf8))])
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("\(UUID().uuidString).zip")
        try zip.write(to: url)
        defer { try? FileManager.default.removeItem(at: url) }
        let read = try #require(CertificateZip.read(at: url))
        #expect(read.p12 == p12)
        #expect(read.profile == profile)
        #expect(read.p12Name == "A.p12")
        #expect(read.passwords == [password])

        let lone = storedZip([("readme.txt", Data("Password is x".utf8))])
        try lone.write(to: url)
        #expect(CertificateZip.read(at: url) == nil)
    }

    @Test("Bundle IDs follow the profile's App ID")
    func bundleIDs() throws {
        let any = try under("*"), some = try under("com.example.*"), one = try under("com.example.one")
        #expect(any.bundleID(for: "com.example.app") == "com.example.app")
        #expect(some.bundleID(for: "com.example.app") == "com.example.app")
        #expect(some.bundleID(for: "org.other.app") == "com.example.org.other.app")
        // An explicit App ID keeps the app's own, as Feather signs.
        #expect(one.bundleID(for: "org.other.app") == "org.other.app")
    }

    @Test("A refresh goes over the app where iOS takes it, and beside it where it doesn't")
    func refreshTargets() throws {
        let team = "TEAM123456", other = "OTHER12345"
        let any = try under("*"), some = try under("com.example.*"), one = try under("com.example.one")
        func copy(_ id: String, _ team: String?, _ identifier: String? = nil) -> RefreshTarget.Copy {
            .init(bundleID: id, team: team, applicationIdentifier: identifier)
        }
        func target(_ app: RefreshTarget.Copy, _ certificate: SigningIdentityInfo?, appleTeam: String? = nil,
                    and others: [RefreshTarget.Copy] = []) -> RefreshTarget {
            .of(app, ipaBundleID: "org.app", with: certificate, appleTeam: appleTeam, among: [app] + others)
        }
        // What this certificate signed, or the same team's Apple ID.
        #expect(target(copy("org.app", team), any) == .over)
        #expect(target(copy("org.app", nil), any) == .over)
        #expect(target(copy("org.app.\(team)", team, "\(team).org.app.\(team)"), any) == .over)
        #expect(target(copy("com.example.org.app", team), some) == .over)
        // Outside its App ID, or signed under a single one before.
        #expect(target(copy("org.app", team), some) == .beside("com.example.org.app"))
        #expect(target(copy("org.app", team, "\(team).com.example.one"), any) == .beside("org.app.\(team)"))
        #expect(target(copy("org.app", team, "\(team).com.example.one"), one) == .over)
        #expect(target(copy("org.app", team, "\(team).org.app"), one) == .beside("org.app.\(team)"))
        // Another team's: beside it, with a bundle ID of its own.
        #expect(target(copy("org.app.\(other)", other), any) == .beside("org.app"))
        #expect(target(copy("org.app", other), any) == .beside("org.app.\(team)"))
        // Its new copy is there already.
        #expect(target(copy("org.app.\(other)", other), any, and: [copy("org.app", team)]) == .old("org.app"))
        #expect(target(copy("org.app", other), any, and: [copy("org.app.\(team)", team)]) == .old("org.app.\(team)"))
        #expect(target(copy("org.app.\(team)", team), any, and: [copy("org.app", other)]) == .over)
        // The Apple ID always adds its team.
        #expect(target(copy("org.app.\(team)", team), nil, appleTeam: team) == .over)
        #expect(target(copy("org.app", team), nil, appleTeam: team) == .beside("org.app.\(team)"))
        #expect(target(copy("org.app.\(other)", other), nil, appleTeam: team) == .beside("org.app.\(team)"))
        #expect(target(copy("org.app", other), nil, appleTeam: team, and: [copy("org.app.\(team)", team)])
                == .old("org.app.\(team)"))
        // The team isn't known: over it, unless no Apple ID signed it.
        #expect(target(copy("org.app.\(other)", other), nil) == .over)
        #expect(target(copy("org.app", other), nil) == .beside(nil))
    }

    @Test("A certificate's apps are matched with their IPA, the team added or not")
    func installedFromIPA() throws {
        let some = try under("com.example.*")
        #expect(ProfileMatcher.installed("com.example.org.app", team: "TEAM123456", from: "org.app", by: some))
        #expect(ProfileMatcher.installed("com.example.org.app.TEAM123456", team: nil, from: "org.app", by: some))
        #expect(!ProfileMatcher.installed("com.example.org.app", team: "OTHER12345", from: "org.app", by: some))
        #expect(!ProfileMatcher.installed("org.app", team: "TEAM123456", from: "org.app", by: some))
    }

    /// The test pair's info with a profile for the App ID `pattern`.
    private func under(_ pattern: String) throws -> SigningIdentityInfo {
        let read = try SigningIdentityStore.inspect(p12: p12, password: password, profile: profile)
        let p = read.profile
        return SigningIdentityInfo(
            certificate: read.certificate,
            profile: .init(name: p.name, uuid: p.uuid, teamID: p.teamID, teamName: p.teamName,
                           appID: "\(p.teamID).\(pattern)", bundleID: pattern, kind: p.kind,
                           created: p.created, expires: p.expires, devices: p.devices,
                           allDevices: p.allDevices, platforms: p.platforms,
                           entitlements: p.entitlements, appGroups: p.appGroups),
            problem: nil)
    }

    /// The test pair's info with a profile that grants `appGroups`, among
    /// `entitlements`.
    private func info(appGroups: [String]?, entitlements: [String]) throws -> SigningIdentityInfo {
        let read = try SigningIdentityStore.inspect(p12: p12, password: password, profile: profile)
        let p = read.profile
        return SigningIdentityInfo(
            certificate: read.certificate,
            profile: .init(name: p.name, uuid: p.uuid, teamID: p.teamID, teamName: p.teamName,
                           appID: p.appID, bundleID: p.bundleID, kind: p.kind,
                           created: p.created, expires: p.expires, devices: p.devices,
                           allDevices: p.allDevices, platforms: p.platforms,
                           entitlements: entitlements, appGroups: appGroups),
            problem: nil)
    }

    @Test("SideStore is signed only with a profile that may grant its app group")
    func sideStoreAppGroup() throws {
        let key = "com.apple.security.application-groups"
        func canSign(_ appGroups: [String]?, among entitlements: [String]) throws -> Bool {
            try info(appGroups: appGroups, entitlements: entitlements).canSignSideStore
        }
        let none = try canSign([], among: [])
        let empty = try canSign([], among: [key])
        let another = try canSign(["group.com.other"], among: [key])
        let withTeam = try canSign(["group.com.other", "group.com.SideStore.SideStore.TEAM123456"], among: [key])
        let plain = try canSign(["group.com.SideStore.SideStore"], among: [key])
        let pattern = try canSign(["group.*"], among: [key])
        let unnamed = try canSign(nil, among: [key])
        let unnamedNone = try canSign(nil, among: ["get-task-allow"])
        #expect(!none)
        #expect(!empty)
        #expect(!another)
        #expect(withTeam)
        #expect(plain)
        // A group that isn't one name isn't judged.
        #expect(pattern)
        // The names aren't known: only a profile with no app groups at all is
        // turned away.
        #expect(unnamed)
        #expect(!unnamedNone)
    }

    @Test("A certificate saved before app groups were recorded still decodes")
    func decodesWithoutAppGroups() throws {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .secondsSince1970
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .secondsSince1970
        let granting = try info(appGroups: ["group.com.other"],
                                entitlements: ["com.apple.security.application-groups"])
        let current = ImportedCertificate(id: UUID(), info: granting,
                                          added: Date(timeIntervalSince1970: 1_800_000_000))

        let data = try encoder.encode(current)
        let object = try JSONSerialization.jsonObject(with: data)
        var entry = try #require(object as? [String: Any])
        var saved = try #require(entry["info"] as? [String: Any])
        var savedProfile = try #require(saved["profile"] as? [String: Any])
        let recorded: Any? = savedProfile.removeValue(forKey: "app_groups")
        #expect(recorded is [Any])
        saved["profile"] = savedProfile
        entry["info"] = saved
        let earlier = try JSONSerialization.data(withJSONObject: [entry])

        let decoded = try decoder.decode([ImportedCertificate].self, from: earlier)
        let first = try #require(decoded.first)
        #expect(decoded.count == 1)
        #expect(first.id == current.id)
        #expect(first.info.certificate == current.info.certificate)
        #expect(first.info.profile.name == current.info.profile.name)
        #expect(first.info.profile.appGroups == nil)
        #expect(first.info.canSignSideStore)
    }
}
