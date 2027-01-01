import UIKit

// ri-346: a pushed screen with a longer title button and a disabled one; its left side is the back arrow.
class TableController: UIViewController {
    private let label = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Table"
        view.backgroundColor = .white
        label.text = "Nothing selected"
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
        let edit = UIBarButtonItem(title: "Edit", style: .plain, target: self, action: #selector(editTapped))
        edit.isEnabled = false
        navigationItem.rightBarButtonItems = [
            UIBarButtonItem(title: "Select all", style: .plain, target: self, action: #selector(selectAll)),
            edit,
        ]
    }

    @objc private func selectAll() {
        label.text = "All selected"
    }

    @objc private func editTapped() {
        label.text = "Edit tapped"
    }
}
