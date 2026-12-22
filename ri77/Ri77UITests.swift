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

    /// The end of a break, with the app in the background: the duration is set through the launch arguments (the app reads it from UserDefaults).
    /// Long enough for a slow simulator to be on the home screen by then: iOS shows nothing while the app is in front (it has no willPresent).
    func test2Notification() { endOfBreak("background", terminate: false) }

    /// The same with the app closed: the notification is the system's by then, and its button starts the app.
    func test3NotificationAppClosed() { endOfBreak("closed", terminate: true) }

    private func endOfBreak(_ name: String, terminate: Bool) {
        app.launchArguments = ["-Break", "45"]
        app.launch(); allowNotifications()
        tap("Break")
        XCUIDevice.shared.press(.home)
        if terminate { sleep(2); app.terminate() }
        print("ri77: \(name): app state \(app.state.rawValue)")
        let banner = springboard.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS 'Time for Break is up'")).firstMatch
        guard banner.waitForExistence(timeout: 70) else {
            print("ri77: \(name): no banner"); save("\(name)-no-banner", springboard)
            let top = springboard.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.0))
            top.press(forDuration: 0.1, thenDragTo: springboard.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.8)))
            sleep(2); save("\(name)-centre", springboard); return
        }
        print("ri77: \(name): banner")
        banner.press(forDuration: 1.5); sleep(1); save("\(name)-actions", springboard)
        let work = springboard.buttons["Start Work"].firstMatch
        guard work.waitForExistence(timeout: 5) else { print("ri77: \(name): no Start Work"); return }
        work.tap(); sleep(2); save("\(name)-after-home", springboard)
        app.activate(); sleep(1); save("\(name)-after-start-work")
    }
}
