import UIKit
import SwiftUI

class ConstraintExample5ViewController: UIViewController {
    private let textView3View = UILabel()
    private let textView4View = UILabel()
    private let textView5View = UILabel()
    private let imageViewView = UIImageView()
    private let imageButtonView = UIButton(type: .custom)

    override func viewDidLoad() {
        super.viewDidLoad()
        textView3View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        textView3View.font = UIFont.systemFont(ofSize: 14)
        textView4View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        textView4View.font = UIFont.systemFont(ofSize: 14)
        textView5View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        textView5View.font = UIFont.systemFont(ofSize: 14)
        imageViewView.image = UIImage(named: "lake")
        imageViewView.contentMode = .scaleAspectFill
        imageViewView.clipsToBounds = true
        imageViewView.accessibilityLabel = "Lake Tahoe image"
        imageButtonView.setImage(UIImage(named: "ic_android_black_24dp"), for: .normal)
        imageButtonView.accessibilityLabel = "Android button"
        textView3View.text = "Aspect Ratio"
        textView4View.text = "Big icon"
        textView5View.text = "Text"

        view.addSubview(textView3View)
        view.addSubview(textView4View)
        view.addSubview(textView5View)
        view.addSubview(imageViewView)
        view.addSubview(imageButtonView)

        textView3View.translatesAutoresizingMaskIntoConstraints = false
        textView4View.translatesAutoresizingMaskIntoConstraints = false
        textView5View.translatesAutoresizingMaskIntoConstraints = false
        imageViewView.translatesAutoresizingMaskIntoConstraints = false
        imageButtonView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            textView3View.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textView3View.widthAnchor.constraint(equalToConstant: 200),
            textView3View.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            textView3View.heightAnchor.constraint(equalToConstant: 40),
            textView4View.leftAnchor.constraint(equalTo: imageButtonView.rightAnchor, constant: 8),
            textView4View.widthAnchor.constraint(equalToConstant: 120),
            textView4View.topAnchor.constraint(equalTo: imageViewView.bottomAnchor, constant: 24),
            textView4View.heightAnchor.constraint(equalToConstant: 32),
            textView5View.leftAnchor.constraint(equalTo: textView4View.leftAnchor),
            textView5View.widthAnchor.constraint(equalToConstant: 120),
            textView5View.topAnchor.constraint(equalTo: textView4View.bottomAnchor),
            textView5View.heightAnchor.constraint(equalToConstant: 32),
            imageViewView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            imageViewView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -16),
            imageViewView.topAnchor.constraint(equalTo: textView3View.bottomAnchor, constant: 16),
            NSLayoutConstraint(item: imageViewView, attribute: .height, relatedBy: .equal, toItem: imageViewView, attribute: .width, multiplier: 0.5625, constant: 0),
            imageButtonView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            imageButtonView.topAnchor.constraint(equalTo: textView4View.topAnchor),
            imageButtonView.bottomAnchor.constraint(equalTo: textView5View.bottomAnchor),
            imageButtonView.widthAnchor.constraint(equalTo: imageButtonView.heightAnchor)
        ])
    }
}

struct ConstraintExample5ViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ConstraintExample5ViewController { ConstraintExample5ViewController() }
    func updateUIViewController(_ uiViewController: ConstraintExample5ViewController, context: Context) {}
}
