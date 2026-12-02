import SwiftUI

struct GlassViewView: View {
    var cornerRadius: CGFloat = 22
    var glassTintColor: Color? = nil
    var legacyBackgroundColor: Color? = nil
    // declined (no iOS form): `@Composable`
    // @Binding var content: @Composable BoxScope.() -> ()

    var body: some View {
        ZStack(alignment: .topLeading) {}
            .background(legacyBackgroundColor ?? BKColor.background.secondary.resolve())
    }
}
