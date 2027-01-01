import SwiftUI

struct JetLaggedHeaderView: View {
    var onDrawerClicked: () -> ()

    var body: some View {
        ZStack(alignment: .topLeading) {
            HStack(alignment: .top, spacing: 0) {
                Button(action: onDrawerClicked) {
                    Image("ic_menu")
                        .renderingMode(.template)
                        .accessibilityLabel(OneNativeStrings.string("not_implemented"))
                }
                    .frame(width: 48, height: 48)
                    .contentShape(Rectangle())
                Text(OneNativeStrings.string("jetlagged_app_heading"))
                    .padding(.top, 8)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(TitleBarStyle)
            }
        }
            .frame(height: 150, alignment: .top)
    }
}
