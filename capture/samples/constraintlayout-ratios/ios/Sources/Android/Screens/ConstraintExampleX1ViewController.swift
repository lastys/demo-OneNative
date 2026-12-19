import UIKit
import SwiftUI

class ConstraintExampleX1ViewController: UIViewController {
    private let button4View = UIButton(type: .system)
    private let button5View = UIButton(type: .system)
    private let button6View = UIButton(type: .system)
    private let textView3View = UILabel()
    private let button7View = UIButton(type: .system)
    private let button8View = UIButton(type: .system)
    private let button9View = UIButton(type: .system)
    private let button10View = UIButton(type: .system)
    private let button11View = UIButton(type: .system)
    private let button12View = UIButton(type: .system)
    private let button13View = UIButton(type: .system)
    private let textView6View = UILabel()
    private let button14View = UIButton(type: .system)
    private let button22View = UIButton(type: .system)
    private let button23View = UIButton(type: .system)
    private let button24View = UIButton(type: .system)
    private let button25View = UIButton(type: .system)
    private let button26View = UIButton(type: .system)
    private let button4ViewChain0 = UILayoutGuide()
    private let button4ViewChain1 = UILayoutGuide()
    private let button4ViewChain2 = UILayoutGuide()
    private let button4ViewChain3 = UILayoutGuide()
    private let button4ViewChain4 = UILayoutGuide()
    private let button5ViewChain0 = UILayoutGuide()
    private let button5ViewChain1 = UILayoutGuide()
    private let button5ViewChain2 = UILayoutGuide()
    private let button5ViewChain3 = UILayoutGuide()
    private let button5ViewChain4 = UILayoutGuide()
    private let button7ViewChain0 = UILayoutGuide()
    private let button7ViewChain1 = UILayoutGuide()
    private let button7ViewChain2 = UILayoutGuide()
    private let button7ViewChain3 = UILayoutGuide()
    private let button7ViewChain4 = UILayoutGuide()
    private let button14ViewChain0 = UILayoutGuide()
    private let button14ViewChain1 = UILayoutGuide()
    private let button14ViewChain2 = UILayoutGuide()
    private let button14ViewChain3 = UILayoutGuide()
    private let button14ViewChain4 = UILayoutGuide()
    private let button7ViewVerticalChain0 = UILayoutGuide()
    private let button7ViewVerticalChain1 = UILayoutGuide()
    private let button7ViewVerticalChain2 = UILayoutGuide()
    private let button7ViewVerticalChain3 = UILayoutGuide()
    private let button7ViewVerticalChain4 = UILayoutGuide()
    private let button8ViewChain0 = UILayoutGuide()
    private let button8ViewChain1 = UILayoutGuide()
    private let button8ViewChain2 = UILayoutGuide()
    private let button8ViewChain3 = UILayoutGuide()
    private let button8ViewChain4 = UILayoutGuide()
    private let button9ViewChain0 = UILayoutGuide()
    private let button9ViewChain1 = UILayoutGuide()
    private let button9ViewChain2 = UILayoutGuide()
    private let button9ViewChain3 = UILayoutGuide()
    private let button9ViewChain4 = UILayoutGuide()
    private let button22ViewChain0 = UILayoutGuide()
    private let button22ViewChain1 = UILayoutGuide()
    private let button22ViewChain2 = UILayoutGuide()
    private let button22ViewChain3 = UILayoutGuide()
    private let button22ViewChain4 = UILayoutGuide()
    /// Android resolves marginStart/marginEnd (and a viewStart/viewEnd text alignment) by the layout direction: what reads one picks its value from this.
    private var isRightToLeft: Bool { view.effectiveUserInterfaceLayoutDirection == .rightToLeft }

