import Foundation

import SwiftUI

struct SnackCollectionList: View {
    var snackCollections: [SnackCollection]
    var filters: [Filter]
    var filtersVisible: Bool
    var onFiltersSelected: () -> ()
    var onSnackClick: (Int64, String) -> ()

    var body: some View {
        List {
            Group {
                Spacer()
                    // declined (no iOS form): `.windowInsetsTopHeight(`
                    // .windowInsetsTopHeight(WindowInsets.statusBars.append(WindowInsets(top: 56)))
                FilterBarView(filters: filters, onShowFilters: onFiltersSelected, filterScreenVisible: filtersVisible)
                itemsIndexed(snackCollections, item: index, snackCollection) {
                    if index > 0 {
                        JetsnackDividerView(thickness: 2)
                    }
                    SnackCollection(snackCollection: snackCollection, onSnackClick: onSnackClick, index: index)
                }
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .listStyle(.plain)
    }
}

