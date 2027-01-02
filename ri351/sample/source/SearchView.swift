import SwiftUI

struct SearchView: View {
    let phase: Phase
    @State private var query = ""

    var body: some View {
        content
            .searchable(text: $query)
            .navigationTitle("Search")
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
