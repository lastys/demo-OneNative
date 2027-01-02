import SwiftUI

struct ScreenBView: View {
    @State private var query = ""

    var body: some View {
        List { Text("Row one") }
            .searchable(text: $query)
            .navigationTitle("Search list")
    }
}
