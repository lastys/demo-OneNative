import SwiftUI

struct ContentView: View {
    @StateObject private var model = NamesModel()

    var body: some View {
        Text(model.sent)
            .task { await model.send() }
    }
}
