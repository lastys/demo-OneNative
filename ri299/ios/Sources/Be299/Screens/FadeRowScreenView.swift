import SwiftUI

struct FadeRowScreenView: View {
    var level: Double
    var size: Float
    var angle: Double = 0.0

    var body: some View {
        Text("fade")
            .rotationEffect(.degrees(angle))
            .scaleEffect(CGFloat(size))
            .opacity(level)
    }
}
