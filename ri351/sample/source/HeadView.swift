import SwiftUI

struct HeadView: View {
    let phase: Phase

    var body: some View {
        VStack {
            Text("The head")
            switch phase {
            case .loading:
                Text("Loading")
            case .rows:
                RowsView()
            case .failed:
                FailedView()
            }
        }
        .navigationTitle("Head")
    }
}
