import SwiftUI
import UIKit

// Auto Layout for SwiftUI views (OneNative, remaining-issues 98): the children of a container are placed by UIKit's own constraints, as the views of the screen they were made from.

/// One constraint: `view.attribute relation other.otherAttribute * multiplier + constant`. "parent" is the container, "safeArea" the container without its safe area's insets.
struct LayoutRule {
    var view: String
    var attribute: NSLayoutConstraint.Attribute
    var relation: NSLayoutConstraint.Relation
    var other: String?
    var otherAttribute: NSLayoutConstraint.Attribute
    var multiplier: CGFloat
    var constant: CGFloat
    var priority: Float

    init(_ view: String, _ attribute: NSLayoutConstraint.Attribute, _ relation: NSLayoutConstraint.Relation, _ other: String, _ otherAttribute: NSLayoutConstraint.Attribute,
         multiplier: CGFloat = 1, constant: CGFloat = 0, priority: Float = 1000) {
        (self.view, self.attribute, self.relation, self.other, self.otherAttribute) = (view, attribute, relation, other, otherAttribute)
        (self.multiplier, self.constant, self.priority) = (multiplier, constant, priority)
    }

    /// A width or a height of its own.
    init(_ view: String, _ attribute: NSLayoutConstraint.Attribute, _ relation: NSLayoutConstraint.Relation, _ constant: CGFloat, priority: Float = 1000) {
        (self.view, self.attribute, self.relation, self.other, self.otherAttribute) = (view, attribute, relation, nil, .notAnAttribute)
        (self.multiplier, self.constant, self.priority) = (1, constant, priority)
    }
}

/// A `UIStackView`: its name is that of the child behind its arranged views.
struct StackRule {
    var stack: String
    var arranged: [String]
    var axis: NSLayoutConstraint.Axis
    var spacing: CGFloat = 0
    var distribution: UIStackView.Distribution = .fill
    var alignment: UIStackView.Alignment = .fill
    var hidden: Set<String> = []
}

/// How strongly a view holds on to the size of its content.
struct ContentPriorities {
    var huggingHorizontal: Float = 250
    var huggingVertical: Float = 250
    var compressionHorizontal: Float = 750
    var compressionVertical: Float = 750
}

private struct LayoutName: LayoutValueKey {
    static let defaultValue = ""
}

extension View {
    /// The name the rules of an `AutoLayoutContainer` use for this view. The view fills the frame it is given, its content at `alignment`.
    func layoutName(_ name: String, alignment: Alignment = .center) -> some View {
        FilledFrame(alignment: alignment) { self }.layoutValue(key: LayoutName.self, value: name)
    }
}

/// Fills the frame it is given, and is as large as its content when it is asked how large it would be.
private struct FilledFrame: Layout {
    var alignment: Alignment

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        if let width = proposal.width, let height = proposal.height, width.isFinite, height.isFinite { return CGSize(width: width, height: height) }
        return subviews.first?.sizeThatFits(proposal) ?? .zero
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for subview in subviews {
            let origin = place(subview.dimensions(in: ProposedViewSize(bounds.size)), bounds)
            subview.place(at: origin, anchor: .topLeading, proposal: ProposedViewSize(bounds.size))
        }
    }

    func explicitAlignment(of guide: VerticalAlignment, in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGFloat? {
        guard let dimensions = subviews.first?.dimensions(in: ProposedViewSize(bounds.size)) else { return nil }
        return place(dimensions, bounds).y + dimensions[guide]
    }

    private func place(_ content: ViewDimensions, _ bounds: CGRect) -> CGPoint {
        let free = CGSize(width: bounds.width - content.width, height: bounds.height - content.height)
        let x = alignment.horizontal == .leading ? 0 : alignment.horizontal == .trailing ? free.width : free.width / 2
        let y = alignment.vertical == .top ? 0 : alignment.vertical == .bottom ? free.height : free.height / 2
        return CGPoint(x: bounds.minX + x, y: bounds.minY + y)
    }
}

struct AutoLayoutContainer: Layout {
    var rules: [LayoutRule]
    /// The views with a size of their own (a text, a button); the others have only what the rules give them.
    var contentViews: Set<String> = []
    var priorities: [String: ContentPriorities] = [:]
    var stacks: [StackRule] = []
    var safeArea = EdgeInsets()

    /// What was laid out since the views last changed, by the size it was asked for.
    struct Solutions {
        fileprivate var made: [[CGFloat?]: Solution] = [:]
        fileprivate var last: Solution?
    }

    func makeCache(subviews: Subviews) -> Solutions { Solutions() }

