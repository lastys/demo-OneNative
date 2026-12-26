import SwiftUI

struct BoxesViewScreenView: View {
    var body: some View {
        VStack(alignment: .center, spacing: 16) {
            Text("Leading, full width")
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.yellow)
            Text("Centred, full width")
                .frame(maxWidth: .infinity)
                .background(Color.yellow)
            Text("Trailing, full width")
                .frame(maxWidth: .infinity, alignment: .trailing)
                .background(Color.yellow)
            ZStack(alignment: .center) {
                Text("120 x 60")
            }
                .frame(width: (120), height: (60))
                .background(Color.brandGold)
            Text("Padding inside")
                .padding((20))
                .background(Color.brandGold)
            Text("Padding outside")
                .background(Color.brandGold)
                .padding((20))
            HStack(alignment: .center, spacing: 0) {
                Text("Left")
                Spacer()
                    .frame(maxWidth: .infinity)
                Text("Right")
            }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, (24))
        }
            .padding(16)
    }
}
