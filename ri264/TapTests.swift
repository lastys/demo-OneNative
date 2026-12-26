
/// remaining-issues 264: links in rows, tapped; what they open belongs to the stack around the row.
final class Ri264TapTests: XCTestCase {
    private let app = XCUIApplication()

    private func see(_ text: String, line: UInt = #line) {
        let found = app.staticTexts[text].firstMatch.waitForExistence(timeout: 10)
        let shown = found ? "" : app.staticTexts.allElementsBoundByIndex.map(\.label).joined(separator: " | ")
        print("RI264 \(found ? "ok  " : "FAIL") \(text)\(found ? "" : " -- shown: \(shown)")")
        XCTAssertTrue(found, "no \"\(text)\"; shown: \(shown)", line: line)
    }

    private func gone(_ text: String, line: UInt = #line) {
        let element = app.staticTexts[text].firstMatch
        let away = !element.exists || !element.isHittable
        print("RI264 \(away ? "ok  " : "FAIL") \(text) is not on the screen")
        XCTAssertTrue(away, "\"\(text)\" is still shown", line: line)
    }

    private func shot(_ name: String) {
        guard let directory = ProcessInfo.processInfo.environment["ONENATIVE_ARTIFACTS"] else { return }
        try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "\(directory)/\(name).png"))
    }

    private func back() {
        let button = app.navigationBars.buttons.firstMatch
        print("RI264 back button: \(button.exists ? button.label : "none")")
        if button.exists { button.tap() }
    }

    func testRowInAList() {
        continueAfterFailure = true
        app.launch()
        see("film Alien")
        shot("tap-0-list")
        app.staticTexts["film Brazil"].firstMatch.tap()
        see("detail Brazil")
        gone("film Alien")
        shot("tap-1-detail")
        back()
        see("film Alien")
        app.staticTexts["film Alien"].firstMatch.tap()
        see("detail Alien")
    }

    func testRowInASheet() {
        continueAfterFailure = true
        app.launch()
        see("film Alien")
        app.buttons["open sheet"].firstMatch.tap()
        see("in sheet")
        shot("tap-2-sheet")
        let link = app.buttons["film Sheet"].firstMatch
        print("RI264 in the sheet, buttons: \(app.buttons.allElementsBoundByIndex.map(\.label).joined(separator: " | ")); texts: \(app.staticTexts.allElementsBoundByIndex.map(\.label).joined(separator: " | "))")
        (link.exists ? link : app.staticTexts["film Sheet"].firstMatch).tap()
        see("detail Sheet")
        gone("in sheet")
        shot("tap-3-sheet-detail")
        back()
        see("in sheet")
    }
}
