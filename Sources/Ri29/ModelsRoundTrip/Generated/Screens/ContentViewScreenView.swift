import SwiftUI

struct ContentViewScreenView: View {
    @State private var message = Message(title: "Hi")

    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            Text(message.title ?? "")
            Text(message.kind.rawValue)
        }
    }
}
