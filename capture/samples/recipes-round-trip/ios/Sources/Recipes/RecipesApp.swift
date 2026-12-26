import SwiftUI

@main
struct RecipesApp: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            RecipesViewScreenView()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        }
        }
    }
}