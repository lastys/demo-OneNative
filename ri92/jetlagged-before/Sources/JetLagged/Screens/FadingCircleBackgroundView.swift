import SwiftUI

struct FadingCircleBackgroundView: View {
    @StateObject private var alphaAnimation = Animatable(0.5)
    var bubbleSize: CGFloat
    var color: Color

    var body: some View {
        VStack {
            ZStack(alignment: .topLeading) {}
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .drawWithCache({ let bubbleSizePx = bubbleSize.toPx()
                let paddingPx = 8.toPx()
                let numberCols = size.width / bubbleSizePx
                let numberRows = size.height / bubbleSizePx

                onDrawBehind {
                    repeat(ceil(numberRows).toInt()) { row in
                        repeat(ceil(numberCols).toInt()) { col in
                            let offset = if (row.mod(2) == 0)
                                (bubbleSizePx + paddingPx) / 2 else 0
                            drawCircle(
                                { var copy = $0; copy.alpha = $1; return copy }(color, color.alpha *
                                        ((row) / numberRows * alphaAnimation.value)),
                                radius: bubbleSizePx / 2,
                                center: Offset(
                                    (bubbleSizePx + paddingPx) * col + offset,
                                    (bubbleSizePx + paddingPx) * row,
                                ),
                            )
                        }
                    }
                }
             })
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
