import SwiftData
import SwiftUI

@main
struct FormsApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(\.managedObjectContext, Persistence.shared.container.viewContext)
        }
        .modelContainer(for: Trip.self)
    }
}
