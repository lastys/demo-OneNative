import UIKit

/// The start screen of ri-325: one button for each screen of the run.
class Ri325HomeViewController: UIViewController {
    private let composeButton = UIButton(type: .system)
    private let calendarButton = UIButton(type: .system)
    private let scanButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "ri-325"
        view.backgroundColor = .white
        composeButton.setTitle("Mail, messages and contacts", for: .normal)
        calendarButton.setTitle("Calendar and contacts", for: .normal)
        scanButton.setTitle("Bluetooth", for: .normal)
        composeButton.addTarget(self, action: #selector(openCompose), for: .touchUpInside)
        calendarButton.addTarget(self, action: #selector(openCalendar), for: .touchUpInside)
        scanButton.addTarget(self, action: #selector(openScan), for: .touchUpInside)
        composeButton.frame = CGRect(x: 20, y: 140, width: 320, height: 44)
        calendarButton.frame = CGRect(x: 20, y: 200, width: 320, height: 44)
        scanButton.frame = CGRect(x: 20, y: 260, width: 320, height: 44)
        view.addSubview(composeButton)
        view.addSubview(calendarButton)
        view.addSubview(scanButton)
    }

    @objc private func openCompose() {
        navigationController?.pushViewController(Ri325ComposeViewController(), animated: true)
    }

    @objc private func openCalendar() {
        navigationController?.pushViewController(Ri325CalendarViewController(), animated: true)
    }

    @objc private func openScan() {
        navigationController?.pushViewController(Ri325ScanViewController(), animated: true)
    }
}
