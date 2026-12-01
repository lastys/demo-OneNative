import SwiftUI
import UIKit

/// A view with a content size of its own, like a label's text: it reports it as its intrinsic size.
final class Ri09ContentView: UIView {
    private let contentSize: CGSize

    init(contentSize: CGSize) {
        self.contentSize = contentSize
        super.init(frame: .zero)
    }

    required init?(coder: NSCoder) {
        fatalError("Ri09ContentView is built in code")
    }

    override var intrinsicContentSize: CGSize { contentSize }
}

/// Builds a case with real UIKit Auto Layout, in a container of a fixed size so that the numbers do not depend on the phone.
enum Ri09Layout {
    static let containerSize = CGSize(width: 320, height: 480)

    static func build(_ run: Ri09Case) -> (container: UIView, views: [String: UIView]) {
        let container = UIView(frame: CGRect(origin: .zero, size: containerSize))
        var views: [String: UIView] = [:]
        let colors: [UIColor] = [.systemBlue, .systemOrange, .systemGreen, .systemPink]
        for (index, spec) in run.views.enumerated() {
            let view: UIView
            if let width = spec.contentWidth, let height = spec.contentHeight {
                view = Ri09ContentView(contentSize: CGSize(width: width, height: height))
            } else {
                view = UIView()
            }
            view.translatesAutoresizingMaskIntoConstraints = false
            view.backgroundColor = colors[index % colors.count].withAlphaComponent(0.55)
            view.setContentHuggingPriority(UILayoutPriority(rawValue: spec.huggingHorizontal), for: .horizontal)
            view.setContentCompressionResistancePriority(UILayoutPriority(rawValue: spec.compressionHorizontal), for: .horizontal)
            let parent: UIView = spec.container.flatMap { views[$0] } ?? container
            parent.addSubview(view)
            views[spec.name] = view
        }
        var constraints: [NSLayoutConstraint] = []
        for spec in run.constraints {
            guard let first = views[spec.first] else { continue }
            var second: UIView?
            if let name = spec.second {
                second = name == "parent" ? container : views[name]
            }
            let constraint = NSLayoutConstraint(
                item: first,
                attribute: spec.firstAttribute,
                relatedBy: spec.relation,
                toItem: second,
                attribute: spec.secondAttribute,
                multiplier: spec.multiplier,
                constant: spec.constant
            )
            constraint.priority = UILayoutPriority(rawValue: spec.priority)
            constraints.append(constraint)
        }
        NSLayoutConstraint.activate(constraints)
        container.setNeedsLayout()
        container.layoutIfNeeded()
        return (container, views)
    }

    /// The frames Auto Layout computes for the case's views.
    static func frames(of run: Ri09Case) -> [String: CGRect] {
        let built = build(run)
        return built.views.mapValues { (view: UIView) -> CGRect in
            guard let parent = view.superview else { return view.frame }
            return parent.convert(view.frame, to: built.container)
        }
    }
}

/// The case drawn, so the numbers can be compared with what is on screen.
struct Ri09Drawing: UIViewRepresentable {
    let run: Ri09Case

    func makeUIView(context: Context) -> UIView {
        let built = Ri09Layout.build(run)
        built.container.backgroundColor = UIColor.secondarySystemBackground
        built.container.layer.borderColor = UIColor.separator.cgColor
        built.container.layer.borderWidth = 1
        return built.container
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}
