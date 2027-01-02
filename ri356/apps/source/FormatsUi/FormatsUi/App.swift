import SwiftUI

@main
struct FormatsUiApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}

struct ContentView: View {
    @State private var level = 2.5
    @State private var shown = ""
    private var label: String { String(format: "%.2f km", level) }
    var body: some View {
        VStack {
            Text(String(format: "%.2f", level))
            Text("Level \(String(format: "%.1f", level))")
            Text(String(format: "%.3f", locale: .current, level))
            Text(String(format: NSLocalizedString("Price: %.2f", comment: ""), level))
            Text(String.localizedStringWithFormat(NSLocalizedString("Price: %.2f", comment: ""), level))
            Text(label)
            Text(shown)
        }
        .onAppear {
            for line in Report().lines() { print("ri356 \(line)") }
            shown = String(format: "done %.1f", level)
        }
    }
}
