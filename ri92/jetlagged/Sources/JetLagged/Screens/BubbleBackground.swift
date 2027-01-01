import Foundation

struct BackgroundBubbleData: Hashable {
    var startPosition: Offset = Offset.Zero
    var endPosition: Offset = Offset.Zero
    var durationMillis: Int64 = 2000
    var easingFunction: Easing = EaseInOut
    var radius: CGFloat = 0
}

