import SwiftUI

struct ContentView: View {
    @State private var message = Message(title: "Hi")

    var body: some View {
        VStack {
            Text(message.title ?? "")
            Text(message.kind.rawValue)
        }
    }
}
