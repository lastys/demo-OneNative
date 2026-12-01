import UIKit
import SwiftUI

class SwipeCompleteViewController: UIViewController {
    private let boxView = UILabel()
    private var motionStart: [NSLayoutConstraint] = []
    private var motionEnd: [NSLayoutConstraint] = []
    private var motionAtEnd = false
    private var motionAnimator: UIViewPropertyAnimator?
    private var motionToEnd = true
    private var motionTravel: CGFloat = 1
    private var motionBase: CGFloat = 0
    private var motionDragStarted = false
    private var motionReleaseLink: CADisplayLink?

    override func viewDidLoad() {
        super.viewDidLoad()
        boxView.font = UIFont.systemFont(ofSize: 28)
        boxView.text = "Swipe me"

        view.addSubview(boxView)

        boxView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            boxView.widthAnchor.constraint(equalToConstant: 160),
            boxView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            boxView.heightAnchor.constraint(equalToConstant: 64)
        ])
        motionStart = [
            boxView.leadingAnchor.constraint(equalTo: view.leadingAnchor)
        ]
        motionEnd = [
            boxView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ]
        NSLayoutConstraint.activate(motionStart)
        boxView.isUserInteractionEnabled = true
        boxView.addGestureRecognizer(UIPanGestureRecognizer(target: self, action: #selector(motionTrigger0(_:))))
    }

    private func swapMotion(end: Bool) {
        NSLayoutConstraint.deactivate(end ? motionStart : motionEnd)
        NSLayoutConstraint.activate(end ? motionEnd : motionStart)
        view.layoutIfNeeded()
    }

    private func setMotion(end: Bool, animated: Bool) {
        motionAnimator?.stopAnimation(true)
        motionAnimator = nil
        guard end != motionAtEnd else { return }
        motionAtEnd = end
        NSLayoutConstraint.deactivate(end ? motionStart : motionEnd)
        NSLayoutConstraint.activate(end ? motionEnd : motionStart)
        guard animated else { view.layoutIfNeeded(); return }
        UIView.animate(withDuration: 1) { self.view.layoutIfNeeded() }
    }

    /// How far the touch anchor moves between the two states along the drag axis (the whole view's extent when it does not move along it).
    private func motionDistance(of anchor: UIView, vertical: Bool) -> CGFloat {
        let before = anchor.center
        swapMotion(end: !motionAtEnd)
        let after = anchor.center
        swapMotion(end: motionAtEnd)
        let distance = vertical ? abs(after.y - before.y) : abs(after.x - before.x)
        return distance < 1 ? max(vertical ? view.bounds.height : view.bounds.width, 1) : distance
    }

    private func finishMotion(_ position: UIViewAnimatingPosition, toEnd: Bool) {
        let atEnd = position == .end ? toEnd : !toEnd
        motionAtEnd = atEnd
        motionAnimator = nil
        swapMotion(end: atEnd)
    }

    @objc private func motionTrigger0(_ gesture: UIPanGestureRecognizer) {
        switch gesture.state {
        case .began:
            motionDragStarted = false
            motionReleaseLink?.invalidate(); motionReleaseLink = nil   // a new touch stops the release in progress
            if let animator = motionAnimator, animator.state == .active, !animator.isRunning {
                animator.pauseAnimation()
                motionBase = animator.fractionComplete
            } else {
                motionAnimator?.stopAnimation(true)
                motionToEnd = !motionAtEnd
                motionTravel = motionDistance(of: boxView, vertical: false)
                motionBase = 0
                let toEnd = motionToEnd
                let animator = UIViewPropertyAnimator(duration: 1, curve: .linear) { [weak self] in self?.swapMotion(end: toEnd) }
                animator.addCompletion { [weak self] position in self?.finishMotion(position, toEnd: toEnd) }
                animator.pauseAnimation()
                motionAnimator = animator
            }
        case .changed:
            guard let animator = motionAnimator else { return }
            let t = gesture.translation(in: view)
            let toward = t.x
            motionDragStarted = true
            var progress = motionToEnd ? motionBase + toward / motionTravel : 1 - (motionBase - toward / motionTravel)
            progress = min(max(progress, 0), 1)
            animator.fractionComplete = motionToEnd ? progress : 1 - progress
        case .ended, .cancelled, .failed:
            guard let animator = motionAnimator else { return }
            guard motionDragStarted else { if motionBase == 0 { animator.stopAnimation(true); motionAnimator = nil }; return }
            let progress = motionToEnd ? animator.fractionComplete : 1 - animator.fractionComplete
            let v = gesture.velocity(in: view)
            let velocity = v.x / motionTravel
            let position = progress + velocity / 3
            let target: CGFloat = position < 0.5 ? 0 : 1
            runMotionRelease(MotionStop.willJump(velocity: Double(velocity), position: Double(progress), maxAcceleration: 2) ? MotionStop.decelerate(from: Double(progress), velocity: Double(velocity), maxAcceleration: 2) : MotionStop.stages(from: Double(progress), to: Double(target), velocity: Double(velocity), maxTime: 1, maxAcceleration: 2, maxVelocity: 3), from: progress, goal: target)
        default:
            break
        }
    }

    private struct MotionStop {
        private enum Kind { case stages, decelerate, spring }
        private var kind = Kind.stages
        private var start = 0.0, backwards = false, stageCount = 1, finished = false
        private var v1 = 0.0, v2 = 0.0, v3 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, p1 = 0.0, p2 = 0.0, p3 = 0.0
        private var initialV = 0.0, maxA = 0.0
        private var pos = 0.0, v = 0.0, lastTime = 0.0, target = 0.0, stiffness = 0.0, damping = 0.0, mass = 1.0, threshold = 0.0, boundary = 0

        /// Whether the engine ends at the goal (StopLogic and the spring), as opposed to wherever a decelerate comes to rest.
        var completes: Bool { kind != .decelerate }

        var isStopped: Bool {
            switch kind {
            case .stages, .decelerate: return finished
            case .spring:
                let x = pos - target
                let energy = v * v * mass + stiffness * x * x
                return (energy / stiffness).squareRoot() <= threshold
            }
        }

        static func willJump(velocity: Double, position: Double, maxAcceleration: Double) -> Bool {
            if velocity > 0 {
                let time = velocity / maxAcceleration
                return position + velocity * time - maxAcceleration * time * time / 2 > 1
            }
            let time = -velocity / maxAcceleration
            return position + velocity * time + maxAcceleration * time * time / 2 < 0
        }

        static func decelerate(from position: Double, velocity: Double, maxAcceleration: Double) -> MotionStop {
            var stop = MotionStop()
            stop.kind = .decelerate
            stop.start = position
            stop.initialV = velocity
            stop.maxA = maxAcceleration
            return stop
        }

        static func spring(from position: Double, to goal: Double, mass: Double, stiffness: Double, damping: Double, stopThreshold: Double, boundary: Int) -> MotionStop {
            var stop = MotionStop()
            stop.kind = .spring
            stop.pos = position
            stop.target = goal
            stop.mass = mass
            stop.stiffness = stiffness
            stop.damping = damping
            stop.threshold = stopThreshold
            stop.boundary = boundary
            return stop
        }

        static func stages(from position: Double, to goal: Double, velocity: Double, maxTime: Double, maxAcceleration: Double, maxVelocity: Double) -> MotionStop {
            var stop = MotionStop()
            stop.start = position
            stop.backwards = position > goal
            stop.setup(velocity: stop.backwards ? -velocity : velocity, distance: abs(goal - position), maxAcceleration: maxAcceleration, maxVelocity: maxVelocity, maxTime: maxTime)
            return stop
        }

        private mutating func setup(velocity requested: Double, distance: Double, maxAcceleration: Double, maxVelocity: Double, maxTime: Double) {
            let velocity = requested == 0 ? 0.0001 : requested
            v1 = velocity
            let minTimeToStop = velocity / maxAcceleration
            let stopDistance = minTimeToStop * velocity / 2
            if velocity < 0 {
                let totalDistance = distance - (-velocity / maxAcceleration) * velocity / 2
                let peak = (maxAcceleration * totalDistance).squareRoot()
                if peak < maxVelocity {
                    stageCount = 2; v2 = peak; v3 = 0
                    d1 = (peak - velocity) / maxAcceleration; d2 = peak / maxAcceleration
                    p1 = (velocity + peak) * d1 / 2; p2 = distance; p3 = distance
                    return
                }
                accelerateCruiseDecelerate(velocity, distance, maxAcceleration, maxVelocity)
                return
            }
            if stopDistance >= distance {
                stageCount = 1; v2 = 0
                p1 = distance; d1 = 2 * distance / velocity
                return
            }
            let distanceBeforeBreak = distance - stopDistance
            let cruiseTime = distanceBeforeBreak / velocity
            if cruiseTime + minTimeToStop < maxTime {
                stageCount = 2; v2 = velocity; v3 = 0
                p1 = distanceBeforeBreak; p2 = distance; p3 = distance
                d1 = cruiseTime; d2 = velocity / maxAcceleration
                return
            }
            let peak = (maxAcceleration * distance + velocity * velocity / 2).squareRoot()
            if peak < maxVelocity {
                stageCount = 2; v2 = peak; v3 = 0
                d1 = (peak - velocity) / maxAcceleration; d2 = peak / maxAcceleration
                p1 = (velocity + peak) * d1 / 2; p2 = distance; p3 = distance
                return
            }
            accelerateCruiseDecelerate(velocity, distance, maxAcceleration, maxVelocity)
        }

        private mutating func accelerateCruiseDecelerate(_ velocity: Double, _ distance: Double, _ maxAcceleration: Double, _ maxVelocity: Double) {
            stageCount = 3; v1 = velocity; v2 = maxVelocity; v3 = maxVelocity
            d1 = (maxVelocity - velocity) / maxAcceleration; d3 = maxVelocity / maxAcceleration
            let accelerateDistance = (velocity + maxVelocity) * d1 / 2
            let decelerateDistance = maxVelocity * d3 / 2
            d2 = (distance - accelerateDistance - decelerateDistance) / maxVelocity
            p1 = accelerateDistance; p2 = distance - decelerateDistance; p3 = distance
        }

        private func travelled(at time: Double) -> Double {
            var t = time
            if t <= d1 { return d1 > 0 ? v1 * t + (v2 - v1) * t * t / (2 * d1) : 0 }
            if stageCount == 1 { return p1 }
            t -= d1
            if t < d2 { return p1 + v2 * t + (v3 - v2) * t * t / (2 * d2) }
            if stageCount == 2 { return p2 }
            t -= d2
            if t <= d3 { return p2 + v3 * t - v3 * t * t / (2 * d3) }
            return p3
        }

        /// The progress `time` seconds after the touch-up.
        mutating func position(at time: Double) -> Double {
            switch kind {
            case .stages:
                finished = time >= d1 + (stageCount > 1 ? d2 : 0) + (stageCount > 2 ? d3 : 0)
                let y = travelled(at: time)
                return backwards ? start - y : start + y
            case .decelerate:
                var t = time
                let toRest = abs(initialV) / maxA
                if toRest <= t { t = toRest; finished = true }
                return initialV > 0 ? start + initialV * t - maxA * t * t / 2 : start + initialV * t + maxA * t * t / 2
            case .spring:
                var dt = time - lastTime
                lastTime = time
                if dt > 0 {
                    let overSample = Int(1 + 9 / ((stiffness / mass).squareRoot() * dt * 4))
                    dt /= Double(overSample)
                    for _ in 0..<overSample {
                        let x = pos - target
                        var a = (-stiffness * x - damping * v) / mass
                        var averageV = v + a * dt / 2
                        let averageX = pos + dt * averageV / 2 - target
                        a = (-averageX * stiffness - averageV * damping) / mass
                        let dv = a * dt
                        averageV = v + dv / 2
                        v += dv
                        pos += averageV * dt
                        if boundary > 0 {
                            if pos < 0 && (boundary & 1) == 1 { pos = -pos; v = -v }
                            if pos > 1 && (boundary & 2) == 2 { pos = 2 - pos; v = -v }
                        }
                    }
                }
                if isStopped { pos = target }
                return pos
            }
        }
    }

    private final class MotionReleaseTarget: NSObject {
        var step: ((CADisplayLink) -> Void)?
        @objc func tick(_ link: CADisplayLink) { step?(link) }
    }

    /// Steps the release engine by the clock as MotionLayout's temporal interpolator does: the progress is cut off at the goal, an engine that ends at the goal then completes the transition, and a decelerate that stops in the middle leaves it paused there.
    private func runMotionRelease(_ engine: MotionStop, from start: CGFloat, goal: CGFloat) {
        motionReleaseLink?.invalidate()
        var engine = engine
        let began = CACurrentMediaTime()
        let rising = goal >= start
        let receiver = MotionReleaseTarget()
        let link = CADisplayLink(target: receiver, selector: #selector(MotionReleaseTarget.tick(_:)))
        receiver.step = { [weak self] link in
            guard let self, let animator = self.motionAnimator else { link.invalidate(); return }
            var p = CGFloat(engine.position(at: CACurrentMediaTime() - began))
            let reached = rising ? p >= goal : p <= goal
            if reached { p = goal }
            let settled = reached || engine.isStopped
            if settled && engine.completes { p = goal }
            p = min(max(p, 0), 1)
            animator.fractionComplete = self.motionToEnd ? p : 1 - p
            guard settled else { return }
            link.invalidate()
            self.motionReleaseLink = nil
            if p <= 0 || p >= 1 {
                animator.isReversed = self.motionToEnd ? p == 0 : p == 1
                animator.continueAnimation(withTimingParameters: nil, durationFactor: 0)
            }
        }
        link.append(to: .main, forMode: .common)
        motionReleaseLink = link
    }
}

struct SwipeCompleteViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> SwipeCompleteViewController { SwipeCompleteViewController() }
    func updateUIViewController(_ uiViewController: SwipeCompleteViewController, context: Context) {}
}
