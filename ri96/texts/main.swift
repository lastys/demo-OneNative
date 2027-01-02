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

func onenativeDescribe_Post(_ v: Post) -> String {
    var parts: [String] = []
    parts.append("afterTwo=" + onenativeQuote(v.afterTwo))
    parts.append("allButOne=" + onenativeQuote(v.allButOne))
    parts.append("author=" + ((v.author).map { (x0: String) -> String in onenativeQuote(x0) } ?? "nil"))
    parts.append("authorLength=" + String(v.authorLength))
    parts.append("cut=" + onenativeQuote(v.cut))
    parts.append("ending=" + onenativeQuote(v.ending))
    parts.append("initials=" + onenativeQuote(v.initials))
    parts.append("isLong=" + String(v.isLong))
    parts.append("length=" + String(v.length))
    parts.append("longest=" + String(v.longest))
    parts.append("rest=" + onenativeQuote(v.rest))
    parts.append("teaser=" + onenativeQuote(v.teaser))
    parts.append("text=" + onenativeQuote(v.text))
    parts.append("third=" + onenativeQuote(v.third))
    parts.append("units=" + String(v.units))
    parts.append("words=" + ("[" + (v.words).map { (x1: Int) -> String in String(x1) }.joined(separator: ", ") + "]"))
    return "{" + parts.joined(separator: ", ") + "}"
}

