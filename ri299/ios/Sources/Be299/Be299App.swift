import SwiftUI

@main
struct Be299App: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            TheAppRootViewScreenView()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        }
        }
    }
}