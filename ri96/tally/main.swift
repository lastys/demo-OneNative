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

#if canImport(Combine)
import Combine
#else
// Remaining-issues 87: Combine is Apple's; off a Mac a view model's state is held the same way without it.
protocol ObservableObject: AnyObject {}
@propertyWrapper struct Published<Value> {
    var wrappedValue: Value
    init(wrappedValue: Value) { self.wrappedValue = wrappedValue }
}
#endif

let onenativeVectors: [(String, () -> Void)] = [
    ("Level#0", {
        let v: Level = Level.low
        onenativeEmit("Level#0", "self") { ("case:" + String(describing: v)) }
        onenativeEmit("Level#0", "rawValue") { String(v.rawValue) }
    }),
    ("Level#1", {
        let v: Level = Level.high
        onenativeEmit("Level#1", "self") { ("case:" + String(describing: v)) }
        onenativeEmit("Level#1", "rawValue") { String(v.rawValue) }
    }),
    ("TallyModel#0", {
        MainActor.assumeIsolated {
            let v = TallyModel()
            onenativeEmit("TallyModel#0", "0.init.total") { String(v.total) }
            onenativeEmit("TallyModel#0", "0.init.names") { ("[" + (v.names).map { (x0: String) -> String in onenativeQuote(x0) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#0", "0.init.level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#0", "0.init.summary") { onenativeQuote(v.summary) }
            v.add("Hello")
            onenativeEmit("TallyModel#0", "1.add(_:).total") { String(v.total) }
            onenativeEmit("TallyModel#0", "1.add(_:).names") { ("[" + (v.names).map { (x1: String) -> String in onenativeQuote(x1) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#0", "1.add(_:).level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#0", "1.add(_:).summary") { onenativeQuote(v.summary) }
            v.clear()
            onenativeEmit("TallyModel#0", "2.clear().total") { String(v.total) }
            onenativeEmit("TallyModel#0", "2.clear().names") { ("[" + (v.names).map { (x2: String) -> String in onenativeQuote(x2) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#0", "2.clear().level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#0", "2.clear().summary") { onenativeQuote(v.summary) }
        }
    }),
    ("TallyModel#1", {
        MainActor.assumeIsolated {
            let v = TallyModel()
            onenativeEmit("TallyModel#1", "0.init.total") { String(v.total) }
            onenativeEmit("TallyModel#1", "0.init.names") { ("[" + (v.names).map { (x3: String) -> String in onenativeQuote(x3) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#1", "0.init.level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#1", "0.init.summary") { onenativeQuote(v.summary) }
            v.add("")
            onenativeEmit("TallyModel#1", "1.add(_:).total") { String(v.total) }
            onenativeEmit("TallyModel#1", "1.add(_:).names") { ("[" + (v.names).map { (x4: String) -> String in onenativeQuote(x4) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#1", "1.add(_:).level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#1", "1.add(_:).summary") { onenativeQuote(v.summary) }
        }
    }),
    ("TallyModel#2", {
        MainActor.assumeIsolated {
            let v = TallyModel()
            onenativeEmit("TallyModel#2", "0.init.total") { String(v.total) }
            onenativeEmit("TallyModel#2", "0.init.names") { ("[" + (v.names).map { (x5: String) -> String in onenativeQuote(x5) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#2", "0.init.level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#2", "0.init.summary") { onenativeQuote(v.summary) }
            v.add("https://example.com/a/b/")
            onenativeEmit("TallyModel#2", "1.add(_:).total") { String(v.total) }
            onenativeEmit("TallyModel#2", "1.add(_:).names") { ("[" + (v.names).map { (x6: String) -> String in onenativeQuote(x6) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#2", "1.add(_:).level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#2", "1.add(_:).summary") { onenativeQuote(v.summary) }
        }
    }),
    ("TallyModel#3", {
        MainActor.assumeIsolated {
            let v = TallyModel()
            onenativeEmit("TallyModel#3", "0.init.total") { String(v.total) }
            onenativeEmit("TallyModel#3", "0.init.names") { ("[" + (v.names).map { (x7: String) -> String in onenativeQuote(x7) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#3", "0.init.level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#3", "0.init.summary") { onenativeQuote(v.summary) }
            v.add("  padded text  ")
            onenativeEmit("TallyModel#3", "1.add(_:).total") { String(v.total) }
            onenativeEmit("TallyModel#3", "1.add(_:).names") { ("[" + (v.names).map { (x8: String) -> String in onenativeQuote(x8) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#3", "1.add(_:).level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#3", "1.add(_:).summary") { onenativeQuote(v.summary) }
        }
    }),
    ("TallyModel#4", {
        MainActor.assumeIsolated {
            let v = TallyModel()
            onenativeEmit("TallyModel#4", "0.init.total") { String(v.total) }
            onenativeEmit("TallyModel#4", "0.init.names") { ("[" + (v.names).map { (x9: String) -> String in onenativeQuote(x9) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#4", "0.init.level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#4", "0.init.summary") { onenativeQuote(v.summary) }
            v.add("\u{DC}n\u{EF}c\u{F6}d\u{E9}")
            onenativeEmit("TallyModel#4", "1.add(_:).total") { String(v.total) }
            onenativeEmit("TallyModel#4", "1.add(_:).names") { ("[" + (v.names).map { (x10: String) -> String in onenativeQuote(x10) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#4", "1.add(_:).level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#4", "1.add(_:).summary") { onenativeQuote(v.summary) }
        }
    }),
    ("TallyModel#5", {
        MainActor.assumeIsolated {
            let v = TallyModel()
            onenativeEmit("TallyModel#5", "0.init.total") { String(v.total) }
            onenativeEmit("TallyModel#5", "0.init.names") { ("[" + (v.names).map { (x11: String) -> String in onenativeQuote(x11) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#5", "0.init.level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#5", "0.init.summary") { onenativeQuote(v.summary) }
            v.add("\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
            onenativeEmit("TallyModel#5", "1.add(_:).total") { String(v.total) }
            onenativeEmit("TallyModel#5", "1.add(_:).names") { ("[" + (v.names).map { (x12: String) -> String in onenativeQuote(x12) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#5", "1.add(_:).level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#5", "1.add(_:).summary") { onenativeQuote(v.summary) }
        }
    }),
    ("TallyModel#6", {
        MainActor.assumeIsolated {
            let v = TallyModel()
            onenativeEmit("TallyModel#6", "0.init.total") { String(v.total) }
            onenativeEmit("TallyModel#6", "0.init.names") { ("[" + (v.names).map { (x13: String) -> String in onenativeQuote(x13) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#6", "0.init.level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#6", "0.init.summary") { onenativeQuote(v.summary) }
            v.add("Hello")
            onenativeEmit("TallyModel#6", "1.add(_:).total") { String(v.total) }
            onenativeEmit("TallyModel#6", "1.add(_:).names") { ("[" + (v.names).map { (x14: String) -> String in onenativeQuote(x14) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#6", "1.add(_:).level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#6", "1.add(_:).summary") { onenativeQuote(v.summary) }
            v.clear()
            onenativeEmit("TallyModel#6", "2.clear().total") { String(v.total) }
            onenativeEmit("TallyModel#6", "2.clear().names") { ("[" + (v.names).map { (x15: String) -> String in onenativeQuote(x15) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#6", "2.clear().level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#6", "2.clear().summary") { onenativeQuote(v.summary) }
            v.add("Hello")
            onenativeEmit("TallyModel#6", "3.add(_:).total") { String(v.total) }
            onenativeEmit("TallyModel#6", "3.add(_:).names") { ("[" + (v.names).map { (x16: String) -> String in onenativeQuote(x16) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#6", "3.add(_:).level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#6", "3.add(_:).summary") { onenativeQuote(v.summary) }
            v.clear()
            onenativeEmit("TallyModel#6", "4.clear().total") { String(v.total) }
            onenativeEmit("TallyModel#6", "4.clear().names") { ("[" + (v.names).map { (x17: String) -> String in onenativeQuote(x17) }.joined(separator: ", ") + "]") }
            onenativeEmit("TallyModel#6", "4.clear().level") { ("case:" + String(describing: v.level)) }
            onenativeEmit("TallyModel#6", "4.clear().summary") { onenativeQuote(v.summary) }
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
