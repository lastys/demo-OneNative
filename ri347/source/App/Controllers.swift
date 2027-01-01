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
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var stopField: UITextField!
    @IBOutlet weak var goField: UITextField!
    var onGo: (() -> Void)?
    private var before = 0
    private var stops = 0
    private var after = 0
    private var last = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        stopField.addTarget(self, action: #selector(stopDone), for: .editingDidEndOnExit)
        goField.addTarget(self, action: #selector(goDone), for: .editingDidEndOnExit)
        show()
    }

    private func show() {
        statusLabel.text = "B\(before) S\(stops) A\(after) L\(last)"
    }

    @objc func stopDone() {
        stops += 1
        stopField.isEnabled = false
        show()
    }

    @objc func goDone() {
        onGo?()
    }

    @IBAction func beforeTapped(_ sender: UIButton) {
        before += 1
        show()
    }

    @IBAction func afterTapped(_ sender: UIButton) {
        after += 1
        show()
    }

    @IBAction func lastTapped(_ sender: UIButton) {
        last += 1
        show()
    }
}

class DetailViewController: UIViewController, Storyboarded {
    @IBOutlet weak var detailLabel: UILabel!
    private var taps = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Detail"
        detailLabel.text = "D\(taps)"
    }

    @IBAction func detailTapped(_ sender: UIButton) {
        taps += 1
        detailLabel.text = "D\(taps)"
    }
}
