// Remaining-issues 31: logic parity vectors, written by `OneNative logic`. Compile with the project's own Foundation-only files.
import Foundation

func onenativeQuote(_ s: String) -> String {
    var r = "\""
    for u in s.unicodeScalars {
        if u == "\"" { r += "\\\"" } else if u == "\\" { r += "\\\\" }
        else if u.value < 0x20 || u.value > 0x7E { r += "\\u{" + String(u.value, radix: 16, uppercase: true) + "}" }
        else { r.unicodeScalars.append(u) }
    }
    return r + "\""
}
func onenativeDouble(_ d: Double) -> String {
    let bits = String(d.bitPattern, radix: 16)
    return "double:" + String(repeating: "0", count: 16 - bits.count) + bits
}
func onenativeDate(_ d: Date) -> String { "date:" + String(Int64((d.timeIntervalSince1970 * 1000).rounded())) }
// FileHandle writes at once (no buffer), so what a vector printed before a trap is kept, without the C runtime's `stdout`, which is spelled differently on Windows.
func onenativePrint(_ line: String) {
    FileHandle.standardOutput.write((line + "\n").data(using: .utf8)!)
}
func onenativeEmit(_ id: String, _ property: String, _ value: () -> String) {
    onenativePrint(id + "." + property + " = " + value())
}


let onenativeVectors: [(String, () -> Void)] = [
    ("Spans#0", {
        onenativeEmit("Spans#0", "span(_:)") {
            let r0 = Spans.span(42)
            let s0: String = onenativeQuote(r0)
            let r1 = Spans.span(0)
            let s1: String = onenativeQuote(r1)
            let r2 = Spans.span(-7)
            let s2: String = onenativeQuote(r2)
            let r3 = Spans.span(1)
            let s3: String = onenativeQuote(r3)
            let r4 = Spans.span(5)
            let s4: String = onenativeQuote(r4)
            let r5 = Spans.span(12)
            let s5: String = onenativeQuote(r5)
            let r6 = Spans.span(-2)
            let s6: String = onenativeQuote(r6)
            let r7 = Spans.span(3)
            let s7: String = onenativeQuote(r7)
            let r8 = Spans.span(1001)
            let s8: String = onenativeQuote(r8)
            return [s0, s1, s2, s3, s4, s5, s6, s7, s8].joined(separator: " ")
        }
        onenativeEmit("Spans#0", "ago(_:_:)") {
            let r0 = Spans.ago(Date(timeIntervalSince1970: 1794598245), Date(timeIntervalSince1970: 0))
            let s0: String = onenativeQuote(r0)
            let r1 = Spans.ago(Date(timeIntervalSince1970: 0), Date(timeIntervalSince1970: 1798779599.5))
            let s1: String = onenativeQuote(r1)
            let r2 = Spans.ago(Date(timeIntervalSince1970: 1798779599.5), Date(timeIntervalSince1970: 1835442309))
            let s2: String = onenativeQuote(r2)
            let r3 = Spans.ago(Date(timeIntervalSince1970: 1835442309), Date(timeIntervalSince1970: 1805005800))
            let s3: String = onenativeQuote(r3)
            let r4 = Spans.ago(Date(timeIntervalSince1970: 1805005800), Date(timeIntervalSince1970: -14182940))
            let s4: String = onenativeQuote(r4)
            let r5 = Spans.ago(Date(timeIntervalSince1970: -14182940), Date(timeIntervalSince1970: 2004105600))
            let s5: String = onenativeQuote(r5)
            let r6 = Spans.ago(Date(timeIntervalSince1970: 2004105600), Date(timeIntervalSince1970: 1794598245))
            let s6: String = onenativeQuote(r6)
            return [s0, s1, s2, s3, s4, s5, s6].joined(separator: " ")
        }
        onenativeEmit("Spans#0", "positional(_:)") {
            let r0 = Spans.positional(42)
            let s0: String = onenativeQuote(r0)
            let r1 = Spans.positional(0)
            let s1: String = onenativeQuote(r1)
            let r2 = Spans.positional(-7)
            let s2: String = onenativeQuote(r2)
            let r3 = Spans.positional(1)
            let s3: String = onenativeQuote(r3)
            let r4 = Spans.positional(5)
            let s4: String = onenativeQuote(r4)
            let r5 = Spans.positional(12)
            let s5: String = onenativeQuote(r5)
            let r6 = Spans.positional(-2)
            let s6: String = onenativeQuote(r6)
            let r7 = Spans.positional(3)
            let s7: String = onenativeQuote(r7)
            let r8 = Spans.positional(1001)
            let s8: String = onenativeQuote(r8)
            return [s0, s1, s2, s3, s4, s5, s6, s7, s8].joined(separator: " ")
        }
        onenativeEmit("Spans#0", "words(_:)") {
            let r0 = Spans.words(42)
            let s0: String = onenativeQuote(r0)
            let r1 = Spans.words(0)
            let s1: String = onenativeQuote(r1)
            let r2 = Spans.words(-7)
            let s2: String = onenativeQuote(r2)
            let r3 = Spans.words(1)
            let s3: String = onenativeQuote(r3)
            let r4 = Spans.words(5)
            let s4: String = onenativeQuote(r4)
            let r5 = Spans.words(12)
            let s5: String = onenativeQuote(r5)
            let r6 = Spans.words(-2)
            let s6: String = onenativeQuote(r6)
            let r7 = Spans.words(3)
            let s7: String = onenativeQuote(r7)
            let r8 = Spans.words(1001)
            let s8: String = onenativeQuote(r8)
            return [s0, s1, s2, s3, s4, s5, s6, s7, s8].joined(separator: " ")
        }
        onenativeEmit("Spans#0", "named(_:_:)") {
            let r0 = Spans.named(Date(timeIntervalSince1970: 1794598245), Date(timeIntervalSince1970: 0))
            let s0: String = onenativeQuote(r0)
            let r1 = Spans.named(Date(timeIntervalSince1970: 0), Date(timeIntervalSince1970: 1798779599.5))
            let s1: String = onenativeQuote(r1)
            let r2 = Spans.named(Date(timeIntervalSince1970: 1798779599.5), Date(timeIntervalSince1970: 1835442309))
            let s2: String = onenativeQuote(r2)
            let r3 = Spans.named(Date(timeIntervalSince1970: 1835442309), Date(timeIntervalSince1970: 1805005800))
            let s3: String = onenativeQuote(r3)
            let r4 = Spans.named(Date(timeIntervalSince1970: 1805005800), Date(timeIntervalSince1970: -14182940))
            let s4: String = onenativeQuote(r4)
            let r5 = Spans.named(Date(timeIntervalSince1970: -14182940), Date(timeIntervalSince1970: 2004105600))
            let s5: String = onenativeQuote(r5)
            let r6 = Spans.named(Date(timeIntervalSince1970: 2004105600), Date(timeIntervalSince1970: 1794598245))
            let s6: String = onenativeQuote(r6)
            return [s0, s1, s2, s3, s4, s5, s6].joined(separator: " ")
        }
    }),
]

var onenativeFrom = 0
if let i = CommandLine.arguments.firstIndex(of: "--from"), i + 1 < CommandLine.arguments.count { onenativeFrom = Int(CommandLine.arguments[i + 1]) ?? 0 }
onenativePrint("@language " + Locale.current.identifier + " " + TimeZone.current.identifier)
for (index, vector) in onenativeVectors.enumerated() where index >= onenativeFrom {
    onenativePrint("@" + String(index) + " " + vector.0)
    vector.1()
}
onenativePrint("@end")
