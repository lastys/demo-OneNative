import SwiftUI

struct ItemTagView: View {
    let item: Tag

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("\(item.label)")
                .font(.system(size: 18))
        }
            .padding(16)
    }
}
