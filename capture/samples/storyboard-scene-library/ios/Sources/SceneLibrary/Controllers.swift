import UIKit

// ri-50: the scenes' controllers have no code of their own; the storyboard is the whole screen.
final class ListViewController: UIViewController {}
final class DetailViewController: UIViewController {}
final class AboutViewController: UIViewController {}

/// The view whose own XIB is BadgeView.xib (`UINib(nibName: "BadgeView", bundle: nil).instantiate(withOwner: nil)`).
final class BadgeView: UIView {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var countLabel: UILabel!
}
