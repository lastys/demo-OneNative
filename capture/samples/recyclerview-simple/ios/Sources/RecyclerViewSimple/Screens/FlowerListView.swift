import SwiftUI

struct FlowerListView: View {
    let items: [String]
    var columns: Int = 1
    var horizontal: Bool = false
    var onSelect: (String) -> Void = { _ in }

    var body: some View {
        if horizontal {
            ScrollView(.horizontal) {
                LazyHStack {
                    ForEach(Array(items.enumerated()), id: \.offset) { entry in
                        FlowerItemView(item: entry.element)
                    }
                }
            }
        } else if columns > 1 {
            ScrollView {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: columns)) {
                    ForEach(Array(items.enumerated()), id: \.offset) { entry in
                        FlowerItemView(item: entry.element)
                    }
                }
            }
        } else {
            List(Array(items.enumerated()), id: \.offset) { entry in
                FlowerItemView(item: entry.element)
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
            .environment(\.defaultMinListRowHeight, 0)
        }
    }
}
