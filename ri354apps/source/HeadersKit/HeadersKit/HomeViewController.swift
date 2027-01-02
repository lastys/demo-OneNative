import UIKit

class HomeViewController: UIViewController {
    private let label = UILabel()
    private let sender = Sender()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        label.text = "Headers"
        view.addSubview(label)
        sender.start()
    }
}
