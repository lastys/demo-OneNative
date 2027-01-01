import SwiftUI

struct DragDropView: View {
    @State private var items = ["a", "b"]
    @State private var dropped: [String] = []

    var body: some View {
        HStack {
            VStack {
                ForEach(items, id: \.self) {
                    Text($0).draggable($0)
                }
            }
            VStack {
                ForEach(dropped, id: \.self) {
                    Text($0)
                }
            }
            .dropDestination(for: String.self) { values, _ in
                dropped += values
                return true
            }
        }
    }
}
