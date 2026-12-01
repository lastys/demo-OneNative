import SwiftUI

struct PersonListView: View {
    let items: [Person]
    var columns: Int = 1
    var horizontal: Bool = false
    var onSelect: (Person) -> Void = { _ in }

    var body: some View {
        if horizontal {
            ScrollView(.horizontal) {
                LazyHStack {
                    ForEach(Array(items.enumerated()), id: \.offset) { entry in
                        ItemPersonView(item: entry.element)
                                        .onTapGesture { onSelect(entry.element) }
                    }
                }
            }
        } else if columns > 1 {
            ScrollView {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: columns)) {
                    ForEach(Array(items.enumerated()), id: \.offset) { entry in
                        ItemPersonView(item: entry.element)
                                        .onTapGesture { onSelect(entry.element) }
                    }
                }
            }
        } else {
            List(Array(items.enumerated()), id: \.offset) { entry in
                ItemPersonView(item: entry.element)
                                .onTapGesture { onSelect(entry.element) }
            }
            .listStyle(.plain)
        }
    }
}
