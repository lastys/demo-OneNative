import UIKit
import MessageUI
import ContactsUI

/// A controller that presents the mail and message composers and the contact picker, and is their delegate.
class Ri325ComposeViewController: UIViewController, MFMailComposeViewControllerDelegate, MFMessageComposeViewControllerDelegate, CNContactPickerDelegate {
    private let statusLabel = UILabel()
    private let mailButton = UIButton(type: .system)
    private let messageButton = UIButton(type: .system)
    private let pickButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Compose"
        view.backgroundColor = .white
        statusLabel.text = "Nothing yet"
        mailButton.setTitle("Send mail", for: .normal)
        messageButton.setTitle("Send message", for: .normal)
        pickButton.setTitle("Pick a contact", for: .normal)
        mailButton.addTarget(self, action: #selector(sendMail), for: .touchUpInside)
        messageButton.addTarget(self, action: #selector(sendMessage), for: .touchUpInside)
        pickButton.addTarget(self, action: #selector(pickContact), for: .touchUpInside)
        statusLabel.frame = CGRect(x: 20, y: 120, width: 320, height: 44)
        mailButton.frame = CGRect(x: 20, y: 180, width: 320, height: 44)
        messageButton.frame = CGRect(x: 20, y: 240, width: 320, height: 44)
        pickButton.frame = CGRect(x: 20, y: 300, width: 320, height: 44)
        view.addSubview(statusLabel)
        view.addSubview(mailButton)
        view.addSubview(messageButton)
        view.addSubview(pickButton)
    }

    @objc private func sendMail() {
        guard MFMailComposeViewController.canSendMail() else {
            statusLabel.text = "No mail app"
            return
        }
        let composer = MFMailComposeViewController()
        composer.mailComposeDelegate = self
        composer.setToRecipients(["ri325@example.com"])
        composer.setSubject("ri-325")
        composer.setMessageBody("Sent from a UIKit screen", isHTML: false)
        present(composer, animated: true)
    }

    @objc private func sendMessage() {
        guard MFMessageComposeViewController.canSendText() else {
            statusLabel.text = "No messages app"
            return
        }
        let composer = MFMessageComposeViewController()
        composer.messageComposeDelegate = self
        composer.recipients = ["5550325"]
        composer.body = "Hello from ri-325"
        present(composer, animated: true)
    }

    @objc private func pickContact() {
        let picker = CNContactPickerViewController()
        picker.delegate = self
        present(picker, animated: true)
    }

    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        statusLabel.text = "Mail finished: \(result.rawValue)"
        controller.dismiss(animated: true)
    }

    func messageComposeViewController(_ controller: MFMessageComposeViewController, didFinishWith result: MessageComposeResult) {
        statusLabel.text = "Message finished: \(result.rawValue)"
        controller.dismiss(animated: true)
    }

    func contactPicker(_ picker: CNContactPickerViewController, didSelect contact: CNContact) {
        statusLabel.text = "Picked \(contact.givenName) \(contact.familyName)"
    }

    func contactPickerDidCancel(_ picker: CNContactPickerViewController) {
        statusLabel.text = "Picker cancelled"
    }
}
