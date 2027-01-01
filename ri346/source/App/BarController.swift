import UIKit

// ri-346: a navigation bar with a title button, a system item with a picture and a system item without one.
class BarController: UIViewController {
    private let label = UILabel()
    private var adds = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Bar"
        view.backgroundColor = .white
        label.text = "No taps yet"
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
        navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .cancel, target: self, action: #selector(cancelTapped))
        navigationItem.rightBarButtonItems = [
            UIBarButtonItem(title: "Table", style: .plain, target: self, action: #selector(openTable)),
            UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTapped)),
        ]
    }

    @objc private func cancelTapped() {
        label.text = "Cancel tapped"
    }

    @objc private func addTapped() {
        adds += 1
        label.text = "Add tapped \(adds)"
    }

    @objc private func openTable() {
        navigationController?.pushViewController(TableController(), animated: true)
    }
}
