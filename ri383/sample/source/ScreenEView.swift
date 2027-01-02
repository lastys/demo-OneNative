import SwiftUI

struct ScreenEView: View {
    @State private var query = ""

    var body: some View {
        Text("Nothing yet")
            .padding()
            .background(Color.yellow)
            .searchable(text: $query)
            .navigationTitle("Search tinted")
    }
}
