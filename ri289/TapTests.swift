
/// remaining-issues 289: every button of the generated app, tapped; the texts it should then show.
final class Ri289TapTests: XCTestCase {
    private let app = XCUIApplication()

    private func see(_ text: String, line: UInt = #line) {
        let found = app.staticTexts[text].firstMatch.waitForExistence(timeout: 10)
        let shown = found ? "" : app.staticTexts.allElementsBoundByIndex.map(\.label).joined(separator: " | ")
        print("RI289 \(found ? "ok  " : "FAIL") \(text)\(found ? "" : " -- shown: \(shown)")")
        XCTAssertTrue(found, "no \"\(text)\"; shown: \(shown)", line: line)
    }

    private func shot(_ name: String) {
        guard let directory = ProcessInfo.processInfo.environment["ONENATIVE_ARTIFACTS"] else { return }
        try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "\(directory)/\(name).png"))
    }

    func testEveryButton() {
        continueAfterFailure = true
        app.launch()
        see("count 0 flags 2")
        see("size 1 thin own 1")
        see("first low last high all 2 both 2")
        see("child count 0 size 1")
        shot("tap-0-start")
        app.buttons["Twice"].tap()
        see("count 2 flags 2")
        app.buttons["child twice"].tap()
        see("count 4 flags 2")
        see("child count 4 size 1")
        app.buttons["Bigger"].tap()
        see("size 2 bold own 2")
        see("child count 4 size 2")
        app.buttons["Flag"].tap()
        see("flag yes")
        app.staticTexts["Bread open"].tap()
        see("Bread done")
        see("Milk open")
        app.buttons["child flip"].tap()
        see("child on")
        app.buttons["child flip"].tap()
        see("child off")
        shot("tap-1-end")
    }
}
