import SwiftUI

struct ScreenAView: View {
    @State private var query = ""

    var body: some View {
        VStack { Text("Nothing yet") }
            .searchable(text: $query)
            .navigationTitle("Search small")
    }
}
