import UIKit

/// ri-45: a view of a case. With a content size it behaves like a label: an intrinsic size it hugs and resists compressing. With `wrapLine` its content wraps like a label of
/// several lines: `contentWidth` on one line of `wrapLine` height, and at a narrower width as many lines as that width needs. `isStack` marks a UIStackView of the case.
struct Ri45View {
    let name: String
    let isStack: Bool
    let contentWidth: CGFloat?
    let contentHeight: CGFloat?
    let wrapLine: CGFloat?
    /// The baseline of its text below its top (both the first and the last line's), for a view that stands for a label; nil for none.
    let baseline: CGFloat?
    /// horizontal, vertical
    let hugging: [Float]
    let compression: [Float]
}

/// A UIStackView of a case: its arranged views in order, axis, spacing, distribution and alignment (`.leading` is the top of a horizontal stack, `.trailing` its bottom), and the arranged views that are hidden.
struct Ri45Stack {
    let name: String
    let arranged: [String]
    let vertical: Bool
    let spacing: CGFloat
    let distribution: UIStackView.Distribution
    let alignment: UIStackView.Alignment
    let hidden: [String]
}

/// One case: the views, the stacks, the case's own constraints (Ri09Spec, as ri-09), and the frames (x, y, width, height) OneNative's solver gives in a 320 x 480 container.
struct Ri45Case {
    let id: String
    let kind: String
    let title: String
    let note: String
    let views: [Ri45View]
    let stacks: [Ri45Stack]
    let constraints: [Ri09Spec]
    let expected: [String: [CGFloat]]
}
