import Foundation

import SwiftUI

struct DetailLegend: View {
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            ForEach(SleepType.allCases, id: \.self) { item in
                LegendItem(sleepType: item)
            }
        }
            .padding(.top, 8)
    }
}

import SwiftUI

struct SleepRoundedBar: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val textMeasurer = rememberTextMeasurer()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `textMeasurer` are at least declared; replace its type and add the real logic manually.
    var textMeasurer: Any?
    @State private var sleepGradientBarColorStops = sleepGradientBarColorStops()
    var sleepData: SleepDayData
    var transition: OneNativeTransition<Bool>
    @State private var motionsEnd = Date.distantPast
    @State private var heightMotion = OneNativeMotion(.spring(stiffness: 200, damping: 21.213), threshold: 0.1)
    private var heightTarget: CGFloat { transition.targetState ? 100 : 24 }
    @State private var animationProgressMotion = OneNativeMotion(.spring(stiffness: 200, damping: 21.213), threshold: 0.01)
    private var animationProgressTarget: CGFloat { transition.targetState ? 1 : 0 }

    var body: some View {
        TimelineView(.animation(minimumInterval: nil, paused: Date() >= motionsEnd)) { timeline in
            let now = Date()
            let height: CGFloat = CGFloat(heightMotion.current(at: now, target: Double(heightTarget)))
            let animationProgress: CGFloat = CGFloat(animationProgressMotion.current(at: now, target: Double(animationProgressTarget)))
            Spacer()
                .drawWithCache({ let width = self.count.width
                    let cornerRadiusStartPx = 2.toPx()
                    let collapsedCornerRadiusPx = 10.toPx()
                    let animatedCornerRadius = CornerRadius(
                        lerp(cornerRadiusStartPx, collapsedCornerRadiusPx, (1 - animationProgress)),
                    )

                    let lineThicknessPx = lineThickness.toPx()
                    let roundedRectPath = Path()
                    roundedRectPath.addRoundRect(
                        RoundRect(
                            rect: Rect(
                                Offset(x: 0, y: -lineThicknessPx / 2),
                                Size(
                                    self.count.width + lineThicknessPx * 2,
                                    self.count.height + lineThicknessPx,
                                ),
                            ),
                            cornerRadius: animatedCornerRadius,
                        ),
                    )
                    let roundedCornerStroke = Stroke(
                        lineThicknessPx,
                        cap: StrokeCap.Round,
                        join: StrokeJoin.Round,
                        pathEffect: PathEffect.cornerPathEffect(
                            cornerRadiusStartPx * animationProgress,
                        ),
                    )
                    let barHeightPx = barHeight.toPx()

                    let sleepGraphPath = generateSleepPath(
                        self.count,
                        sleepData, width, barHeightPx, animationProgress,
                        lineThickness.toPx() / 2,
                    )
                    let gradientBrush =
                        Brush.verticalGradient(
                            colorStops: sleepGradientBarColorStops.toTypedArray(),
                            startY: 0,
                            endY: SleepType.allCases.count * barHeightPx,
                        )
                    let textResult = textMeasurer.measure(AnnotatedString(sleepData.sleepScoreEmoji))

                    onDrawBehind {
                        drawSleepBar(
                            roundedRectPath,
                            sleepGraphPath,
                            gradientBrush,
                            roundedCornerStroke,
                            animationProgress,
                            textResult,
                            cornerRadiusStartPx,
                        )
                    }
                 })
                .frame(maxWidth: .infinity)
                .frame(height: height)
        }
        .onAppear {
            heightMotion.seed(Double(heightTarget))
            animationProgressMotion.seed(Double(animationProgressTarget))
        }
        .onChange(of: heightTarget) { target in
            heightMotion.retarget(to: Double(target), at: Date())
            motionsEnd = max(motionsEnd, heightMotion.end)
        }
        .onChange(of: animationProgressTarget) { target in
            animationProgressMotion.retarget(to: Double(target), at: Date())
            motionsEnd = max(motionsEnd, animationProgressMotion.end)
        }
        .task(id: motionsEnd) {
            // Pauses the timeline once every motion is settled: the body reads motionsEnd.
            let wait = motionsEnd.timeIntervalSinceNow
            guard wait > 0 else { return }
            try? await Task.sleep(nanoseconds: UInt64(wait * 1_000_000_000))
            if !Task.isCancelled { motionsEnd = .distantPast }
        }
    }

    /// remaining-issues 28: one Compose animated number, frame by frame. A change of its target starts the curve again from the current value and, for a spring, the
    /// current velocity, as Compose's Animatable does; `end` is when it is settled (a spring within Compose's visibility threshold).
    private struct OneNativeMotion {
        enum Curve {
            case spring(stiffness: Double, damping: Double)
            case tween(duration: Double, delay: Double, easing: (Double, Double, Double, Double)?)
        }

        let curve: Curve
        let threshold: Double
        private var from = 0.0
        private var to = 0.0
        private var velocity = 0.0
        private var start = Date.distantPast
        private var seeded = false
        private(set) var end = Date.distantPast

        init(_ curve: Curve, threshold: Double) {
            self.curve = curve
            self.threshold = threshold
        }

        /// The value at `date`; before the target first changes, the target itself.
        func current(at date: Date, target: Double) -> Double {
            seeded ? state(at: date).value : target
        }

        mutating func seed(_ value: Double) {
            guard !seeded else { return }
            from = value
            to = value
            seeded = true
        }

        mutating func retarget(to target: Double, at date: Date) {
            let current = seeded ? state(at: date) : (value: target, velocity: 0.0)
            from = current.value
            velocity = current.velocity
            to = target
            start = date
            seeded = true
            end = date.addingTimeInterval(settleTime())
        }

        func state(at date: Date) -> (value: Double, velocity: Double) {
            if date >= end { return (to, 0) }
            let t = max(0, date.timeIntervalSince(start))
            switch curve {
            case let .tween(duration, delay, easing):
                let p = min(1, max(0, (t - delay) / max(duration, 0.000_001)))
                let eased = easing.map { OneNativeMotion.ease(p, $0) } ?? p
                return (from + (to - from) * eased, 0)
            case let .spring(stiffness, damping):
                let s = OneNativeMotion.spring(x0: from - to, v0: velocity, stiffness: stiffness, damping: damping, t: t)
                return (to + s.x, s.v)
            }
        }

        /// Displacement and velocity of a mass-1 spring after `t` seconds: the closed form of each damping case, as Compose's SpringSimulation.
        static func spring(x0: Double, v0: Double, stiffness: Double, damping: Double, t: Double) -> (x: Double, v: Double) {
            let w0 = stiffness.squareRoot()
            let zeta = damping / (2 * w0)
            if zeta < 1 - 1e-9 {
                let wd = w0 * (1 - zeta * zeta).squareRoot()
                let b = (v0 + zeta * w0 * x0) / wd
                let decay = exp(-zeta * w0 * t)
                let c = cos(wd * t)
                let s = sin(wd * t)
                return (decay * (x0 * c + b * s), decay * ((b * wd - zeta * w0 * x0) * c - (x0 * wd + zeta * w0 * b) * s))
            } else if zeta <= 1 + 1e-9 {
                let decay = exp(-w0 * t)
                let b = v0 + w0 * x0
                return ((x0 + b * t) * decay, (b - w0 * (x0 + b * t)) * decay)
            } else {
                let root = (zeta * zeta - 1).squareRoot()
                let r1 = -w0 * (zeta - root)
                let r2 = -w0 * (zeta + root)
                let c2 = (v0 - r1 * x0) / (r2 - r1)
                let c1 = x0 - c2
                return (c1 * exp(r1 * t) + c2 * exp(r2 * t), c1 * r1 * exp(r1 * t) + c2 * r2 * exp(r2 * t))
            }
        }

        /// Compose's CubicBezierEasing: y at x, x solved by bisection.
        static func ease(_ x: Double, _ points: (Double, Double, Double, Double)) -> Double {
            func curve(_ t: Double, _ a: Double, _ b: Double) -> Double {
                let u = 1 - t
                return 3 * u * u * t * a + 3 * u * t * t * b + t * t * t
            }
            var low = 0.0
            var high = 1.0
            for _ in 0..<32 {
                let mid = (low + high) / 2
                if curve(mid, points.0, points.2) < x { low = mid } else { high = mid }
            }
            return curve((low + high) / 2, points.1, points.3)
        }

        /// When a tween is done, or a spring's displacement and velocity are both within the threshold (searched in steps of 1/240 s, up to 30 s).
        private func settleTime() -> TimeInterval {
            switch curve {
            case let .tween(duration, delay, _):
                return duration + delay
            case let .spring(stiffness, damping):
                var t = 0.0
                while t < 30 {
                    let s = OneNativeMotion.spring(x0: from - to, v0: velocity, stiffness: stiffness, damping: damping, t: t)
                    if abs(s.x) < threshold && abs(s.v) < threshold { return t }
                    t += 1.0 / 240
                }
                return 30
            }
        }
    }
}

