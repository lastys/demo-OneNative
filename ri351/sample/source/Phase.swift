import SwiftUI

enum Phase {
    case loading, rows, failed
}

struct FailedView: View {
    var body: some View {
        VStack {
            Text("Something failed").font(.title)
            Text("Try it again later")
        }
    }
}

struct RowsView: View {
    var body: some View {
        List {
            Text("Row one")
            Text("Row two")
        }
    }
}
