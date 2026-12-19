import UIKit
import SwiftUI

class ConstraintExample6ViewController: UIViewController {
    private let button4View = UIButton(type: .system)
    private let button5View = UIButton(type: .system)
    private let button6View = UIButton(type: .system)
    private let textView3View = UILabel()
    private let button7View = UIButton(type: .system)
    private let button8View = UIButton(type: .system)
    private let button9View = UIButton(type: .system)
    private let button10View = UIButton(type: .system)
    private let button8ViewChain0 = UILayoutGuide()
    private let button8ViewChain1 = UILayoutGuide()
    private let button8ViewChain2 = UILayoutGuide()
    private let button8ViewChain3 = UILayoutGuide()
    private let button4ViewChain0 = UILayoutGuide()
    private let button4ViewChain1 = UILayoutGuide()

    override func viewDidLoad() {
        super.viewDidLoad()
        textView3View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        textView3View.font = UIFont.systemFont(ofSize: 30)
        button4View.setTitle("B4", for: .normal)
        button5View.setTitle("B5", for: .normal)
        button6View.setTitle("B6", for: .normal)
        textView3View.text = "Basic Chains"
        button7View.setTitle("B7", for: .normal)
        button8View.setTitle("B8", for: .normal)
        button9View.setTitle("B9", for: .normal)
        button10View.setTitle("B10", for: .normal)

        view.addSubview(button4View)
        view.addSubview(button5View)
        view.addSubview(button6View)
        view.addSubview(textView3View)
        view.addSubview(button7View)
        view.addSubview(button8View)
        view.addSubview(button9View)
        view.addSubview(button10View)

        button4View.translatesAutoresizingMaskIntoConstraints = false
        button5View.translatesAutoresizingMaskIntoConstraints = false
        button6View.translatesAutoresizingMaskIntoConstraints = false
        textView3View.translatesAutoresizingMaskIntoConstraints = false
        button7View.translatesAutoresizingMaskIntoConstraints = false
        button8View.translatesAutoresizingMaskIntoConstraints = false
        button9View.translatesAutoresizingMaskIntoConstraints = false
        button10View.translatesAutoresizingMaskIntoConstraints = false

        view.addLayoutGuide(button8ViewChain0)
        view.addLayoutGuide(button8ViewChain1)
        view.addLayoutGuide(button8ViewChain2)
        view.addLayoutGuide(button8ViewChain3)
        view.addLayoutGuide(button4ViewChain0)
        view.addLayoutGuide(button4ViewChain1)

        NSLayoutConstraint.activate([
            button4View.rightAnchor.constraint(equalTo: button5View.rightAnchor),
            button4View.widthAnchor.constraint(equalToConstant: 88),
            button4View.heightAnchor.constraint(equalToConstant: 48),
            button5View.rightAnchor.constraint(equalTo: button6View.rightAnchor),
            button5View.widthAnchor.constraint(equalToConstant: 88),
            button5View.heightAnchor.constraint(equalToConstant: 48),
            button6View.rightAnchor.constraint(equalTo: button7View.rightAnchor),
            button6View.widthAnchor.constraint(equalToConstant: 88),
            button6View.heightAnchor.constraint(equalToConstant: 48),
            textView3View.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textView3View.widthAnchor.constraint(equalToConstant: 240),
            textView3View.topAnchor.constraint(equalTo: view.topAnchor, constant: 20),
            textView3View.heightAnchor.constraint(equalToConstant: 40),
            button7View.rightAnchor.constraint(equalTo: button8View.rightAnchor),
            button7View.widthAnchor.constraint(equalToConstant: 88),
            button7View.heightAnchor.constraint(equalToConstant: 48),
            button8View.widthAnchor.constraint(equalToConstant: 88),
            button8View.heightAnchor.constraint(equalToConstant: 48),
            button9View.widthAnchor.constraint(equalToConstant: 88),
            button9View.topAnchor.constraint(equalTo: button8View.topAnchor),
            button9View.heightAnchor.constraint(equalToConstant: 48),
            button10View.widthAnchor.constraint(equalToConstant: 88),
            button10View.topAnchor.constraint(equalTo: button9View.topAnchor),
            button10View.heightAnchor.constraint(equalToConstant: 48),
            button8ViewChain0.leftAnchor.constraint(equalTo: view.leftAnchor),
            button8View.leftAnchor.constraint(equalTo: button8ViewChain0.rightAnchor),
            button8ViewChain1.widthAnchor.constraint(equalTo: button8ViewChain0.widthAnchor),
            button8ViewChain1.leftAnchor.constraint(equalTo: button8View.rightAnchor),
            button9View.leftAnchor.constraint(equalTo: button8ViewChain1.rightAnchor),
            button8ViewChain2.widthAnchor.constraint(equalTo: button8ViewChain0.widthAnchor),
            button8ViewChain2.leftAnchor.constraint(equalTo: button9View.rightAnchor),
            button10View.leftAnchor.constraint(equalTo: button8ViewChain2.rightAnchor),
            button8ViewChain3.widthAnchor.constraint(equalTo: button8ViewChain0.widthAnchor),
            button8ViewChain3.leftAnchor.constraint(equalTo: button10View.rightAnchor),
            button8ViewChain3.rightAnchor.constraint(equalTo: view.rightAnchor),
            button5View.topAnchor.constraint(equalTo: button4View.bottomAnchor),
            button6View.topAnchor.constraint(equalTo: button5View.bottomAnchor),
            button7View.topAnchor.constraint(equalTo: button6View.bottomAnchor),
            button8View.topAnchor.constraint(equalTo: button7View.bottomAnchor),
            button4ViewChain0.topAnchor.constraint(equalTo: view.topAnchor),
            button4View.topAnchor.constraint(equalTo: button4ViewChain0.bottomAnchor),
            button4ViewChain1.topAnchor.constraint(equalTo: button8View.bottomAnchor),
            button4ViewChain1.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            NSLayoutConstraint(item: button4ViewChain0, attribute: .height, relatedBy: .equal, toItem: button4ViewChain1, attribute: .height, multiplier: 2.846153846153846, constant: 0)
        ])
    }
}

struct ConstraintExample6ViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ConstraintExample6ViewController { ConstraintExample6ViewController() }
    func updateUIViewController(_ uiViewController: ConstraintExample6ViewController, context: Context) {}
}
