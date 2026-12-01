import SwiftUI

struct ItemSectionView: View {
    let item: Chat

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("\(item.title)")
                .font(.system(size: 22))
                .bold()
        }
            .padding(12)
            .frame(maxWidth: .infinity)
    }
}
