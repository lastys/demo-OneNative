import SwiftUI

struct ScrollPositionView: View {
    @State private var position: Int?

    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(0..<50, id: \.self) { index in
                    Text("Row \(index)")
                        .id(index)
                }
            }
            .scrollTargetLayout()
        }
        .scrollPosition(id: $position)
        .overlay(alignment: .bottom) {
            Button("Top") {
                withAnimation {
                    position = 0
                }
            }
        }
    }
}
