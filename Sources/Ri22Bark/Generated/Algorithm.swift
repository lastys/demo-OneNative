import Foundation
import CryptoSwift

// declined (no iOS form): `String`
// enum Algorithm: String {
// case aes128 = "AES128"
// case aes192 = "AES192"
// case aes256 = "AES256"
// 
// // from Algorithm.modes
// var modes: [String] {
// switch self {
// case Algorithm.aes128, Algorithm.aes192, Algorithm.aes256:
// return ["CBC", "ECB", "GCM"]
// }
// }
// 
// // from Algorithm.keyLength
// var keyLength: Int {
// switch self {
// case Algorithm.aes128:
// return 16
// case Algorithm.aes192:
// return 24
// case Algorithm.aes256:
// return 32
// }
// }
// }

struct AESCryptoModel {
    // declined (no iOS form): `String`
    // let key: String
    let mode: BlockMode
    let padding: Padding
    let aes: AES

    // from AESCryptoModel.encrypt
    // declined (no iOS form): `String`
    // func encrypt(text: String) -> String {
    // return (try? aes.encrypt(Array(text.utf8)).toBase64()) ?? ""
    // }

    // from AESCryptoModel.decrypt
    // declined (no iOS form): `String`
    // func decrypt(ciphertext: String) -> String {
    // fatalError("Port from Swift: decrypt")
    // }

    // from AESCryptoModel.validate
    // declined (no iOS form): `String`
    // static func validate(cryptoFields: CryptoSettingFields) throws -> String {
    // let algorithm = Algorithm.allCases.first(where: { rawCase in rawCase.rawValue == cryptoFields.algorithm })
    // guard let algorithm else {
    // throw StringError("Invalid algorithm")
    // }
    // let key = cryptoFields.key
    // guard let key else {
    // throw StringError(swiftFormat("enterKey".localized, algorithm.keyLength))
    // }
    // if (!(algorithm.keyLength == key.count)) {
    // throw StringError(swiftFormat("enterKey".localized, algorithm.keyLength))
    // }
    // if (!(algorithm.modes.contains(cryptoFields.mode))) {
    // throw StringError("Invalid Mode")
    // }
    // if (!(["noPadding", "pkcs7"].contains(cryptoFields.padding))) {
    // throw StringError("Invalid Padding")
    // }
    // return key
    // }

    // from AESCryptoModel.iv
    // declined (no iOS form): `String`
    // static func iv(`for`: CryptoSettingFields) throws -> String {
    // let fields = `for`
    // if (!(["CBC", "GCM"].contains(fields.mode))) {
    // return ""
    // }
    // let expectIVLength = ["CBC": 16, "GCM": 12][fields.mode] ?? 0
    // let ivField = fields.iv
    // guard let ivField else {
    // throw StringError(swiftFormat("enterIv".localized, expectIVLength))
    // }
    // if (!(ivField.count == expectIVLength)) {
    // throw StringError(swiftFormat("enterIv".localized, expectIVLength))
    // }
    // return ivField
    // }

    // from AESCryptoModel.invoke
    static func invoke(cryptoFields: CryptoSettingFields) throws -> AESCryptoModel {
        // declined (no iOS form): `String` has no iOS counterpart. The Swift that was here:
        // let selfKey: String
        // let selfMode: BlockMode
        // let selfPadding: Padding
        // let selfAes: AES
        // let key = try AESCryptoModel.validate(cryptoFields: cryptoFields)
        // let iv = try AESCryptoModel.iv(for: cryptoFields)
        // let mode: BlockMode
        // switch cryptoFields.mode {
        // case "CBC":
        // mode = CBC(iv: iv.bytes)
        // case "ECB":
        // mode = ECB()
        // case "GCM":
        // mode = GCM(iv: iv.bytes, mode: .combined)
        // default:
        // throw StringError("Invalid Mode")
        // }
        // let padding: Padding
        // switch cryptoFields.padding {
        // case "noPadding":
        // padding = Padding.noPadding
        // case "pkcs7":
        // padding = Padding.pkcs7
        // default:
        // throw StringError("Invalid Padding")
        // }
        // selfKey = key
        // selfMode = mode
        // selfPadding = padding
        // selfAes = try AES(key: key.bytes, blockMode: selfMode, padding: selfPadding)
        // return AESCryptoModel(key: selfKey, mode: selfMode, padding: selfPadding, aes: selfAes)
        // 
        fatalError("declined (no iOS form): String")
    }
}

