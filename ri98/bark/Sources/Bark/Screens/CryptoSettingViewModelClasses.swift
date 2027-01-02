import Foundation

// from global.randomIv
func randomIv(_ mode: String) -> String {
    let length = ["CBC": 16, "GCM": 12][mode] ?? 0
    if (!(length > 0)) {
        return ""
    }
    let chars = Array("0123456789abcdef")
    return String((0..<length).map { _ in chars.randomElement()! })
}

