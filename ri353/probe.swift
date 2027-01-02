import Foundation

// OneNative remaining-issues 353: what `URL(string:)` makes of each line of cases.txt (`\u{..}` is a code point), as `line => url`.
func unescaped(_ line: String) -> String {
    var result = "", rest = Substring(line)
    while let open = rest.range(of: "\\u{"), let close = rest[open.upperBound...].firstIndex(of: "}") {
        result += rest[..<open.lowerBound]
        result.unicodeScalars.append(Unicode.Scalar(UInt32(rest[open.upperBound..<close], radix: 16)!)!)
        rest = rest[rest.index(after: close)...]
    }
    return result + rest
}
let text = try! String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8)
var lines = text.components(separatedBy: "\n")
lines.removeLast()
for line in lines { print(line + " => " + (URL(string: unescaped(line)).map { "\"" + $0.absoluteString + "\"" } ?? "nil")) }
