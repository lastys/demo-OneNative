import SwiftUI

struct EmptyComingSoonView: View {
    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            Text(OneNativeStrings.string("empty_screen_title"))
                .padding(8)
                .font(.title3)
                .foregroundColor(Color.accentColor)
                .multilineTextAlignment(.center)
            Text(OneNativeStrings.string("empty_screen_subtitle"))
                .padding(.horizontal, 8)
                .font(.footnote)
                .foregroundColor(Color(.separator))
                .multilineTextAlignment(.center)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
