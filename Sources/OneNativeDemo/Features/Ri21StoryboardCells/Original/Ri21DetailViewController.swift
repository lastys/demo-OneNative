import UIKit

/// ri-21's Detail screen: the contact's name and a reusable badge view (`Ri21BadgeView`, drawn in `Ri21BadgeView.xib`, loaded from its nib). Written for the run, unchanged by OneNative.
class Ri21DetailViewController: UIViewController {
    var contactName = ""
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var badgeView: Ri21BadgeView!

    override func viewDidLoad() {
        super.viewDidLoad()
        nameLabel.text = contactName
    }
}

/// The reusable view: its content lives in `Ri21BadgeView.xib` (the file owner is this class), and the storyboard places it as a custom view.
class Ri21BadgeView: UIView {
    @IBOutlet var contentView: UIView!
    @IBOutlet weak var captionLabel: UILabel!

    override init(frame: CGRect) {
        super.init(frame: frame)
        loadNib()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        loadNib()
    }

    private func loadNib() {
        Bundle.main.loadNibNamed("Ri21BadgeView", owner: self, options: nil)
        contentView.frame = bounds
        contentView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(contentView)
    }
}
