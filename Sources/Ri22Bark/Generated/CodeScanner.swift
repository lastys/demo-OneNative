import Foundation

enum CodeFormat {
    case Qr
    case Aztec
    case Code128
    case Code39
    case Code93
    case Codabar
    case DataMatrix
    case Ean13
    case Ean8
    case UpcE
    case Pdf417
}

struct ScanResult: Hashable {
    var code: String? = nil
    var isCancelled: Bool = false
    var isUnavailable: Bool = false

    // from ScanResult.isScanned
    var isScanned: Bool {
        code != nil
    }
}

