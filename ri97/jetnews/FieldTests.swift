import XCTest

/// JetNews on a wide screen: the home search field shows its text, takes text and runs its search from the keyboard.
final class FieldTests: XCTestCase {
    func testTheHomeSearchField() {
        XCUIDevice.shared.orientation = .landscapeLeft
        let app = XCUIApplication()
        app.launch()
        let field = app.textFields["Search posts"]
        XCTAssertTrue(field.waitForExistence(timeout: 30), app.debugDescription)
        shot("1-empty")
        XCTAssertEqual(field.placeholderValue, "Search posts")
        field.tap()
        field.typeText("kotlin")
        XCTAssertEqual(app.textFields.firstMatch.value as? String, "kotlin")
        let key = app.keyboards.buttons["Search"]
        print("RI97 search key on the keyboard: \(key.waitForExistence(timeout: 3))")
        shot("2-typed")
        app.textFields.firstMatch.typeText("\n")
        XCTAssertTrue(app.staticTexts["Search is not yet implemented"].waitForExistence(timeout: 5), app.debugDescription)
        shot("3-searched")
        XCTAssertTrue(app.textFields.firstMatch.value as? String ?? "" != "kotlin", "the search clears the field")
    }
}

func shot(_ name: String) {
    guard let folder = ProcessInfo.processInfo.environment["RI97_SHOTS"] else { return }
    try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: folder).appendingPathComponent(name + ".png"))
}
