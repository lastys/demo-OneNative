import SwiftUI

@main
struct TextsApp: App {
    var body: some Scene { WindowGroup { ComposeView() } }
}

struct ComposeView: View {
    @State private var draft = ""
    @State private var tags: [String] = ["one", "two"]

    var body: some View {
        VStack {
            TextField("Message", text: $draft)
            Text("\(draft.count) of 20, \(tags.count) tags")
            Button("Send") { draft = String(draft.prefix(20)) }
                .disabled(draft.count > 20)
        }
    }
}
