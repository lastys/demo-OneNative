// Remaining-issues 31: logic parity vectors, written by `OneNative logic --embed`. Do not edit: write them again with the command.
import Foundation

public enum Ri31Notes {
    public static let count = 11

    /// Appends what vector `index` prints to `out`: `@<index> <id>`, then `<id>.<property> = <value>` for each property.
    public static func run(_ index: Int, into out: inout [String]) {
        switch index {
        case 0:
            out.append("@0 Note#0")
            let v: Note = Note(title: "Hello", body: "Hello")
            out.append("Note#0.title = " + onenativeQuote(v.title))
            out.append("Note#0.body = " + onenativeQuote(v.body))
        case 1:
            out.append("@1 Note#1")
            let v: Note = Note(title: "", body: "Hello")
            out.append("Note#1.title = " + onenativeQuote(v.title))
            out.append("Note#1.body = " + onenativeQuote(v.body))
        case 2:
            out.append("@2 Note#2")
            let v: Note = Note(title: "https://example.com/a/b/", body: "Hello")
            out.append("Note#2.title = " + onenativeQuote(v.title))
            out.append("Note#2.body = " + onenativeQuote(v.body))
        case 3:
            out.append("@3 Note#3")
            let v: Note = Note(title: "  padded text  ", body: "Hello")
            out.append("Note#3.title = " + onenativeQuote(v.title))
            out.append("Note#3.body = " + onenativeQuote(v.body))
        case 4:
            out.append("@4 Note#4")
            let v: Note = Note(title: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", body: "Hello")
            out.append("Note#4.title = " + onenativeQuote(v.title))
            out.append("Note#4.body = " + onenativeQuote(v.body))
        case 5:
            out.append("@5 Note#5")
            let v: Note = Note(title: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", body: "Hello")
            out.append("Note#5.title = " + onenativeQuote(v.title))
            out.append("Note#5.body = " + onenativeQuote(v.body))
        case 6:
            out.append("@6 Note#6")
            let v: Note = Note(title: "Hello", body: "")
            out.append("Note#6.title = " + onenativeQuote(v.title))
            out.append("Note#6.body = " + onenativeQuote(v.body))
        case 7:
            out.append("@7 Note#7")
            let v: Note = Note(title: "Hello", body: "https://example.com/a/b/")
            out.append("Note#7.title = " + onenativeQuote(v.title))
            out.append("Note#7.body = " + onenativeQuote(v.body))
        case 8:
            out.append("@8 Note#8")
            let v: Note = Note(title: "Hello", body: "  padded text  ")
            out.append("Note#8.title = " + onenativeQuote(v.title))
            out.append("Note#8.body = " + onenativeQuote(v.body))
        case 9:
            out.append("@9 Note#9")
            let v: Note = Note(title: "Hello", body: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
            out.append("Note#9.title = " + onenativeQuote(v.title))
            out.append("Note#9.body = " + onenativeQuote(v.body))
        case 10:
            out.append("@10 Note#10")
            let v: Note = Note(title: "Hello", body: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
            out.append("Note#10.title = " + onenativeQuote(v.title))
            out.append("Note#10.body = " + onenativeQuote(v.body))
        default: break
        }
    }

    /// The lines the other platform printed for the same vectors.
    public static let expected: [String] = [
        "@0 Note#0",
        "Note#0.title = \"Hello\"",
        "Note#0.body = \"Hello\"",
        "@1 Note#1",
        "Note#1.title = \"\"",
        "Note#1.body = \"Hello\"",
        "@2 Note#2",
        "Note#2.title = \"https://example.com/a/b/\"",
        "Note#2.body = \"Hello\"",
        "@3 Note#3",
        "Note#3.title = \"  padded text  \"",
        "Note#3.body = \"Hello\"",
        "@4 Note#4",
        "Note#4.title = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "Note#4.body = \"Hello\"",
        "@5 Note#5",
        "Note#5.title = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "Note#5.body = \"Hello\"",
        "@6 Note#6",
        "Note#6.title = \"Hello\"",
        "Note#6.body = \"\"",
        "@7 Note#7",
        "Note#7.title = \"Hello\"",
        "Note#7.body = \"https://example.com/a/b/\"",
        "@8 Note#8",
        "Note#8.title = \"Hello\"",
        "Note#8.body = \"  padded text  \"",
        "@9 Note#9",
        "Note#9.title = \"Hello\"",
        "Note#9.body = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "@10 Note#10",
        "Note#10.title = \"Hello\"",
        "Note#10.body = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
    ]

    static func onenativeQuote(_ s: String) -> String {
        var r = "\""
        for u in s.unicodeScalars {
            if u == "\"" { r += "\\\"" } else if u == "\\" { r += "\\\\" }
            else if u.value < 0x20 || u.value > 0x7E { r += "\\u{" + String(u.value, radix: 16, uppercase: true) + "}" }
            else { r.unicodeScalars.append(u) }
        }
        return r + "\""
    }
    static func onenativeDouble(_ d: Double) -> String {
        let bits = String(d.bitPattern, radix: 16)
        return "double:" + String(repeating: "0", count: 16 - bits.count) + bits
    }
    static func onenativeDescribe_Note(_ v: Note) -> String {
        var parts: [String] = []
        parts.append("body=" + onenativeQuote(v.body))
        parts.append("title=" + onenativeQuote(v.title))
        return "{" + parts.joined(separator: ", ") + "}"
    }
}
