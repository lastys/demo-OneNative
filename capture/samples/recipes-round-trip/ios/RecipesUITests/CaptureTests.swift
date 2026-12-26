import XCTest

/// Ticket 18: one launch per screen; writes `<screen>.png` and `<screen>.tree.json` into `ONENATIVE_ARTIFACTS`
/// (pass it to xcodebuild as `TEST_RUNNER_ONENATIVE_ARTIFACTS`).
final class RecipesCaptureTests: XCTestCase {
    private let screens: [String] = [
        "BoxesViewScreen",
        "RecipesViewScreen",
        "ShopViewScreen"
    ]

    override func setUp() {
        continueAfterFailure = true
    }

    func testCaptureEveryScreen() throws {
        let directory = ProcessInfo.processInfo.environment["ONENATIVE_ARTIFACTS"] ?? NSTemporaryDirectory()
        try FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
        for name in screens {
            // One broken screen must not stop the rest: record the failure and go on.
            do {
                let app = XCUIApplication()
                app.launchArguments = ["-OneNativeScreen", name]
                app.launch()
                XCTAssertTrue(app.wait(for: .runningForeground, timeout: 15), "\(name) did not reach the foreground")
                Thread.sleep(forTimeInterval: 1.5)
                try XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "\(directory)/\(name).png"))
                let root = try app.snapshot()
                // The application element's label is the app's name, not screen content (Android's tree has no such node).
                var tree = Self.node(root, visible: root.frame)
                tree["text"] = ""
                let json = try JSONSerialization.data(withJSONObject: tree, options: [.prettyPrinted, .sortedKeys])
                try json.write(to: URL(fileURLWithPath: "\(directory)/\(name).tree.json"))
                app.terminate()
            } catch {
                XCTFail("\(name): \(error)")
            }
        }
    }

    /// Written by hand: taps through the app, with a picture after each step.
    func testTaps() throws {
        let directory = ProcessInfo.processInfo.environment["ONENATIVE_ARTIFACTS"] ?? NSTemporaryDirectory()
        try FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
        let app = XCUIApplication()
        func picture(_ name: String) throws {
            Thread.sleep(forTimeInterval: 1.5)
            try XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "\(directory)/\(name).png"))
        }
        func texts() -> [String] { app.staticTexts.allElementsBoundByIndex.map(\.label) }

        app.launch()
        XCTAssertTrue(app.staticTexts["3 recipes"].waitForExistence(timeout: 15), "the title: \(texts())")
        try picture("tap-1-start")
        let byTitle = texts().filter { ["Apple pie", "Bread", "Curry"].contains($0) }
        XCTAssertEqual(byTitle, ["Apple pie", "Bread", "Curry"])

        app.buttons["Sort"].firstMatch.tap()
        try picture("tap-2-sort")
        let price = app.buttons["Price"].firstMatch
        XCTAssertTrue(price.waitForExistence(timeout: 5), "the action sheet has no Price")
        if price.exists { price.tap() }
        try picture("tap-3-by-price")
        let byPrice = texts().filter { ["Apple pie", "Bread", "Curry"].contains($0) }
        XCTAssertEqual(byPrice, ["Bread", "Curry", "Apple pie"])

        app.staticTexts["Curry"].firstMatch.tap()
        try picture("tap-4-recipe")
        XCTAssertTrue(app.staticTexts["$8.25"].waitForExistence(timeout: 5), "the recipe's price: \(texts())")
        XCTAssertTrue(app.staticTexts["3 July 2024"].exists || app.staticTexts["July 3, 2024"].exists, "the recipe's date: \(texts())")

        app.navigationBars.buttons.firstMatch.tap()
        app.staticTexts["Boxes"].firstMatch.tap()
        try picture("tap-5-boxes")
        XCTAssertTrue(app.staticTexts["120 x 60"].waitForExistence(timeout: 5), "the boxes: \(texts())")

        app.navigationBars.buttons.firstMatch.tap()
        app.staticTexts["Shop"].firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Banana"].waitForExistence(timeout: 5), "the shop: \(texts())")
        try picture("tap-6-shop")
        let buy = app.buttons["Buy"].firstMatch
        XCTAssertTrue(buy.isHittable, "Buy is not on the screen")
        if buy.isHittable { buy.tap() }
        app.swipeUp()
        try picture("tap-7-shop-end")
        XCTAssertTrue(buy.isHittable, "Buy scrolled away")
    }

    // Not `.cell`: every row of a SwiftUI List is a cell, with a tap action or without one (remaining-issues 41); a row the user can tap
    // shows as a button, as a clickable row does in uiautomator.
    private static let tappableTypes: Set<XCUIElement.ElementType> = [
        .button, .link, .switch, .toggle, .textField, .secureTextField, .searchField, .slider, .stepper, .segmentedControl, .tab, .menuItem,
    ]

    /// The neutral tree: visible text, whether it can be tapped, and the children, in accessibility order. Like `uiautomator dump`,
    /// it keeps only what is on screen: a list's rows that are loaded but scrolled out of the window are left out.
    private static func node(_ snapshot: XCUIElementSnapshot, visible: CGRect) -> [String: Any] {
        let value = (snapshot.value as? String) ?? ""
        let text = snapshot.label.isEmpty ? value : snapshot.label
        // "type" (XCUIElement.ElementType's raw value) and "frame" (points) are for reading a capture; the parity gate ignores them.
        return [
            "text": text,
            "tappable": tappableTypes.contains(snapshot.elementType),
            "type": snapshot.elementType.rawValue,
            "frame": [snapshot.frame.minX, snapshot.frame.minY, snapshot.frame.width, snapshot.frame.height],
            "children": snapshot.children.filter { $0.frame.intersects(visible) }.map { node($0, visible: visible) },
        ]
    }
}
