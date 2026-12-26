import XCTest

/// remaining-issues 296, 308 and 309: lists of data, plain lists, a switch and a link in views of their own, and the colours of buttons, in the original app and in the one that went to Android and back.
final class Ri308Tests: XCTestCase {
    private let app = XCUIApplication()

    private func say(_ ok: Bool, _ what: String, line: UInt = #line) {
        print("RI308 \(ok ? "ok  " : "FAIL") \(what)")
        XCTAssertTrue(ok, what, line: line)
    }

    private func text(_ start: String) -> Bool {
        app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH %@", start)).firstMatch.waitForExistence(timeout: 10)
    }

    private func shot(_ name: String) {
        Thread.sleep(forTimeInterval: 1)
        let directory = ProcessInfo.processInfo.environment["ONENATIVE_ARTIFACTS"] ?? NSTemporaryDirectory()
        try? FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
        try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "\(directory)/\(name).png"))
    }

    private func open(_ tab: String) {
        continueAfterFailure = true
        app.launch()
        app.tabBars.buttons[tab].firstMatch.tap()
    }

    func testControls() {
        open("Controls")
        say(text("count 0 is on"), "controls")
        shot("1-controls")
        app.buttons["one"].firstMatch.tap()
        say(text("count 10 "), "one of the two buttons in a row is pressed")
        app.buttons["two"].firstMatch.tap()
        say(text("count 110 "), "and then the other")
        app.switches.element(boundBy: app.switches.count - 1).coordinate(withNormalizedOffset: CGVector(dx: 0.9, dy: 0.5)).tap()
        say(text("count 110 is off"), "the switch in a view of its own flips")
        shot("2-controls-tapped")
        app.buttons["open Alien"].firstMatch.tap()
        say(text("detail Alien"), "the link opens")
    }

    func testCard() { open("Card"); say(text("Casablanca"), "card"); shot("3-card") }
    func testPlain() { open("Plain"); say(text("no line"), "plain"); shot("4-plain") }

    func testLinks() {
        open("Links")
        say(text("Casablanca"), "links")
        shot("5-links")
        app.staticTexts["Brazil"].firstMatch.tap()
        say(text("detail Brazil"), "a row opens its screen")
    }
}
