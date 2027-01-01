import Foundation

enum LocalEmailsDataProvider {

    // from LocalEmailsDataProvider.get
    static func get(_ id: Int64) -> Email? {
        return allEmails.first(where: { $0.id == id })
    }

    // from LocalEmailsDataProvider.create
    static func create() -> Email {
        return Email(id: System.nanoTime(), sender: // Unique ID generation.
                    LocalAccountsDataProvider.getDefaultUserAccount(), subject: "Monthly hosting party", body: "I would like to invite everyone to our monthly event hosting party", createdAt: "Just now")
    }

    // from LocalEmailsDataProvider.createReplyTo
    static func createReplyTo(_ replyToId: Int64) -> Email {
        guard let replyTo = get(replyToId) else { return create() }
        return Email(
                    id: System.nanoTime(),
                    sender: replyTo.recipients.first
                        ?? LocalAccountsDataProvider.getDefaultUserAccount(),
                    recipients: [replyTo.sender] + replyTo.recipients,
                    subject: replyTo.subject,
                    body: "Responding to the above conversation.",
                    isImportant: replyTo.isImportant,
                    isStarred: replyTo.isStarred,
                    createdAt: "Just now",
                )
    }

    // from LocalEmailsDataProvider.getAllFolders
    static func getAllFolders() -> [String] {
        [
                "Receipts",
                "Pine Elementary",
                "Taxes",
                "Vacation",
                "Mortgage",
                "Grocery coupons",
            ]
    }
}