let onenativeVectors: [(String, () -> Void)] = [
    ("Post#0", {
        let v: Post = Post(text: "Hello", author: "Hello")
        onenativeEmit("Post#0", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#0", "author") { ((v.author).map { (x2: String) -> String in onenativeQuote(x2) } ?? "nil") }
        onenativeEmit("Post#0", "length") { String(v.length) }
        onenativeEmit("Post#0", "units") { String(v.units) }
        onenativeEmit("Post#0", "isLong") { String(v.isLong) }
        onenativeEmit("Post#0", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#0", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#0", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#0", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#0", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#0", "words") { ("[" + (v.words).map { (x3: Int) -> String in String(x3) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#0", "longest") { String(v.longest) }
        onenativeEmit("Post#0", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#0", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#0", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#0", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#1", {
        let v: Post = Post(text: "", author: "Hello")
        onenativeEmit("Post#1", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#1", "author") { ((v.author).map { (x4: String) -> String in onenativeQuote(x4) } ?? "nil") }
        onenativeEmit("Post#1", "length") { String(v.length) }
        onenativeEmit("Post#1", "units") { String(v.units) }
        onenativeEmit("Post#1", "isLong") { String(v.isLong) }
        onenativeEmit("Post#1", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#1", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#1", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#1", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#1", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#1", "words") { ("[" + (v.words).map { (x5: Int) -> String in String(x5) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#1", "longest") { String(v.longest) }
        onenativeEmit("Post#1", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#1", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#1", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#1", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#2", {
        let v: Post = Post(text: "https://example.com/a/b/", author: "Hello")
        onenativeEmit("Post#2", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#2", "author") { ((v.author).map { (x6: String) -> String in onenativeQuote(x6) } ?? "nil") }
        onenativeEmit("Post#2", "length") { String(v.length) }
        onenativeEmit("Post#2", "units") { String(v.units) }
        onenativeEmit("Post#2", "isLong") { String(v.isLong) }
        onenativeEmit("Post#2", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#2", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#2", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#2", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#2", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#2", "words") { ("[" + (v.words).map { (x7: Int) -> String in String(x7) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#2", "longest") { String(v.longest) }
        onenativeEmit("Post#2", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#2", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#2", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#2", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#3", {
        let v: Post = Post(text: "  padded text  ", author: "Hello")
        onenativeEmit("Post#3", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#3", "author") { ((v.author).map { (x8: String) -> String in onenativeQuote(x8) } ?? "nil") }
        onenativeEmit("Post#3", "length") { String(v.length) }
        onenativeEmit("Post#3", "units") { String(v.units) }
        onenativeEmit("Post#3", "isLong") { String(v.isLong) }
        onenativeEmit("Post#3", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#3", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#3", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#3", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#3", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#3", "words") { ("[" + (v.words).map { (x9: Int) -> String in String(x9) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#3", "longest") { String(v.longest) }
        onenativeEmit("Post#3", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#3", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#3", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#3", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#4", {
        let v: Post = Post(text: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", author: "Hello")
        onenativeEmit("Post#4", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#4", "author") { ((v.author).map { (x10: String) -> String in onenativeQuote(x10) } ?? "nil") }
        onenativeEmit("Post#4", "length") { String(v.length) }
        onenativeEmit("Post#4", "units") { String(v.units) }
        onenativeEmit("Post#4", "isLong") { String(v.isLong) }
        onenativeEmit("Post#4", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#4", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#4", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#4", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#4", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#4", "words") { ("[" + (v.words).map { (x11: Int) -> String in String(x11) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#4", "longest") { String(v.longest) }
        onenativeEmit("Post#4", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#4", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#4", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#4", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#5", {
        let v: Post = Post(text: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", author: "Hello")
        onenativeEmit("Post#5", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#5", "author") { ((v.author).map { (x12: String) -> String in onenativeQuote(x12) } ?? "nil") }
        onenativeEmit("Post#5", "length") { String(v.length) }
        onenativeEmit("Post#5", "units") { String(v.units) }
        onenativeEmit("Post#5", "isLong") { String(v.isLong) }
        onenativeEmit("Post#5", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#5", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#5", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#5", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#5", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#5", "words") { ("[" + (v.words).map { (x13: Int) -> String in String(x13) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#5", "longest") { String(v.longest) }
        onenativeEmit("Post#5", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#5", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#5", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#5", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#6", {
        let v: Post = Post(text: "Hello", author: nil)
        onenativeEmit("Post#6", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#6", "author") { ((v.author).map { (x14: String) -> String in onenativeQuote(x14) } ?? "nil") }
        onenativeEmit("Post#6", "length") { String(v.length) }
        onenativeEmit("Post#6", "units") { String(v.units) }
        onenativeEmit("Post#6", "isLong") { String(v.isLong) }
        onenativeEmit("Post#6", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#6", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#6", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#6", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#6", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#6", "words") { ("[" + (v.words).map { (x15: Int) -> String in String(x15) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#6", "longest") { String(v.longest) }
        onenativeEmit("Post#6", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#6", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#6", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#6", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#7", {
        let v: Post = Post(text: "Hello", author: "")
        onenativeEmit("Post#7", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#7", "author") { ((v.author).map { (x16: String) -> String in onenativeQuote(x16) } ?? "nil") }
        onenativeEmit("Post#7", "length") { String(v.length) }
        onenativeEmit("Post#7", "units") { String(v.units) }
        onenativeEmit("Post#7", "isLong") { String(v.isLong) }
        onenativeEmit("Post#7", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#7", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#7", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#7", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#7", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#7", "words") { ("[" + (v.words).map { (x17: Int) -> String in String(x17) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#7", "longest") { String(v.longest) }
        onenativeEmit("Post#7", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#7", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#7", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#7", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#8", {
        let v: Post = Post(text: "Hello", author: "https://example.com/a/b/")
        onenativeEmit("Post#8", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#8", "author") { ((v.author).map { (x18: String) -> String in onenativeQuote(x18) } ?? "nil") }
        onenativeEmit("Post#8", "length") { String(v.length) }
        onenativeEmit("Post#8", "units") { String(v.units) }
        onenativeEmit("Post#8", "isLong") { String(v.isLong) }
        onenativeEmit("Post#8", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#8", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#8", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#8", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#8", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#8", "words") { ("[" + (v.words).map { (x19: Int) -> String in String(x19) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#8", "longest") { String(v.longest) }
        onenativeEmit("Post#8", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#8", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#8", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#8", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#9", {
        let v: Post = Post(text: "Hello", author: "  padded text  ")
        onenativeEmit("Post#9", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#9", "author") { ((v.author).map { (x20: String) -> String in onenativeQuote(x20) } ?? "nil") }
        onenativeEmit("Post#9", "length") { String(v.length) }
        onenativeEmit("Post#9", "units") { String(v.units) }
        onenativeEmit("Post#9", "isLong") { String(v.isLong) }
        onenativeEmit("Post#9", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#9", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#9", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#9", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#9", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#9", "words") { ("[" + (v.words).map { (x21: Int) -> String in String(x21) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#9", "longest") { String(v.longest) }
        onenativeEmit("Post#9", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#9", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#9", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#9", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#10", {
        let v: Post = Post(text: "Hello", author: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
        onenativeEmit("Post#10", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#10", "author") { ((v.author).map { (x22: String) -> String in onenativeQuote(x22) } ?? "nil") }
        onenativeEmit("Post#10", "length") { String(v.length) }
        onenativeEmit("Post#10", "units") { String(v.units) }
        onenativeEmit("Post#10", "isLong") { String(v.isLong) }
        onenativeEmit("Post#10", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#10", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#10", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#10", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#10", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#10", "words") { ("[" + (v.words).map { (x23: Int) -> String in String(x23) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#10", "longest") { String(v.longest) }
        onenativeEmit("Post#10", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#10", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#10", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#10", "initials") { onenativeQuote(v.initials) }
    }),
    ("Post#11", {
        let v: Post = Post(text: "Hello", author: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
        onenativeEmit("Post#11", "text") { onenativeQuote(v.text) }
        onenativeEmit("Post#11", "author") { ((v.author).map { (x24: String) -> String in onenativeQuote(x24) } ?? "nil") }
        onenativeEmit("Post#11", "length") { String(v.length) }
        onenativeEmit("Post#11", "units") { String(v.units) }
        onenativeEmit("Post#11", "isLong") { String(v.isLong) }
        onenativeEmit("Post#11", "authorLength") { String(v.authorLength) }
        onenativeEmit("Post#11", "teaser") { onenativeQuote(v.teaser) }
        onenativeEmit("Post#11", "ending") { onenativeQuote(v.ending) }
        onenativeEmit("Post#11", "rest") { onenativeQuote(v.rest) }
        onenativeEmit("Post#11", "cut") { onenativeQuote(v.cut) }
        onenativeEmit("Post#11", "words") { ("[" + (v.words).map { (x25: Int) -> String in String(x25) }.joined(separator: ", ") + "]") }
        onenativeEmit("Post#11", "longest") { String(v.longest) }
        onenativeEmit("Post#11", "afterTwo") { onenativeQuote(v.afterTwo) }
        onenativeEmit("Post#11", "allButOne") { onenativeQuote(v.allButOne) }
        onenativeEmit("Post#11", "third") { onenativeQuote(v.third) }
        onenativeEmit("Post#11", "initials") { onenativeQuote(v.initials) }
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
