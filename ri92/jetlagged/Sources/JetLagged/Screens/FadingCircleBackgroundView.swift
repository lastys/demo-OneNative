import SwiftUI

struct FadingCircleBackgroundView: View {
    @StateObject private var alphaAnimation = Animatable(0.5)
    var bubbleSize: CGFloat
    var color: Color

    var body: some View {
        VStack {
            ZStack(alignment: .topLeading) {}
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .drawWithCache { cache in
                    let bubbleSizePx: CGFloat = cache.toPx(bubbleSize)
                    let paddingPx: CGFloat = cache.toPx(8)
                    let numberCols: CGFloat = cache.canvasSize.width / bubbleSizePx
                    let numberRows: CGFloat = cache.canvasSize.height / bubbleSizePx
                    return cache.onDrawBehind { scope in
                        for row in stride(from: 0, to: ceil(numberRows).truncatedToInt(), by: 1) {
                            for col in stride(from: 0, to: ceil(numberCols).truncatedToInt(), by: 1) {
                                let offset: CGFloat = row.flooredMod(2) == 0 ? (bubbleSizePx + paddingPx) / 2.0 : 0.0
                                scope.drawCircle(color: color.withAlpha(color.alpha * (CGFloat(row) / numberRows * alphaAnimation.value)), radius: bubbleSizePx / 2.0, center: Offset(x: (bubbleSizePx + paddingPx) * CGFloat(col) + offset, y: (bubbleSizePx + paddingPx) * CGFloat(row)))
                            }
                        }
                    }
                }
        }
            .task {
                do {
                try await alphaAnimation.animateTo(
            1,
            animationSpec: infiniteRepeatable(
                animation: tween(2000, easing: EaseInOut),
                repeatMode: RepeatMode.Reverse,
            ),
        )
            
                } catch {}
            }
    }
}
