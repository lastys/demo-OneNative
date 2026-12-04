import Foundation
import CryptoSwift

enum Algorithm: String, CaseIterable {
    case aes128 = "AES128"
    case aes192 = "AES192"
    case aes256 = "AES256"

    // from Algorithm.modes
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator does not recognize: `return when (thi ) {                 Algorithm.ae 128, Algorithm.ae 192, Algorithm.ae 256 -> ["CBC", "ECB", "G` (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // return when (this) {
    //                 Algorithm.aes128, Algorithm.aes192, Algorithm.aes256 -> listOf("CBC", "ECB", "GCM")
    //             }
    var modes: [String] {
        fatalError("TODO: port from Kotlin")
    }

    // from Algorithm.keyLength
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator does not recognize: `return when (thi ) {                 Algorithm.ae 128 -> 16                 Algorithm.ae 192 -> 24            ` (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // return when (this) {
    //                 Algorithm.aes128 -> 16
    //                 Algorithm.aes192 -> 24
    //                 Algorithm.aes256 -> 32
    //             }
    var keyLength: Int {
        fatalError("TODO: port from Kotlin")
    }
}

struct AESCryptoModel {
    let key: String
    let mode: BlockMode
    let padding: Padding
    let aes: AES

    // from AESCryptoModel.encrypt
    func encrypt(text: String) -> String {
        return aes.encrypt(text.toByteArray(.utf8)).toBase64()
    }

    // from AESCryptoModel.decrypt
    func decrypt(ciphertext: String) -> String {
        fatalError("Port from Swift: decrypt")
    }
}

