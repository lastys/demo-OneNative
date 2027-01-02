import Foundation

struct Note {
    let id: Int
    let text: String
    let strict: String?
    init(id: Int, data: Data) {
        self.id = id
        self.text = String(decoding: data, as: UTF8.self)
        self.strict = String(data: data, encoding: .utf8)
    }
}

struct Title {
    var title: String
    init?(data: Data) {
        guard let title = String(data: data, encoding: .utf8) else { return nil }
        self.title = title
    }
}

enum Body {
    case raw(Data)
    case none
    var text: String {
        switch self {
        case .raw(let data): return String(decoding: data, as: UTF8.self)
        case .none: return "-"
        }
    }
}

extension Data {
    var strictText: String? { String(data: self, encoding: .utf8) }
    var anyText: String { String(decoding: self, as: UTF8.self) }
}

struct Texts {
    static let greeting = String(decoding: Data([72, 105]), as: UTF8.self)
    var last: Data? = nil

    func any(_ data: Data) -> String { String(decoding: data, as: UTF8.self) }
    func strict(_ data: Data) -> String { return String(data: data, encoding: String.Encoding.utf8) ?? "nil" }
    func bytes(_ bytes: [UInt8]) -> String { String(decoding: bytes, as: UTF8.self) + "/" + (String(bytes: bytes, encoding: .utf8) ?? "nil") }
    func first(_ data: Data) -> String { String(decoding: data.prefix(2), as: UTF8.self) }
    func guarded(_ data: Data) -> Int {
        guard let text = String(data: data, encoding: .utf8) else { return -1 }
        return text.count
    }
    func bound(_ data: Data) -> String {
        if let text = String(data: data, encoding: .utf8), !text.isEmpty {
            return text
        }
        return "none"
    }
    func lines(_ data: Data) -> String { String(decoding: data, as: UTF8.self).trimmingCharacters(in: .whitespacesAndNewlines).uppercased() }
    func all(_ rows: [Data]) -> String { rows.compactMap { String(data: $0, encoding: .utf8) }.joined(separator: "+") }
    func anyAll(_ rows: [Data]) -> String { rows.map { String(decoding: $0, as: UTF8.self) }.joined(separator: "+") }
    func lastText() -> String { last.flatMap { String(data: $0, encoding: .utf8) } ?? "nil" }
    func inText(_ data: Data) -> String { "got \(String(decoding: data, as: UTF8.self))" }

    func report() -> [String] {
        let rows: [Data] = [
            Data([72, 101, 108, 108, 111]),
            Data([0xC3, 0x9C, 0x6E, 0xC3, 0xAF]),
            Data([0xF0, 0x9F, 0x91, 0x8D, 0xF0, 0x9F, 0x8F, 0xBD]),
            Data([0xE1, 0x9E, 0x9F, 0xE1, 0x9E, 0xBD]),
            Data([0x61, 0xFF, 0x62]),
            Data([0x61, 0xF0, 0x9F, 0x91]),
            Data([0xED, 0xA0, 0x80, 0x62]),
            Data([0xEF, 0xBB, 0xBF, 0x48, 0x69]),
            Data([0x20, 0x61, 0x62, 0x20]),
            Data([0x63, 0x61, 0x66, 0xE9]),
        ]
        var lines: [String] = []
        for (index, data) in rows.enumerated() {
            let note = Note(id: index, data: data)
            lines.append("\(index) any=\(any(data)) strict=\(strict(data)) count=\(guarded(data)) bound=\(bound(data)) first=\(first(data)) lines=\(lines_(data))")
            lines.append("\(index) note=\(note.text)|\(note.strict ?? "nil") title=\(Title(data: data)?.title ?? "nil") body=\(Body.raw(data).text) data=\(data.anyText)|\(data.strictText ?? "nil") \(inText(data))")
        }
        lines.append("all=" + all(rows))
        lines.append("anyAll=" + anyAll(rows))
        lines.append("bytes=" + bytes([0x48, 0xC3, 0xA9]) + " " + bytes([0x48, 0xC3]))
        lines.append("last=" + lastText() + " " + Texts(last: rows[0]).lastText() + " " + Texts(last: rows[4]).lastText())
        lines.append("greeting=" + Texts.greeting)
        return lines
    }
    func lines_(_ data: Data) -> String { lines(data) }
}
