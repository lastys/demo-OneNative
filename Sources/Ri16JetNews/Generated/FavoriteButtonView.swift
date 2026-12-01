import SwiftUI

struct FavoriteButtonView: View {
    var onClick: () -> ()

    var body: some View {
        Button(action: onClick) {
            Image("ic_thumb_up")
                .renderingMode(.template)
                .accessibilityLabel(OneNativeStrings.string("cd_add_to_favorites"))
        }
            .frame(width: 48, height: 48)
            .contentShape(Rectangle())
    }
}
