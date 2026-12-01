import SwiftUI

struct EasingView: View {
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
            let cycle = floor(raw)
            let fraction = Int(cycle) % 2 == 0 ? raw - cycle : 1 - (raw - cycle)
            let eased: Double = ((cos((fraction + 1) * Double.pi) / 2) + 0.5)
            let x: CGFloat = 20 + (300 - 20) * CGFloat(eased)
            Canvas { pointContext, pointSize in
                var context = pointContext
                context.scaleBy(x: 1 / displayScale, y: 1 / displayScale)
                let size = CGSize(width: pointSize.width * displayScale, height: pointSize.height * displayScale)
                context.fill(Path(ellipseIn: CGRect(x: (x) - (16), y: (size.height / 2) - (16), width: 2 * (16), height: 2 * (16))), with: .color(Color(red: 1, green: 0, blue: 0)))
            }
        }
    }
}
