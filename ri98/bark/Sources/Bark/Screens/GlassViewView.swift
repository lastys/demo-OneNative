import SwiftUI

struct GlassViewView<Content: View>: View {
    var cornerRadius: CGFloat = 22
    var glassTintColor: Color? = nil
    var legacyBackgroundColor: Color? = nil
    @ViewBuilder var content: () -> Content

    var body: some View {
        ZStack(alignment: .topLeading) {
            content()
        }
            .background(legacyBackgroundColor ?? Color(BKColor.background.secondary))
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(RoundedRectangle(cornerRadius: cornerRadius).stroke(Color(BKColor.home.legacyBorder), lineWidth: 0.5))
    }
}
