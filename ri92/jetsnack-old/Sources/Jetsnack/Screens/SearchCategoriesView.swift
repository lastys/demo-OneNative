import SwiftUI

struct SearchCategoriesView: View {
    var categories: [SearchCategoryCollection]

    var body: some View {
        VStack {
            List {
                Group {
                    itemsIndexed(categories, item: index, collection) {
                        SearchCategoryCollectionView(collection: collection, index: index)
                    }
                }
                .listRowInsets(EdgeInsets())
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
            Spacer()
                .frame(height: 8)
        }
    }
}
