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

func onenativeDescribe_Server(_ v: Server) -> String {
    var parts: [String] = []
    parts.append("address=" + onenativeQuote(v.address))
    parts.append("clean=" + onenativeQuote(v.clean))
    parts.append("displayName=" + onenativeQuote(v.displayName))
    parts.append("host=" + onenativeQuote(v.host))
    parts.append("name=" + ((v.name).map { (x0: String) -> String in onenativeQuote(x0) } ?? "nil"))
    return "{" + parts.joined(separator: ", ") + "}"
}
func onenativeDescribe_Message(_ v: Message) -> String {
    var parts: [String] = []
    parts.append("id=" + onenativeQuote(v.id))
    parts.append("isLong=" + String(v.isLong))
    parts.append("kind=" + ("case:" + String(describing: v.kind)))
    parts.append("kindRaw=" + onenativeQuote(v.kindRaw))
    parts.append("radius=" + onenativeDouble(Double(v.radius)))
    parts.append("scale=" + onenativeDouble(Double(v.scale)))
    parts.append("title=" + ((v.title).map { (x1: String) -> String in onenativeQuote(x1) } ?? "nil"))
    return "{" + parts.joined(separator: ", ") + "}"
}

let onenativeVectors: [(String, () -> Void)] = [
    ("Kind#0", {
        let v: Kind = Kind.plain
        onenativeEmit("Kind#0", "self") { ("case:" + String(describing: v)) }
        onenativeEmit("Kind#0", "rawValue") { onenativeQuote(v.rawValue) }
    }),
    ("Kind#1", {
        let v: Kind = Kind.markdown
        onenativeEmit("Kind#1", "self") { ("case:" + String(describing: v)) }
        onenativeEmit("Kind#1", "rawValue") { onenativeQuote(v.rawValue) }
    }),
    ("Server#0", {
        let v: Server = Server(address: "Hello", name: "Hello")
        onenativeEmit("Server#0", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#0", "name") { ((v.name).map { (x2: String) -> String in onenativeQuote(x2) } ?? "nil") }
        onenativeEmit("Server#0", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#0", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#0", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#1", {
        let v: Server = Server(address: "", name: "Hello")
        onenativeEmit("Server#1", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#1", "name") { ((v.name).map { (x3: String) -> String in onenativeQuote(x3) } ?? "nil") }
        onenativeEmit("Server#1", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#1", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#1", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#2", {
        let v: Server = Server(address: "https://example.com/a/b/", name: "Hello")
        onenativeEmit("Server#2", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#2", "name") { ((v.name).map { (x4: String) -> String in onenativeQuote(x4) } ?? "nil") }
        onenativeEmit("Server#2", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#2", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#2", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#3", {
        let v: Server = Server(address: "  padded text  ", name: "Hello")
        onenativeEmit("Server#3", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#3", "name") { ((v.name).map { (x5: String) -> String in onenativeQuote(x5) } ?? "nil") }
        onenativeEmit("Server#3", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#3", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#3", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#4", {
        let v: Server = Server(address: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", name: "Hello")
        onenativeEmit("Server#4", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#4", "name") { ((v.name).map { (x6: String) -> String in onenativeQuote(x6) } ?? "nil") }
        onenativeEmit("Server#4", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#4", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#4", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#5", {
        let v: Server = Server(address: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", name: "Hello")
        onenativeEmit("Server#5", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#5", "name") { ((v.name).map { (x7: String) -> String in onenativeQuote(x7) } ?? "nil") }
        onenativeEmit("Server#5", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#5", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#5", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#6", {
        let v: Server = Server(address: "Hello", name: nil)
        onenativeEmit("Server#6", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#6", "name") { ((v.name).map { (x8: String) -> String in onenativeQuote(x8) } ?? "nil") }
        onenativeEmit("Server#6", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#6", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#6", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#7", {
        let v: Server = Server(address: "Hello", name: "")
        onenativeEmit("Server#7", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#7", "name") { ((v.name).map { (x9: String) -> String in onenativeQuote(x9) } ?? "nil") }
        onenativeEmit("Server#7", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#7", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#7", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#8", {
        let v: Server = Server(address: "Hello", name: "https://example.com/a/b/")
        onenativeEmit("Server#8", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#8", "name") { ((v.name).map { (x10: String) -> String in onenativeQuote(x10) } ?? "nil") }
        onenativeEmit("Server#8", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#8", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#8", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#9", {
        let v: Server = Server(address: "Hello", name: "  padded text  ")
        onenativeEmit("Server#9", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#9", "name") { ((v.name).map { (x11: String) -> String in onenativeQuote(x11) } ?? "nil") }
        onenativeEmit("Server#9", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#9", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#9", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#10", {
        let v: Server = Server(address: "Hello", name: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
        onenativeEmit("Server#10", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#10", "name") { ((v.name).map { (x12: String) -> String in onenativeQuote(x12) } ?? "nil") }
        onenativeEmit("Server#10", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#10", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#10", "clean") { onenativeQuote(v.clean) }
    }),
    ("Server#11", {
        let v: Server = Server(address: "Hello", name: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
        onenativeEmit("Server#11", "address") { onenativeQuote(v.address) }
        onenativeEmit("Server#11", "name") { ((v.name).map { (x13: String) -> String in onenativeQuote(x13) } ?? "nil") }
        onenativeEmit("Server#11", "host") { onenativeQuote(v.host) }
        onenativeEmit("Server#11", "displayName") { onenativeQuote(v.displayName) }
        onenativeEmit("Server#11", "clean") { onenativeQuote(v.clean) }
    }),
    ("Message#0", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#0", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#0", "title") { ((v.title).map { (x14: String) -> String in onenativeQuote(x14) } ?? "nil") }
        onenativeEmit("Message#0", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#0", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#0", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#0", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#0", "isLong") { String(v.isLong) }
    }),
    ("Message#1", {
        let v: Message = Message(id: "", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#1", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#1", "title") { ((v.title).map { (x15: String) -> String in onenativeQuote(x15) } ?? "nil") }
        onenativeEmit("Message#1", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#1", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#1", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#1", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#1", "isLong") { String(v.isLong) }
    }),
    ("Message#2", {
        let v: Message = Message(id: "https://example.com/a/b/", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#2", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#2", "title") { ((v.title).map { (x16: String) -> String in onenativeQuote(x16) } ?? "nil") }
        onenativeEmit("Message#2", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#2", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#2", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#2", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#2", "isLong") { String(v.isLong) }
    }),
    ("Message#3", {
        let v: Message = Message(id: "  padded text  ", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#3", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#3", "title") { ((v.title).map { (x17: String) -> String in onenativeQuote(x17) } ?? "nil") }
        onenativeEmit("Message#3", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#3", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#3", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#3", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#3", "isLong") { String(v.isLong) }
    }),
    ("Message#4", {
        let v: Message = Message(id: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#4", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#4", "title") { ((v.title).map { (x18: String) -> String in onenativeQuote(x18) } ?? "nil") }
        onenativeEmit("Message#4", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#4", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#4", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#4", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#4", "isLong") { String(v.isLong) }
    }),
    ("Message#5", {
        let v: Message = Message(id: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#5", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#5", "title") { ((v.title).map { (x19: String) -> String in onenativeQuote(x19) } ?? "nil") }
        onenativeEmit("Message#5", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#5", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#5", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#5", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#5", "isLong") { String(v.isLong) }
    }),
    ("Message#6", {
        let v: Message = Message(id: "Hello", title: nil, radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#6", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#6", "title") { ((v.title).map { (x20: String) -> String in onenativeQuote(x20) } ?? "nil") }
        onenativeEmit("Message#6", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#6", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#6", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#6", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#6", "isLong") { String(v.isLong) }
    }),
    ("Message#7", {
        let v: Message = Message(id: "Hello", title: "", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#7", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#7", "title") { ((v.title).map { (x21: String) -> String in onenativeQuote(x21) } ?? "nil") }
        onenativeEmit("Message#7", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#7", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#7", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#7", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#7", "isLong") { String(v.isLong) }
    }),
    ("Message#8", {
        let v: Message = Message(id: "Hello", title: "https://example.com/a/b/", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#8", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#8", "title") { ((v.title).map { (x22: String) -> String in onenativeQuote(x22) } ?? "nil") }
        onenativeEmit("Message#8", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#8", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#8", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#8", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#8", "isLong") { String(v.isLong) }
    }),
    ("Message#9", {
        let v: Message = Message(id: "Hello", title: "  padded text  ", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#9", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#9", "title") { ((v.title).map { (x23: String) -> String in onenativeQuote(x23) } ?? "nil") }
        onenativeEmit("Message#9", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#9", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#9", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#9", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#9", "isLong") { String(v.isLong) }
    }),
    ("Message#10", {
        let v: Message = Message(id: "Hello", title: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#10", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#10", "title") { ((v.title).map { (x24: String) -> String in onenativeQuote(x24) } ?? "nil") }
        onenativeEmit("Message#10", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#10", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#10", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#10", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#10", "isLong") { String(v.isLong) }
    }),
    ("Message#11", {
        let v: Message = Message(id: "Hello", title: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", radius: 12.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#11", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#11", "title") { ((v.title).map { (x25: String) -> String in onenativeQuote(x25) } ?? "nil") }
        onenativeEmit("Message#11", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#11", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#11", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#11", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#11", "isLong") { String(v.isLong) }
    }),
    ("Message#12", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 0.0, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#12", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#12", "title") { ((v.title).map { (x26: String) -> String in onenativeQuote(x26) } ?? "nil") }
        onenativeEmit("Message#12", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#12", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#12", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#12", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#12", "isLong") { String(v.isLong) }
    }),
    ("Message#13", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 0.5, scale: 2.5, kindRaw: "Hello")
        onenativeEmit("Message#13", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#13", "title") { ((v.title).map { (x27: String) -> String in onenativeQuote(x27) } ?? "nil") }
        onenativeEmit("Message#13", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#13", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#13", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#13", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#13", "isLong") { String(v.isLong) }
    }),
    ("Message#14", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 0.0, kindRaw: "Hello")
        onenativeEmit("Message#14", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#14", "title") { ((v.title).map { (x28: String) -> String in onenativeQuote(x28) } ?? "nil") }
        onenativeEmit("Message#14", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#14", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#14", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#14", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#14", "isLong") { String(v.isLong) }
    }),
    ("Message#15", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: -0.5, kindRaw: "Hello")
        onenativeEmit("Message#15", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#15", "title") { ((v.title).map { (x29: String) -> String in onenativeQuote(x29) } ?? "nil") }
        onenativeEmit("Message#15", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#15", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#15", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#15", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#15", "isLong") { String(v.isLong) }
    }),
    ("Message#16", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 10000000000000000.0, kindRaw: "Hello")
        onenativeEmit("Message#16", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#16", "title") { ((v.title).map { (x30: String) -> String in onenativeQuote(x30) } ?? "nil") }
        onenativeEmit("Message#16", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#16", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#16", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#16", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#16", "isLong") { String(v.isLong) }
    }),
    ("Message#17", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 0.1, kindRaw: "Hello")
        onenativeEmit("Message#17", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#17", "title") { ((v.title).map { (x31: String) -> String in onenativeQuote(x31) } ?? "nil") }
        onenativeEmit("Message#17", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#17", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#17", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#17", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#17", "isLong") { String(v.isLong) }
    }),
    ("Message#18", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "")
        onenativeEmit("Message#18", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#18", "title") { ((v.title).map { (x32: String) -> String in onenativeQuote(x32) } ?? "nil") }
        onenativeEmit("Message#18", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#18", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#18", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#18", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#18", "isLong") { String(v.isLong) }
    }),
    ("Message#19", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "https://example.com/a/b/")
        onenativeEmit("Message#19", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#19", "title") { ((v.title).map { (x33: String) -> String in onenativeQuote(x33) } ?? "nil") }
        onenativeEmit("Message#19", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#19", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#19", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#19", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#19", "isLong") { String(v.isLong) }
    }),
    ("Message#20", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "  padded text  ")
        onenativeEmit("Message#20", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#20", "title") { ((v.title).map { (x34: String) -> String in onenativeQuote(x34) } ?? "nil") }
        onenativeEmit("Message#20", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#20", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#20", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#20", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#20", "isLong") { String(v.isLong) }
    }),
    ("Message#21", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
        onenativeEmit("Message#21", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#21", "title") { ((v.title).map { (x35: String) -> String in onenativeQuote(x35) } ?? "nil") }
        onenativeEmit("Message#21", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#21", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#21", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#21", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#21", "isLong") { String(v.isLong) }
    }),
    ("Message#22", {
        let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
        onenativeEmit("Message#22", "id") { onenativeQuote(v.id) }
        onenativeEmit("Message#22", "title") { ((v.title).map { (x36: String) -> String in onenativeQuote(x36) } ?? "nil") }
        onenativeEmit("Message#22", "radius") { onenativeDouble(Double(v.radius)) }
        onenativeEmit("Message#22", "scale") { onenativeDouble(Double(v.scale)) }
        onenativeEmit("Message#22", "kindRaw") { onenativeQuote(v.kindRaw) }
        onenativeEmit("Message#22", "kind") { ("case:" + String(describing: v.kind)) }
        onenativeEmit("Message#22", "isLong") { String(v.isLong) }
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
