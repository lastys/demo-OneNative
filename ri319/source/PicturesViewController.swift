import UIKit

class PicturesViewController: UIViewController {
    let fillLabel = UILabel()
    let filled = UIImageView()
    let circleLabel = UILabel()
    let centeredBox = UIView()
    let fittedBox = UIView()
    let topLeftBox = UIView()
    let centered = UIImageView()
    let fitted = UIImageView()
    let topLeft = UIImageView()
    let swapButton = UIButton(type: .system)
    let clearButton = UIButton(type: .system)
    let backgroundButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Pictures"
        view.backgroundColor = .white
        fillLabel.text = "A1: blue, fills the box"
        filled.image = UIColor.blue.image
        filled.contentMode = .scaleToFill
        circleLabel.text = "A2 centre, A3 fit, A4 top left"
        centered.image = UIColor.orange.circle(diameter: 40)
        centered.contentMode = .center
        centeredBox.backgroundColor = .lightGray
        fitted.image = UIColor.brand.circle(diameter: 40)
        fitted.contentMode = .scaleAspectFit
        fittedBox.backgroundColor = .lightGray
        topLeft.image = UIColor.red.circle(diameter: 20)
        topLeft.contentMode = .topLeft
        topLeftBox.backgroundColor = .lightGray
        swapButton.setTitle("Make A1 green", for: .normal)
        swapButton.addTarget(self, action: #selector(swap), for: .touchUpInside)
        clearButton.setTitle("Clear A1", for: .normal)
        clearButton.addTarget(self, action: #selector(clear), for: .touchUpInside)
        backgroundButton.setTitle("Red background", for: .normal)
        backgroundButton.setBackgroundImage(UIColor.red.image, for: .normal)
        [fillLabel, filled, circleLabel, centeredBox, fittedBox, topLeftBox, centered, fitted, topLeft, swapButton, clearButton, backgroundButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        NSLayoutConstraint.activate([
            fillLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            fillLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            filled.topAnchor.constraint(equalTo: fillLabel.bottomAnchor, constant: 8),
            filled.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            filled.widthAnchor.constraint(equalToConstant: 200),
            filled.heightAnchor.constraint(equalToConstant: 60),
            circleLabel.topAnchor.constraint(equalTo: filled.bottomAnchor, constant: 16),
            circleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            circleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            centeredBox.topAnchor.constraint(equalTo: circleLabel.bottomAnchor, constant: 8),
            centeredBox.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            centeredBox.widthAnchor.constraint(equalToConstant: 80),
            centeredBox.heightAnchor.constraint(equalToConstant: 80),
            fittedBox.topAnchor.constraint(equalTo: centeredBox.topAnchor),
            fittedBox.leadingAnchor.constraint(equalTo: centeredBox.trailingAnchor, constant: 16),
            fittedBox.widthAnchor.constraint(equalToConstant: 80),
            fittedBox.heightAnchor.constraint(equalToConstant: 80),
            topLeftBox.topAnchor.constraint(equalTo: centeredBox.topAnchor),
            topLeftBox.leadingAnchor.constraint(equalTo: fittedBox.trailingAnchor, constant: 16),
            topLeftBox.widthAnchor.constraint(equalToConstant: 80),
            topLeftBox.heightAnchor.constraint(equalToConstant: 80),
            centered.topAnchor.constraint(equalTo: centeredBox.topAnchor),
            centered.leadingAnchor.constraint(equalTo: centeredBox.leadingAnchor),
            centered.trailingAnchor.constraint(equalTo: centeredBox.trailingAnchor),
            centered.bottomAnchor.constraint(equalTo: centeredBox.bottomAnchor),
            fitted.topAnchor.constraint(equalTo: fittedBox.topAnchor),
            fitted.leadingAnchor.constraint(equalTo: fittedBox.leadingAnchor),
            fitted.trailingAnchor.constraint(equalTo: fittedBox.trailingAnchor),
            fitted.bottomAnchor.constraint(equalTo: fittedBox.bottomAnchor),
            topLeft.topAnchor.constraint(equalTo: topLeftBox.topAnchor),
            topLeft.leadingAnchor.constraint(equalTo: topLeftBox.leadingAnchor),
            topLeft.trailingAnchor.constraint(equalTo: topLeftBox.trailingAnchor),
            topLeft.bottomAnchor.constraint(equalTo: topLeftBox.bottomAnchor),
            swapButton.topAnchor.constraint(equalTo: centeredBox.bottomAnchor, constant: 24),
            swapButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            clearButton.topAnchor.constraint(equalTo: swapButton.bottomAnchor, constant: 8),
            clearButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            backgroundButton.topAnchor.constraint(equalTo: clearButton.bottomAnchor, constant: 8),
            backgroundButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            backgroundButton.widthAnchor.constraint(equalToConstant: 200),
            backgroundButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }

    @objc func swap() {
        filled.image = UIColor.green.image
    }

    @objc func clear() {
        filled.image = nil
    }
}
