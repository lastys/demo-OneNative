import SwiftUI

struct FeedWithSnackCollectionsView: View {
    @State private var filtersVisible = false
    var snackCollections: [SnackCollection]
    var filters: [Filter]
    var onSnackClick: (Int64, String) -> ()

    var body: some View {
        JetsnackSurface {
            SharedTransitionLayout {
                ZStack(alignment: .topLeading) {
                    SnackCollectionList(snackCollections: snackCollections, filters: filters, filtersVisible: filtersVisible, onFiltersSelected: {
                        filtersVisible = true
                    }, onSnackClick: onSnackClick)
                    DestinationBarView()
                    AnimatedVisibility(filtersVisible, enter: fadeIn(), exit: fadeOut()) {
                        FilterScreenView() {
                            filtersVisible = false
                        }
                    }
                }
            }
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
