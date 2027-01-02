import SwiftUI
import UIKit
import XCTest
@testable import Layout98

/// The same rules laid out by UIKit itself and by the converter's `AutoLayoutContainer` (copied from the converted app before the build): every view has to have the same frame.
@MainActor final class LayoutTests: XCTestCase {
    private struct Child { var name: String; var text: String?; var size: CGFloat = 17; var lines = 1 }

    private struct Frames: PreferenceKey {
        static let defaultValue: [String: CGRect] = [:]
        static func reduce(value: inout [String: CGRect], nextValue: () -> [String: CGRect]) { value.merge(nextValue()) { $1 } }
    }

    private struct Shown: View {
        var children: [Child], rules: [LayoutRule], stacks: [StackRule], priorities: [String: ContentPriorities], rightToLeft: Bool
        var whole: Bool
        var found: ([String: CGRect]) -> Void

        @ViewBuilder private var content: some View {
            ForEach(children, id: \.name) { child in
                Group {
                    if let text = child.text { Text(text).font(.system(size: child.size)).lineLimit(child.lines == 0 ? nil : child.lines).layoutName(child.name) } else { Color.red.layoutName(child.name) }
                }
                .background(GeometryReader { place in Color.clear.preference(key: Frames.self, value: [child.name: place.frame(in: .global)]) })
            }
        }

        var body: some View {
            Group {
                let names = Set(children.filter { $0.text != nil }.map(\.name))
                if whole { AutoLayoutScreen(rules: rules, contentViews: names, priorities: priorities, stacks: stacks) { content } }
                else { AutoLayoutContainer(rules: rules, contentViews: names, priorities: priorities, stacks: stacks) { content }.ignoresSafeArea() }
            }
            .environment(\.layoutDirection, rightToLeft ? .rightToLeft : .leftToRight)
            .onPreferenceChange(Frames.self, perform: found)
        }
    }

    private func compare(_ children: [Child], _ rules: [LayoutRule], stacks: [StackRule] = [], priorities: [String: ContentPriorities] = [:], rightToLeft: Bool = false, whole: Bool = false, _ what: String) {
        for width in [390.0, 250.0, 820.0] {
            let bounds = CGRect(x: 0, y: 0, width: width, height: 700)
            let window = UIWindow(frame: bounds)
            // UIKit
            let host = UIViewController()
            if whole { host.additionalSafeAreaInsets = UIEdgeInsets(top: 31, left: 0, bottom: 17, right: 0) }
            window.rootViewController = host
            window.isHidden = false
            host.view.semanticContentAttribute = rightToLeft ? .forceRightToLeft : .forceLeftToRight
            var views: [String: UIView] = [:]
            for child in children {
                let view: UIView
                if let stack = stacks.first(where: { $0.stack == child.name }) {
                    let made = UIStackView()
                    (made.axis, made.spacing, made.distribution, made.alignment) = (stack.axis, stack.spacing, stack.distribution, stack.alignment)
                    view = made
                } else if let text = child.text {
                    let label = UILabel()
                    (label.text, label.font, label.numberOfLines) = (text, .systemFont(ofSize: child.size), child.lines)
                    view = label
                } else { view = UIView() }
                view.translatesAutoresizingMaskIntoConstraints = false
                view.semanticContentAttribute = host.view.semanticContentAttribute
                let priority = priorities[child.name] ?? ContentPriorities()
                view.setContentHuggingPriority(UILayoutPriority(priority.huggingHorizontal), for: .horizontal)
                view.setContentCompressionResistancePriority(UILayoutPriority(priority.compressionHorizontal), for: .horizontal)
                host.view.addSubview(view)
                views[child.name] = view
            }
            for stack in stacks {
                for name in stack.arranged {
                    (views[stack.stack] as! UIStackView).addArrangedSubview(views[name]!)
                    views[name]!.isHidden = stack.hidden.contains(name)
                }
            }
            for rule in rules {
                func item(_ name: String) -> Any { name == "parent" ? host.view! : name == "safeArea" ? host.view.safeAreaLayoutGuide : views[name]! }
                let made = NSLayoutConstraint(item: item(rule.view), attribute: rule.attribute, relatedBy: rule.relation, toItem: rule.other.map(item), attribute: rule.otherAttribute, multiplier: rule.multiplier, constant: rule.constant)
                made.priority = UILayoutPriority(rule.priority)
                made.isActive = true
            }
            window.layoutIfNeeded()
            let expected = views.mapValues { $0.convert($0.bounds, to: window) }

            // SwiftUI
            var found: [String: CGRect] = [:]
            let shown = UIHostingController(rootView: Shown(children: children, rules: rules, stacks: stacks, priorities: priorities, rightToLeft: rightToLeft, whole: whole) { found = $0 })
            if whole { shown.additionalSafeAreaInsets = UIEdgeInsets(top: 31, left: 0, bottom: 17, right: 0) }
            let other = UIWindow(frame: bounds)
            other.rootViewController = shown
            other.isHidden = false
            other.layoutIfNeeded()
            RunLoop.main.run(until: Date().addingTimeInterval(0.4))
            let gone = Set(stacks.flatMap(\.hidden))
            for child in children where !gone.contains(child.name) {
                guard let frame = found[child.name] else { XCTFail("\(what) \(width): \(child.name) is not shown"); continue }
                let wanted = expected[child.name]!
                let off = max(abs(frame.minX - wanted.minX), abs(frame.minY - wanted.minY), abs(frame.maxX - wanted.maxX), abs(frame.maxY - wanted.maxY))
                print("RI98 \(what) \(Int(width)) \(child.name): UIKit \(wanted.told), SwiftUI \(frame.told)\(off > 1.01 ? " DIFFERENT" : "")")
                XCTAssertLessThanOrEqual(off, 1.01, "\(what) \(width): \(child.name) is \(frame.told), UIKit has \(wanted.told)")
            }
        }
    }

