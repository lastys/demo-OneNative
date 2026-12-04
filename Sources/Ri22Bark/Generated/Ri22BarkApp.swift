import SwiftUI

@main
struct Ri22BarkApp: App {
    var body: some Scene {
        WindowGroup {
            AddServerViewScreenView(navController: NavHostController()) // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
        }
    }
}