// from global.generateSleepPath
// ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator does not recognize: `val offset = if (previousPeriod == null) { 0f } else { halfBarHeight }` (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
// val path = Path()
// 
//     var previousPeriod: SleepPeriod? = null
// 
//     path.moveTo(0f, 0f)
// 
//     sleepData.sleepPeriods.forEach { period ->
//         val percentageOfTotal = sleepData.fractionOfTotalTime(period)
//         val periodWidth = percentageOfTotal * width
//         val startOffsetPercentage = sleepData.minutesAfterSleepStart(period) /
//             sleepData.totalTimeInBed.toMinutes().toFloat()
//         val halfBarHeight = canvasSize.height / SleepType.entries.size / 2f
// 
//         val offset = if (previousPeriod == null) {
//             0f
//         } else {
//             halfBarHeight
//         }
// 
//         val offsetY = lerp(
//             0f,
//             period.type.heightSleepType() * canvasSize.height, heightAnimation,
//         )
//         // step 1 - draw a line from previous sleep period to current
//         if (previousPeriod != null) {
//             path.lineTo(
//                 x = startOffsetPercentage * width + lineThicknessPx,
//                 y = offsetY + offset,
//             )
//         }
// 
//         // step 2 - add the current sleep period as rectangle to path
//         path.addRect(
//             rect = Rect(
//                 offset = Offset(x = startOffsetPercentage * width + lineThicknessPx, y = offsetY),
//                 size = canvasSize.copy(width = periodWidth, height = barHeightPx),
//             ),
//         )
//         // step 3 - move to the middle of the current sleep period
//         path.moveTo(
//             x = startOffsetPercentage * width + periodWidth + lineThicknessPx,
//             y = offsetY + halfBarHeight,
//         )
// 
//         previousPeriod = period
//     }
//     return path
func generateSleepPath(_ canvasSize: Size, _ sleepData: SleepDayData, _ width: Float, _ barHeightPx: Float, _ heightAnimation: Float, _ lineThicknessPx: Float) -> Path {
    fatalError("TODO: port from Kotlin")
}

