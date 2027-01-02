import XCTest

/// Fields.kt, converted: what stands beside a field's text, its keyboard, and what the keyboard's key runs.
final class FieldTests: XCTestCase {
    let app = XCUIApplication()

    override func setUp() {
        continueAfterFailure = true
        app.launch()
        XCTAssertTrue(app.textFields["Search posts"].waitForExistence(timeout: 30), app.debugDescription)
    }

    func testSearch() {
        shot("1-empty")
        let field = app.textFields["Search posts"]
        field.tap()
        field.typeText("abc")
        XCTAssertTrue(app.keyboards.buttons["Search"].waitForExistence(timeout: 5) || app.keyboards.buttons["search"].exists, "the keyboard has a Search key")
        shot("2-search")
        app.textFields.element(boundBy: 0).typeText("\n")
        XCTAssertTrue(app.staticTexts["searched abc"].waitForExistence(timeout: 5))
        app.buttons["Clear search"].tap()
        XCTAssertNotEqual(app.textFields.element(boundBy: 0).value as? String, "abc")
    }

    func testEmailAndCode() {
        XCTAssertFalse(app.textFields["Code"].isEnabled, "the code waits for an email")
        let email = app.textFields["Email"]
        email.tap()
        XCTAssertTrue(app.keyboards.keys["@"].waitForExistence(timeout: 5), "an email keyboard")
        email.typeText("a@b.c")
        shot("3-email")
        app.textFields.element(boundBy: 1).typeText("\n")
        XCTAssertTrue(app.staticTexts["email a@b.c"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.textFields["Code"].isEnabled)
    }
}

func shot(_ name: String) {
    guard let folder = ProcessInfo.processInfo.environment["RI97_SHOTS"] else { return }
    try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: folder).appendingPathComponent(name + ".png"))
}
