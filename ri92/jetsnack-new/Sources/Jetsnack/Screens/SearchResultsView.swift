import SwiftUI

struct SearchResultsView: View {
    var searchResults: [Snack]
    var onSnackClick: (Int64, String) -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(OneNativeStrings.format("search_count", searchResults.count))
                .font(.title3)
                .foregroundColor(JetsnackTheme.colors.textPrimary)
                .padding(.horizontal, 24)
                .padding(.vertical, 4)
            List {
                Group {
                    itemsIndexed(searchResults, item: index, snack) {
                        SearchResult(snack: snack, onSnackClick: onSnackClick, showDivider: index != 0)
                    }
                }
                .listRowInsets(EdgeInsets())
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
        }
    }
}
