import Foundation

enum LocalAccountsDataProvider {

    // from LocalAccountsDataProvider.getDefaultUserAccount
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // allUserAccounts.first()
    static func getDefaultUserAccount() {
        fatalError("TODO: port from Kotlin")
    }

    // from LocalAccountsDataProvider.isUserAccount
    static func isUserAccount(_ uid: Int64) -> Bool {
        allUserAccounts.contains { $0.uid == uid }
    }

    // from LocalAccountsDataProvider.getContactAccountByUid
    static func getContactAccountByUid(_ accountId: Int64) -> Account {
        return allUserContactAccounts.first { $0.id == accountId }
    }
}

