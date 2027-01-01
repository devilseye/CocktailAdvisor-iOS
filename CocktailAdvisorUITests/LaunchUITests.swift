import XCTest

final class LaunchUITests: XCTestCase {
    @MainActor
    func testLaunchDisplaysTechnicalShell() {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(ru)", "-AppleLocale", "ru_RU"]
        app.launch()

        XCTAssertTrue(app.staticTexts["launch-title"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["launch-ready"].exists)
        XCTAssertEqual(app.staticTexts["launch-title"].label, "Cocktail Advisor")
        XCTAssertEqual(app.staticTexts["launch-ready"].label, "Технический скелет приложения")
        XCTAssertFalse(app.staticTexts["launch-configuration-error"].exists)
    }
}
