import SwiftUI

struct PlainView: View {
    let phase: Phase

    var body: some View {
        switch phase {
        case .loading:
            Text("Loading")
        case .rows:
            Text("Two rows")
            List {
                Text("Row one")
                Text("Row two")
            }
        case .failed:
            FailedView()
        }
    }
}
