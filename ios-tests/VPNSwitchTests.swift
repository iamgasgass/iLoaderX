import Foundation
import Testing
@testable import iLoaderX

/// "Pause to switch VPNs": which runs pause, decided without an iPhone.
@Suite("Pause to switch VPNs")
@MainActor
struct VPNSwitchTests {

    @Test("Off, nothing pauses")
    func offNeverPauses() {
        for importedCertificate in [false, true] {
            for mobileDataOnly in [false, true] {
                #expect(!Engine.runPausesForVPNSwitch(setting: false, importedCertificate: importedCertificate,
                                                      mobileDataOnly: mobileDataOnly, overLoopback: true))
            }
        }
    }

    @Test("On, a run that signs in to Apple pauses")
    func onPausesAppleIDRuns() {
        #expect(Engine.runPausesForVPNSwitch(setting: true, importedCertificate: false, mobileDataOnly: false,
                                                overLoopback: true))
    }

    @Test("An imported certificate asks Apple nothing, so it doesn't pause")
    func importedCertificateDoesNotPause() {
        #expect(!Engine.runPausesForVPNSwitch(setting: true, importedCertificate: true, mobileDataOnly: false,
                                                overLoopback: true))
    }

    @Test("Mobile data alone is left to Mobile Data Mode")
    func mobileDataOnlyDoesNotPause() {
        #expect(!Engine.runPausesForVPNSwitch(setting: true, importedCertificate: false, mobileDataOnly: true,
                                                 overLoopback: true))
        #expect(!Engine.runPausesForVPNSwitch(setting: true, importedCertificate: true, mobileDataOnly: true,
                                                 overLoopback: true))
    }

    @Test("Without Loopback there is no VPN to switch, so it doesn't pause")
    func directDoesNotPause() {
        #expect(!Engine.runPausesForVPNSwitch(setting: true, importedCertificate: false, mobileDataOnly: false,
                                              overLoopback: false))
    }
}
