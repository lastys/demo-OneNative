import UIKit
import SwiftUI

class ConstraintExample3ViewController: UIViewController {
    private let button4View = UIButton(type: .system)
    private let button5View = UIButton(type: .system)
    private let button6View = UIButton(type: .system)
    private let textView3View = UILabel()
    private let button7View = UIButton(type: .system)
    private let button8View = UIButton(type: .system)
    private let button4ViewBiasLeft = UILayoutGuide()
    private let button4ViewBiasRight = UILayoutGuide()
    private let button5ViewBiasLeft = UILayoutGuide()
    private let button5ViewBiasRight = UILayoutGuide()
    private let button6ViewBiasLeft = UILayoutGuide()
    private let button6ViewBiasRight = UILayoutGuide()
    private let guidelineView = UILayoutGuide()
    private let guidelineViewSpan = UILayoutGuide()
    private let guideline2View = UILayoutGuide()
    private let guideline2ViewSpan = UILayoutGuide()
    private let guideline3View = UILayoutGuide()
    private let guideline3ViewSpan = UILayoutGuide()
    private let guideline4View = UILayoutGuide()
    private let guideline4ViewSpan = UILayoutGuide()
    private let guideline5View = UILayoutGuide()
    private let guideline5ViewSpan = UILayoutGuide()
    private let guideline6View = UILayoutGuide()
    private let guideline6ViewSpan = UILayoutGuide()
    /// Android resolves marginStart/marginEnd by the layout direction: the constraints that read one pick their constant from this.
    private var isRightToLeft: Bool { view.effectiveUserInterfaceLayoutDirection == .rightToLeft }

