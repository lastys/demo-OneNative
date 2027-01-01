import Foundation

import SwiftUI

struct FilterChip: View {
    // ONENATIVE-REVIEW (confidence: low): Local delegate `val pressed by interactionSource.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
    var pressed: Bool = false
    var filter: Filter
    var shape: Shape = MaterialTheme.shapes.small
    private var backgroundColor: Color { selected ? JetsnackTheme.colors.brandSecondary : JetsnackTheme.colors.uiBackground }
    private var textColor: Color { selected ? Color.black : JetsnackTheme.colors.textSecondary }

    var body: some View {
        JetsnackSurfaceView(shape: shape, color: backgroundColor, contentColor: textColor, elevation: 2) {
            ZStack(alignment: .topLeading) {
                Text(filter.name)
                    .font(.footnote)
                    .lineLimit(1)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 6)
            }
                .onTapGesture(perform: { setSelected(!selected) })
                .accessibilityAddTraits(.isButton)
                // declined (no iOS form): `.then(`
                // .then(backgroundPressed)
                // .then(border)
        }
        .animation(.interpolatingSpring(mass: 1, stiffness: 1500, damping: 77.46), value: backgroundColor)
        .animation(.interpolatingSpring(mass: 1, stiffness: 1500, damping: 77.46), value: textColor)
    }
}

