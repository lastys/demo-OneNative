import UIKit
import SwiftUI

class ConstraintExample2ViewController: UIViewController {
    private let button4View = UIButton(type: .system)
    private let button5View = UIButton(type: .system)
    private let button6View = UIButton(type: .system)
    private let textView3View = UILabel()
    private let button7View = UIButton(type: .system)
    private let button8View = UIButton(type: .system)
    private let button27View = UIButton(type: .system)
    private let button28View = UIButton(type: .system)
    private let button29View = UIButton(type: .system)
    private let button28ViewChain0 = UILayoutGuide()
    private let button28ViewChain1 = UILayoutGuide()
    private let button28ViewChain2 = UILayoutGuide()
    private let button28ViewChain3 = UILayoutGuide()

    override func viewDidLoad() {
        super.viewDidLoad()
        button4View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button5View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button6View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        textView3View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        textView3View.font = UIFont.systemFont(ofSize: 14)
        button7View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button8View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button27View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button28View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button29View.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button4View.setTitle("B4", for: .normal)
        button5View.setTitle("B5", for: .normal)
        button6View.setTitle("B6", for: .normal)
        textView3View.text = "Arrange"
        button7View.setTitle("B7", for: .normal)
        button8View.setTitle("B8", for: .normal)
        button27View.setTitle("B27", for: .normal)
        button28View.setTitle("B28", for: .normal)
        button29View.setTitle("B29", for: .normal)

        view.addSubview(button4View)
        view.addSubview(button5View)
        view.addSubview(button6View)
        view.addSubview(textView3View)
        view.addSubview(button7View)
        view.addSubview(button8View)
        view.addSubview(button27View)
        view.addSubview(button28View)
        view.addSubview(button29View)

        button4View.translatesAutoresizingMaskIntoConstraints = false
        button5View.translatesAutoresizingMaskIntoConstraints = false
        button6View.translatesAutoresizingMaskIntoConstraints = false
        textView3View.translatesAutoresizingMaskIntoConstraints = false
        button7View.translatesAutoresizingMaskIntoConstraints = false
        button8View.translatesAutoresizingMaskIntoConstraints = false
        button27View.translatesAutoresizingMaskIntoConstraints = false
        button28View.translatesAutoresizingMaskIntoConstraints = false
        button29View.translatesAutoresizingMaskIntoConstraints = false

        view.addLayoutGuide(button28ViewChain0)
        view.addLayoutGuide(button28ViewChain1)
        view.addLayoutGuide(button28ViewChain2)
        view.addLayoutGuide(button28ViewChain3)

        NSLayoutConstraint.activate([
            button4View.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button4View.bottomAnchor.constraint(equalTo: button5View.topAnchor, constant: -19),
            button4View.heightAnchor.constraint(equalToConstant: 48),
            NSLayoutConstraint(item: button4View, attribute: .width, relatedBy: .equal, toItem: button4View, attribute: .height, multiplier: 1.7777777778, constant: 0),
            button5View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 8),
            button5View.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -8),
            button5View.bottomAnchor.constraint(equalTo: button6View.topAnchor, constant: -16),
            button5View.heightAnchor.constraint(equalToConstant: 48),
            button6View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 8),
            button6View.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -8),
            button6View.bottomAnchor.constraint(equalTo: button7View.topAnchor, constant: -16),
            button6View.heightAnchor.constraint(equalToConstant: 48),
            textView3View.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textView3View.widthAnchor.constraint(equalToConstant: 160),
            textView3View.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            textView3View.heightAnchor.constraint(equalToConstant: 40),
            button7View.leftAnchor.constraint(equalTo: button6View.leftAnchor),
            button7View.rightAnchor.constraint(equalTo: button6View.rightAnchor),
            button7View.bottomAnchor.constraint(equalTo: button8View.topAnchor, constant: -16),
            button7View.heightAnchor.constraint(equalToConstant: 48),
            button8View.leftAnchor.constraint(equalTo: button7View.leftAnchor),
            button8View.rightAnchor.constraint(equalTo: button7View.rightAnchor),
            button8View.bottomAnchor.constraint(equalTo: button27View.topAnchor, constant: -104),
            button8View.heightAnchor.constraint(equalToConstant: 48),
            button27View.widthAnchor.constraint(equalToConstant: 88),
            button27View.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -38),
            button27View.heightAnchor.constraint(equalToConstant: 48),
            button28View.widthAnchor.constraint(equalToConstant: 88),
            button28View.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -38),
            button28View.heightAnchor.constraint(equalToConstant: 48),
            button29View.widthAnchor.constraint(equalToConstant: 88),
            button29View.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -38),
            button29View.heightAnchor.constraint(equalToConstant: 48),
            button28ViewChain0.leftAnchor.constraint(equalTo: view.leftAnchor),
            button28View.leftAnchor.constraint(equalTo: button28ViewChain0.rightAnchor),
            button28ViewChain1.widthAnchor.constraint(equalTo: button28ViewChain0.widthAnchor),
            button28ViewChain1.leftAnchor.constraint(equalTo: button28View.rightAnchor),
            button27View.leftAnchor.constraint(equalTo: button28ViewChain1.rightAnchor),
            button28ViewChain2.widthAnchor.constraint(equalTo: button28ViewChain0.widthAnchor),
            button28ViewChain2.leftAnchor.constraint(equalTo: button27View.rightAnchor),
            button29View.leftAnchor.constraint(equalTo: button28ViewChain2.rightAnchor),
            button28ViewChain3.widthAnchor.constraint(equalTo: button28ViewChain0.widthAnchor),
            button28ViewChain3.leftAnchor.constraint(equalTo: button29View.rightAnchor),
            button28ViewChain3.rightAnchor.constraint(equalTo: view.rightAnchor)
        ])
    }
}

struct ConstraintExample2ViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ConstraintExample2ViewController { ConstraintExample2ViewController() }
    func updateUIViewController(_ uiViewController: ConstraintExample2ViewController, context: Context) {}
}
