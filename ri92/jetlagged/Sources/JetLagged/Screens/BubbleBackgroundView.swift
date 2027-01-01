import SwiftUI

struct BubbleBackgroundView: View {
    @StateObject private var bubblesKept = Remembered<[BackgroundBubbleData]>()
    var numberBubbles: Int
    var bubbleColor: Color
    @State private var animationStart = Date()

    var body: some View {
        let bubbles: [BackgroundBubbleData] = bubblesKept.value([numberBubbles]) { Array(stride(from: 0, to: numberBubbles, by: 1)).map { (_: Int) -> BackgroundBubbleData in BackgroundBubbleData(startPosition: Offset(x: CGFloat.random(in: 0..<1), y: CGFloat.random(in: 0..<1)), endPosition: Offset(x: CGFloat.random(in: 0..<1), y: CGFloat.random(in: 0..<1)), durationMillis: Int64.random(in: 3000..<10000), easingFunction: EaseInOut, radius: CGFloat.random(in: 0..<1) * 30 + 20) } }
        ZStack(alignment: .topLeading) {
            ForEach(bubbles, id: \.self) { bubble in
                TimelineView(.animation) { timeline in
                    let elapsed = timeline.date.timeIntervalSince(animationStart)
                    let xValueRaw: Double = elapsed / (Double(Int(bubble.durationMillis)) / 1000)
                    let xValueFraction: Double = Int(floor(xValueRaw)) % 2 == 0 ? xValueRaw - floor(xValueRaw) : 1 - (xValueRaw - floor(xValueRaw))
                    let xValue: CGFloat = CGFloat(bubble.startPosition.x) + (CGFloat(bubble.endPosition.x) - CGFloat(bubble.startPosition.x)) * CGFloat(bubble.easingFunction.transform(xValueFraction))
                    let yValueRaw: Double = elapsed / (Double(Int(bubble.durationMillis)) / 1000)
                    let yValueFraction: Double = Int(floor(yValueRaw)) % 2 == 0 ? yValueRaw - floor(yValueRaw) : 1 - (yValueRaw - floor(yValueRaw))
                    let yValue: CGFloat = CGFloat(bubble.startPosition.y) + (CGFloat(bubble.endPosition.y) - CGFloat(bubble.startPosition.y)) * CGFloat(bubble.easingFunction.transform(yValueFraction))
                    Canvas { context, size in
                        // drawCircle(
                        //                     bubbleColor,
                        //                     radius = bubble.radius.toPx(),
                        //                     center = Offset(xValue * size.width, yValue * size.height),
                        //                 )
                    }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
        }
    }
}
