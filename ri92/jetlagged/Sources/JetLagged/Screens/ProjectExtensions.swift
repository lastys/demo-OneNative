import Foundation
import RxSwift
import SwiftUI

extension DrawScope {
    func drawHighlight(_ highlightedWeek: Int, _ graphData: [HeartRateData], _ textMeasurer: TextMeasurer, _ labelTextStyle: MaterialTextStyle) {
        let amount = graphData[highlightedWeek].amount
        let minAmount = graphData.minBy { $0.amount }.amount
        let range = graphData.maxBy { $0.amount }.amount - minAmount
        let percentageHeight = (Float(amount - minAmount) / Float(range))
        let pointY = size.height - (size.height * percentageHeight)
        // draw vertical line on week
        let x = highlightedWeek * (size.width / (graphData.count - 1))
        drawLine(
                HighlightColor,
                start: Offset(x, 0),
                end: Offset(x, size.height),
                strokeWidth: 2.toPx(),
                pathEffect: PathEffect.dashPathEffect(floatArrayOf(10, 10)),
            )
        // draw hit circle on graph
        drawCircle(
                Color(red: 0, green: 1, blue: 0),
                radius: 4.toPx(),
                center: Offset(x, pointY),
            )
        // draw info box
        let textLayoutResult = textMeasurer.measure("\(amount)", style: labelTextStyle)
        let highlightContainerSize = (textLayoutResult.count).toIntRect().inflate(4.roundToPx()).count
        let boxTopLeft = (x - (highlightContainerSize.width / 2))
        .coerceIn(0, size.width - highlightContainerSize.width)
        drawRoundRect(
                Color.white,
                topLeft: Offset(boxTopLeft, 0),
                size: highlightContainerSize.toSize(),
                cornerRadius: CornerRadius(8.toPx()),
            )
        drawText(
                textLayoutResult,
                color: Color.black,
                topLeft: Offset(boxTopLeft + 4.toPx(), 4.toPx()),
            )
    }
    func drawSleepBar(_ roundedRectPath: Path, _ sleepGraphPath: Path, _ gradientBrush: Brush, _ roundedCornerStroke: Stroke, _ animationProgress: Float, _ textResult: TextLayoutResult, _ cornerRadiusStartPx: Float) {
        clipPath(roundedRectPath) {
                drawPath(sleepGraphPath, brush: gradientBrush)
                drawPath(
                    sleepGraphPath,
                    style: roundedCornerStroke,
                    brush: gradientBrush,
                )
            }
        translate(left: -animationProgress * (textResult.count.width + textPadding.toPx())) {
                drawText(
                    textResult,
                    topLeft: Offset(textPadding.toPx(), cornerRadiusStartPx),
                )
            }
    }
}

extension SleepType {
    func heightSleepType() -> Float {
        switch self {
        case SleepType.Awake:
            return 0
        case SleepType.REM:
            return 0.25
        case SleepType.Light:
            return 0.5
        case SleepType.Deep:
            return 0.75
        }
    }
}
