import SwiftUI

struct JetsnackSurfaceView<Content: View>: View {
    var shape: Shape
    var color: Color
    var contentColor: Color
    var border: BorderStroke? = nil
    var elevation: CGFloat = 0
    @ViewBuilder var content: () -> Content

    var body: some View {
        ZStack(alignment: .topLeading) {
            content()
        }
            .shadow(radius: elevation)
            .zIndex(elevation.value)
            // declined (no iOS form): `.then(`
            // .then(border != nil ? Modifier.border(border, shape) : Modifier)
            /* declined (no iOS form): .clip(shape) */
            .background(color: getBackgroundColorForElevation(color, elevation), shape: shape)
    }
}
