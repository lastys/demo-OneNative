import SwiftUI

struct FlowersListView: View {
    let items: [Flower]
    var columns: Int = 1
    var horizontal: Bool = false
    var onSelect: (Flower) -> Void = { _ in }

    var body: some View {
        if horizontal {
            ScrollView(.horizontal) {
                LazyHStack {
                    HeaderItemView(count: items.count)
                    ForEach(Array(items.enumerated()), id: \.offset) { entry in
                        FlowerItemView(item: entry.element)
                                    .onTapGesture { onSelect(entry.element) }
                    }
                }
            }
        } else if columns > 1 {
            ScrollView {
                HeaderItemView(count: items.count)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: columns)) {
                    ForEach(Array(items.enumerated()), id: \.offset) { entry in
                        FlowerItemView(item: entry.element)
                                    .onTapGesture { onSelect(entry.element) }
                    }
                }
            }
        } else {
            List {
                HeaderItemView(count: items.count)
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                ForEach(Array(items.enumerated()), id: \.offset) { entry in
                    FlowerItemView(item: entry.element)
                            .onTapGesture { onSelect(entry.element) }
                        .listRowInsets(EdgeInsets())
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                }
            }
            .listStyle(.plain)
            .environment(\.defaultMinListRowHeight, 0)
        }
    }
}
