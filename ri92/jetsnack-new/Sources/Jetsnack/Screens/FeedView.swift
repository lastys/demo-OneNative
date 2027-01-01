import SwiftUI

struct FeedView: View {
    var onSnackClick: (Int64, String) -> ()

    var body: some View {
        let snackCollections = SnackRepo.getSnacks()
        let filters = SnackRepo.getFilters()
        FeedView(snackCollections, filters, onSnackClick, modifier)
    }
}
