import SwiftUI

struct JetsnackCardView<Content: View>: View {
    var shape: Shape
    var color: Color
    var contentColor: Color
    var border: BorderStroke? = nil
    var elevation: CGFloat = 4
    @ViewBuilder var content: () -> Content

    var body: some View {
        JetsnackSurfaceView(shape: shape, color: color, contentColor: contentColor, border: border, elevation: elevation, content: content)
    }
}