    func updateCache(_ cache: inout Solutions, subviews: Subviews) { cache.made = [:] }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout Solutions) -> CGSize {
        solution(bounded(proposal.width), bounded(proposal.height), subviews, &cache).size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout Solutions) {
        let frames = solution(bounds.width, bounds.height, subviews, &cache).frames
        for subview in subviews {
            var frame = frames[subview[LayoutName.self]] ?? .zero
            // SwiftUI mirrors what a layout places from right to left, which UIKit's constraints have done already
            if subviews.layoutDirection == .rightToLeft { frame.origin.x = bounds.width - frame.maxX }
            subview.place(at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY), anchor: .topLeading, proposal: ProposedViewSize(frame.size))
        }
    }

    private func bounded(_ length: CGFloat?) -> CGFloat? {
        guard let length, length.isFinite else { return nil }
        return length
    }

    fileprivate struct Solution: Sendable {
        var size: CGSize
        var frames: [String: CGRect]
    }

    private func solution(_ width: CGFloat?, _ height: CGFloat?, _ subviews: Subviews, _ cache: inout Solutions) -> Solution {
        if let made = cache.made[[width, height]] { return made }
        // SwiftUI may ask away from the main thread, where UIKit's constraints cannot be used: the last layout stands until it asks again
        guard Thread.isMainThread else { return cache.last ?? Solution(size: CGSize(width: width ?? 0, height: height ?? 0), frames: [:]) }
        let made = solved(width, height, subviews)
        cache.made[[width, height]] = made
        cache.last = made
        return made
    }

    /// Lays the container out at this size; an axis without one is as short as the rules let it be.
    private func solved(_ width: CGFloat?, _ height: CGFloat?, _ subviews: Subviews) -> Solution {
        MainActor.assumeIsolated {
            let container = UIView(frame: .zero)
            let direction: UISemanticContentAttribute = subviews.layoutDirection == .rightToLeft ? .forceRightToLeft : .forceLeftToRight
            container.semanticContentAttribute = direction
            var views: [String: MeasuredView] = [:]
            for subview in subviews {
                let name = subview[LayoutName.self]
                if name.isEmpty || views[name] != nil { continue }
                let view = MeasuredView(frame: .zero)
                view.translatesAutoresizingMaskIntoConstraints = false
                view.semanticContentAttribute = direction
                if contentViews.contains(name) {
                    view.measure = { width in subview.sizeThatFits(ProposedViewSize(width: width, height: nil)) }
                    view.baselines = { size in
                        let dimensions = subview.dimensions(in: ProposedViewSize(size))
                        return (dimensions[VerticalAlignment.firstTextBaseline], dimensions[VerticalAlignment.lastTextBaseline])
                    }
                    view.measured(nil, atMost: width)
                    let priority = priorities[name] ?? ContentPriorities()
                    view.setContentHuggingPriority(UILayoutPriority(priority.huggingHorizontal), for: .horizontal)
                    view.setContentHuggingPriority(UILayoutPriority(priority.huggingVertical), for: .vertical)
                    view.setContentCompressionResistancePriority(UILayoutPriority(priority.compressionHorizontal), for: .horizontal)
                    view.setContentCompressionResistancePriority(UILayoutPriority(priority.compressionVertical), for: .vertical)
                }
                container.addSubview(view)
                views[name] = view
            }
            arrange(views, direction)

            let inside = UILayoutGuide()
            container.addLayoutGuide(inside)
            NSLayoutConstraint.activate([
                inside.topAnchor.constraint(equalTo: container.topAnchor, constant: safeArea.top),
                inside.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: safeArea.leading),
                inside.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -safeArea.trailing),
                inside.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -safeArea.bottom),
            ])
            func item(_ name: String) -> Any? {
                name == "parent" ? container : name == "safeArea" ? inside : views[name]
            }
            var onBaselines: [(rule: LayoutRule, made: NSLayoutConstraint)] = []
            for rule in rules {
                // a rule of a view that is not shown is left out, as UIKit removes the constraints of a view that is taken away
                guard let first = item(rule.view) else { continue }
                let second = rule.other.flatMap(item)
                if rule.other != nil && second == nil { continue }
                let made = NSLayoutConstraint(item: first, attribute: edge(rule.attribute, rule.view, views), relatedBy: rule.relation,
                                              toItem: second, attribute: edge(rule.otherAttribute, rule.other ?? "", views), multiplier: rule.multiplier, constant: rule.constant)
                made.priority = UILayoutPriority(rule.priority)
                made.isActive = true
                if isBaseline(rule.attribute) || isBaseline(rule.otherAttribute) { onBaselines.append((rule, made)) }
            }

            var size = fitted(container, width, height)
            for _ in 0..<4 {
                container.frame = CGRect(origin: .zero, size: size)
                container.layoutIfNeeded()
                // a text that wraps is measured again at the width it was given, and a baseline is known once its text has its size
                var changed = false
                for view in views.values where view.measured(view.bounds.width, atMost: nil) { changed = true }
                for (rule, made) in onBaselines {
                    let constant = rule.constant - baseline(rule.attribute, rule.view, views) + baseline(rule.otherAttribute, rule.other ?? "", views) * rule.multiplier
                    if abs(made.constant - constant) > 0.01 { made.constant = constant; changed = true }
                }
                if !changed { break }
                // in no window, a change of a constraint does not ask for a new layout by itself
                needsLayout(container)
                size = fitted(container, width, height)
            }
            container.frame = CGRect(origin: .zero, size: size)
            container.layoutIfNeeded()
            let gone = stacks.reduce(into: Set<String>()) { $0.formUnion($1.hidden) }
            return Solution(size: size, frames: views.filter { !gone.contains($0.key) }.mapValues { $0.convert($0.bounds, to: container) })
        }
    }

    @MainActor private func needsLayout(_ view: UIView) {
        view.setNeedsLayout()
        view.subviews.forEach(needsLayout)
    }

    @MainActor private func fitted(_ container: UIView, _ width: CGFloat?, _ height: CGFloat?) -> CGSize {
        if let width, let height { return CGSize(width: width, height: height) }
        let least = container.systemLayoutSizeFitting(CGSize(width: width ?? 0, height: height ?? 0),
                                                      withHorizontalFittingPriority: width == nil ? .fittingSizeLevel : .required,
                                                      verticalFittingPriority: height == nil ? .fittingSizeLevel : .required)
        return CGSize(width: width ?? least.width, height: height ?? least.height)
    }

    /// Each stack is a real one, inside the child that has its name.
    @MainActor private func arrange(_ views: [String: MeasuredView], _ direction: UISemanticContentAttribute) {
        for rule in stacks {
            guard let behind = views[rule.stack] else { continue }
            let stack = UIStackView(frame: .zero)
            stack.translatesAutoresizingMaskIntoConstraints = false
            stack.semanticContentAttribute = direction
            (stack.axis, stack.spacing, stack.distribution, stack.alignment) = (rule.axis, rule.spacing, rule.distribution, rule.alignment)
            behind.addSubview(stack)
            NSLayoutConstraint.activate([
                stack.topAnchor.constraint(equalTo: behind.topAnchor), stack.bottomAnchor.constraint(equalTo: behind.bottomAnchor),
                stack.leadingAnchor.constraint(equalTo: behind.leadingAnchor), stack.trailingAnchor.constraint(equalTo: behind.trailingAnchor),
            ])
            for name in rule.arranged {
                guard let view = views[name] else { continue }
                stack.addArrangedSubview(view)
                view.isHidden = rule.hidden.contains(name)
            }
        }
    }

    private func isBaseline(_ attribute: NSLayoutConstraint.Attribute) -> Bool { attribute == .firstBaseline || attribute == .lastBaseline }

    /// The baseline of a text is a distance from its top; a view without text has its bottom there, as in UIKit.
    @MainActor private func edge(_ attribute: NSLayoutConstraint.Attribute, _ name: String, _ views: [String: MeasuredView]) -> NSLayoutConstraint.Attribute {
        guard isBaseline(attribute) else { return attribute }
        return views[name]?.baselines == nil ? .bottom : .top
    }

    @MainActor private func baseline(_ attribute: NSLayoutConstraint.Attribute, _ name: String, _ views: [String: MeasuredView]) -> CGFloat {
        guard isBaseline(attribute), let view = views[name], let baselines = view.baselines?(view.bounds.size) else { return 0 }
        return attribute == .firstBaseline ? baselines.0 : baselines.1
    }
}

