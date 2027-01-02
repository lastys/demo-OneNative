import SwiftUI

struct ScreenCView: View {
    @State private var query = ""

    var body: some View {
        PhaseView(hasRows: false)
            .searchable(text: $query)
            .navigationTitle("Search other file")
    }
}
