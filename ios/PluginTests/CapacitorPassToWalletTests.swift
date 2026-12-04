import XCTest
// The module is named "Plugin" in the Xcode project and "CapacitorPassToWalletPlugin" in Package.swift.
#if canImport(CapacitorPassToWalletPlugin)
@testable import CapacitorPassToWalletPlugin
#else
@testable import Plugin
#endif

class CapacitorPassToWalletTests: XCTestCase {

    func testEcho() {
        // This is an example of a functional test case for a plugin.
        // Use XCTAssert and related functions to verify your tests produce the correct results.

        let implementation = CapacitorPassToWallet()
        let value = "Hello, World!"
        let result = implementation.echo(value)

        XCTAssertEqual(value, result)
    }
}
