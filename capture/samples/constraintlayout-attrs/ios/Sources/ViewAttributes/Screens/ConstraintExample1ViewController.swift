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
    private let button34ViewBiasBegin = UILayoutGuide()
    private let button34ViewBiasEnd = UILayoutGuide()
    private let button34ViewBiasPart1 = UILayoutGuide()
    private let button34ViewBiasPart2 = UILayoutGuide()
    private let button34ViewBiasPoint = UILayoutGuide()
    private let button34ViewBiasTop = UILayoutGuide()
    private let button34ViewBiasBottom = UILayoutGuide()
    /// Android resolves marginStart/marginEnd (and a viewStart/viewEnd text alignment) by the layout direction: what reads one picks its value from this.
    private var isRightToLeft: Bool { view.effectiveUserInterfaceLayoutDirection == .rightToLeft }

    override func viewDidLoad() {
        super.viewDidLoad()
        textView2View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        textView2View.font = UIFont.systemFont(ofSize: 30)
        button3View.setTitle("Centered", for: .normal)
        textView2View.text = "Basic Centering"
        button31View.setTitle("B31", for: .normal)
        button32View.setTitle("B32", for: .normal)
        button33View.setTitle("B33", for: .normal)
        button34View.setTitle("B34", for: .normal)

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
        view.addLayoutGuide(button34ViewBiasBegin)
        view.addLayoutGuide(button34ViewBiasEnd)
        view.addLayoutGuide(button34ViewBiasPart1)
        view.addLayoutGuide(button34ViewBiasPart2)
        view.addLayoutGuide(button34ViewBiasPoint)
        view.addLayoutGuide(button34ViewBiasTop)
        view.addLayoutGuide(button34ViewBiasBottom)

        NSLayoutConstraint.activate([
            button3View.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button3View.widthAnchor.constraint(equalToConstant: 201),
            button3View.topAnchor.constraint(equalTo: textView2View.bottomAnchor, constant: 31),
            button3View.heightAnchor.constraint(equalToConstant: 48),
            textView2View.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textView2View.widthAnchor.constraint(equalToConstant: 240),
            textView2View.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            textView2View.heightAnchor.constraint(equalToConstant: 40),
            button31View.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button31View.widthAnchor.constraint(equalToConstant: 88),
            button31View.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -24),
            button31View.heightAnchor.constraint(equalToConstant: 48),
            button32View.leftAnchor.constraint(equalTo: button31View.leftAnchor),
            button32View.widthAnchor.constraint(equalToConstant: 88),
            button32ViewBiasTop.topAnchor.constraint(equalTo: button3View.topAnchor, constant: 225),
            button32ViewBiasTop.bottomAnchor.constraint(equalTo: button32View.topAnchor),
            button32ViewBiasBottom.topAnchor.constraint(equalTo: button32View.bottomAnchor),
            button32ViewBiasBottom.bottomAnchor.constraint(equalTo: button31View.bottomAnchor, constant: -224),
            button32ViewBiasTop.heightAnchor.constraint(equalTo: button32ViewBiasBottom.heightAnchor),
            button32View.heightAnchor.constraint(equalToConstant: 48),
            button33View.centerXAnchor.constraint(equalTo: button3View.rightAnchor),
            button33View.widthAnchor.constraint(equalToConstant: 88),
            button33View.centerYAnchor.constraint(equalTo: button32View.topAnchor),
            button33View.heightAnchor.constraint(equalToConstant: 48),
            button34ViewBiasBegin.leftAnchor.constraint(equalTo: view.leftAnchor),
            button34ViewBiasBegin.rightAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            button34ViewBiasEnd.leftAnchor.constraint(equalTo: view.leftAnchor),
            button34ViewBiasEnd.rightAnchor.constraint(equalTo: button3View.rightAnchor, constant: isRightToLeft ? -16 : 0),
            button34ViewBiasPart1.leftAnchor.constraint(equalTo: view.leftAnchor),
            NSLayoutConstraint(item: button34ViewBiasPart1, attribute: .width, relatedBy: .equal, toItem: button34ViewBiasBegin, attribute: .width, multiplier: 0.48, constant: 0),
            button34ViewBiasPart2.leftAnchor.constraint(equalTo: button34ViewBiasPart1.rightAnchor),
            NSLayoutConstraint(item: button34ViewBiasPart2, attribute: .width, relatedBy: .equal, toItem: button34ViewBiasEnd, attribute: .width, multiplier: 0.52, constant: 0),
            button34ViewBiasPoint.leftAnchor.constraint(equalTo: button34View.leftAnchor),
            NSLayoutConstraint(item: button34ViewBiasPoint, attribute: .width, relatedBy: .equal, toItem: button34View, attribute: .width, multiplier: 0.52, constant: 0),
            button34ViewBiasPoint.rightAnchor.constraint(equalTo: button34ViewBiasPart2.rightAnchor),
            button34View.widthAnchor.constraint(equalToConstant: 88),
            button34ViewBiasTop.topAnchor.constraint(equalTo: button3View.topAnchor, constant: 112),
            button34ViewBiasTop.bottomAnchor.constraint(equalTo: button34View.topAnchor),
            button34ViewBiasBottom.topAnchor.constraint(equalTo: button34View.bottomAnchor),
            button34ViewBiasBottom.bottomAnchor.constraint(equalTo: button32View.bottomAnchor, constant: -113),
            button34ViewBiasTop.heightAnchor.constraint(equalTo: button34ViewBiasBottom.heightAnchor),
            button34View.heightAnchor.constraint(equalToConstant: 48)
        ])
    }
}

struct ConstraintExample1ViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ConstraintExample1ViewController { ConstraintExample1ViewController() }
    func updateUIViewController(_ uiViewController: ConstraintExample1ViewController, context: Context) {}
}
