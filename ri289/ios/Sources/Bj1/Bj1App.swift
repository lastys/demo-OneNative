import SwiftUI

@main
struct Bj1App: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            HomeViewScreenView()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        }
        }
    }
}