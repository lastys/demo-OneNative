import SwiftUI

struct RowsView: View {
    @State private var items = ["a", "b"]

    var body: some View {
        VStack {
            ForEach(items, id: \.self) {
                Text($0)
            }
            List(items, id: \.self) {
                Text($0)
            }
            List(items, id: \.self) { item in
                Text(item)
            }
        }
    }
}
