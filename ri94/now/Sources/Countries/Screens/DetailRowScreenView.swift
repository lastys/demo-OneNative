import SwiftUI

struct DetailRowScreenView: View {
    var leftLabel: String
    var rightLabel: String

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            Text(leftLabel)
                .font(.headline)
            Spacer()
                .frame(maxWidth: .infinity)
            Text(rightLabel)
                .font(.callout)
        }
            .frame(maxHeight: (40))
            .frame(maxWidth: .infinity, alignment: .leading)
            .wrapContentHeight(Alignment.CenterVertically, unbounded: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
    }
}
