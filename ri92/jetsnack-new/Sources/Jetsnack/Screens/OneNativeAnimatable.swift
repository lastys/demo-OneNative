import SwiftUI

// Compose's `Animatable` in Swift (OneNative, remaining-issues 53).

/// Compose's `Easing`: the fraction of the time (0...1) to the fraction of the way (0...1).
struct Easing: Hashable {
    let transform: (Double) -> Double
    /// The four numbers of a curve; an easing of the app's own is equal to itself only.
    private let curve: [Double]
    private let own: UUID?

    init(_ transform: @escaping (Double) -> Double, curve: [Double]? = nil) {
        self.transform = transform
        self.curve = curve ?? []
        own = curve == nil ? UUID() : nil
    }

    static func == (a: Easing, b: Easing) -> Bool { a.curve == b.curve && a.own == b.own }

    func hash(into hasher: inout Hasher) {
        hasher.combine(curve)
        hasher.combine(own)
    }
}

func CubicBezierEasing(_ x1: Double, _ y1: Double, _ x2: Double, _ y2: Double) -> Easing {
    Easing({ fraction in
        if fraction <= 0 || fraction >= 1 { return fraction }
        func curve(_ t: Double, _ a: Double, _ b: Double) -> Double {
            let u = 1 - t
            return 3 * u * u * t * a + 3 * u * t * t * b + t * t * t
        }
        var low = 0.0
        var high = 1.0
        for _ in 0..<32 {
            let mid = (low + high) / 2
            if curve(mid, x1, x2) < fraction { low = mid } else { high = mid }
        }
        return curve((low + high) / 2, y1, y2)
    }, curve: [x1, y1, x2, y2])
}

let LinearEasing = Easing({ $0 }, curve: [0, 0, 1, 1])
let FastOutSlowInEasing = CubicBezierEasing(0.4, 0, 0.2, 1)
let LinearOutSlowInEasing = CubicBezierEasing(0, 0, 0.2, 1)
let FastOutLinearInEasing = CubicBezierEasing(0.4, 0, 1, 1)
let EaseIn = CubicBezierEasing(0.42, 0, 1, 1)
let EaseOut = CubicBezierEasing(0, 0, 0.58, 1)
let EaseInOut = CubicBezierEasing(0.42, 0, 0.58, 1)

enum RepeatMode {
    case Restart
    case Reverse
}

enum Spring {
    static let StiffnessHigh: Double = 10000
    static let StiffnessMedium: Double = 1500
    static let StiffnessMediumLow: Double = 400
    static let StiffnessLow: Double = 200
    static let StiffnessVeryLow: Double = 50
    static let DampingRatioNoBouncy: Double = 1
    static let DampingRatioLowBouncy: Double = 0.75
    static let DampingRatioMediumBouncy: Double = 0.5
    static let DampingRatioHighBouncy: Double = 0.2
}

/// Compose's `AnimationSpec`s.
indirect enum AnimationSpec {
    case timed(durationMillis: Double, delayMillis: Double, easing: Easing)
    case sprung(dampingRatio: Double, stiffness: Double)
    case repeating(animation: AnimationSpec, reverse: Bool)
    case snapped

    /// Compose's default: `spring()`.
    static var standard: AnimationSpec { .sprung(dampingRatio: Spring.DampingRatioNoBouncy, stiffness: Spring.StiffnessMedium) }
}

func tween(_ durationMillis: Double = 300, delayMillis: Double = 0, easing: Easing = FastOutSlowInEasing) -> AnimationSpec {
    .timed(durationMillis: durationMillis, delayMillis: delayMillis, easing: easing)
}

func tween(durationMillis: Double = 300, delayMillis: Double = 0, easing: Easing = FastOutSlowInEasing) -> AnimationSpec {
    .timed(durationMillis: durationMillis, delayMillis: delayMillis, easing: easing)
}

