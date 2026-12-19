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
    private let x1View = UIButton(type: .system)
    private let s2View = UIButton(type: .system)
    private let x2View = UIButton(type: .system)
    private let s3View = UIButton(type: .system)
    private let begin100View = UILayoutGuide()
    private let percent75View = UILayoutGuide()
    private let percent75ViewSpan = UILayoutGuide()
    private let left60View = UILayoutGuide()
    private let l3ViewBiasLeft = UILayoutGuide()
    private let l3ViewBiasRight = UILayoutGuide()
    private let c1ViewBiasLeading = UILayoutGuide()
    private let c1ViewBiasTrailing = UILayoutGuide()
    private let s2ViewBiasBegin = UILayoutGuide()
    private let s2ViewBiasEnd = UILayoutGuide()
    private let s2ViewBiasPart1 = UILayoutGuide()
    private let s2ViewBiasPart2 = UILayoutGuide()
    private let s3ViewBiasBegin = UILayoutGuide()
    private let s3ViewBiasEnd = UILayoutGuide()
    private let s3ViewBiasPart1 = UILayoutGuide()
    private let s3ViewBiasPart2 = UILayoutGuide()
    private let s3ViewBiasPoint = UILayoutGuide()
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
        x1View.setTitle("X1", for: .normal)
        s2View.setTitle("S2", for: .normal)
        x2View.setTitle("X2", for: .normal)
        s3View.setTitle("S3", for: .normal)

        view.addSubview(l1View)
        view.addSubview(l2View)
        view.addSubview(l3View)
        view.addSubview(s1View)
        view.addSubview(e1View)
        view.addSubview(g1View)
        view.addSubview(g2View)
        view.addSubview(g3View)
        view.addSubview(c1View)
        view.addSubview(x1View)
        view.addSubview(s2View)
        view.addSubview(x2View)
        view.addSubview(s3View)

        l1View.translatesAutoresizingMaskIntoConstraints = false
        l2View.translatesAutoresizingMaskIntoConstraints = false
        l3View.translatesAutoresizingMaskIntoConstraints = false
        s1View.translatesAutoresizingMaskIntoConstraints = false
        e1View.translatesAutoresizingMaskIntoConstraints = false
        g1View.translatesAutoresizingMaskIntoConstraints = false
        g2View.translatesAutoresizingMaskIntoConstraints = false
        g3View.translatesAutoresizingMaskIntoConstraints = false
        c1View.translatesAutoresizingMaskIntoConstraints = false
        x1View.translatesAutoresizingMaskIntoConstraints = false
        s2View.translatesAutoresizingMaskIntoConstraints = false
        x2View.translatesAutoresizingMaskIntoConstraints = false
        s3View.translatesAutoresizingMaskIntoConstraints = false

        view.addLayoutGuide(begin100View)
        view.addLayoutGuide(percent75View)
        view.addLayoutGuide(percent75ViewSpan)
        view.addLayoutGuide(left60View)
        view.addLayoutGuide(l3ViewBiasLeft)
        view.addLayoutGuide(l3ViewBiasRight)
        view.addLayoutGuide(c1ViewBiasLeading)
        view.addLayoutGuide(c1ViewBiasTrailing)
        view.addLayoutGuide(s2ViewBiasBegin)
        view.addLayoutGuide(s2ViewBiasEnd)
        view.addLayoutGuide(s2ViewBiasPart1)
        view.addLayoutGuide(s2ViewBiasPart2)
        view.addLayoutGuide(s3ViewBiasBegin)
        view.addLayoutGuide(s3ViewBiasEnd)
        view.addLayoutGuide(s3ViewBiasPart1)
        view.addLayoutGuide(s3ViewBiasPart2)
        view.addLayoutGuide(s3ViewBiasPoint)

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
            l1View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            l1View.widthAnchor.constraint(equalToConstant: 80),
            l1View.topAnchor.constraint(equalTo: view.topAnchor, constant: 40),
            l1View.heightAnchor.constraint(equalToConstant: 40),
            l2View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: isRightToLeft ? 24 : 8),
            l2View.widthAnchor.constraint(equalToConstant: 80),
            l2View.topAnchor.constraint(equalTo: view.topAnchor, constant: 96),
            l2View.heightAnchor.constraint(equalToConstant: 40),
            l3ViewBiasLeft.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 8),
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
            g1View.leftAnchor.constraint(equalTo: begin100View.rightAnchor, constant: 10),
            g1View.widthAnchor.constraint(equalToConstant: 80),
            g1View.topAnchor.constraint(equalTo: view.topAnchor, constant: 320),
            g1View.heightAnchor.constraint(equalToConstant: 40),
            g2View.rightAnchor.constraint(equalTo: percent75View.leftAnchor, constant: -6),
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
            c1View.heightAnchor.constraint(equalToConstant: 40),
            x1View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 300),
            x1View.widthAnchor.constraint(equalToConstant: 80),
            x1View.topAnchor.constraint(equalTo: view.topAnchor, constant: 544),
            x1View.heightAnchor.constraint(equalToConstant: 40),
            s2ViewBiasBegin.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            s2ViewBiasBegin.trailingAnchor.constraint(equalTo: view.leadingAnchor),
            s2ViewBiasEnd.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            s2ViewBiasEnd.trailingAnchor.constraint(equalTo: x1View.leadingAnchor),
            s2ViewBiasPart1.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            NSLayoutConstraint(item: s2ViewBiasPart1, attribute: .width, relatedBy: .equal, toItem: s2ViewBiasBegin, attribute: .width, multiplier: 0.5, constant: 0),
            s2ViewBiasPart2.leadingAnchor.constraint(equalTo: s2ViewBiasPart1.trailingAnchor),
            NSLayoutConstraint(item: s2ViewBiasPart2, attribute: .width, relatedBy: .equal, toItem: s2ViewBiasEnd, attribute: .width, multiplier: 0.5, constant: 0),
            s2View.centerXAnchor.constraint(equalTo: s2ViewBiasPart2.trailingAnchor),
            s2View.widthAnchor.constraint(equalToConstant: 80),
            s2View.topAnchor.constraint(equalTo: view.topAnchor, constant: 544),
            s2View.heightAnchor.constraint(equalToConstant: 40),
            x2View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 100),
            x2View.widthAnchor.constraint(equalToConstant: 80),
            x2View.topAnchor.constraint(equalTo: view.topAnchor, constant: 600),
            x2View.heightAnchor.constraint(equalToConstant: 40),
            s3ViewBiasBegin.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            s3ViewBiasBegin.trailingAnchor.constraint(equalTo: view.leadingAnchor),
            s3ViewBiasEnd.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            s3ViewBiasEnd.trailingAnchor.constraint(equalTo: x2View.leadingAnchor),
            s3ViewBiasPart1.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            NSLayoutConstraint(item: s3ViewBiasPart1, attribute: .width, relatedBy: .equal, toItem: s3ViewBiasBegin, attribute: .width, multiplier: 0.7, constant: 0),
            s3ViewBiasPart2.leadingAnchor.constraint(equalTo: s3ViewBiasPart1.trailingAnchor),
            NSLayoutConstraint(item: s3ViewBiasPart2, attribute: .width, relatedBy: .equal, toItem: s3ViewBiasEnd, attribute: .width, multiplier: 0.3, constant: 0),
            s3ViewBiasPoint.leadingAnchor.constraint(equalTo: s3View.leadingAnchor),
            NSLayoutConstraint(item: s3ViewBiasPoint, attribute: .width, relatedBy: .equal, toItem: s3View, attribute: .width, multiplier: 0.3, constant: 0),
            s3ViewBiasPoint.trailingAnchor.constraint(equalTo: s3ViewBiasPart2.trailingAnchor),
            s3View.widthAnchor.constraint(equalToConstant: 80),
            s3View.topAnchor.constraint(equalTo: view.topAnchor, constant: 600),
            s3View.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
}

struct RtlMarginsViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> RtlMarginsViewController { RtlMarginsViewController() }
    func updateUIViewController(_ uiViewController: RtlMarginsViewController, context: Context) {}
}
