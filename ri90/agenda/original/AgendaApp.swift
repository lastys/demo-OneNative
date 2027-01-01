import SwiftUI

@main
struct AgendaApp: App {
    var body: some Scene { WindowGroup { AgendaView() } }
}

struct AgendaView: View {
    @StateObject private var model = AgendaModel()

    var body: some View {
        VStack {
            Text(model.title)
            Button("Next") { model.next() }
        }
    }
}