/// Stands for a child of the container while it is laid out: a view with the size of the child's content.
private final class MeasuredView: UIView {
    var measure: ((CGFloat?) -> CGSize)?
    var baselines: ((CGSize) -> (CGFloat, CGFloat))?
    private var content = CGSize(width: UIView.noIntrinsicMetric, height: UIView.noIntrinsicMetric)
    private var natural: CGFloat = 0

    override var intrinsicContentSize: CGSize { content }

    /// The content's size at this width (its natural one when it is nil); whether it changed.
    @discardableResult
    func measured(_ width: CGFloat?, atMost: CGFloat?) -> Bool {
        guard let measure, width.map({ $0 > 0 }) ?? true else { return false }
        var size = content
        if let width {
            size = width < natural - 0.01 ? measure(width) : measure(nil)
            size.width = min(size.width, width)
            if width >= natural - 0.01 { size.width = natural }
        } else {
            size = measure(nil)
            natural = size.width
            if let atMost, size.width > atMost { size = measure(atMost) }
        }
        if abs(size.width - content.width) < 0.01 && abs(size.height - content.height) < 0.01 { return false }
        content = size
        invalidateIntrinsicContentSize()
        return true
    }
}

/// A container over the whole screen whose rules know the safe area.
struct AutoLayoutScreen<Content: View>: View {
    var rules: [LayoutRule]
    var contentViews: Set<String> = []
    var priorities: [String: ContentPriorities] = [:]
    var stacks: [StackRule] = []
    @ViewBuilder var content: () -> Content

    @State private var translatesAutoresizingMaskIntoConstraints = false

    @State private var isActive = false

    var body: some View {
        GeometryReader { screen in
            AutoLayoutContainer(rules: rules, contentViews: contentViews, priorities: priorities, stacks: stacks, safeArea: screen.safeAreaInsets) {
                content()
            }
            .ignoresSafeArea()
        }
    }
}
