import XCTest

/// remaining-issues 299: the rows of the grouped lists, looked at in the original app and in the one that went to Android and back.
final class Ri299Tests: XCTestCase {
    private let app = XCUIApplication()

    private func shot(_ name: String) {
        let directory = ProcessInfo.processInfo.environment["ONENATIVE_ARTIFACTS"] ?? NSTemporaryDirectory()
        try? FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
        try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "\(directory)/\(name).png"))
        for text in app.staticTexts.allElementsBoundByIndex.prefix(40) where text.exists {
            let f = text.frame
            print("RI299 \(name): \"\(text.label)\" x \(Int(f.minX)) y \(Int(f.minY)) w \(Int(f.width)) h \(Int(f.height))")
        }
    }

    func testRows() {
        continueAfterFailure = true
        app.launch()
        let found = app.staticTexts["a view"].firstMatch.waitForExistence(timeout: 20)
        print("RI299 \(found ? "ok  " : "FAIL") a view")
        XCTAssertTrue(found)
        shot("1-home")
        app.buttons["a button view"].firstMatch.tap()
        app.swipeUp()
        let count = app.staticTexts["count 1"].firstMatch.waitForExistence(timeout: 10)
        print("RI299 \(count ? "ok  " : "FAIL") count 1")
        XCTAssertTrue(count)
        Thread.sleep(forTimeInterval: 1)
        shot("2-home-end")
    }

    func testForm() { open("Form", "3-form") }
    func testSecond() { open("Second", "4-second") }
    func testPlain() { open("Plain", "5-plain") }

    private func open(_ tab: String, _ name: String) {
        continueAfterFailure = true
        app.launch()
        app.tabBars.buttons[tab].firstMatch.tap()
        print("RI299 tapped \(tab)")
        Thread.sleep(forTimeInterval: 1)
        print("RI299 \(tab) state \(app.state.rawValue)")
        shot(name)
    }
}
