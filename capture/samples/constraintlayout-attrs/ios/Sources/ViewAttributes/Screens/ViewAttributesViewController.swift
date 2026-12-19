import UIKit
import SwiftUI

class ViewAttributesViewController: UIViewController {
    private let t1View = UILabel()
    private let t2View = UILabel()
    private let t3View = UILabel()
    private let goView = UIButton(type: .system)
    private let i1View = UIImageView()
    private let i2View = UIImageView()
    private let i3View = UIImageView()
    private let i4View = UIImageView()
    private let b1View = UIButton(type: .custom)
    private var t2ViewText: String {
        get { t2View.text ?? "" }
        set { t2View.text = newValue }
    }
    /// Android resolves marginStart/marginEnd (and a viewStart/viewEnd text alignment) by the layout direction: what reads one picks its value from this.
    private var isRightToLeft: Bool { view.effectiveUserInterfaceLayoutDirection == .rightToLeft }

    override func viewDidLoad() {
        super.viewDidLoad()
        t1View.backgroundColor = UIColor(red: 0.667, green: 0.667, blue: 0.6, alpha: 1)
        t1View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        t1View.textAlignment = isRightToLeft ? .left : .right
        t1View.font = UIFont.systemFont(ofSize: 20)
        t2View.backgroundColor = UIColor(red: 0.867, green: 0.867, blue: 0.933, alpha: 1)
        t2View.textColor = UIColor(red: 1, green: 0.251, blue: 0.506, alpha: 1)
        t2View.textAlignment = .center
        t2View.font = UIFont.systemFont(ofSize: 20)
        t3View.backgroundColor = UIColor(red: 0.933, green: 0.933, blue: 0.867, alpha: 1)
        t3View.textColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.541)
        t3View.textAlignment = .left
        t3View.font = UIFont.systemFont(ofSize: 20)
        goView.setTitleColor(UIColor(red: 0.247, green: 0.318, blue: 0.71, alpha: 1), for: .normal)
        i1View.image = UIImage(named: "lake")
        i1View.contentMode = .scaleAspectFill
        i1View.clipsToBounds = true
        i1View.backgroundColor = UIColor(red: 0.8, green: 0.8, blue: 0.8, alpha: 1)
        i1View.accessibilityLabel = "I1"
        i2View.image = UIImage(named: "lake")
        i2View.contentMode = .scaleToFill
        i2View.backgroundColor = UIColor(red: 0.8, green: 0.8, blue: 0.8, alpha: 1)
        i2View.accessibilityLabel = "I2"
        i3View.image = UIImage(named: "lake")
        i3View.contentMode = .scaleAspectFit
        i3View.backgroundColor = UIColor(red: 0.8, green: 0.8, blue: 0.8, alpha: 1)
        i3View.accessibilityLabel = "I3"
        i4View.image = UIImage(named: "lake")
        i4View.contentMode = .center
        i4View.clipsToBounds = true
        i4View.backgroundColor = UIColor(red: 0.8, green: 0.8, blue: 0.8, alpha: 1)
        i4View.accessibilityLabel = "I4"
        b1View.setImage(UIImage(named: "ic_android_black_24dp"), for: .normal)
        b1View.accessibilityLabel = "B1"
        t1View.text = "End"
        t2View.text = "Center"
        t3View.text = "Start"
        goView.setTitle("Go", for: .normal)

        view.addSubview(t1View)
        view.addSubview(t2View)
        view.addSubview(t3View)
        view.addSubview(goView)
        view.addSubview(i1View)
        view.addSubview(i2View)
        view.addSubview(i3View)
        view.addSubview(i4View)
        view.addSubview(b1View)

        t1View.translatesAutoresizingMaskIntoConstraints = false
        t2View.translatesAutoresizingMaskIntoConstraints = false
        t3View.translatesAutoresizingMaskIntoConstraints = false
        goView.translatesAutoresizingMaskIntoConstraints = false
        i1View.translatesAutoresizingMaskIntoConstraints = false
        i2View.translatesAutoresizingMaskIntoConstraints = false
        i3View.translatesAutoresizingMaskIntoConstraints = false
        i4View.translatesAutoresizingMaskIntoConstraints = false
        b1View.translatesAutoresizingMaskIntoConstraints = false

        goView.addTarget(self, action: #selector(greet), for: .touchUpInside)
        NSLayoutConstraint.activate([
            t1View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            t1View.widthAnchor.constraint(equalToConstant: 200),
            t1View.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            t1View.heightAnchor.constraint(equalToConstant: 40),
            t2View.leftAnchor.constraint(equalTo: t1View.leftAnchor),
            t2View.widthAnchor.constraint(equalToConstant: 200),
            t2View.topAnchor.constraint(equalTo: t1View.bottomAnchor, constant: 8),
            t2View.heightAnchor.constraint(equalToConstant: 40),
            t3View.leftAnchor.constraint(equalTo: t1View.leftAnchor),
            t3View.widthAnchor.constraint(equalToConstant: 200),
            t3View.topAnchor.constraint(equalTo: t2View.bottomAnchor, constant: 8),
            t3View.heightAnchor.constraint(equalToConstant: 40),
            goView.leftAnchor.constraint(equalTo: t1View.leftAnchor),
            goView.widthAnchor.constraint(equalToConstant: 88),
            goView.topAnchor.constraint(equalTo: t3View.bottomAnchor, constant: 8),
            goView.heightAnchor.constraint(equalToConstant: 48),
            i1View.leftAnchor.constraint(equalTo: t1View.leftAnchor),
            i1View.widthAnchor.constraint(equalToConstant: 150),
            i1View.topAnchor.constraint(equalTo: goView.bottomAnchor, constant: 8),
            i1View.heightAnchor.constraint(equalToConstant: 80),
            i2View.leftAnchor.constraint(equalTo: i1View.rightAnchor, constant: 8),
            i2View.widthAnchor.constraint(equalToConstant: 150),
            i2View.topAnchor.constraint(equalTo: i1View.topAnchor),
            i2View.heightAnchor.constraint(equalToConstant: 80),
            i3View.leftAnchor.constraint(equalTo: i1View.leftAnchor),
            i3View.widthAnchor.constraint(equalToConstant: 150),
            i3View.topAnchor.constraint(equalTo: i1View.bottomAnchor, constant: 8),
            i3View.heightAnchor.constraint(equalToConstant: 80),
            i4View.leftAnchor.constraint(equalTo: i3View.rightAnchor, constant: 8),
            i4View.widthAnchor.constraint(equalToConstant: 150),
            i4View.topAnchor.constraint(equalTo: i3View.topAnchor),
            i4View.heightAnchor.constraint(equalToConstant: 80),
            b1View.leftAnchor.constraint(equalTo: t1View.leftAnchor),
            b1View.widthAnchor.constraint(equalToConstant: 56),
            b1View.topAnchor.constraint(equalTo: i3View.bottomAnchor, constant: 8),
            b1View.heightAnchor.constraint(equalToConstant: 56)
        ])
    }

    @objc private func greet() {
        t2ViewText = "Tapped"
    }
}

struct ViewAttributesViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ViewAttributesViewController { ViewAttributesViewController() }
    func updateUIViewController(_ uiViewController: ViewAttributesViewController, context: Context) {}
}
