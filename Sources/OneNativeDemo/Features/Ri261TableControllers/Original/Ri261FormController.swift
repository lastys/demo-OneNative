import UIKit

class Ri261FormController: UITableViewController, UITextFieldDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    private let field = UITextField()
    private let photoView = UIImageView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Form"
        field.placeholder = "Name"
        field.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .camera, target: self, action: #selector(pick))
        refreshControl = UIRefreshControl()
        refreshControl?.addTarget(self, action: #selector(refresh), for: .valueChanged)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 2
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let content: UIView = indexPath.row == 0 ? field : photoView
        content.translatesAutoresizingMaskIntoConstraints = false
        cell.contentView.addSubview(content)
        NSLayoutConstraint.activate([
            content.topAnchor.constraint(equalTo: cell.contentView.topAnchor, constant: 8),
            content.bottomAnchor.constraint(equalTo: cell.contentView.bottomAnchor, constant: -8),
            content.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor, constant: 16),
            content.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor, constant: -16)
        ])
        return cell
    }

    override func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let clear = UIContextualAction(style: .destructive, title: "Clear") { [weak self] _, _, done in
            self?.field.text = nil
            done(true)
        }
        return UISwipeActionsConfiguration(actions: [clear])
    }

    @objc private func refresh() {
        URLSession.shared.dataTask(with: URL(string: "https://example.com/names.json")!) { [weak self] data, _, _ in
            guard let data = data, let names = try? JSONDecoder().decode([String].self, from: data) else { return }
            DispatchQueue.main.async {
                self?.title = names.first
                self?.refreshControl?.endRefreshing()
            }
        }.resume()
    }

    @objc private func pick() {
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.delegate = self
        present(picker, animated: true)
    }

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        photoView.image = info[.originalImage] as? UIImage
        picker.dismiss(animated: true)
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
