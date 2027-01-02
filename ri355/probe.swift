import Foundation

// OneNative remaining-issues 355: the text Swift makes of each row of bytes in cases.txt (hex), as `<row>\t<String(decoding:as:)>\t<String(data:encoding:)>\t<String(bytes:encoding:)>`, each text as UTF-16 in hex.
func shown(_ text: String?) -> String { text.map { "=" + $0.utf16.map { String(format: "%04x", Int($0)) }.joined() } ?? "nil" }
let rows = try! String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8).components(separatedBy: "\n").dropLast()
var out = ""
for row in rows {
    let digits = Array(row.utf8)
    let bytes = stride(from: 0, to: digits.count, by: 2).map { UInt8(String(decoding: digits[$0...($0 + 1)], as: UTF8.self), radix: 16)! }
    let data = Data(bytes)
    precondition(String(decoding: data, as: Unicode.UTF8.self) == String(decoding: bytes, as: UTF8.self))
    out += [row, shown(String(decoding: data, as: UTF8.self)), shown(String(data: data, encoding: .utf8)), shown(String(bytes: bytes, encoding: .utf8))].joined(separator: "\t") + "\n"
}
FileHandle.standardOutput.write(out.data(using: .utf8)!)
