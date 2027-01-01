import Foundation

import SwiftUI

struct JetsnackBottomNavIndicator: View {
    var strokeWidth: CGFloat = 2
    var color: Color = JetsnackTheme.colors.iconInteractive
    var shape: Shape = BottomNavIndicatorShape

    var body: some View {
        Spacer()
            // declined (no iOS form): `.then(`
            // .then(BottomNavigationItemPadding)
            // .frame(maxWidth: .infinity, maxHeight: .infinity)
            // .border(color, width: strokeWidth)
    }
}

import SwiftUI

struct JetsnackBottomNavLayout<Content: View, Content2: View>: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val selectionFractions = remember(itemCount) {
    //         List(itemCount) { i ->
    //             Animatable(if (i == selectedIndex) 1f else 0f)
    //         }
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `selectionFractions` are at least declared; replace its type and add the real logic manually.
    var selectionFractions: Any?
    @StateObject private var indicatorIndex = Animatable(0)
    var selectedIndex: Int
    var itemCount: Int
    var animSpec: AnimationSpec<Float>
    @ViewBuilder var indicator: () -> Content
    @ViewBuilder var content: () -> Content2

    var body: some View {
        let targetIndicatorIndex = Float(selectedIndex)
        VStack {
            ForEach(Array(selectionFractions.enumerated()), id: \.offset) { (index, selectionFraction) in
                let target = index == selectedIndex ? 1 : 0
                Color.clear.frame(width: 0, height: 0)
                    .task(id: target) {
                do {
                        try await selectionFraction.animateTo(target, animSpec)
                    
                } catch {}
            }
            }
            VStack(alignment: .leading, spacing: 0) {
                content()
                ZStack(alignment: .topLeading) {}
                    .layoutId("indicator")
            }
                .frame(height: BottomNavHeight, alignment: .top)
        }
            .onChange(of: targetIndicatorIndex) {
                Task {
                try await indicatorIndex.animateTo(targetIndicatorIndex, animSpec)
            
                }
            }
    }
}

import SwiftUI

struct JetsnackBottomNavigationItem<Content: View, Content2: View>: View {
    @ViewBuilder var icon: () -> Content
    @ViewBuilder var text: () -> Content2
    var selected: Bool
    var onSelected: () -> ()
    var animSpec: AnimationSpec<Float>
    @State private var motionsEnd = Date.distantPast
    @State private var animationProgressMotion = OneNativeMotion(.spring(stiffness: 1500, damping: 77.46), threshold: 0.01)
    private var animationProgressTarget: CGFloat { selected ? 1 : 0 }

    var body: some View {
        TimelineView(.animation(minimumInterval: nil, paused: Date() >= motionsEnd)) { timeline in
            let now = Date()
            let animationProgress: CGFloat = CGFloat(animationProgressMotion.current(at: now, target: Double(animationProgressTarget)))
            JetsnackBottomNavItemLayout(text, icon: icon, animationProgress: animationProgress)
                .selectable(selected: selected, onClick: onSelected)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        }
        .onAppear {
            animationProgressMotion.seed(Double(animationProgressTarget))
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

import SwiftUI

struct JetsnackBottomNavItemLayout<Content: View, Content2: View>: View {
    @ViewBuilder var icon: () -> Content
    @ViewBuilder var text: () -> Content2

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topLeading) {}
                .layoutId("icon")
                .padding(.horizontal, TextIconSpacing)
            ZStack(alignment: .topLeading) {}
                .layoutId("text")
                .padding(.horizontal, TextIconSpacing)
                /* declined (no iOS form): .graphicsLayer({ alpha = animationProgress scaleX = scale scaleY = scale transformOrigin = BottomNavLabelTransformOrigin }) */
        }
    }
}

let BottomNavHeight: CGFloat = 56

let BottomNavIndicatorShape = RoundedCornerShape(percent: 50)

let BottomNavigationItemPadding = Modifier.padding(horizontal: 16, vertical: 8)

let TextIconSpacing: CGFloat = 2

