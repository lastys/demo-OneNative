import SwiftUI

@main
struct BarkApp: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            CryptoSettingControllerScreenView(onBack: {}, navigate: { _ in }) // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
                        }
        }
    }
}