    private let long = "https://api.day.app/a-long-key-of-a-device that does not fit on one line of a narrow screen, so that the text has to go on to another line"

    func testCode() {
        compare([Child(name: "segments", text: "URL  Key"), Child(name: "box"), Child(name: "code"), Child(name: "label", text: long, lines: 0)], [
            LayoutRule("box", .width, .equal, 240), LayoutRule("box", .height, .equal, 240), LayoutRule("label", .width, .lessThanOrEqual, 480),
            LayoutRule("segments", .top, .equal, "parent", .top, constant: 24), LayoutRule("segments", .centerX, .equal, "parent", .centerX),
            LayoutRule("box", .top, .equal, "segments", .bottom, constant: 24), LayoutRule("box", .centerX, .equal, "parent", .centerX),
            LayoutRule("label", .top, .equal, "box", .bottom, constant: 16), LayoutRule("label", .leading, .greaterThanOrEqual, "parent", .leading, constant: 24),
            LayoutRule("label", .trailing, .lessThanOrEqual, "parent", .trailing, constant: -24), LayoutRule("label", .centerX, .equal, "parent", .centerX),
            LayoutRule("code", .top, .equal, "box", .top, constant: 12), LayoutRule("code", .left, .equal, "box", .left, constant: 12),
            LayoutRule("code", .bottom, .equal, "box", .bottom, constant: -12), LayoutRule("code", .right, .equal, "box", .right, constant: -12),
        ], "code")
    }

    func testStack() {
        for (distribution, name) in [(UIStackView.Distribution.fill, "fill"), (.fillEqually, "equal"), (.equalSpacing, "spaced")] {
            compare([Child(name: "stack"), Child(name: "a", text: "One"), Child(name: "b", text: "A second one"), Child(name: "c", text: "Gone"), Child(name: "d", text: "Last")], [
                LayoutRule("stack", .top, .equal, "parent", .top, constant: 40), LayoutRule("stack", .leading, .equal, "parent", .leading, constant: 10),
                LayoutRule("stack", .trailing, .equal, "parent", .trailing, constant: -10),
            ], stacks: [StackRule(stack: "stack", arranged: ["a", "b", "c", "d"], axis: .horizontal, spacing: 8, distribution: distribution, alignment: .center, hidden: ["c"])],
               priorities: ["b": ContentPriorities(huggingHorizontal: 100)], "stack \(name)")
        }
        compare([Child(name: "stack"), Child(name: "a", text: "One"), Child(name: "b", text: long, lines: 0), Child(name: "d", text: "Last", size: 30)], [
            LayoutRule("stack", .top, .equal, "parent", .top, constant: 40), LayoutRule("stack", .leading, .equal, "parent", .leading, constant: 10), LayoutRule("stack", .trailing, .equal, "parent", .trailing, constant: -10),
        ], stacks: [StackRule(stack: "stack", arranged: ["a", "b", "d"], axis: .vertical, spacing: 6)], "vertical stack")
    }

    func testBaselinesAndDirection() {
        let children = [Child(name: "big", text: "Big", size: 34), Child(name: "small", text: "small", size: 12), Child(name: "line")]
        let rules = [
            LayoutRule("big", .top, .equal, "parent", .top, constant: 50), LayoutRule("big", .leading, .equal, "parent", .leading, constant: 20),
            LayoutRule("small", .firstBaseline, .equal, "big", .firstBaseline), LayoutRule("small", .leading, .equal, "big", .trailing, constant: 8),
            LayoutRule("line", .top, .equal, "small", .lastBaseline, constant: 5), LayoutRule("line", .height, .equal, 3),
            LayoutRule("line", .leading, .equal, "big", .leading), LayoutRule("line", .width, .equal, "parent", .width, multiplier: 0.5, constant: -10),
        ]
        compare(children, rules, "baselines")
        compare(children, rules, rightToLeft: true, "right to left")
    }

    func testSafeArea() {
        compare([Child(name: "top", text: "Top"), Child(name: "bottom"), Child(name: "back")], [
            LayoutRule("top", .top, .equal, "safeArea", .top, constant: 4), LayoutRule("top", .centerX, .equal, "safeArea", .centerX),
            LayoutRule("bottom", .bottom, .equal, "safeArea", .bottom), LayoutRule("bottom", .height, .equal, 44), LayoutRule("bottom", .leading, .equal, "parent", .leading), LayoutRule("bottom", .trailing, .equal, "parent", .trailing),
            LayoutRule("back", .top, .equal, "parent", .top), LayoutRule("back", .bottom, .equal, "parent", .bottom), LayoutRule("back", .leading, .equal, "parent", .leading), LayoutRule("back", .width, .equal, 9),
        ], whole: true, "safe area")
    }
}

private extension CGRect {
    var told: String { String(format: "(%.1f %.1f %.1f %.1f)", minX, minY, width, height) }
}
