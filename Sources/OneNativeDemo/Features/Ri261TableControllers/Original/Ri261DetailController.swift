import UIKit

class Ri261DetailController: UIViewController {
    private let name: String
    private let label = UILabel()
    private let button = UIButton(type: .system)
    private let slider = UISlider()
    private let segments = UISegmentedControl(items: ["A", "B"])
    private let spinner = UIActivityIndicatorView(style: .medium)

    init(name: String) {
        self.name = name
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        label.text = name
        button.setTitle("Delete", for: .normal)
        button.addTarget(self, action: #selector(deleteTapped), for: .touchUpInside)
        slider.addTarget(self, action: #selector(slid(_:)), for: .valueChanged)
        segments.selectedSegmentIndex = 0
        let stack = UIStackView(arrangedSubviews: [label, slider, segments, spinner, button])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
        NotificationCenter.default.addObserver(self, selector: #selector(reload), name: UIApplication.didBecomeActiveNotification, object: nil)
    }

    @objc private func reload() {
        spinner.startAnimating()
    }

    @objc private func slid(_ sender: UISlider) {
        label.text = "\(Int(sender.value * 100))%"
    }

    @objc private func deleteTapped() {
        let alert = UIAlertController(title: "Delete?", message: nil, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Yes", style: .destructive) { [weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        })
        alert.addAction(UIAlertAction(title: "No", style: .cancel))
        present(alert, animated: true)
    }
}
