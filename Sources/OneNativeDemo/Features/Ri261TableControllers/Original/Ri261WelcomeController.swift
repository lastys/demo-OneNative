import SnapKit
import UIKit

class Ri261WelcomeController: UIViewController {
    private let greeting: UILabel = {
        let label = UILabel()
        label.text = "Welcome"
        label.textAlignment = .center
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.addSubview(greeting)
        greeting.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(16)
        }
    }
}