func spring(dampingRatio: Double = Spring.DampingRatioNoBouncy, stiffness: Double = Spring.StiffnessMedium) -> AnimationSpec {
    .sprung(dampingRatio: dampingRatio, stiffness: stiffness)
}

func snap() -> AnimationSpec { .snapped }

func infiniteRepeatable(animation: AnimationSpec, repeatMode: RepeatMode = .Restart) -> AnimationSpec {
    .repeating(animation: animation, reverse: repeatMode == .Reverse)
}

/// A number animated by `animateTo` calls: the views that read `value` follow it (hold it as a `@StateObject`).
final class Animatable: ObservableObject {
    @Published private(set) var value: CGFloat
    private var generation = 0

    init(_ initialValue: CGFloat) { value = initialValue }

    @MainActor func snapTo(_ targetValue: CGFloat) {
        generation += 1
        value = targetValue
    }

    @MainActor func stop() { generation += 1 }

    @MainActor func animateTo(_ targetValue: CGFloat, _ animationSpec: AnimationSpec = .standard, initialVelocity: CGFloat = 0) async throws {
        try await run(targetValue, animationSpec, initialVelocity)
    }

    @MainActor func animateTo(_ targetValue: CGFloat, animationSpec: AnimationSpec, initialVelocity: CGFloat = 0) async throws {
        try await run(targetValue, animationSpec, initialVelocity)
    }

    @MainActor func animateTo(targetValue: CGFloat, animationSpec: AnimationSpec = .standard, initialVelocity: CGFloat = 0) async throws {
        try await run(targetValue, animationSpec, initialVelocity)
    }

    @MainActor private func run(_ target: CGFloat, _ spec: AnimationSpec, _ velocity: CGFloat) async throws {
        generation += 1
        let mine = generation
        let start = value
        switch spec {
        case .snapped:
            value = target
        case .timed(let duration, let delay, let easing):
            try await tween(from: start, to: target, duration: duration, delay: delay, easing: easing, mine)
        case .sprung(let ratio, let stiffness):
            try await spring(to: target, ratio: ratio, stiffness: stiffness, velocity: Double(velocity), mine)
        case .repeating(let animation, let reverse):
            guard case .timed(let duration, let delay, let easing) = animation else { value = target; return }
            var from = start
            var to = target
            while true {
                try await tween(from: from, to: to, duration: duration, delay: delay, easing: easing, mine)
                if reverse { swap(&from, &to) } else { value = start }
                if !reverse { from = start }
            }
        }
    }

    @MainActor private func frame(_ mine: Int) async throws {
        try await Task.sleep(nanoseconds: 16_000_000)
        if mine != generation { throw CancellationError() }
    }

    @MainActor private func tween(from: CGFloat, to: CGFloat, duration: Double, delay: Double, easing: Easing, _ mine: Int) async throws {
        let began = Date()
        while true {
            try await frame(mine)
            let elapsed = Date().timeIntervalSince(began) * 1000 - delay
            if elapsed < 0 { continue }
            let fraction = duration <= 0 ? 1 : min(1, elapsed / duration)
            value = from + (to - from) * CGFloat(easing.transform(fraction))
            if fraction >= 1 { return }
        }
    }

    @MainActor private func spring(to target: CGFloat, ratio: Double, stiffness: Double, velocity: Double, _ mine: Int) async throws {
        let damping = 2 * ratio * stiffness.squareRoot()
        var displacement = Double(value - target)
        var speed = velocity
        var last = Date()
        while true {
            try await frame(mine)
            let now = Date()
            var remaining = min(now.timeIntervalSince(last), 0.1)
            last = now
            while remaining > 0 {
                let step = min(remaining, 1.0 / 240)
                speed += (-stiffness * displacement - damping * speed) * step
                displacement += speed * step
                remaining -= step
            }
            if abs(displacement) < 0.01 && abs(speed) < 0.1 {
                value = target
                return
            }
            value = target + CGFloat(displacement)
        }
    }
}
