import SwiftUI

struct AnimationsScreenView: View {
    @State private var expanded = false
    @State private var shown = false
    @State private var hot = false
    @State private var animationStart = Date()
    @State private var motionsEnd = Date.distantPast
    @State private var barWidthMotion = OneNativeMotion(.spring(stiffness: 1500, damping: 77.46), threshold: 0.1)
    private var barWidthTarget: CGFloat { expanded ? 300 : 60 }
    @State private var boxHeightMotion = OneNativeMotion(.spring(stiffness: 200, damping: 14.142), threshold: 0.1)
    private var boxHeightTarget: CGFloat { expanded ? 160 : 40 }
    @State private var slideMotion = OneNativeMotion(.tween(duration: 0.6, delay: 0.2, easing: (0.4, 0, 0.2, 1)), threshold: 0.1)
    private var slideTarget: CGFloat { shown ? 0 : 200 }
    private var tint: Color { hot ? Color.red : Color.blue }

    var body: some View {
        TimelineView(.animation) { timeline in
            let elapsed = timeline.date.timeIntervalSince(animationStart)
            let pulseRaw: Double = elapsed / 1
            let pulseFraction: Double = Int(floor(pulseRaw)) % 2 == 0 ? pulseRaw - floor(pulseRaw) : 1 - (pulseRaw - floor(pulseRaw))
            let pulse: CGFloat = 0.2 + (1 - 0.2) * CGFloat(pulseFraction)
            let now = Date()
            let barWidth: CGFloat = CGFloat(barWidthMotion.current(at: now, target: Double(barWidthTarget)))
            let boxHeight: CGFloat = CGFloat(boxHeightMotion.current(at: now, target: Double(boxHeightTarget)))
            let slide: CGFloat = CGFloat(slideMotion.current(at: now, target: Double(slideTarget)))
            VStack(alignment: .leading) {
                Text("1. Tap to expand")
                    .onTapGesture { expanded = !expanded  }
                    .padding(8)
                VStack {}
                    .frame(width: barWidth)
                    .frame(height: 24)
                    .background(Color.green)
                VStack {}
                    .frame(width: 80)
                    .frame(height: boxHeight)
                    .background(Color.cyan)
                Text("2. Tap to show / hide")
                    .onTapGesture { shown = !shown  }
                    .padding(8)
                if slide < 200 {
                    Text("Sliding in")
                        .background(Color.yellow)
                        .padding(8)
                        .offset(x: slide)
                }
                Text("3. Tap to heat")
                    .onTapGesture { hot = !hot  }
                    .padding(8)
                HStack {
                    VStack {}
                        .frame(width: 60, height: 60)
                        .background(tint)
                    VStack {
                        VStack {}
                            .frame(width: 60, height: 60)
                            .background(Color.black)
                    }
                        .opacity(pulse)
                }
            }
                .padding(16)
        }
        .animation(.timingCurve(0.4, 0, 0.2, 1, duration: 0.8), value: tint)
        .onAppear {
            barWidthMotion.seed(Double(barWidthTarget))
            boxHeightMotion.seed(Double(boxHeightTarget))
            slideMotion.seed(Double(slideTarget))
        }
        .onChange(of: barWidthTarget) { target in
            barWidthMotion.retarget(to: Double(target), at: Date())
            motionsEnd = max(motionsEnd, barWidthMotion.end)
        }
        .onChange(of: boxHeightTarget) { target in
            boxHeightMotion.retarget(to: Double(target), at: Date())
            motionsEnd = max(motionsEnd, boxHeightMotion.end)
        }
        .onChange(of: slideTarget) { target in
            slideMotion.retarget(to: Double(target), at: Date())
            motionsEnd = max(motionsEnd, slideMotion.end)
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
