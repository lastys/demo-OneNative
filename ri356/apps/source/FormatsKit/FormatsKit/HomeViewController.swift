import UIKit

class HomeViewController: UIViewController {
    let label = UILabel()
    var level = 2.5

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        for line in Report().lines() { print("ri356 \(line)\n") }
        label.text = String(format: "%.2f", level) + " " + String(format: "%.2f", locale: Locale.current, level) + " " + String.localizedStringWithFormat("%.1f", level)
    }
}