    override func viewDidLoad() {
        super.viewDidLoad()
        textView3View.font = UIFont.systemFont(ofSize: 30)
        button4View.setTitle("B4", for: .normal)
        button5View.setTitle("B5", for: .normal)
        button6View.setTitle("B6", for: .normal)
        textView3View.text = "Guidelines"
        button7View.setTitle("B7", for: .normal)
        button8View.setTitle("B8", for: .normal)

        view.addSubview(button4View)
        view.addSubview(button5View)
        view.addSubview(button6View)
        view.addSubview(textView3View)
        view.addSubview(button7View)
        view.addSubview(button8View)

        button4View.translatesAutoresizingMaskIntoConstraints = false
        button5View.translatesAutoresizingMaskIntoConstraints = false
        button6View.translatesAutoresizingMaskIntoConstraints = false
        textView3View.translatesAutoresizingMaskIntoConstraints = false
        button7View.translatesAutoresizingMaskIntoConstraints = false
        button8View.translatesAutoresizingMaskIntoConstraints = false

        view.addLayoutGuide(button4ViewBiasLeft)
        view.addLayoutGuide(button4ViewBiasRight)
        view.addLayoutGuide(button5ViewBiasLeft)
        view.addLayoutGuide(button5ViewBiasRight)
        view.addLayoutGuide(button6ViewBiasLeft)
        view.addLayoutGuide(button6ViewBiasRight)
        view.addLayoutGuide(guidelineView)
        view.addLayoutGuide(guidelineViewSpan)
        view.addLayoutGuide(guideline2View)
        view.addLayoutGuide(guideline2ViewSpan)
        view.addLayoutGuide(guideline3View)
        view.addLayoutGuide(guideline3ViewSpan)
        view.addLayoutGuide(guideline4View)
        view.addLayoutGuide(guideline4ViewSpan)
        view.addLayoutGuide(guideline5View)
        view.addLayoutGuide(guideline5ViewSpan)
        view.addLayoutGuide(guideline6View)
        view.addLayoutGuide(guideline6ViewSpan)

        NSLayoutConstraint.activate([
            guidelineView.topAnchor.constraint(equalTo: view.topAnchor),
            guidelineView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            guidelineView.widthAnchor.constraint(equalToConstant: 0),
            guidelineViewSpan.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            NSLayoutConstraint(item: guidelineViewSpan, attribute: .width, relatedBy: .equal, toItem: view, attribute: .width, multiplier: 0.15, constant: 0),
            guidelineView.leadingAnchor.constraint(equalTo: guidelineViewSpan.trailingAnchor),
            guideline2View.topAnchor.constraint(equalTo: view.topAnchor),
            guideline2View.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            guideline2View.widthAnchor.constraint(equalToConstant: 0),
            guideline2ViewSpan.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            NSLayoutConstraint(item: guideline2ViewSpan, attribute: .width, relatedBy: .equal, toItem: view, attribute: .width, multiplier: 0.85, constant: 0),
            guideline2View.leadingAnchor.constraint(equalTo: guideline2ViewSpan.trailingAnchor),
            guideline3View.topAnchor.constraint(equalTo: view.topAnchor),
            guideline3View.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            guideline3View.widthAnchor.constraint(equalToConstant: 0),
            guideline3ViewSpan.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            NSLayoutConstraint(item: guideline3ViewSpan, attribute: .width, relatedBy: .equal, toItem: view, attribute: .width, multiplier: 0.5, constant: 0),
            guideline3View.leadingAnchor.constraint(equalTo: guideline3ViewSpan.trailingAnchor),
            guideline4View.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            guideline4View.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            guideline4View.heightAnchor.constraint(equalToConstant: 0),
            guideline4ViewSpan.topAnchor.constraint(equalTo: view.topAnchor),
            NSLayoutConstraint(item: guideline4ViewSpan, attribute: .height, relatedBy: .equal, toItem: view, attribute: .height, multiplier: 0.15, constant: 0),
            guideline4View.topAnchor.constraint(equalTo: guideline4ViewSpan.bottomAnchor),
            guideline5View.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            guideline5View.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            guideline5View.heightAnchor.constraint(equalToConstant: 0),
            guideline5ViewSpan.topAnchor.constraint(equalTo: view.topAnchor),
            NSLayoutConstraint(item: guideline5ViewSpan, attribute: .height, relatedBy: .equal, toItem: view, attribute: .height, multiplier: 0.50097847, constant: 0),
            guideline5View.topAnchor.constraint(equalTo: guideline5ViewSpan.bottomAnchor),
            guideline6View.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            guideline6View.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            guideline6View.heightAnchor.constraint(equalToConstant: 0),
            guideline6ViewSpan.topAnchor.constraint(equalTo: view.topAnchor),
            NSLayoutConstraint(item: guideline6ViewSpan, attribute: .height, relatedBy: .equal, toItem: view, attribute: .height, multiplier: 0.85, constant: 0),
            guideline6View.topAnchor.constraint(equalTo: guideline6ViewSpan.bottomAnchor),
            button4ViewBiasLeft.leftAnchor.constraint(equalTo: guidelineView.leftAnchor, constant: 8),
            button4ViewBiasLeft.rightAnchor.constraint(equalTo: button4View.leftAnchor),
            button4ViewBiasRight.leftAnchor.constraint(equalTo: button4View.rightAnchor),
            button4ViewBiasRight.rightAnchor.constraint(equalTo: guideline3View.leftAnchor, constant: -8),
            NSLayoutConstraint(item: button4ViewBiasLeft, attribute: .width, relatedBy: .equal, toItem: button4ViewBiasRight, attribute: .width, multiplier: 9.000000000000002, constant: 0),
            button4View.widthAnchor.constraint(equalToConstant: 88),
            button4View.firstBaselineAnchor.constraint(equalTo: button5View.firstBaselineAnchor),
            button4View.heightAnchor.constraint(equalToConstant: 48),
            button5ViewBiasLeft.leftAnchor.constraint(equalTo: guideline3View.leftAnchor, constant: 8),
            button5ViewBiasLeft.rightAnchor.constraint(equalTo: button5View.leftAnchor),
            button5ViewBiasRight.leftAnchor.constraint(equalTo: button5View.rightAnchor),
            button5ViewBiasRight.rightAnchor.constraint(equalTo: guideline2View.leftAnchor, constant: -8),
            button5ViewBiasLeft.widthAnchor.constraint(equalTo: button5ViewBiasRight.widthAnchor),
            button5View.widthAnchor.constraint(equalToConstant: 88),
            button5View.topAnchor.constraint(equalTo: guideline4View.topAnchor, constant: 16),
            button5View.heightAnchor.constraint(equalToConstant: 48),
            button6ViewBiasLeft.leftAnchor.constraint(equalTo: guideline3View.leftAnchor, constant: isRightToLeft ? 5 : 8),
            button6ViewBiasLeft.rightAnchor.constraint(equalTo: button6View.leftAnchor),
            button6ViewBiasRight.leftAnchor.constraint(equalTo: button6View.rightAnchor),
            button6ViewBiasRight.rightAnchor.constraint(equalTo: guideline2View.leftAnchor, constant: isRightToLeft ? -8 : -5),
            button6ViewBiasLeft.widthAnchor.constraint(equalTo: button6ViewBiasRight.widthAnchor),
            button6View.widthAnchor.constraint(equalToConstant: 88),
            button6View.topAnchor.constraint(equalTo: guideline5View.topAnchor, constant: 4),
            button6View.heightAnchor.constraint(equalToConstant: 48),
            textView3View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            textView3View.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -16),
            textView3View.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            button7View.leftAnchor.constraint(equalTo: guidelineView.leftAnchor, constant: isRightToLeft ? 0 : 8),
            button7View.widthAnchor.constraint(equalToConstant: 88),
            button7View.topAnchor.constraint(equalTo: button6View.bottomAnchor),
            button7View.heightAnchor.constraint(equalToConstant: 48),
            button8View.leftAnchor.constraint(equalTo: guidelineView.leftAnchor, constant: isRightToLeft ? 0 : 10),
            button8View.widthAnchor.constraint(equalToConstant: 88),
            button8View.topAnchor.constraint(equalTo: guideline6View.topAnchor, constant: 8),
            button8View.heightAnchor.constraint(equalToConstant: 48)
        ])
    }
}

struct ConstraintExample3ViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ConstraintExample3ViewController { ConstraintExample3ViewController() }
    func updateUIViewController(_ uiViewController: ConstraintExample3ViewController, context: Context) {}
}
