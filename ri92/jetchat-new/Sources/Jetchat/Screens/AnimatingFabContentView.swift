import SwiftUI

struct AnimatingFabContentView<Content: View, Content2: View>: View {
    @ViewBuilder var icon: () -> Content
    @ViewBuilder var text: () -> Content2
    var extended: Bool = true

    var body: some View {
        let currentState = extended ? ExpandableFabStates.Extended : ExpandableFabStates.Collapsed
        let textOpacity: CGFloat = currentState == ExpandableFabStates.Collapsed ? 0 : 1
        let fabWidthFactor: CGFloat = currentState == ExpandableFabStates.Collapsed ? 0 : 1
        IconAndTextRow(icon: icon, text: text, opacityProgress: { textOpacity }, widthProgress: { fabWidthFactor })
    }
}
