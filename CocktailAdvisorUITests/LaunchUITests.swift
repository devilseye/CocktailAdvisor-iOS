import XCTest

final class LaunchUITests: XCTestCase {
    @MainActor
    func testLaunchDisplaysTechnicalShell() {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.staticTexts["launch-title"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["launch-ready"].exists)
        XCTAssertFalse(app.staticTexts["launch-configuration-error"].exists)
    }
}
