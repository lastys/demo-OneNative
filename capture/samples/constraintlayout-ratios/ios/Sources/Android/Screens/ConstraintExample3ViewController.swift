import UIKit
import SwiftUI

class ConstraintExample3ViewController: UIViewController {
    private let button4View = UIButton(type: .system)
    private let button5View = UIButton(type: .system)
    private let button6View = UIButton(type: .system)
    private let textView3View = UILabel()
    private let button7View = UIButton(type: .system)
    private let button8View = UIButton(type: .system)
    private let button4ViewBiasBegin = UILayoutGuide()
    private let button4ViewBiasEnd = UILayoutGuide()
    private let button4ViewBiasPart1 = UILayoutGuide()
    private let button4ViewBiasPart2 = UILayoutGuide()
    private let button4ViewBiasPoint = UILayoutGuide()
    private let button5ViewBiasBegin = UILayoutGuide()
    private let button5ViewBiasEnd = UILayoutGuide()
    private let button5ViewBiasPart1 = UILayoutGuide()
    private let button5ViewBiasPart2 = UILayoutGuide()
    private let button6ViewBiasBegin = UILayoutGuide()
    private let button6ViewBiasEnd = UILayoutGuide()
    private let button6ViewBiasPart1 = UILayoutGuide()
    private let button6ViewBiasPart2 = UILayoutGuide()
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
        button4View.setTitle("B4", for: .normal)
        button5View.setTitle("B5", for: .normal)
        button6View.setTitle("B6", for: .normal)
        textView3View.text = "T3"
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

        view.addLayoutGuide(button4ViewBiasBegin)
        view.addLayoutGuide(button4ViewBiasEnd)
        view.addLayoutGuide(button4ViewBiasPart1)
        view.addLayoutGuide(button4ViewBiasPart2)
        view.addLayoutGuide(button4ViewBiasPoint)
        view.addLayoutGuide(button5ViewBiasBegin)
        view.addLayoutGuide(button5ViewBiasEnd)
        view.addLayoutGuide(button5ViewBiasPart1)
        view.addLayoutGuide(button5ViewBiasPart2)
        view.addLayoutGuide(button6ViewBiasBegin)
        view.addLayoutGuide(button6ViewBiasEnd)
        view.addLayoutGuide(button6ViewBiasPart1)
        view.addLayoutGuide(button6ViewBiasPart2)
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
            button4ViewBiasBegin.leftAnchor.constraint(equalTo: view.leftAnchor),
            button4ViewBiasBegin.rightAnchor.constraint(equalTo: guidelineView.leftAnchor, constant: 8),
            button4ViewBiasEnd.leftAnchor.constraint(equalTo: view.leftAnchor),
            button4ViewBiasEnd.rightAnchor.constraint(equalTo: guideline3View.leftAnchor, constant: -8),
            button4ViewBiasPart1.leftAnchor.constraint(equalTo: view.leftAnchor),
            NSLayoutConstraint(item: button4ViewBiasPart1, attribute: .width, relatedBy: .equal, toItem: button4ViewBiasBegin, attribute: .width, multiplier: 0.1, constant: 0),
            button4ViewBiasPart2.leftAnchor.constraint(equalTo: button4ViewBiasPart1.rightAnchor),
            NSLayoutConstraint(item: button4ViewBiasPart2, attribute: .width, relatedBy: .equal, toItem: button4ViewBiasEnd, attribute: .width, multiplier: 0.9, constant: 0),
            button4ViewBiasPoint.leftAnchor.constraint(equalTo: button4View.leftAnchor),
            NSLayoutConstraint(item: button4ViewBiasPoint, attribute: .width, relatedBy: .equal, toItem: button4View, attribute: .width, multiplier: 0.9, constant: 0),
            button4ViewBiasPoint.rightAnchor.constraint(equalTo: button4ViewBiasPart2.rightAnchor),
            button4View.widthAnchor.constraint(equalToConstant: 88),
            button4View.firstBaselineAnchor.constraint(equalTo: button5View.firstBaselineAnchor),
            button5ViewBiasBegin.leftAnchor.constraint(equalTo: view.leftAnchor),
            button5ViewBiasBegin.rightAnchor.constraint(equalTo: guideline3View.leftAnchor, constant: 8),
            button5ViewBiasEnd.leftAnchor.constraint(equalTo: view.leftAnchor),
            button5ViewBiasEnd.rightAnchor.constraint(equalTo: guideline2View.leftAnchor, constant: -8),
            button5ViewBiasPart1.leftAnchor.constraint(equalTo: view.leftAnchor),
            NSLayoutConstraint(item: button5ViewBiasPart1, attribute: .width, relatedBy: .equal, toItem: button5ViewBiasBegin, attribute: .width, multiplier: 0.5, constant: 0),
            button5ViewBiasPart2.leftAnchor.constraint(equalTo: button5ViewBiasPart1.rightAnchor),
            NSLayoutConstraint(item: button5ViewBiasPart2, attribute: .width, relatedBy: .equal, toItem: button5ViewBiasEnd, attribute: .width, multiplier: 0.5, constant: 0),
            button5View.centerXAnchor.constraint(equalTo: button5ViewBiasPart2.rightAnchor),
            button5View.widthAnchor.constraint(equalToConstant: 88),
            button5View.topAnchor.constraint(equalTo: guideline4View.topAnchor, constant: 16),
            button5View.heightAnchor.constraint(equalToConstant: 48),
            button6ViewBiasBegin.leftAnchor.constraint(equalTo: view.leftAnchor),
            button6ViewBiasBegin.rightAnchor.constraint(equalTo: guideline3View.leftAnchor, constant: isRightToLeft ? 5 : 8),
            button6ViewBiasEnd.leftAnchor.constraint(equalTo: view.leftAnchor),
            button6ViewBiasEnd.rightAnchor.constraint(equalTo: guideline2View.leftAnchor, constant: -5),
            button6ViewBiasPart1.leftAnchor.constraint(equalTo: view.leftAnchor),
            NSLayoutConstraint(item: button6ViewBiasPart1, attribute: .width, relatedBy: .equal, toItem: button6ViewBiasBegin, attribute: .width, multiplier: 0.5, constant: 0),
            button6ViewBiasPart2.leftAnchor.constraint(equalTo: button6ViewBiasPart1.rightAnchor),
            NSLayoutConstraint(item: button6ViewBiasPart2, attribute: .width, relatedBy: .equal, toItem: button6ViewBiasEnd, attribute: .width, multiplier: 0.5, constant: 0),
            button6View.centerXAnchor.constraint(equalTo: button6ViewBiasPart2.rightAnchor),
            button6View.widthAnchor.constraint(equalToConstant: 88),
            button6View.topAnchor.constraint(equalTo: guideline5View.topAnchor, constant: 4),
            button6View.heightAnchor.constraint(equalToConstant: 48),
            textView3View.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            textView3View.widthAnchor.constraint(equalToConstant: 200),
            textView3View.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            textView3View.heightAnchor.constraint(equalToConstant: 40),
            button7View.leftAnchor.constraint(equalTo: guidelineView.leftAnchor, constant: 8),
            button7View.widthAnchor.constraint(equalToConstant: 88),
            button7View.topAnchor.constraint(equalTo: button6View.bottomAnchor),
            button7View.heightAnchor.constraint(equalToConstant: 48),
            button8View.leftAnchor.constraint(equalTo: guidelineView.leftAnchor, constant: 10),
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
