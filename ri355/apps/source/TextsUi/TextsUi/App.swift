import SwiftUI

@main
struct TextsUiApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}

struct ContentView: View {
    @State private var shown = ""
    var body: some View {
        VStack {
            Text(shown)
            Text(String(decoding: Data("in a view".utf8), as: UTF8.self))
        }
        .onAppear {
            for line in Texts().report() { print("ri355 \(line)") }
            shown = "done"
        }
    }
}