// from global.sleepGradientBarColorStops
// ONENATIVE-REVIEW (confidence: low): not translated — the expression uses a `when` expression. Original Kotlin:
// SleepType.entries.map {
//     Pair(
//         when (it) {
//             SleepType.Awake -> 0f
//             SleepType.REM -> 0.33f
//             SleepType.Light -> 0.66f
//             SleepType.Deep -> 1f
//         },
//         colorForSleepType(it),
//     )
// }
func sleepGradientBarColorStops() -> [(Float, Color)] {
    fatalError("TODO: port from Kotlin")
}

import SwiftUI

struct LegendItem: View {
    var sleepType: SleepType

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            ZStack(alignment: .topLeading) {}
                .frame(width: 10, height: 10)
                .background(colorForSleepType(sleepType))
                .clipShape(Circle())
            Text(OneNativeStrings.string(sleepType.title))
                .font(LegendHeadingStyle)
                .padding(.leading, 4)
        }
    }
}

let barHeight: CGFloat = 24

let lineThickness: CGFloat = 2

// from global.colorForSleepType
// ONENATIVE-REVIEW (confidence: low): not translated — the expression uses a `when` expression. Original Kotlin:
// when (sleepType) {
//     SleepType.Awake -> JetLaggedTheme.extraColors.sleepAwake
//     SleepType.REM -> JetLaggedTheme.extraColors.sleepRem
//     SleepType.Light -> JetLaggedTheme.extraColors.sleepLight
//     SleepType.Deep -> JetLaggedTheme.extraColors.sleepDeep
// }
func colorForSleepType(_ sleepType: SleepType) -> Color {
    fatalError("TODO: port from Kotlin")
}

