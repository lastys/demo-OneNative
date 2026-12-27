import UIKit

/// The app's main screen: its own bar of messages at the bottom (a label, as odysee-ios's snackbar), and buttons whose actions call code outside the screen.
class Ri256MainViewController: UIViewController {
    @IBOutlet weak var messageLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        AppDelegate.shared.mainViewController = self
        AppDelegate.shared.mainNavigationController = navigationController
    }

    func showMessage(message: String?) {
        messageLabel.backgroundColor = .darkGray
        messageLabel.text = message
    }

    func showError(message: String?) {
        messageLabel.backgroundColor = .red
        messageLabel.text = message
    }

    func showError(error: Error?) {
        messageLabel.backgroundColor = .red
        messageLabel.text = error?.localizedDescription
    }

    @IBAction func messageTapped(_ sender: Any) {
        AppDelegate.shared.showSaved()
    }

    @IBAction func errorTapped(_ sender: Any) {
        AppDelegate.shared.showRefused()
    }

    @IBAction func failureTapped(_ sender: Any) {
        AppDelegate.shared.showFailure()
    }

    @IBAction func helpTapped(_ sender: Any) {
        AppDelegate.shared.openHelp()
    }

    @IBAction func topicTapped(_ sender: Any) {
        AppDelegate.shared.openTopic()
    }
}

/// The screen code outside it opens.
class Ri256HelpViewController: UIViewController {
    var topic: String?

    @IBAction func closeTapped(_ sender: Any) {
        AppDelegate.shared.closeHelp()
    }
}

enum Ri256Failure: Error {
    case offline
}
