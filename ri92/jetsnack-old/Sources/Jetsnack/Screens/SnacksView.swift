import SwiftUI

struct SnacksView: View {
    var snackCollectionId: Int64
    var snacks: [Snack]
    var onSnackClick: (Int64, String) -> ()

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 0) {
                ForEach(snacks, id: \.self) { snack in
                    SnackItem(snack: snack, snackCollectionId: snackCollectionId, onSnackClick: onSnackClick)
                }
            }
            .padding(.leading, 12)
            .padding(.trailing, 12)
        }
    }
}
