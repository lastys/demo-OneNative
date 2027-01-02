import SwiftUI

struct TintedView: View {
    let phase: Phase

    var body: some View {
        content
            .padding()
            .background(Color.yellow)
            .navigationTitle("Tinted")
    }

    @ViewBuilder private var content: some View {
        switch phase {
        case .loading:
            Text("Loading")
        case .rows:
            ScrollView {
                Text("Row one")
                Text("Row two")
            }
        case .failed:
            FailedView()
        }
    }
}
