import UIKit
import SwiftUI

class RtlMarginsViewController: UIViewController {
    private let l1View = UIButton(type: .system)
    private let l2View = UIButton(type: .system)
    private let l3View = UIButton(type: .system)
    private let s1View = UIButton(type: .system)
    private let e1View = UIButton(type: .system)
    private let g1View = UIButton(type: .system)
    private let g2View = UIButton(type: .system)
    private let g3View = UIButton(type: .system)
    private let c1View = UIButton(type: .system)
    private let begin100View = UILayoutGuide()
    private let percent75View = UILayoutGuide()
    private let percent75ViewSpan = UILayoutGuide()
    private let left60View = UILayoutGuide()
    private let l3ViewBiasLeft = UILayoutGuide()
    private let l3ViewBiasRight = UILayoutGuide()
    private let c1ViewBiasLeading = UILayoutGuide()
    private let c1ViewBiasTrailing = UILayoutGuide()
    /// Android resolves marginStart/marginEnd by the layout direction: the constraints that read one pick their constant from this.
    private var isRightToLeft: Bool { view.effectiveUserInterfaceLayoutDirection == .rightToLeft }

    override func viewDidLoad() {
        super.viewDidLoad()
        l1View.setTitle("L1", for: .normal)
        l2View.setTitle("L2", for: .normal)
        l3View.setTitle("L3", for: .normal)
        s1View.setTitle("S1", for: .normal)
        e1View.setTitle("E1", for: .normal)
        g1View.setTitle("G1", for: .normal)
        g2View.setTitle("G2", for: .normal)
        g3View.setTitle("G3", for: .normal)
        c1View.setTitle("C1", for: .normal)

        view.addSubview(l1View)
        view.addSubview(l2View)
        view.addSubview(l3View)
        view.addSubview(s1View)
        view.addSubview(e1View)
        view.addSubview(g1View)
        view.addSubview(g2View)
        view.addSubview(g3View)
        view.addSubview(c1View)

        l1View.translatesAutoresizingMaskIntoConstraints = false
        l2View.translatesAutoresizingMaskIntoConstraints = false
        l3View.translatesAutoresizingMaskIntoConstraints = false
        s1View.translatesAutoresizingMaskIntoConstraints = false
        e1View.translatesAutoresizingMaskIntoConstraints = false
        g1View.translatesAutoresizingMaskIntoConstraints = false
        g2View.translatesAutoresizingMaskIntoConstraints = false
        g3View.translatesAutoresizingMaskIntoConstraints = false
        c1View.translatesAutoresizingMaskIntoConstraints = false

        view.addLayoutGuide(begin100View)
        view.addLayoutGuide(percent75View)
        view.addLayoutGuide(percent75ViewSpan)
        view.addLayoutGuide(left60View)
        view.addLayoutGuide(l3ViewBiasLeft)
        view.addLayoutGuide(l3ViewBiasRight)
        view.addLayoutGuide(c1ViewBiasLeading)
        view.addLayoutGuide(c1ViewBiasTrailing)

        NSLayoutConstraint.activate([
            begin100View.topAnchor.constraint(equalTo: view.topAnchor),
            begin100View.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            begin100View.widthAnchor.constraint(equalToConstant: 0),
            begin100View.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 100),
            percent75View.topAnchor.constraint(equalTo: view.topAnchor),
            percent75View.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            percent75View.widthAnchor.constraint(equalToConstant: 0),
            percent75ViewSpan.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            NSLayoutConstraint(item: percent75ViewSpan, attribute: .width, relatedBy: .equal, toItem: view, attribute: .width, multiplier: 0.75, constant: 0),
            percent75View.leadingAnchor.constraint(equalTo: percent75ViewSpan.trailingAnchor),
            left60View.topAnchor.constraint(equalTo: view.topAnchor),
            left60View.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            left60View.widthAnchor.constraint(equalToConstant: 0),
            left60View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 60),
            l1View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: isRightToLeft ? 0 : 16),
            l1View.widthAnchor.constraint(equalToConstant: 80),
            l1View.topAnchor.constraint(equalTo: view.topAnchor, constant: 40),
            l1View.heightAnchor.constraint(equalToConstant: 40),
            l2View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: isRightToLeft ? 24 : 8),
            l2View.widthAnchor.constraint(equalToConstant: 80),
            l2View.topAnchor.constraint(equalTo: view.topAnchor, constant: 96),
            l2View.heightAnchor.constraint(equalToConstant: 40),
            l3ViewBiasLeft.leftAnchor.constraint(equalTo: view.leftAnchor, constant: isRightToLeft ? 0 : 8),
            l3ViewBiasLeft.rightAnchor.constraint(equalTo: l3View.leftAnchor),
            l3ViewBiasRight.leftAnchor.constraint(equalTo: l3View.rightAnchor),
            l3ViewBiasRight.rightAnchor.constraint(equalTo: view.rightAnchor, constant: isRightToLeft ? -8 : -40),
            l3ViewBiasLeft.widthAnchor.constraint(equalTo: l3ViewBiasRight.widthAnchor),
            l3View.widthAnchor.constraint(equalToConstant: 80),
            l3View.topAnchor.constraint(equalTo: view.topAnchor, constant: 152),
            l3View.heightAnchor.constraint(equalToConstant: 40),
            s1View.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: isRightToLeft ? 0 : 12),
            s1View.widthAnchor.constraint(equalToConstant: 80),
            s1View.topAnchor.constraint(equalTo: view.topAnchor, constant: 208),
            s1View.heightAnchor.constraint(equalToConstant: 40),
            e1View.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            e1View.widthAnchor.constraint(equalToConstant: 80),
            e1View.topAnchor.constraint(equalTo: view.topAnchor, constant: 264),
            e1View.heightAnchor.constraint(equalToConstant: 40),
            g1View.leftAnchor.constraint(equalTo: begin100View.rightAnchor, constant: isRightToLeft ? 0 : 10),
            g1View.widthAnchor.constraint(equalToConstant: 80),
            g1View.topAnchor.constraint(equalTo: view.topAnchor, constant: 320),
            g1View.heightAnchor.constraint(equalToConstant: 40),
            g2View.rightAnchor.constraint(equalTo: percent75View.leftAnchor, constant: isRightToLeft ? 0 : -6),
            g2View.widthAnchor.constraint(equalToConstant: 80),
            g2View.topAnchor.constraint(equalTo: view.topAnchor, constant: 376),
            g2View.heightAnchor.constraint(equalToConstant: 40),
            g3View.leftAnchor.constraint(equalTo: left60View.rightAnchor),
            g3View.widthAnchor.constraint(equalToConstant: 80),
            g3View.topAnchor.constraint(equalTo: view.topAnchor, constant: 432),
            g3View.heightAnchor.constraint(equalToConstant: 40),
            c1ViewBiasLeading.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            c1ViewBiasLeading.trailingAnchor.constraint(equalTo: c1View.leadingAnchor),
            c1ViewBiasTrailing.leadingAnchor.constraint(equalTo: c1View.trailingAnchor),
            c1ViewBiasTrailing.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            NSLayoutConstraint(item: c1ViewBiasLeading, attribute: .width, relatedBy: .equal, toItem: c1ViewBiasTrailing, attribute: .width, multiplier: 0.3333333333333333, constant: 0),
            c1View.widthAnchor.constraint(equalToConstant: 80),
            c1View.topAnchor.constraint(equalTo: view.topAnchor, constant: 488),
            c1View.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
}

struct RtlMarginsViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> RtlMarginsViewController { RtlMarginsViewController() }
    func updateUIViewController(_ uiViewController: RtlMarginsViewController, context: Context) {}
}
