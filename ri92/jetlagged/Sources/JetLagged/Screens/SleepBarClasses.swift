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
                .frame(maxWidth: .infinity)
                .frame(height: height)
                .drawWithCache { cache in
                    let sleepGradientBarColorStopsValue: [(CGFloat, Color)] = sleepGradientBarColorStops()
                    let textMeasurer: TextMeasurer = TextMeasurer()
                    let width: CGFloat = cache.canvasSize.width
                    let cornerRadiusStartPx: CGFloat = cache.toPx(2)
                    let collapsedCornerRadiusPx: CGFloat = cache.toPx(10)
                    let animatedCornerRadius = CornerRadius(x: lerp(cornerRadiusStartPx, collapsedCornerRadiusPx, (1 - animationProgress)))
                    let lineThicknessPx: CGFloat = cache.toPx(lineThickness)
                    let roundedRectPath = DrawPath()
                    roundedRectPath.addRoundRect(roundRect: RoundRect(rect: Rect(offset: Offset(x: 0.0, y: -lineThicknessPx / 2.0), size: Size(width: cache.canvasSize.width + lineThicknessPx * 2, height: cache.canvasSize.height + lineThicknessPx)), cornerRadius: animatedCornerRadius))
                    let roundedCornerStroke = DrawStyle.stroke(width: lineThicknessPx, cap: StrokeCap.Round, join: StrokeJoin.Round, pathEffect: PathEffect.cornerPathEffect(radius: cornerRadiusStartPx * animationProgress))
                    let barHeightPx: CGFloat = cache.toPx(barHeight)
                    let sleepGraphPath = generateSleepPath(cache.canvasSize, sleepData, width, barHeightPx, animationProgress, cache.toPx(lineThickness) / 2.0)
                    let gradientBrush = Brush.verticalGradient(colorStops: sleepGradientBarColorStopsValue, startY: 0.0, endY: CGFloat(SleepType.allCases.count) * barHeightPx)
                    let textResult = textMeasurer.measure(text: AnnotatedString(sleepData.sleepScoreEmoji))
                    return cache.onDrawBehind { scope in
                        scope.drawSleepBar(roundedRectPath, sleepGraphPath, gradientBrush, roundedCornerStroke, animationProgress, textResult, cornerRadiusStartPx)
                    }
                }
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
func generateSleepPath(_ canvasSize: Size, _ sleepData: SleepDayData, _ width: CGFloat, _ barHeightPx: CGFloat, _ heightAnimation: CGFloat, _ lineThicknessPx: CGFloat) -> DrawPath {
    let path = DrawPath()
    var previousPeriod: SleepPeriod? = nil
    path.moveTo(x: 0.0, y: 0.0)
    for period in sleepData.sleepPeriods {
        let percentageOfTotal: Float = sleepData.fractionOfTotalTime(sleepPeriod: period)
        let periodWidth: CGFloat = CGFloat(percentageOfTotal) * width
        let startOffsetPercentage: CGFloat = CGFloat(sleepData.minutesAfterSleepStart(sleepPeriod: period)) / CGFloat(sleepData.totalTimeInBed.toMinutes())
        let halfBarHeight: CGFloat = canvasSize.height / CGFloat(SleepType.allCases.count) / 2.0
        let offset: CGFloat = previousPeriod == nil ? 0.0 : halfBarHeight
        let offsetY: CGFloat = lerp(0.0, CGFloat(period.type.heightSleepType()) * canvasSize.height, heightAnimation)
        if let previousPeriod = previousPeriod {
            path.lineTo(x: startOffsetPercentage * width + lineThicknessPx, y: offsetY + offset)
        }
        path.addRect(rect: Rect(offset: Offset(x: startOffsetPercentage * width + lineThicknessPx, y: offsetY), size: { var copy = $0; copy.width = $1; copy.height = $2; return copy }(canvasSize, periodWidth, barHeightPx)))
        path.moveTo(x: startOffsetPercentage * width + periodWidth + lineThicknessPx, y: offsetY + halfBarHeight)
        previousPeriod = period
    }
    return path
}

// from global.sleepGradientBarColorStops
func sleepGradientBarColorStops() -> [(CGFloat, Color)] {
    return SleepType.allCases.map { (item: SleepType) -> (CGFloat, Color) in
        ({ () -> CGFloat in
            switch item {
            case SleepType.Awake:
                return 0.0
            case SleepType.REM:
                return 0.33
            case SleepType.Light:
                return 0.66
            case SleepType.Deep:
                return 1.0
            }
        }(), colorForSleepType(item))
    }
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
func colorForSleepType(_ sleepType: SleepType) -> Color {
    switch sleepType {
    case SleepType.Awake:
        return JetLaggedTheme.extraColors.sleepAwake
    case SleepType.REM:
        return JetLaggedTheme.extraColors.sleepRem
    case SleepType.Light:
        return JetLaggedTheme.extraColors.sleepLight
    case SleepType.Deep:
        return JetLaggedTheme.extraColors.sleepDeep
    }
}

