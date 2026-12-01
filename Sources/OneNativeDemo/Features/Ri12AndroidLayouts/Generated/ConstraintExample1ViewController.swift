import UIKit
import SwiftUI

class ConstraintExample1ViewController: UIViewController {
    private let button3View = UIButton(type: .system)
    private let textView2View = UILabel()
    private let button31View = UIButton(type: .system)
    private let button32View = UIButton(type: .system)
    private let button33View = UIButton(type: .system)
    private let button34View = UIButton(type: .system)
    private let button32ViewBiasTop = UILayoutGuide()
    private let button32ViewBiasBottom = UILayoutGuide()
    private let button34ViewBiasLeft = UILayoutGuide()
    private let button34ViewBiasRight = UILayoutGuide()
    private let button34ViewBiasTop = UILayoutGuide()
    private let button34ViewBiasBottom = UILayoutGuide()

    override func viewDidLoad() {
        super.viewDidLoad()
        textView2View.font = UIFont.systemFont(ofSize: 30)
        button3View.setTitle("Centered Button", for: .normal)
        textView2View.text = "Basic Centering"
        button31View.setTitle("Button", for: .normal)
        button32View.setTitle("Button", for: .normal)
        button33View.setTitle("Button", for: .normal)
        button34View.setTitle("Button", for: .normal)

        view.addSubview(button3View)
        view.addSubview(textView2View)
        view.addSubview(button31View)
        view.addSubview(button32View)
        view.addSubview(button33View)
        view.addSubview(button34View)

        button3View.translatesAutoresizingMaskIntoConstraints = false
        textView2View.translatesAutoresizingMaskIntoConstraints = false
        button31View.translatesAutoresizingMaskIntoConstraints = false
        button32View.translatesAutoresizingMaskIntoConstraints = false
        button33View.translatesAutoresizingMaskIntoConstraints = false
        button34View.translatesAutoresizingMaskIntoConstraints = false

        view.addLayoutGuide(button32ViewBiasTop)
        view.addLayoutGuide(button32ViewBiasBottom)
        view.addLayoutGuide(button34ViewBiasLeft)
        view.addLayoutGuide(button34ViewBiasRight)
        view.addLayoutGuide(button34ViewBiasTop)
        view.addLayoutGuide(button34ViewBiasBottom)

        NSLayoutConstraint.activate([
            button3View.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button3View.widthAnchor.constraint(equalToConstant: 201),
            button3View.topAnchor.constraint(equalTo: textView2View.bottomAnchor, constant: 31),
            textView2View.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textView2View.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            button31View.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button31View.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -24),
            button32View.leftAnchor.constraint(equalTo: button31View.leftAnchor),
            button32ViewBiasTop.topAnchor.constraint(equalTo: button3View.topAnchor, constant: 225),
            button32ViewBiasTop.bottomAnchor.constraint(equalTo: button32View.topAnchor),
            button32ViewBiasBottom.topAnchor.constraint(equalTo: button32View.bottomAnchor),
            button32ViewBiasBottom.bottomAnchor.constraint(equalTo: button31View.bottomAnchor, constant: -224),
            button32ViewBiasTop.heightAnchor.constraint(equalTo: button32ViewBiasBottom.heightAnchor),
            button33View.centerXAnchor.constraint(equalTo: button3View.rightAnchor),
            button33View.centerYAnchor.constraint(equalTo: button32View.topAnchor),
            button34ViewBiasLeft.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            button34ViewBiasLeft.rightAnchor.constraint(equalTo: button34View.leftAnchor),
            button34ViewBiasRight.leftAnchor.constraint(equalTo: button34View.rightAnchor),
            button34ViewBiasRight.rightAnchor.constraint(equalTo: button3View.rightAnchor),
            NSLayoutConstraint(item: button34ViewBiasLeft, attribute: .width, relatedBy: .equal, toItem: button34ViewBiasRight, attribute: .width, multiplier: 1.0833333333333335, constant: 0),
            button34ViewBiasTop.topAnchor.constraint(equalTo: button3View.topAnchor, constant: 112),
            button34ViewBiasTop.bottomAnchor.constraint(equalTo: button34View.topAnchor),
            button34ViewBiasBottom.topAnchor.constraint(equalTo: button34View.bottomAnchor),
            button34ViewBiasBottom.bottomAnchor.constraint(equalTo: button32View.bottomAnchor, constant: -113),
            button34ViewBiasTop.heightAnchor.constraint(equalTo: button34ViewBiasBottom.heightAnchor)
        ])
    }
}

struct ConstraintExample1ViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ConstraintExample1ViewController { ConstraintExample1ViewController() }
    func updateUIViewController(_ uiViewController: ConstraintExample1ViewController, context: Context) {}
}
