import SwiftUI

struct ScreenDView: View {
    @State private var query = ""

    var body: some View {
        PhaseView(hasRows: true)
            .searchable(text: $query)
            .navigationTitle("Search other rows")
    }
}
