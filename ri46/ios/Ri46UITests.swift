// ri-46 (OneNative remaining-issues 46, item 3): the original Bark on a simulator, for the screens the converted app is compared with.
// Added to Bark's project by ri46/ios/add-uitests.rb in CI; not Bark's code and not OneNative output.
// Writes <name>.png and <name>.tree.txt into $RI46_OUT (TEST_RUNNER_RI46_OUT).
import XCTest

final class Ri46UITests: XCTestCase {
    private var out: String { ProcessInfo.processInfo.environment["RI46_OUT"] ?? NSTemporaryDirectory() }
    private let app = XCUIApplication()

    override func setUp() {
        continueAfterFailure = true
        addUIInterruptionMonitor(withDescription: "system alerts") { alert in
            for title in ["Don’t Allow", "Don't Allow", "Not Now", "Cancel", "OK"] where alert.buttons[title].exists {
                alert.buttons[title].tap(); return true
            }
            return false
        }
    }

    private func save(_ name: String) {
        let shot = XCUIScreen.main.screenshot()
        try? shot.pngRepresentation.write(to: URL(fileURLWithPath: "\(out)/\(name).png"))
        try? app.debugDescription.write(toFile: "\(out)/\(name).tree.txt", atomically: true, encoding: .utf8)
        let attachment = XCTAttachment(screenshot: shot); attachment.name = name; attachment.lifetime = .keepAlways; add(attachment)
    }

    private func tapText(_ label: String, timeout: TimeInterval = 5) -> Bool {
        let element = app.descendants(matching: .any)[label].firstMatch
        guard element.waitForExistence(timeout: timeout) else { print("ri46: not found: \(label)"); return false }
        if !element.isHittable { app.swipeUp() }
        element.tap(); return true
    }

    private func tapTab(_ label: String) -> Bool {
        let tab = app.tabBars.buttons[label]
        if tab.waitForExistence(timeout: 2) { tab.tap(); return true }
        let cell = app.cells.containing(.staticText, identifier: label).firstMatch  // the iPad sidebar
        if cell.exists { cell.tap(); return true }
        return tapText(label)
    }

    /// Each screen starts from a fresh launch, so a sheet left open by the one before cannot cover it.
    private func relaunch() {
        app.terminate()
        app.launch()
        // the first launch on an iPad simulator can take a while to draw
        _ = app.staticTexts["Server List"].waitForExistence(timeout: 30) || app.staticTexts["Service"].waitForExistence(timeout: 5)
        sleep(2)
        app.tap()  // lets the interruption monitor answer a system alert, if one is up
    }

    func testScreens() {
        relaunch()
        save("home")
        app.swipeUp(); sleep(1); save("home-scrolled")

        relaunch()
        if tapText("Encryption Settings") {
            sleep(2); save("crypto")
            app.swipeUp(); sleep(1); save("crypto-scrolled")
        }
        relaunch()
        if tapTab("Message History") { sleep(2); save("history") }
        relaunch()
        if tapTab("Settings") {
            sleep(2); save("settings")
            // The one SVProgressHUD.show() of the app: a donation row starts a StoreKit purchase under the spinner.
            for _ in 0..<8 where !app.staticTexts["One-time donation"].isHittable { app.swipeUp() }
            save("settings-bottom")
            if tapText("One-time donation") {
                save("spinner")
                usleep(700_000); save("spinner-2")
                sleep(5); save("spinner-after")
            }
        }
        if UIDevice.current.userInterfaceIdiom == .pad {
            XCUIDevice.shared.orientation = .landscapeLeft; sleep(2)
            relaunch(); save("home-landscape")
        }
    }
}
