import SwiftUI

struct ChatListView: View {
    let items: [Chat]
    var columns: Int = 1
    var horizontal: Bool = false
    var onSelect: (Chat) -> Void = { _ in }

    @ViewBuilder private func row(_ item: Chat) -> some View {
        if item.isSection {
            ItemSectionView(item: item)
        } else {
            ItemMessageView(item: item)
                .onTapGesture { onSelect(item) }
        }
    }

    var body: some View {
        if horizontal {
            ScrollView(.horizontal) {
                LazyHStack {
                    ForEach(Array(items.enumerated()), id: \.offset) { entry in
                        row(entry.element)
                    }
                }
            }
        } else if columns > 1 {
            ScrollView {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: columns)) {
                    ForEach(Array(items.enumerated()), id: \.offset) { entry in
                        row(entry.element)
                    }
                }
            }
        } else {
            List(Array(items.enumerated()), id: \.offset) { entry in
                row(entry.element)
            }
            .listStyle(.plain)
        }
    }
}
