import SwiftUI

struct ReplyProfileImageView: View {
    var drawableResource: String
    var description: String

    var body: some View {
        Image(drawableResource)
            .resizable()
            .scaledToFit()
            .accessibilityLabel(description)
            .frame(width: 40, height: 40)
            .clipShape(Circle())
    }
}
