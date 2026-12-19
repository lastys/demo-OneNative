import UIKit
import SwiftUI

class ConstraintsetExampleMainViewController: UIViewController {
    private let imageViewView = UIImageView()
    private let textView9View = UILabel()
    private let textView11View = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        imageViewView.image = UIImage(named: "lake")
        imageViewView.contentMode = .scaleAspectFill
        imageViewView.clipsToBounds = true
        imageViewView.accessibilityLabel = "Lake Tahoe image"
        textView9View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        textView9View.font = UIFont.systemFont(ofSize: 14)
        textView11View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        textView11View.font = UIFont.systemFont(ofSize: 14)
        textView9View.text = "Lake Tahoe"
        textView11View.text = "Description"

        view.addSubview(imageViewView)
        view.addSubview(textView9View)
        view.addSubview(textView11View)

        imageViewView.translatesAutoresizingMaskIntoConstraints = false
        textView9View.translatesAutoresizingMaskIntoConstraints = false
        textView11View.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            imageViewView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 8),
            imageViewView.topAnchor.constraint(equalTo: textView9View.topAnchor),
            imageViewView.bottomAnchor.constraint(equalTo: textView9View.bottomAnchor),
            NSLayoutConstraint(item: imageViewView, attribute: .width, relatedBy: .equal, toItem: imageViewView, attribute: .height, multiplier: 1.7777777778, constant: 0),
            textView9View.leftAnchor.constraint(equalTo: imageViewView.rightAnchor, constant: 8),
            textView9View.widthAnchor.constraint(equalToConstant: 180),
            textView9View.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            textView9View.heightAnchor.constraint(equalToConstant: 40),
            textView11View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 8),
            textView11View.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -8),
            textView11View.topAnchor.constraint(equalTo: imageViewView.bottomAnchor, constant: 24),
            textView11View.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8)
        ])
    }
}

struct ConstraintsetExampleMainViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ConstraintsetExampleMainViewController { ConstraintsetExampleMainViewController() }
    func updateUIViewController(_ uiViewController: ConstraintsetExampleMainViewController, context: Context) {}
}
