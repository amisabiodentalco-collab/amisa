import XCTest

final class HubUITests: XCTestCase {
    func testLaunchAndLegalNavigation() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.navigationBars["AmisA HUB"].waitForExistence(timeout: 20))
        let info = app.buttons["Information"]
        XCTAssertTrue(info.waitForExistence(timeout: 10))
        info.tap()
        XCTAssertTrue(app.buttons["Terms of Use"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.buttons["Privacy Policy"].exists)
        XCTAssertTrue(app.buttons["Account Deletion"].exists)
        app.buttons["Terms of Use"].tap()
        XCTAssertTrue(app.navigationBars["AmisA HUB"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.buttons["Home"].exists)
        app.buttons["Home"].tap()
        app.buttons["Reload"].tap()
    }
}