    override func viewDidLoad() {
        super.viewDidLoad()
        button4View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button5View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button6View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        textView3View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        textView3View.font = UIFont.systemFont(ofSize: 14)
        button7View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button8View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button9View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button10View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button11View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button12View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button13View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        textView6View.backgroundColor = UIColor(red: 0.733, green: 0.733, blue: 0.6, alpha: 1)
        textView6View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        textView6View.textAlignment = isRightToLeft ? .left : .right
        textView6View.font = UIFont.systemFont(ofSize: 14)
        button14View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button22View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button23View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button24View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button25View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button26View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button4View.setTitle("1", for: .normal)
        button5View.setTitle("4", for: .normal)
        button6View.setTitle("6", for: .normal)
        textView3View.text = "Advanced chains"
        button7View.setTitle("7", for: .normal)
        button8View.setTitle("8", for: .normal)
        button9View.setTitle("9", for: .normal)
        button10View.setTitle("0", for: .normal)
        button11View.setTitle("2", for: .normal)
        button12View.setTitle("3", for: .normal)
        button13View.setTitle("5", for: .normal)
        textView6View.text = "Display"
        button14View.setTitle("Dot", for: .normal)
        button22View.setTitle("Div", for: .normal)
        button23View.setTitle("Mul", for: .normal)
        button24View.setTitle("Add", for: .normal)
        button25View.setTitle("Eq", for: .normal)
        button26View.setTitle("Sub", for: .normal)

        view.addSubview(button4View)
        view.addSubview(button5View)
        view.addSubview(button6View)
        view.addSubview(textView3View)
        view.addSubview(button7View)
        view.addSubview(button8View)
        view.addSubview(button9View)
        view.addSubview(button10View)
        view.addSubview(button11View)
        view.addSubview(button12View)
        view.addSubview(button13View)
        view.addSubview(textView6View)
        view.addSubview(button14View)
        view.addSubview(button22View)
        view.addSubview(button23View)
        view.addSubview(button24View)
        view.addSubview(button25View)
        view.addSubview(button26View)

        button4View.translatesAutoresizingMaskIntoConstraints = false
        button5View.translatesAutoresizingMaskIntoConstraints = false
        button6View.translatesAutoresizingMaskIntoConstraints = false
        textView3View.translatesAutoresizingMaskIntoConstraints = false
        button7View.translatesAutoresizingMaskIntoConstraints = false
        button8View.translatesAutoresizingMaskIntoConstraints = false
        button9View.translatesAutoresizingMaskIntoConstraints = false
        button10View.translatesAutoresizingMaskIntoConstraints = false
        button11View.translatesAutoresizingMaskIntoConstraints = false
        button12View.translatesAutoresizingMaskIntoConstraints = false
        button13View.translatesAutoresizingMaskIntoConstraints = false
        textView6View.translatesAutoresizingMaskIntoConstraints = false
        button14View.translatesAutoresizingMaskIntoConstraints = false
        button22View.translatesAutoresizingMaskIntoConstraints = false
        button23View.translatesAutoresizingMaskIntoConstraints = false
        button24View.translatesAutoresizingMaskIntoConstraints = false
        button25View.translatesAutoresizingMaskIntoConstraints = false
        button26View.translatesAutoresizingMaskIntoConstraints = false

        view.addLayoutGuide(button4ViewChain0)
        view.addLayoutGuide(button4ViewChain1)
        view.addLayoutGuide(button4ViewChain2)
        view.addLayoutGuide(button4ViewChain3)
        view.addLayoutGuide(button4ViewChain4)
        view.addLayoutGuide(button5ViewChain0)
        view.addLayoutGuide(button5ViewChain1)
        view.addLayoutGuide(button5ViewChain2)
        view.addLayoutGuide(button5ViewChain3)
        view.addLayoutGuide(button5ViewChain4)
        view.addLayoutGuide(button7ViewChain0)
        view.addLayoutGuide(button7ViewChain1)
        view.addLayoutGuide(button7ViewChain2)
        view.addLayoutGuide(button7ViewChain3)
        view.addLayoutGuide(button7ViewChain4)
        view.addLayoutGuide(button14ViewChain0)
        view.addLayoutGuide(button14ViewChain1)
        view.addLayoutGuide(button14ViewChain2)
        view.addLayoutGuide(button14ViewChain3)
        view.addLayoutGuide(button14ViewChain4)
        view.addLayoutGuide(button7ViewVerticalChain0)
        view.addLayoutGuide(button7ViewVerticalChain1)
        view.addLayoutGuide(button7ViewVerticalChain2)
        view.addLayoutGuide(button7ViewVerticalChain3)
        view.addLayoutGuide(button7ViewVerticalChain4)
        view.addLayoutGuide(button8ViewChain0)
        view.addLayoutGuide(button8ViewChain1)
        view.addLayoutGuide(button8ViewChain2)
        view.addLayoutGuide(button8ViewChain3)
        view.addLayoutGuide(button8ViewChain4)
        view.addLayoutGuide(button9ViewChain0)
        view.addLayoutGuide(button9ViewChain1)
        view.addLayoutGuide(button9ViewChain2)
        view.addLayoutGuide(button9ViewChain3)
        view.addLayoutGuide(button9ViewChain4)
        view.addLayoutGuide(button22ViewChain0)
        view.addLayoutGuide(button22ViewChain1)
        view.addLayoutGuide(button22ViewChain2)
        view.addLayoutGuide(button22ViewChain3)
        view.addLayoutGuide(button22ViewChain4)

        NSLayoutConstraint.activate([
            button4View.widthAnchor.constraint(equalToConstant: 64),
            button4View.heightAnchor.constraint(equalToConstant: 48),
            button5View.widthAnchor.constraint(equalToConstant: 64),
            button5View.heightAnchor.constraint(equalToConstant: 48),
            button6View.widthAnchor.constraint(equalToConstant: 64),
            button6View.heightAnchor.constraint(equalToConstant: 48),
            textView3View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            textView3View.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -16),
            textView3View.topAnchor.constraint(equalTo: view.topAnchor, constant: 20),
            textView3View.heightAnchor.constraint(equalToConstant: 40),
            button7View.widthAnchor.constraint(equalToConstant: 64),
            button7View.heightAnchor.constraint(equalToConstant: 48),
            button8View.widthAnchor.constraint(equalToConstant: 64),
            button8View.heightAnchor.constraint(equalToConstant: 48),
            button9View.widthAnchor.constraint(equalToConstant: 64),
            button9View.heightAnchor.constraint(equalToConstant: 48),
            button10View.widthAnchor.constraint(equalToConstant: 64),
            button10View.heightAnchor.constraint(equalToConstant: 48),
            button11View.widthAnchor.constraint(equalToConstant: 64),
            button11View.heightAnchor.constraint(equalToConstant: 48),
            button12View.widthAnchor.constraint(equalToConstant: 64),
            button12View.heightAnchor.constraint(equalToConstant: 48),
            button13View.widthAnchor.constraint(equalToConstant: 64),
            button13View.heightAnchor.constraint(equalToConstant: 48),
            textView6View.leftAnchor.constraint(equalTo: button7View.leftAnchor),
            textView6View.rightAnchor.constraint(equalTo: button22View.rightAnchor),
            textView6View.topAnchor.constraint(equalTo: textView3View.bottomAnchor, constant: 24),
            textView6View.heightAnchor.constraint(equalToConstant: 49),
            button14View.widthAnchor.constraint(equalToConstant: 64),
            button14View.heightAnchor.constraint(equalToConstant: 48),
            button22View.widthAnchor.constraint(equalToConstant: 64),
            button22View.heightAnchor.constraint(equalToConstant: 48),
            button23View.widthAnchor.constraint(equalToConstant: 64),
            button23View.heightAnchor.constraint(equalToConstant: 48),
            button24View.widthAnchor.constraint(equalToConstant: 64),
            button24View.heightAnchor.constraint(equalToConstant: 48),
            button25View.widthAnchor.constraint(equalToConstant: 64),
            button25View.heightAnchor.constraint(equalToConstant: 48),
            button26View.widthAnchor.constraint(equalToConstant: 64),
            button26View.heightAnchor.constraint(equalToConstant: 48),
            button4ViewChain0.leftAnchor.constraint(equalTo: view.leftAnchor),
            button4View.leftAnchor.constraint(equalTo: button4ViewChain0.rightAnchor),
            button4ViewChain1.widthAnchor.constraint(equalTo: button4ViewChain0.widthAnchor),
            button4ViewChain1.leftAnchor.constraint(equalTo: button4View.rightAnchor),
            button11View.leftAnchor.constraint(equalTo: button4ViewChain1.rightAnchor),
            button4ViewChain2.widthAnchor.constraint(equalTo: button4ViewChain0.widthAnchor),
            button4ViewChain2.leftAnchor.constraint(equalTo: button11View.rightAnchor),
            button12View.leftAnchor.constraint(equalTo: button4ViewChain2.rightAnchor),
            button4ViewChain3.widthAnchor.constraint(equalTo: button4ViewChain0.widthAnchor),
            button4ViewChain3.leftAnchor.constraint(equalTo: button12View.rightAnchor),
            button24View.leftAnchor.constraint(equalTo: button4ViewChain3.rightAnchor),
            button4ViewChain4.widthAnchor.constraint(equalTo: button4ViewChain0.widthAnchor),
            button4ViewChain4.leftAnchor.constraint(equalTo: button24View.rightAnchor),
            button4ViewChain4.rightAnchor.constraint(equalTo: view.rightAnchor),
            button5ViewChain0.leftAnchor.constraint(equalTo: view.leftAnchor),
            button5View.leftAnchor.constraint(equalTo: button5ViewChain0.rightAnchor),
            button5ViewChain1.widthAnchor.constraint(equalTo: button5ViewChain0.widthAnchor),
            button5ViewChain1.leftAnchor.constraint(equalTo: button5View.rightAnchor),
            button13View.leftAnchor.constraint(equalTo: button5ViewChain1.rightAnchor),
            button5ViewChain2.widthAnchor.constraint(equalTo: button5ViewChain0.widthAnchor),
            button5ViewChain2.leftAnchor.constraint(equalTo: button13View.rightAnchor),
            button6View.leftAnchor.constraint(equalTo: button5ViewChain2.rightAnchor),
            button5ViewChain3.widthAnchor.constraint(equalTo: button5ViewChain0.widthAnchor),
            button5ViewChain3.leftAnchor.constraint(equalTo: button6View.rightAnchor),
            button23View.leftAnchor.constraint(equalTo: button5ViewChain3.rightAnchor),
            button5ViewChain4.widthAnchor.constraint(equalTo: button5ViewChain0.widthAnchor),
            button5ViewChain4.leftAnchor.constraint(equalTo: button23View.rightAnchor),
            button5ViewChain4.rightAnchor.constraint(equalTo: view.rightAnchor),
            button7ViewChain0.leftAnchor.constraint(equalTo: view.leftAnchor),
            button7View.leftAnchor.constraint(equalTo: button7ViewChain0.rightAnchor),
            button7ViewChain1.widthAnchor.constraint(equalTo: button7ViewChain0.widthAnchor),
            button7ViewChain1.leftAnchor.constraint(equalTo: button7View.rightAnchor),
            button8View.leftAnchor.constraint(equalTo: button7ViewChain1.rightAnchor),
            button7ViewChain2.widthAnchor.constraint(equalTo: button7ViewChain0.widthAnchor),
            button7ViewChain2.leftAnchor.constraint(equalTo: button8View.rightAnchor),
            button9View.leftAnchor.constraint(equalTo: button7ViewChain2.rightAnchor),
            button7ViewChain3.widthAnchor.constraint(equalTo: button7ViewChain0.widthAnchor),
            button7ViewChain3.leftAnchor.constraint(equalTo: button9View.rightAnchor),
            button22View.leftAnchor.constraint(equalTo: button7ViewChain3.rightAnchor),
            button7ViewChain4.widthAnchor.constraint(equalTo: button7ViewChain0.widthAnchor),
            button7ViewChain4.leftAnchor.constraint(equalTo: button22View.rightAnchor),
            button7ViewChain4.rightAnchor.constraint(equalTo: view.rightAnchor),
            button14ViewChain0.leftAnchor.constraint(equalTo: view.leftAnchor),
            button14View.leftAnchor.constraint(equalTo: button14ViewChain0.rightAnchor),
            button14ViewChain1.widthAnchor.constraint(equalTo: button14ViewChain0.widthAnchor),
            button14ViewChain1.leftAnchor.constraint(equalTo: button14View.rightAnchor),
            button10View.leftAnchor.constraint(equalTo: button14ViewChain1.rightAnchor),
            button14ViewChain2.widthAnchor.constraint(equalTo: button14ViewChain0.widthAnchor),
            button14ViewChain2.leftAnchor.constraint(equalTo: button10View.rightAnchor),
            button25View.leftAnchor.constraint(equalTo: button14ViewChain2.rightAnchor),
            button14ViewChain3.widthAnchor.constraint(equalTo: button14ViewChain0.widthAnchor),
            button14ViewChain3.leftAnchor.constraint(equalTo: button25View.rightAnchor),
            button26View.leftAnchor.constraint(equalTo: button14ViewChain3.rightAnchor),
            button14ViewChain4.widthAnchor.constraint(equalTo: button14ViewChain0.widthAnchor),
            button14ViewChain4.leftAnchor.constraint(equalTo: button26View.rightAnchor),
            button14ViewChain4.rightAnchor.constraint(equalTo: view.rightAnchor),
            button7ViewVerticalChain0.topAnchor.constraint(equalTo: textView6View.bottomAnchor),
            button7View.topAnchor.constraint(equalTo: button7ViewVerticalChain0.bottomAnchor),
            button7ViewVerticalChain1.heightAnchor.constraint(equalTo: button7ViewVerticalChain0.heightAnchor),
            button7ViewVerticalChain1.topAnchor.constraint(equalTo: button7View.bottomAnchor),
            button5View.topAnchor.constraint(equalTo: button7ViewVerticalChain1.bottomAnchor),
            button7ViewVerticalChain2.heightAnchor.constraint(equalTo: button7ViewVerticalChain0.heightAnchor),
            button7ViewVerticalChain2.topAnchor.constraint(equalTo: button5View.bottomAnchor),
            button4View.topAnchor.constraint(equalTo: button7ViewVerticalChain2.bottomAnchor),
            button7ViewVerticalChain3.heightAnchor.constraint(equalTo: button7ViewVerticalChain0.heightAnchor),
            button7ViewVerticalChain3.topAnchor.constraint(equalTo: button4View.bottomAnchor),
            button14View.topAnchor.constraint(equalTo: button7ViewVerticalChain3.bottomAnchor),
            button7ViewVerticalChain4.heightAnchor.constraint(equalTo: button7ViewVerticalChain0.heightAnchor),
            button7ViewVerticalChain4.topAnchor.constraint(equalTo: button14View.bottomAnchor),
            button7ViewVerticalChain4.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            button8ViewChain0.topAnchor.constraint(equalTo: textView6View.bottomAnchor),
            button8View.topAnchor.constraint(equalTo: button8ViewChain0.bottomAnchor),
            button8ViewChain1.heightAnchor.constraint(equalTo: button8ViewChain0.heightAnchor),
            button8ViewChain1.topAnchor.constraint(equalTo: button8View.bottomAnchor),
            button13View.topAnchor.constraint(equalTo: button8ViewChain1.bottomAnchor),
            button8ViewChain2.heightAnchor.constraint(equalTo: button8ViewChain0.heightAnchor),
            button8ViewChain2.topAnchor.constraint(equalTo: button13View.bottomAnchor),
            button11View.topAnchor.constraint(equalTo: button8ViewChain2.bottomAnchor),
            button8ViewChain3.heightAnchor.constraint(equalTo: button8ViewChain0.heightAnchor),
            button8ViewChain3.topAnchor.constraint(equalTo: button11View.bottomAnchor),
            button10View.topAnchor.constraint(equalTo: button8ViewChain3.bottomAnchor),
            button8ViewChain4.heightAnchor.constraint(equalTo: button8ViewChain0.heightAnchor),
            button8ViewChain4.topAnchor.constraint(equalTo: button10View.bottomAnchor),
            button8ViewChain4.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            button9ViewChain0.topAnchor.constraint(equalTo: textView6View.bottomAnchor),
            button9View.topAnchor.constraint(equalTo: button9ViewChain0.bottomAnchor),
            button9ViewChain1.heightAnchor.constraint(equalTo: button9ViewChain0.heightAnchor),
            button9ViewChain1.topAnchor.constraint(equalTo: button9View.bottomAnchor),
            button6View.topAnchor.constraint(equalTo: button9ViewChain1.bottomAnchor),
            button9ViewChain2.heightAnchor.constraint(equalTo: button9ViewChain0.heightAnchor),
            button9ViewChain2.topAnchor.constraint(equalTo: button6View.bottomAnchor),
            button12View.topAnchor.constraint(equalTo: button9ViewChain2.bottomAnchor),
            button9ViewChain3.heightAnchor.constraint(equalTo: button9ViewChain0.heightAnchor),
            button9ViewChain3.topAnchor.constraint(equalTo: button12View.bottomAnchor),
            button25View.topAnchor.constraint(equalTo: button9ViewChain3.bottomAnchor),
            button9ViewChain4.heightAnchor.constraint(equalTo: button9ViewChain0.heightAnchor),
            button9ViewChain4.topAnchor.constraint(equalTo: button25View.bottomAnchor),
            button9ViewChain4.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            button22ViewChain0.topAnchor.constraint(equalTo: textView6View.bottomAnchor),
            button22View.topAnchor.constraint(equalTo: button22ViewChain0.bottomAnchor),
            button22ViewChain1.heightAnchor.constraint(equalTo: button22ViewChain0.heightAnchor),
            button22ViewChain1.topAnchor.constraint(equalTo: button22View.bottomAnchor),
            button23View.topAnchor.constraint(equalTo: button22ViewChain1.bottomAnchor),
            button22ViewChain2.heightAnchor.constraint(equalTo: button22ViewChain0.heightAnchor),
            button22ViewChain2.topAnchor.constraint(equalTo: button23View.bottomAnchor),
            button24View.topAnchor.constraint(equalTo: button22ViewChain2.bottomAnchor),
            button22ViewChain3.heightAnchor.constraint(equalTo: button22ViewChain0.heightAnchor),
            button22ViewChain3.topAnchor.constraint(equalTo: button24View.bottomAnchor),
            button26View.topAnchor.constraint(equalTo: button22ViewChain3.bottomAnchor),
            button22ViewChain4.heightAnchor.constraint(equalTo: button22ViewChain0.heightAnchor),
            button22ViewChain4.topAnchor.constraint(equalTo: button26View.bottomAnchor),
            button22ViewChain4.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}

struct ConstraintExampleX1ViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ConstraintExampleX1ViewController { ConstraintExampleX1ViewController() }
    func updateUIViewController(_ uiViewController: ConstraintExampleX1ViewController, context: Context) {}
}
