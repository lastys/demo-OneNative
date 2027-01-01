import SwiftUI

@main
struct JetchatApp: App {
    var body: some Scene {
        WindowGroup {
            JetchatAppView()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
    }
}