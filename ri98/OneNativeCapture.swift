import SwiftUI

/// `-OneNativeScreen PushQRCodeViewControllerScreen` opens the QR code screen.
enum OneNativeCapture {
    static var requested: AnyView? {
        UserDefaults.standard.string(forKey: "OneNativeScreen") == "PushQRCodeViewControllerScreen" ? AnyView(PushQRCodeViewControllerScreenView(onBack: {})) : nil
    }
}
