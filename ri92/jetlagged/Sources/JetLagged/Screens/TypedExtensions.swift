import SwiftUI

extension DrawScope {
    func drawSleepBar(_ roundedRectPath: DrawPath, _ sleepGraphPath: DrawPath, _ gradientBrush: Brush, _ roundedCornerStroke: DrawStyle, _ animationProgress: CGFloat, _ textResult: TextLayoutResult, _ cornerRadiusStartPx: CGFloat) {
        self.clipPath(path: roundedRectPath) {
            self.drawPath(path: sleepGraphPath, brush: gradientBrush)
            self.drawPath(path: sleepGraphPath, brush: gradientBrush, style: roundedCornerStroke)
        }
        self.translate(left: -animationProgress * (textResult.extent.width + self.toPx(textPadding))) {
            self.drawText(textLayoutResult: textResult, topLeft: Offset(x: self.toPx(textPadding), y: cornerRadiusStartPx))
        }
    }
}

extension SleepType {
    func heightSleepType() -> Float {
        switch self {
        case SleepType.Awake:
            return 0.0
        case SleepType.REM:
            return 0.25
        case SleepType.Light:
            return 0.5
        case SleepType.Deep:
            return 0.75
        }
    }
}

extension View {
    func movingStripesBackground(stripeColor: Color, backgroundColor: Color) -> some View {
        self.simpleGradient()
    }

    func simpleGradient() -> some View {
        self.drawWithCache { cache in
            let gradientBrush = Brush.verticalGradient(colors: [Yellow, YellowVariant, White])
            return cache.onDrawBehind { scope in
                scope.drawRect(brush: gradientBrush, alpha: 1.0)
            }
        }
    }
}

let textPadding: CGFloat = 4
