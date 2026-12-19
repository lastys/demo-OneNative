import SwiftUI
import UIKit

/// A view whose content wraps, as a label of several lines does: on one line it is `naturalWidth` wide and `line` high; once Auto Layout gives it a narrower width it reports the height of
/// as many lines as that width needs, and asks for another layout pass (the same two passes UIKit makes for a label whose width changes its height).
final class Ri45WrappingView: UIView {
    private let naturalWidth: CGFloat
    private let line: CGFloat
    private var laidOutWidth: CGFloat = 0

    init(naturalWidth: CGFloat, line: CGFloat) {
        self.naturalWidth = naturalWidth
        self.line = line
        super.init(frame: .zero)
    }

    required init?(coder: NSCoder) {
        fatalError("Ri45WrappingView is built in code")
    }

    override var intrinsicContentSize: CGSize {
        let width = laidOutWidth > 0 ? laidOutWidth : naturalWidth
        return CGSize(width: naturalWidth, height: ceil(naturalWidth / max(width, 1) - 1e-9) * line)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        if abs(bounds.width - laidOutWidth) > 0.01 {
            laidOutWidth = bounds.width
            invalidateIntrinsicContentSize()
        }
    }
}

/// A view with a content size whose text baseline is `baseline` below its top: UIKit reads a view's baselines from the view it names for baseline layout, here a line of no height
/// at that depth (a label names itself and measures its font).
final class Ri45BaselineView: UIView {
    private let contentSize: CGSize
    private let line = UIView()

    init(contentSize: CGSize, baseline: CGFloat) {
        self.contentSize = contentSize
        super.init(frame: .zero)
        line.frame = CGRect(x: 0, y: baseline, width: contentSize.width, height: 0)
        addSubview(line)
    }

    required init?(coder: NSCoder) {
        fatalError("Ri45BaselineView is built in code")
    }

    override var intrinsicContentSize: CGSize { contentSize }
    override var forFirstBaselineLayout: UIView { line }
    override var forLastBaselineLayout: UIView { line }
}

/// Builds a case with real UIStackViews and real Auto Layout, in a container of a fixed size so that the numbers do not depend on the phone.
enum Ri45Layout {
    static let containerSize = CGSize(width: 320, height: 480)

    static func build(_ run: Ri45Case) -> (container: UIView, views: [String: UIView]) {
        let container = UIView(frame: CGRect(origin: .zero, size: containerSize))
        var views: [String: UIView] = [:]
        let colors: [UIColor] = [.systemBlue, .systemOrange, .systemGreen, .systemPink, .systemPurple]
        for (index, spec) in run.views.enumerated() {
            let view: UIView
            if spec.isStack, let stackSpec = run.stacks.first(where: { $0.name == spec.name }) {
                let stack = UIStackView()
                stack.axis = stackSpec.vertical ? .vertical : .horizontal
                stack.spacing = stackSpec.spacing
                stack.distribution = stackSpec.distribution
                stack.alignment = stackSpec.alignment
                view = stack
            } else if let width = spec.contentWidth, let line = spec.wrapLine {
                view = Ri45WrappingView(naturalWidth: width, line: line)
            } else if let width = spec.contentWidth, let height = spec.contentHeight, let baseline = spec.baseline {
                view = Ri45BaselineView(contentSize: CGSize(width: width, height: height), baseline: baseline)
            } else if let width = spec.contentWidth, let height = spec.contentHeight {
                view = Ri09ContentView(contentSize: CGSize(width: width, height: height))
            } else {
                view = UIView()
            }
            view.translatesAutoresizingMaskIntoConstraints = false
            if spec.isStack == false { view.backgroundColor = colors[index % colors.count].withAlphaComponent(0.55) }
            view.setContentHuggingPriority(UILayoutPriority(rawValue: spec.hugging[0]), for: .horizontal)
            view.setContentHuggingPriority(UILayoutPriority(rawValue: spec.hugging[1]), for: .vertical)
            view.setContentCompressionResistancePriority(UILayoutPriority(rawValue: spec.compression[0]), for: .horizontal)
            view.setContentCompressionResistancePriority(UILayoutPriority(rawValue: spec.compression[1]), for: .vertical)
            views[spec.name] = view
        }
        // a stack's arranged views go into it, in order; everything else into the container
        let arranged = Set(run.stacks.flatMap { $0.arranged })
        for spec in run.views where arranged.contains(spec.name) == false { container.addSubview(views[spec.name]!) }
        for stackSpec in run.stacks {
            guard let stack = views[stackSpec.name] as? UIStackView else { continue }
            for name in stackSpec.arranged {
                guard let view = views[name] else { continue }
                stack.addArrangedSubview(view)
                if stackSpec.hidden.contains(name) { view.isHidden = true }
            }
        }
        var constraints: [NSLayoutConstraint] = []
        for spec in run.constraints {
            guard let first = views[spec.first] else { continue }
            var second: UIView?
            if let name = spec.second { second = name == "parent" ? container : views[name] }
            let constraint = NSLayoutConstraint(item: first, attribute: spec.firstAttribute, relatedBy: spec.relation, toItem: second, attribute: spec.secondAttribute, multiplier: spec.multiplier, constant: spec.constant)
            constraint.priority = UILayoutPriority(rawValue: spec.priority)
            constraints.append(constraint)
        }
        NSLayoutConstraint.activate(constraints)
        // a content that wraps changes its height once it has a width: lay out until nothing moves (UIKit does the same for a label)
        for _ in 0..<5 {
            container.setNeedsLayout()
            container.layoutIfNeeded()
        }
        return (container, views)
    }

    /// The frames Auto Layout computes for the case's views, in the container's coordinates.
    static func frames(of run: Ri45Case) -> [String: CGRect] {
        let built = build(run)
        return built.views.mapValues { (view: UIView) -> CGRect in
            guard let parent = view.superview else { return view.frame }
            return parent.convert(view.frame, to: built.container)
        }
    }
}

/// The case drawn, so the numbers can be compared with what is on screen.
struct Ri45Drawing: UIViewRepresentable {
    let run: Ri45Case

    func makeUIView(context: Context) -> UIView {
        let built = Ri45Layout.build(run)
        built.container.backgroundColor = UIColor.secondarySystemBackground
        built.container.layer.borderColor = UIColor.separator.cgColor
        built.container.layer.borderWidth = 1
        return built.container
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}
