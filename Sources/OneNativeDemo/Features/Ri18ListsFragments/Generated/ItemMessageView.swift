import SwiftUI

struct ItemMessageView: View {
    let item: Chat

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("\(item.sender)")
                .font(.system(size: 18))
            Text("\(item.preview)")
        }
            .padding(12)
            .frame(maxWidth: .infinity)
    }
}
