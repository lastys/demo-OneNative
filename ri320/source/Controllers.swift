import UIKit

protocol Storyboarded {
    static func instantiate() -> Self
}

extension Storyboarded where Self: UIViewController {
    static func instantiate() -> Self {
        let id = String(describing: self)
        let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        return storyboard.instantiateViewController(withIdentifier: id) as! Self
    }
}

class HomeViewController: UIViewController, Storyboarded {
    @IBOutlet weak var countLabel: UILabel!
    var onBuy: ((Int) -> Void)?
    var onHelp: (() -> Void)?
    var onFixed: (() -> Void)?
    private var count = 1

    override func viewDidLoad() {
        super.viewDidLoad()
        countLabel.text = "Count: \(count)"
    }

    @IBAction func addTapped(_ sender: UIButton) {
        count += 1
        countLabel.text = "Count: \(count)"
    }

    @IBAction func buyTapped(_ sender: UIButton) {
        onBuy?(count)
    }

    @IBAction func helpTapped(_ sender: UIButton) {
        onHelp?()
    }

    @IBAction func fixedTapped(_ sender: UIButton) {
        onFixed?()
    }
}

class DetailViewController: UIViewController, Storyboarded {
    @IBOutlet weak var detailLabel: UILabel!
    var count = 0
    var onDone: (() -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Detail"
        detailLabel.text = "Bought \(count)"
    }

    @IBAction func doneTapped(_ sender: UIButton) {
        onDone?()
    }
}

class HelpViewController: UIViewController, Storyboarded {
    var onClose: (() -> Void)?

    @IBAction func closeTapped(_ sender: UIButton) {
        onClose?()
    }
}

class FixedViewController: UIViewController, Storyboarded {
    var onBack: (() -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Fixed colours"
    }

    @IBAction func backTapped(_ sender: UIButton) {
        onBack?()
    }
}
