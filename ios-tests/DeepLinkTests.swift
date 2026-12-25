import Foundation
import Testing
@testable import iLoaderX

/// The .ipa's address in a `iloaderx://install` link.
@Suite("Install links")
struct InstallLinkTests {

    /// The address `link` installs from, or nil when it's turned away.
    private func ipa(_ link: String) throws -> String? {
        let url = try #require(URL(string: link))
        guard case .link(.install(let ipa, _)) = DeepLink.parse(url, answersSideStore: false) else { return nil }
        return ipa.absoluteString
    }

    @Test("A percent-encoded address comes out as it went in")
    func encoded() throws {
        #expect(try ipa("iloaderx://install?url=https%3A%2F%2Fexample.com%2FApp.ipa%3Ftoken%3Da%26sig%3Db%252Bc&name=App")
                == "https://example.com/App.ipa?token=a&sig=b%2Bc")
    }

    @Test("One left unencoded keeps its whole query, as it's written")
    func unencoded() throws {
        let address = "https://example.com/App.ipa?token=a&sig=b%2Bc&expires=1"
        #expect(try ipa("iloaderx://install?url=" + address) == address)
        #expect(try ipa("iloaderx://install?name=App&URL=" + address) == address)
    }

    @Test("`lc=1` after an unencoded address is the install link's own")
    func unencodedToLiveContainer() throws {
        let url = try #require(URL(string: "iloaderx://install?url=https://example.com/App.ipa?token=a&sig=b&lc=1"))
        guard case .link(.install(let ipa, let liveContainer)) = DeepLink.parse(url, answersSideStore: false) else {
            Issue.record("turned away")
            return
        }
        #expect(ipa.absoluteString == "https://example.com/App.ipa?token=a&sig=b")
        #expect(liveContainer)
    }

    @Test("Without a query of its own it ends where the link's next item begins")
    func plain() throws {
        #expect(try ipa("iloaderx://install?url=https://example.com/App.ipa&name=Foo")
                == "https://example.com/App.ipa")
        #expect(try ipa("iloaderx://install?url=example.com/App.ipa") == "https://example.com/App.ipa")
    }

    @Test("A link the app writes for a source's download gives the same address back",
          arguments: ["https://example.com/dl/App.ipa?token=a&sig=b%20c", "https://example.com/App.ipa"])
    func written(address: String) throws {
        let download = try #require(URL(string: address))
        let link = try #require(DeepLink.installLink(for: download))
        guard case .link(.install(let read, _)) = DeepLink.parse(link, answersSideStore: false) else {
            Issue.record("\(link.absoluteString) wasn't read as an install link")
            return
        }
        #expect(read.absoluteString == address)
    }

    @Test("No address, or not a web one, is turned away")
    func refused() throws {
        #expect(try ipa("iloaderx://install") == nil)
        #expect(try ipa("iloaderx://install?url=") == nil)
        #expect(try ipa("iloaderx://install?url=ftp://example.com/App.ipa?x=1") == nil)
    }
}
