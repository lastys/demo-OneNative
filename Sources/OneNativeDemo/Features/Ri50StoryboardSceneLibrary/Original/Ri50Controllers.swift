import UIKit

// ri-50: the scenes' controllers have no code of their own; the storyboard is the whole screen.
final class Ri50ListViewController: UIViewController {}
final class Ri50DetailViewController: UIViewController {}
final class Ri50AboutViewController: UIViewController {}

/// The view whose own XIB is Ri50BadgeView.xib (`UINib(nibName: "Ri50BadgeView", bundle: nil).instantiate(withOwner: nil)`).
final class Ri50BadgeView: UIView {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var countLabel: UILabel!
}
