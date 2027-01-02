import CoreImage
import XCTest

/// Bark's QR code screen after Swift → Kotlin → Swift: it shows a code that reads as the address under it, and its two segments switch what it shows.
final class QRTests: XCTestCase {
    func testTheCode() throws {
        continueAfterFailure = true
        let app = XCUIApplication()
        app.launchArguments = ["-OneNativeScreen", "PushQRCodeViewControllerScreen"]
        app.launch()
        XCTAssertTrue(app.buttons["URL"].waitForExistence(timeout: 30), app.debugDescription)
        shot("qr-1-url")
        let address = app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH 'https://'")).firstMatch
        XCTAssertTrue(address.waitForExistence(timeout: 5), app.debugDescription)
        print("RI98 label: \(address.exists ? address.label : "none"); codes: \(codes())")
        XCTAssertEqual(codes(), address.exists ? [address.label] : ["?"])
        app.buttons["Key"].tap()
        Thread.sleep(forTimeInterval: 1)
        shot("qr-2-key")
        print("RI98 after Key: codes \(codes()), address shown \(address.exists)")
        XCTAssertFalse(address.exists, "the key is shown instead of the address")
        app.buttons["URL"].tap()
        XCTAssertTrue(address.waitForExistence(timeout: 5))
        XCTAssertEqual(codes(), address.exists ? [address.label] : ["?"])
    }

    private func codes() -> [String] {
        guard let image = CIImage(data: XCUIScreen.main.screenshot().pngRepresentation) else { return [] }
        let detector = CIDetector(ofType: CIDetectorTypeQRCode, context: nil, options: [CIDetectorAccuracy: CIDetectorAccuracyHigh])
        return (detector?.features(in: image) ?? []).compactMap { ($0 as? CIQRCodeFeature)?.messageString }
    }
}

func shot(_ name: String) {
    guard let folder = ProcessInfo.processInfo.environment["RI98_SHOTS"] else { return }
    try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: folder).appendingPathComponent(name + ".png"))
}
