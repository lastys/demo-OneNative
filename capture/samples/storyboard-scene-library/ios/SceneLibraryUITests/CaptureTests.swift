import XCTest

/// ri-50: one launch per screen; writes `<screen>.png` and `<screen>.tree.json` into `ONENATIVE_ARTIFACTS` (xcodebuild's `TEST_RUNNER_ONENATIVE_ARTIFACTS`),
/// then follows the show segue: in the flow, taps "Open detail" and captures `FlowAfterTap`. The tree is the one of capture/samples/*/ios (ri-41).
final class SceneLibraryCaptureTests: XCTestCase {
    private let screens = ["Flow", "ListViewController", "DetailViewController", "AboutViewController", "BadgeView"]

    override func setUp() {
        continueAfterFailure = true
    }

    func testCaptureEveryScreen() throws {
        let directory = ProcessInfo.processInfo.environment["ONENATIVE_ARTIFACTS"] ?? NSTemporaryDirectory()
        try FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
        for name in screens {
            do {
                let app = launch(name)
                try capture(app, as: name, into: directory)
                app.terminate()
            } catch {
                XCTFail("\(name): \(error)")
            }
        }
        // The segue: tap the button that triggers it and capture where it leads.
        let app = launch("Flow")
        let button = app.buttons["Open detail"]
        XCTAssertTrue(button.waitForExistence(timeout: 10), "the flow shows no Open detail button")
        button.tap()
        XCTAssertTrue(app.staticTexts["Opened by a show segue"].waitForExistence(timeout: 10), "the show segue did not open the detail screen")
        Thread.sleep(forTimeInterval: 1.5)
        try capture(app, as: "FlowAfterTap", into: directory)
        app.terminate()
    }

    private func launch(_ name: String) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-OneNativeScreen", name]
        app.launch()
        XCTAssertTrue(app.wait(for: .runningForeground, timeout: 15), "\(name) did not reach the foreground")
        Thread.sleep(forTimeInterval: 1.5)
        return app
    }

    private func capture(_ app: XCUIApplication, as name: String, into directory: String) throws {
        try XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "\(directory)/\(name).png"))
        let root = try app.snapshot()
        var tree = Self.node(root, visible: root.frame)
        tree["text"] = ""
        let json = try JSONSerialization.data(withJSONObject: tree, options: [.prettyPrinted, .sortedKeys])
        try json.write(to: URL(fileURLWithPath: "\(directory)/\(name).tree.json"))
    }

    private static let tappableTypes: Set<XCUIElement.ElementType> = [
        .button, .link, .switch, .toggle, .textField, .secureTextField, .searchField, .slider, .stepper, .segmentedControl, .tab, .menuItem,
    ]

    private static func node(_ snapshot: XCUIElementSnapshot, visible: CGRect) -> [String: Any] {
        let value = (snapshot.value as? String) ?? ""
        let text = snapshot.label.isEmpty ? value : snapshot.label
        return [
            "text": text,
            "tappable": tappableTypes.contains(snapshot.elementType),
            "type": snapshot.elementType.rawValue,
            "frame": [snapshot.frame.minX, snapshot.frame.minY, snapshot.frame.width, snapshot.frame.height],
            "children": snapshot.children.filter { $0.frame.intersects(visible) }.map { node($0, visible: visible) },
        ]
    }
}
