import SwiftUI

@main
struct RecyclerViewSimpleApp: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            NavigationStack {
                            ActivityMainView() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
                        }
                        }
        }
    }
}