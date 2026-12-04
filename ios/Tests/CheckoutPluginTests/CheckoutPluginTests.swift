import XCTest
import Capacitor
@testable import CheckoutPlugin

final class CheckoutPluginTests: XCTestCase {

    func testEchoReturnsValue() {
        let value = "Hello, World!"
        let plugin = CheckoutPlugin()
        let exp = expectation(description: "echo resolves")

        let call = CAPPluginCall(callbackId: "test", methodName: "echo", options: ["value": value], success: { result, _ in
            XCTAssertEqual(result?.data?["value"] as? String, value)
            exp.fulfill()
        }, error: { _ in
            XCTFail("Error shouldn't have been called")
        })

        plugin.echo(call!)
        wait(for: [exp], timeout: 1)
    }

    func testBridgedPluginMetadata() {
        let plugin = CheckoutPlugin()
        XCTAssertEqual(plugin.jsName, "Checkout")
        XCTAssertEqual(plugin.pluginMethods.map { $0.name }, ["echo", "open"])
    }
}
