import SwiftUI

struct ScreenMView: View {
    @State private var query = ""

    var body: some View {
        Text("Middle")
            .safeAreaInset(edge: .bottom) { Text("The bar").background(Color.green) }
            .searchable(text: $query)
            .navigationTitle("Search and bar")
    }
}
