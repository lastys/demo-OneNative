import MessageUI
import SwiftUI

/// ri-249: a mail with an attachment (ticket 249's `addAttachmentData`).
struct Ri249AttachedMail: UIViewControllerRepresentable {
    let report: String

    func makeUIViewController(context: Context) -> MFMailComposeViewController {
        let composer = MFMailComposeViewController()
        composer.setToRecipients(["ri249@example.com"])
        composer.setSubject("ri-249 report")
        composer.setMessageBody("The report is attached.", isHTML: false)
        composer.addAttachmentData(Data(report.utf8), mimeType: "text/csv", fileName: "ri249-report.csv")
        return composer
    }

    func updateUIViewController(_ controller: MFMailComposeViewController, context: Context) {}
}
