import SwiftUI

@main
struct AnimationsApp: App {
    var body: some Scene {
        WindowGroup {
            AnimationsScreenView()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
    }
}