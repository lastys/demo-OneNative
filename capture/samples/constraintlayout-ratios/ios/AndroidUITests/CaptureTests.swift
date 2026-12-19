import XCTest

/// Ticket 18: one launch per screen; writes `<screen>.png` and `<screen>.tree.json` into `ONENATIVE_ARTIFACTS`
/// (pass it to xcodebuild as `TEST_RUNNER_ONENATIVE_ARTIFACTS`).
final class AndroidCaptureTests: XCTestCase {
    private let screens: [String] = [
        "ConstraintExample2",
        "ConstraintExample3",
        "ConstraintExample5",
        "ConstraintExampleX1",
        "ConstraintsetExampleMain",
        "RatioCases"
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
