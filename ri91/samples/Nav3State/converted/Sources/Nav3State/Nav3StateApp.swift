import SwiftUI

@main
struct Nav3StateApp: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            NewsAppView()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        }
        }
    }
}