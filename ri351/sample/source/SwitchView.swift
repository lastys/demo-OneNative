import SwiftUI

struct SwitchView: View {
    let phase: Phase

    var body: some View {
        content
            .navigationTitle("Switch")
    }

    @ViewBuilder private var content: some View {
        switch phase {
        case .loading:
            Text("Loading")
        case .rows:
            RowsView()
        case .failed:
            FailedView()
        }
    }
}
