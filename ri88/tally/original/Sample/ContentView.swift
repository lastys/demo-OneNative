import SwiftUI

struct ContentView: View {
    @State private var tally = Tally()

    var body: some View {
        VStack {
            Text("Total: \(tally.total)")
            Button("Add") { tally.add("x") }
        }
    }
}
