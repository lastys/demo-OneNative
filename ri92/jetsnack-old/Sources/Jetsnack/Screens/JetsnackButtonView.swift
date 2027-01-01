import SwiftUI

struct JetsnackButtonView<Content: View>: View {
    var onClick: () -> ()
    var enabled: Bool = true
    var interactionSource: MutableInteractionSource
    var shape: Shape
    var border: BorderStroke? = nil
    var backgroundGradient: [Color]
    var disabledBackgroundGradient: [Color]
    var contentColor: Color
    var disabledContentColor: Color
    var contentPadding: EdgeInsets = ButtonDefaults.ContentPadding
    @ViewBuilder var content: () -> Content

    var body: some View {
        JetsnackSurfaceView(shape: shape, color: Color.clear, contentColor: enabled ? contentColor : disabledContentColor, border: border) {
            ProvideTextStyle(value: MaterialTheme.typography.labelLarge) {
                HStack(alignment: .center, spacing: 0) {}
                    .defaultMinSize(minWidth: ButtonDefaults.MinWidth, minHeight: ButtonDefaults.MinHeight)
                    /* declined (no iOS form): .indication(interactionSource, ripple()) */
                    .padding(contentPadding)
            }
        }
            .onTapGesture { if (enabled) { onClick() } }
            .accessibilityAddTraits(.isButton)
            .background(Brush.horizontalGradient(
                    colors: (enabled ? backgroundGradient : disabledBackgroundGradient),
                ))
            /* declined (no iOS form): .clip(shape) */
    }
}
