import UIKit

/// ri-09: one Auto Layout constraint, as the case table (Ri09Cases.swift, generated from OneNative's solver tests) states it.
/// `second` is nil for a size constant (`width == 100`); "parent" names the case's container.
struct Ri09Spec {
    let first: String
    let firstAttribute: NSLayoutConstraint.Attribute
    let relation: NSLayoutConstraint.Relation
    let second: String?
    let secondAttribute: NSLayoutConstraint.Attribute
    let multiplier: CGFloat
    let constant: CGFloat
    let priority: Float
}

/// A view of a case. With a content size it behaves like a label or a button: it has an intrinsic size, which it hugs and resists compressing at the priorities given.
struct Ri09View {
    let name: String
    /// The view this one sits in, when it is not the case's own container: the iOS side nests it there (as the real screen does) and the frame is read in the case's coordinates.
    let container: String?
    let contentWidth: CGFloat?
    let contentHeight: CGFloat?
    let huggingHorizontal: Float
    let compressionHorizontal: Float
}

/// One case: the views, the constraints, and the frames (x, y, width, height) OneNative's solver gives in a 320 x 480 container.
struct Ri09Case {
    let id: String
    let kind: String
    let title: String
    let note: String
    let views: [Ri09View]
    let constraints: [Ri09Spec]
    let expected: [String: [CGFloat]]
    /// Views whose widths are only compared as a sum: UIKit's split of the extra width between equals is not specified.
    let sumOfWidths: [String]
}
