import Foundation

import SwiftUI

struct Bubbles: View {
    var count: Int
    @State private var animationStart = Date()

    var body: some View {
        ZStack(alignment: .topLeading) {
            ForEach(0..<count, id: \.self) { index in
                TimelineView(.animation) { timeline in
                    let elapsed = timeline.date.timeIntervalSince(animationStart)
                    let yRaw: Double = elapsed / (Double(1000 + index * 500) / 1000)
                    let yFraction: Double = Int(floor(yRaw)) % 2 == 0 ? yRaw - floor(yRaw) : 1 - (yRaw - floor(yRaw))
                    let y: CGFloat = 0 + (1 - 0) * CGFloat(yFraction)
                    ZStack(alignment: .topLeading) {
                        ZStack(alignment: .topLeading) {}
                            .frame(width: 30, height: 30)
                            .background(Color(red: 255.0 / 255, green: 0.0 / 255, blue: 255.0 / 255))
                    }
                        .offset(x: CGFloat(index * 50), y: CGFloat(y * 130))
                }
            }
        }
            .frame(width: 160, height: 160)
    }
}

import SwiftUI

struct GrowingBar: View {
    var transition: OneNativeTransition<Bool>
    @State private var motionsEnd = Date.distantPast
    @State private var heightMotion = OneNativeMotion(.tween(duration: 1, delay: 0, easing: nil), threshold: 0.1)
    private var heightTarget: CGFloat { transition.targetState ? 140 : 20 }

    var body: some View {
        TimelineView(.animation(minimumInterval: nil, paused: Date() >= motionsEnd)) { timeline in
            let now = Date()
            let height: CGFloat = CGFloat(heightMotion.current(at: now, target: Double(heightTarget)))
            ZStack(alignment: .topLeading) {}
                .frame(width: 40)
                .frame(height: height)
                .background(Color(red: 255.0 / 255, green: 0.0 / 255, blue: 0.0 / 255))
        }
        .onAppear {
            heightMotion.seed(Double(heightTarget))
        }
        .onChange(of: heightTarget) { target in
            heightMotion.retarget(to: Double(target), at: Date())
            motionsEnd = max(motionsEnd, heightMotion.end)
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

import SwiftUI

struct ScalingBox: View {
    @StateObject private var scale = Animatable(1)
    var started: Bool

    var body: some View {
        VStack {
            ZStack(alignment: .center) {
                ZStack(alignment: .topLeading) {
                    ZStack(alignment: .topLeading) {}
                        .frame(width: 40, height: 40)
                        .background(Color(red: 0.0 / 255, green: 192.0 / 255, blue: 0.0 / 255))
                }
                    .scaleEffect(scale.value)
            }
                .frame(width: 160, height: 160)
        }
            .onChange(of: started) {
                Task {
                if (started) {
            try await scale.animateTo(3, tween(durationMillis: 1000, easing: LinearEasing))
        }
            
                }
            }
    }
}

import SwiftUI

struct SpinningBar: View {
    @State private var animationStart = Date()

    var body: some View {
        TimelineView(.animation) { timeline in
            let elapsed = timeline.date.timeIntervalSince(animationStart)
            let angleRaw: Double = elapsed / (Double(2000) / 1000)
            let angleFraction: Double = angleRaw - floor(angleRaw)
            let angle: CGFloat = CGFloat(oneNativeKeyframes(angleFraction * (Double(2000) / 1000) * 1000, [(time: 0, value: Double(0), easing: nil), (time: Double(500), value: Double(90), easing: { $0 }), (time: Double(1500), value: Double(135), easing: { $0 }), (time: Double(2000), value: Double(180), easing: nil)]))
            ZStack(alignment: .center) {
                ZStack(alignment: .topLeading) {
                    ZStack(alignment: .topLeading) {}
                        .frame(width: 120)
                        .frame(height: 20)
                        .background(Color(red: 0.0 / 255, green: 0.0 / 255, blue: 255.0 / 255))
                }
                    .rotationEffect(.degrees(angle))
            }
                .frame(width: 160, height: 160)
        }
    }

    /// remaining-issues 28: Compose's CubicBezierEasing, for an infinite animation's easing (y at x; x solved by bisection).
    private func oneNativeCubicBezier(_ x: Double, _ x1: Double, _ y1: Double, _ x2: Double, _ y2: Double) -> Double {
        func curve(_ t: Double, _ a: Double, _ b: Double) -> Double {
            let u = 1 - t
            return 3 * u * u * t * a + 3 * u * t * t * b + t * t * t
        }
        var low = 0.0
        var high = 1.0
        for _ in 0..<32 {
            let mid = (low + high) / 2
            if curve(mid, x1, x2) < x { low = mid } else { high = mid }
        }
        return curve((low + high) / 2, y1, y2)
    }

    /// remaining-issues 53: Compose's keyframes (the easing of a keyframe applies from it to the next one).
    private func oneNativeKeyframes(_ time: Double, _ frames: [(time: Double, value: Double, easing: ((Double) -> Double)?)]) -> Double {
        guard let first = frames.first else { return 0 }
        if time <= first.time { return first.value }
        for index in 1..<frames.count where time <= frames[index].time {
            let from = frames[index - 1]
            let to = frames[index]
            let span = to.time - from.time
            let fraction = span <= 0 ? 1 : (time - from.time) / span
            return from.value + (to.value - from.value) * (from.easing?(fraction) ?? fraction)
        }
        return frames[frames.count - 1].value
    }
}

