import Foundation

// OneNative remaining-issues 356: what String(format:), String(format:locale:) and String.localizedStringWithFormat write for each row of cases.txt.
// A line is `<variant>\t<kind>\t<format>\t<value>\t<text>`; a character outside ASCII is \u{…}. Usage: probe cases.txt device|named
func shown(_ text: String) -> String { text.unicodeScalars.map { $0.value < 127 && $0.value > 31 ? String($0) : "\\u{" + String($0.value, radix: 16) + "}" }.joined() }
let named = ["en_US", "en_US_POSIX", "de_DE", "de_CH", "de_AT", "fr_FR", "fr_CH", "es_ES", "pl_PL", "pt_PT", "it_IT", "ru_RU", "sv_SE", "ja_JP", "km_KH", "hi_IN", "en_IN", "ar_EG", "ar_AE", "fa_IR", "th_TH"]
let rows = try! String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8).components(separatedBy: "\n").dropLast().map { $0.components(separatedBy: "\t") }
var out = "@locale\t\(Locale.current.identifier)\n"
func line(_ variant: String, _ row: [String], _ text: String) { out += ([variant] + row + [shown(text)]).joined(separator: "\t") + "\n" }
for row in rows {
    let (kind, format, value) = (row[0], row[1], row[2])
    var arguments: [CVarArg] = []
    if kind == "d" { arguments = [Double(value)!] } else if kind == "i" { arguments = [Int(value)!] } else if !value.isEmpty { arguments = [value] }
    if CommandLine.arguments[2] == "device" {
        line("none", row, arguments.isEmpty ? String(format: format) : String(format: format, arguments[0]))
        line("nil", row, String(format: format, locale: nil, arguments: arguments))
        line("current", row, String(format: format, locale: .current, arguments: arguments))
        line("localized", row, arguments.isEmpty ? String.localizedStringWithFormat(format) : String.localizedStringWithFormat(format, arguments[0]))
    } else {
        for name in named { line(name, row, String(format: format, locale: Locale(identifier: name), arguments: arguments)) }
    }
}
FileHandle.standardOutput.write(out.data(using: .utf8)!)
