// ri-77 (OneNative remaining-issues 77): the original Tomate on a simulator, for the screens and the behaviour the converted app is compared with.
// Added to Tomate's project by ri77/add-uitests.rb in CI; not Tomate's code and not OneNative output.
// Writes <name>.png and <name>.tree.txt into $RI77_OUT (TEST_RUNNER_RI77_OUT).
import XCTest

final class Ri77UITests: XCTestCase {
    private var out: String { ProcessInfo.processInfo.environment["RI77_OUT"] ?? NSTemporaryDirectory() }
    private let app = XCUIApplication()
    private let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")

    private func save(_ name: String, _ of: XCUIApplication? = nil) {
        try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "\(out)/\(name).png"))
        try? (of ?? app).debugDescription.write(toFile: "\(out)/\(name).tree.txt", atomically: true, encoding: .utf8)
    }

    private func tap(_ label: String) {
        let button = app.buttons[label].firstMatch
        guard button.waitForExistence(timeout: 5) else { print("ri77: not found: \(label)"); return }
        button.tap(); sleep(1)
    }

    private func allowNotifications() {
        let allow = springboard.buttons["Allow"].firstMatch
        if allow.waitForExistence(timeout: 8) { save("permission", springboard); allow.tap(); sleep(1); print("ri77: allowed") } else { print("ri77: no permission prompt") }
    }

    func test1Screens() {
        app.launch(); allowNotifications()
        save("focus")
        tap("Settings"); save("settings"); tap("Done")
        tap("About"); save("about"); tap("Done")
        tap("Work"); save("work")
        tap("Work"); save("stop-alert")
        app.alerts.buttons["Stop"].tap(); sleep(1); save("stopped")
        tap("Break"); save("break")
    }

    /// The end of a break: the duration is set through the launch arguments (the app reads it from UserDefaults).
    func test2Notification() {
        app.launchArguments = ["-Break", "15"]
        app.launch(); allowNotifications()
        tap("Break"); save("break-15s")
        XCUIDevice.shared.press(.home)
        let banner = springboard.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS 'Time for Break is up'")).firstMatch
        guard banner.waitForExistence(timeout: 40) else {
            print("ri77: no banner"); save("no-banner", springboard)
            let top = springboard.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.0))
            top.press(forDuration: 0.1, thenDragTo: springboard.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.8)))
            sleep(2); save("notification-centre", springboard); return
        }
        save("notification", springboard)
        banner.press(forDuration: 1.5); sleep(1); save("notification-actions", springboard)
        let work = springboard.buttons["Start Work"].firstMatch
        guard work.waitForExistence(timeout: 5) else { print("ri77: no Start Work"); return }
        work.tap(); sleep(2); save("after-start-work-home", springboard)
        app.activate(); sleep(1); save("after-start-work")
    }
}
