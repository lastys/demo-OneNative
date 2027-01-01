import SwiftUI

@main
struct ShelfApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var shelf = Shelf()

    var body: some View {
        Text("Books: \(shelf.count)")
    }
}
