import SwiftUI

struct SpinnerView: View {
    @Environment(\.displayScale) private var displayScale

    @State private var animationStart = Date()
    var parityElapsed: TimeInterval? = nil

    init(parityElapsed: TimeInterval? = nil) {
        self.parityElapsed = parityElapsed
    }

    var body: some View {
        TimelineView(.animation) { timeline in
            let elapsed = parityElapsed ?? timeline.date.timeIntervalSince(animationStart)
            let raw = elapsed / 2
            let fraction = raw - floor(raw)
            let eased: Double = fraction
            let angle: CGFloat = 0 + (360 - 0) * CGFloat(eased)
            Canvas { pointContext, pointSize in
                var context = pointContext
                context.scaleBy(x: 1 / displayScale, y: 1 / displayScale)
                let size = CGSize(width: pointSize.width * displayScale, height: pointSize.height * displayScale)
                do {
                    var context1 = context
                    context1.translateBy(x: size.width / 2, y: size.height / 2)
                    context1.rotate(by: .degrees(angle))
                    context1.translateBy(x: -(size.width / 2), y: -(size.height / 2))
                    context1.stroke(Path { path in
                        path.move(to: CGPoint(x: size.width / 2, y: 10))
                        path.addLine(to: CGPoint(x: size.width / 2, y: 45))
                    }, with: .color(Color(red: 0, green: 0, blue: 1)), lineWidth: 8)
                }
            }
        }
    }
}
