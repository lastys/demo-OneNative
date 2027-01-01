import SwiftUI

struct EffectsView: View {
    @State private var on = false

    var body: some View {
        ScrollView {
            Text(on ? "1" : "0")
                .contentTransition(.numericText())
                .sensoryFeedback(.success, trigger: on)
                .containerRelativeFrame(.horizontal)
                .visualEffect { content, proxy in
                    content.offset(y: proxy.frame(in: .global).minY)
                }
                .scrollTransition { content, phase in
                    content.opacity(phase.isIdentity ? 1 : 0)
                }
                .privacySensitive()
                .hoverEffect()
            Button("Switch") {
                on.toggle()
            }
            .keyboardShortcut("s")
        }
    }
}
