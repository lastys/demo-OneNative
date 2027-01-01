import SwiftUI

struct Card: ViewModifier {
    let radius: CGFloat

    func body(content: Content) -> some View {
        content
            .padding()
            .background(Color.yellow)
            .clipShape(RoundedRectangle(cornerRadius: radius))
    }
}

struct PillStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .opacity(configuration.isPressed ? 0.5 : 1)
    }
}

struct CardView: View {
    @State private var taps = 0

    var body: some View {
        VStack {
            Text("Taps: \(taps)")
                .modifier(Card(radius: 8))
            Button("Tap") {
                taps += 1
            }
            .buttonStyle(PillStyle())
        }
    }
}
