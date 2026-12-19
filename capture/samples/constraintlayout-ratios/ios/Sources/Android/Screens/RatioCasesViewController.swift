import UIKit
import SwiftUI

class RatioCasesViewController: UIViewController {
    private let r1View = UIView()
    private let r2View = UIView()
    private let r3View = UIView()
    private let r4View = UIView()
    private let r6View = UIView()
    private let r5View = UIView()
    private let z1View = UILabel()
    private let z2View = UILabel()
    private let c1View = UIView()
    private let c2View = UIView()
    private let c3View = UIView()

    override func viewDidLoad() {
        super.viewDidLoad()
        r1View.backgroundColor = UIColor(red: 0.898, green: 0.451, blue: 0.451, alpha: 1)
        r1View.accessibilityLabel = "R1"
        r2View.backgroundColor = UIColor(red: 0.392, green: 0.71, blue: 0.965, alpha: 1)
        r2View.accessibilityLabel = "R2"
        r3View.backgroundColor = UIColor(red: 0.506, green: 0.78, blue: 0.518, alpha: 1)
        r3View.accessibilityLabel = "R3"
        r4View.backgroundColor = UIColor(red: 1, green: 0.718, blue: 0.302, alpha: 1)
        r4View.accessibilityLabel = "R4"
        r6View.backgroundColor = UIColor(red: 0.729, green: 0.408, blue: 0.784, alpha: 1)
        r6View.accessibilityLabel = "R6"
        r5View.backgroundColor = UIColor(red: 0.302, green: 0.714, blue: 0.675, alpha: 1)
        r5View.accessibilityLabel = "R5"
        z1View.backgroundColor = UIColor(red: 1, green: 0.945, blue: 0.463, alpha: 1)
        z1View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        z1View.font = UIFont.systemFont(ofSize: 16)
        z2View.backgroundColor = UIColor(red: 0.631, green: 0.533, blue: 0.498, alpha: 1)
        z2View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        z2View.font = UIFont.systemFont(ofSize: 16)
        c1View.backgroundColor = UIColor(red: 0.565, green: 0.643, blue: 0.682, alpha: 1)
        c1View.accessibilityLabel = "C1"
        c2View.backgroundColor = UIColor(red: 0.941, green: 0.384, blue: 0.573, alpha: 1)
        c2View.accessibilityLabel = "C2"
        c3View.backgroundColor = UIColor(red: 0.475, green: 0.525, blue: 0.796, alpha: 1)
        c3View.accessibilityLabel = "C3"
        z1View.text = "Z1 wraps"
        z2View.text = "Z2"

        view.addSubview(r1View)
        view.addSubview(r2View)
        view.addSubview(r3View)
        view.addSubview(r4View)
        view.addSubview(r6View)
        view.addSubview(r5View)
        view.addSubview(z1View)
        view.addSubview(z2View)
        view.addSubview(c1View)
        view.addSubview(c2View)
        view.addSubview(c3View)

        r1View.translatesAutoresizingMaskIntoConstraints = false
        r2View.translatesAutoresizingMaskIntoConstraints = false
        r3View.translatesAutoresizingMaskIntoConstraints = false
        r4View.translatesAutoresizingMaskIntoConstraints = false
        r6View.translatesAutoresizingMaskIntoConstraints = false
        r5View.translatesAutoresizingMaskIntoConstraints = false
        z1View.translatesAutoresizingMaskIntoConstraints = false
        z2View.translatesAutoresizingMaskIntoConstraints = false
        c1View.translatesAutoresizingMaskIntoConstraints = false
        c2View.translatesAutoresizingMaskIntoConstraints = false
        c3View.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            r1View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 8),
            r1View.topAnchor.constraint(equalTo: view.topAnchor, constant: 8),
            r1View.heightAnchor.constraint(equalToConstant: 40),
            NSLayoutConstraint(item: r1View, attribute: .width, relatedBy: .equal, toItem: r1View, attribute: .height, multiplier: 1.7777777778, constant: 0),
            r2View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 8),
            r2View.widthAnchor.constraint(equalToConstant: 120),
            r2View.topAnchor.constraint(equalTo: r1View.bottomAnchor, constant: 8),
            NSLayoutConstraint(item: r2View, attribute: .height, relatedBy: .equal, toItem: r2View, attribute: .width, multiplier: 0.5625, constant: 0),
            r3View.leftAnchor.constraint(equalTo: r1View.rightAnchor, constant: 8),
            r3View.topAnchor.constraint(equalTo: r1View.topAnchor),
            r3View.heightAnchor.constraint(equalToConstant: 40),
            NSLayoutConstraint(item: r3View, attribute: .width, relatedBy: .equal, toItem: r3View, attribute: .height, multiplier: 0.5, constant: 0),
            r4View.leftAnchor.constraint(equalTo: r2View.rightAnchor, constant: 8),
            r4View.widthAnchor.constraint(equalToConstant: 120),
            r4View.topAnchor.constraint(equalTo: r2View.topAnchor),
            NSLayoutConstraint(item: r4View, attribute: .height, relatedBy: .equal, toItem: r4View, attribute: .width, multiplier: 0.5, constant: 0),
            r6View.leftAnchor.constraint(equalTo: r4View.rightAnchor, constant: 8),
            r6View.topAnchor.constraint(equalTo: r4View.topAnchor),
            r6View.bottomAnchor.constraint(equalTo: r4View.bottomAnchor),
            r6View.widthAnchor.constraint(equalTo: r6View.heightAnchor),
            r5View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            r5View.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -16),
            r5View.topAnchor.constraint(equalTo: r2View.bottomAnchor, constant: 8),
            NSLayoutConstraint(item: r5View, attribute: .height, relatedBy: .equal, toItem: r5View, attribute: .width, multiplier: 0.5625, constant: 0),
            z1View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 8),
            z1View.topAnchor.constraint(equalTo: r5View.bottomAnchor, constant: 8),
            z1View.heightAnchor.constraint(equalToConstant: 40),
            z2View.leftAnchor.constraint(equalTo: z1View.rightAnchor, constant: 16),
            z2View.widthAnchor.constraint(equalToConstant: 100),
            z2View.firstBaselineAnchor.constraint(equalTo: z1View.firstBaselineAnchor),
            c1View.topAnchor.constraint(equalTo: z1View.bottomAnchor, constant: 16),
            c1View.heightAnchor.constraint(equalToConstant: 30),
            c2View.topAnchor.constraint(equalTo: z1View.bottomAnchor, constant: 16),
            c2View.heightAnchor.constraint(equalToConstant: 30),
            c3View.topAnchor.constraint(equalTo: z1View.bottomAnchor, constant: 16),
            c3View.heightAnchor.constraint(equalToConstant: 30),
            c1View.leftAnchor.constraint(equalTo: view.leftAnchor),
            c2View.leftAnchor.constraint(equalTo: c1View.rightAnchor, constant: 8),
            c3View.leftAnchor.constraint(equalTo: c2View.rightAnchor, constant: 8),
            c3View.rightAnchor.constraint(equalTo: view.rightAnchor),
            c2View.widthAnchor.constraint(equalTo: c1View.widthAnchor),
            c3View.widthAnchor.constraint(equalTo: c1View.widthAnchor)
        ])
    }
}

struct RatioCasesViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> RatioCasesViewController { RatioCasesViewController() }
    func updateUIViewController(_ uiViewController: RatioCasesViewController, context: Context) {}
}
