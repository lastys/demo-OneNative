// Remaining-issues 31: logic parity vectors, written by `OneNative logic --embed`. Do not edit: write them again with the command.
import Foundation

public enum Ri31Models {
    public static let count = 25

    /// Appends what vector `index` prints to `out`: `@<index> <id>`, then `<id>.<property> = <value>` for each property.
    public static func run(_ index: Int, into out: inout [String]) {
        switch index {
        case 0:
            out.append("@0 Kind#0")
            let v: Kind = Kind.plain
            out.append("Kind#0.self = " + ("case:" + String(describing: v)))
            out.append("Kind#0.rawValue = " + onenativeQuote(v.rawValue))
        case 1:
            out.append("@1 Kind#1")
            let v: Kind = Kind.markdown
            out.append("Kind#1.self = " + ("case:" + String(describing: v)))
            out.append("Kind#1.rawValue = " + onenativeQuote(v.rawValue))
        case 2:
            out.append("@2 Message#0")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#0.id = " + onenativeQuote(v.id))
            out.append("Message#0.title = " + ((v.title).map { (x1: String) -> String in onenativeQuote(x1) } ?? "nil"))
            out.append("Message#0.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#0.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#0.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#0.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#0.isLong = " + String(v.isLong))
        case 3:
            out.append("@3 Message#1")
            let v: Message = Message(id: "", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#1.id = " + onenativeQuote(v.id))
            out.append("Message#1.title = " + ((v.title).map { (x2: String) -> String in onenativeQuote(x2) } ?? "nil"))
            out.append("Message#1.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#1.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#1.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#1.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#1.isLong = " + String(v.isLong))
        case 4:
            out.append("@4 Message#2")
            let v: Message = Message(id: "https://example.com/a/b/", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#2.id = " + onenativeQuote(v.id))
            out.append("Message#2.title = " + ((v.title).map { (x3: String) -> String in onenativeQuote(x3) } ?? "nil"))
            out.append("Message#2.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#2.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#2.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#2.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#2.isLong = " + String(v.isLong))
        case 5:
            out.append("@5 Message#3")
            let v: Message = Message(id: "  padded text  ", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#3.id = " + onenativeQuote(v.id))
            out.append("Message#3.title = " + ((v.title).map { (x4: String) -> String in onenativeQuote(x4) } ?? "nil"))
            out.append("Message#3.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#3.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#3.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#3.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#3.isLong = " + String(v.isLong))
        case 6:
            out.append("@6 Message#4")
            let v: Message = Message(id: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#4.id = " + onenativeQuote(v.id))
            out.append("Message#4.title = " + ((v.title).map { (x5: String) -> String in onenativeQuote(x5) } ?? "nil"))
            out.append("Message#4.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#4.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#4.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#4.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#4.isLong = " + String(v.isLong))
        case 7:
            out.append("@7 Message#5")
            let v: Message = Message(id: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#5.id = " + onenativeQuote(v.id))
            out.append("Message#5.title = " + ((v.title).map { (x6: String) -> String in onenativeQuote(x6) } ?? "nil"))
            out.append("Message#5.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#5.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#5.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#5.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#5.isLong = " + String(v.isLong))
        case 8:
            out.append("@8 Message#6")
            let v: Message = Message(id: "Hello", title: nil, radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#6.id = " + onenativeQuote(v.id))
            out.append("Message#6.title = " + ((v.title).map { (x7: String) -> String in onenativeQuote(x7) } ?? "nil"))
            out.append("Message#6.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#6.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#6.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#6.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#6.isLong = " + String(v.isLong))
        case 9:
            out.append("@9 Message#7")
            let v: Message = Message(id: "Hello", title: "", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#7.id = " + onenativeQuote(v.id))
            out.append("Message#7.title = " + ((v.title).map { (x8: String) -> String in onenativeQuote(x8) } ?? "nil"))
            out.append("Message#7.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#7.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#7.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#7.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#7.isLong = " + String(v.isLong))
        case 10:
            out.append("@10 Message#8")
            let v: Message = Message(id: "Hello", title: "https://example.com/a/b/", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#8.id = " + onenativeQuote(v.id))
            out.append("Message#8.title = " + ((v.title).map { (x9: String) -> String in onenativeQuote(x9) } ?? "nil"))
            out.append("Message#8.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#8.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#8.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#8.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#8.isLong = " + String(v.isLong))
        case 11:
            out.append("@11 Message#9")
            let v: Message = Message(id: "Hello", title: "  padded text  ", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#9.id = " + onenativeQuote(v.id))
            out.append("Message#9.title = " + ((v.title).map { (x10: String) -> String in onenativeQuote(x10) } ?? "nil"))
            out.append("Message#9.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#9.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#9.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#9.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#9.isLong = " + String(v.isLong))
        case 12:
            out.append("@12 Message#10")
            let v: Message = Message(id: "Hello", title: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#10.id = " + onenativeQuote(v.id))
            out.append("Message#10.title = " + ((v.title).map { (x11: String) -> String in onenativeQuote(x11) } ?? "nil"))
            out.append("Message#10.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#10.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#10.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#10.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#10.isLong = " + String(v.isLong))
        case 13:
            out.append("@13 Message#11")
            let v: Message = Message(id: "Hello", title: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", radius: 12.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#11.id = " + onenativeQuote(v.id))
            out.append("Message#11.title = " + ((v.title).map { (x12: String) -> String in onenativeQuote(x12) } ?? "nil"))
            out.append("Message#11.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#11.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#11.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#11.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#11.isLong = " + String(v.isLong))
        case 14:
            out.append("@14 Message#12")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 0.0, scale: 2.5, kindRaw: "Hello")
            out.append("Message#12.id = " + onenativeQuote(v.id))
            out.append("Message#12.title = " + ((v.title).map { (x13: String) -> String in onenativeQuote(x13) } ?? "nil"))
            out.append("Message#12.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#12.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#12.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#12.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#12.isLong = " + String(v.isLong))
        case 15:
            out.append("@15 Message#13")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 0.5, scale: 2.5, kindRaw: "Hello")
            out.append("Message#13.id = " + onenativeQuote(v.id))
            out.append("Message#13.title = " + ((v.title).map { (x14: String) -> String in onenativeQuote(x14) } ?? "nil"))
            out.append("Message#13.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#13.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#13.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#13.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#13.isLong = " + String(v.isLong))
        case 16:
            out.append("@16 Message#14")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 0.0, kindRaw: "Hello")
            out.append("Message#14.id = " + onenativeQuote(v.id))
            out.append("Message#14.title = " + ((v.title).map { (x15: String) -> String in onenativeQuote(x15) } ?? "nil"))
            out.append("Message#14.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#14.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#14.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#14.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#14.isLong = " + String(v.isLong))
        case 17:
            out.append("@17 Message#15")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: -0.5, kindRaw: "Hello")
            out.append("Message#15.id = " + onenativeQuote(v.id))
            out.append("Message#15.title = " + ((v.title).map { (x16: String) -> String in onenativeQuote(x16) } ?? "nil"))
            out.append("Message#15.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#15.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#15.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#15.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#15.isLong = " + String(v.isLong))
        case 18:
            out.append("@18 Message#16")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 10000000000000000.0, kindRaw: "Hello")
            out.append("Message#16.id = " + onenativeQuote(v.id))
            out.append("Message#16.title = " + ((v.title).map { (x17: String) -> String in onenativeQuote(x17) } ?? "nil"))
            out.append("Message#16.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#16.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#16.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#16.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#16.isLong = " + String(v.isLong))
        case 19:
            out.append("@19 Message#17")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 0.1, kindRaw: "Hello")
            out.append("Message#17.id = " + onenativeQuote(v.id))
            out.append("Message#17.title = " + ((v.title).map { (x18: String) -> String in onenativeQuote(x18) } ?? "nil"))
            out.append("Message#17.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#17.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#17.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#17.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#17.isLong = " + String(v.isLong))
        case 20:
            out.append("@20 Message#18")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "")
            out.append("Message#18.id = " + onenativeQuote(v.id))
            out.append("Message#18.title = " + ((v.title).map { (x19: String) -> String in onenativeQuote(x19) } ?? "nil"))
            out.append("Message#18.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#18.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#18.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#18.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#18.isLong = " + String(v.isLong))
        case 21:
            out.append("@21 Message#19")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "https://example.com/a/b/")
            out.append("Message#19.id = " + onenativeQuote(v.id))
            out.append("Message#19.title = " + ((v.title).map { (x20: String) -> String in onenativeQuote(x20) } ?? "nil"))
            out.append("Message#19.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#19.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#19.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#19.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#19.isLong = " + String(v.isLong))
        case 22:
            out.append("@22 Message#20")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "  padded text  ")
            out.append("Message#20.id = " + onenativeQuote(v.id))
            out.append("Message#20.title = " + ((v.title).map { (x21: String) -> String in onenativeQuote(x21) } ?? "nil"))
            out.append("Message#20.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#20.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#20.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#20.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#20.isLong = " + String(v.isLong))
        case 23:
            out.append("@23 Message#21")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
            out.append("Message#21.id = " + onenativeQuote(v.id))
            out.append("Message#21.title = " + ((v.title).map { (x22: String) -> String in onenativeQuote(x22) } ?? "nil"))
            out.append("Message#21.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#21.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#21.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#21.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#21.isLong = " + String(v.isLong))
        case 24:
            out.append("@24 Message#22")
            let v: Message = Message(id: "Hello", title: "Hello", radius: 12.0, scale: 2.5, kindRaw: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
            out.append("Message#22.id = " + onenativeQuote(v.id))
            out.append("Message#22.title = " + ((v.title).map { (x23: String) -> String in onenativeQuote(x23) } ?? "nil"))
            out.append("Message#22.radius = " + onenativeDouble(Double(v.radius)))
            out.append("Message#22.scale = " + onenativeDouble(Double(v.scale)))
            out.append("Message#22.kindRaw = " + onenativeQuote(v.kindRaw))
            out.append("Message#22.kind = " + ("case:" + String(describing: v.kind)))
            out.append("Message#22.isLong = " + String(v.isLong))
        default: break
        }
    }

    /// The lines the other platform printed for the same vectors.
    public static let expected: [String] = [
        "@0 Kind#0",
        "Kind#0.self = case:plain",
        "Kind#0.rawValue = \"plain\"",
        "@1 Kind#1",
        "Kind#1.self = case:markdown",
        "Kind#1.rawValue = \"markdown\"",
        "@2 Message#0",
        "Message#0.id = \"Hello\"",
        "Message#0.title = \"Hello\"",
        "Message#0.radius = double:4028000000000000",
        "Message#0.scale = double:4004000000000000",
        "Message#0.kindRaw = \"Hello\"",
        "Message#0.kind = case:plain",
        "Message#0.isLong = false",
        "@3 Message#1",
        "Message#1.id = \"\"",
        "Message#1.title = \"Hello\"",
        "Message#1.radius = double:4028000000000000",
        "Message#1.scale = double:4004000000000000",
        "Message#1.kindRaw = \"Hello\"",
        "Message#1.kind = case:plain",
        "Message#1.isLong = false",
        "@4 Message#2",
        "Message#2.id = \"https://example.com/a/b/\"",
        "Message#2.title = \"Hello\"",
        "Message#2.radius = double:4028000000000000",
        "Message#2.scale = double:4004000000000000",
        "Message#2.kindRaw = \"Hello\"",
        "Message#2.kind = case:plain",
        "Message#2.isLong = false",
        "@5 Message#3",
        "Message#3.id = \"  padded text  \"",
        "Message#3.title = \"Hello\"",
        "Message#3.radius = double:4028000000000000",
        "Message#3.scale = double:4004000000000000",
        "Message#3.kindRaw = \"Hello\"",
        "Message#3.kind = case:plain",
        "Message#3.isLong = false",
        "@6 Message#4",
        "Message#4.id = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "Message#4.title = \"Hello\"",
        "Message#4.radius = double:4028000000000000",
        "Message#4.scale = double:4004000000000000",
        "Message#4.kindRaw = \"Hello\"",
        "Message#4.kind = case:plain",
        "Message#4.isLong = false",
        "@7 Message#5",
        "Message#5.id = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "Message#5.title = \"Hello\"",
        "Message#5.radius = double:4028000000000000",
        "Message#5.scale = double:4004000000000000",
        "Message#5.kindRaw = \"Hello\"",
        "Message#5.kind = case:plain",
        "Message#5.isLong = false",
        "@8 Message#6",
        "Message#6.id = \"Hello\"",
        "Message#6.title = nil",
        "Message#6.radius = double:4028000000000000",
        "Message#6.scale = double:4004000000000000",
        "Message#6.kindRaw = \"Hello\"",
        "Message#6.kind = case:plain",
        "Message#6.isLong = false",
        "@9 Message#7",
        "Message#7.id = \"Hello\"",
        "Message#7.title = \"\"",
        "Message#7.radius = double:4028000000000000",
        "Message#7.scale = double:4004000000000000",
        "Message#7.kindRaw = \"Hello\"",
        "Message#7.kind = case:plain",
        "Message#7.isLong = false",
        "@10 Message#8",
        "Message#8.id = \"Hello\"",
        "Message#8.title = \"https://example.com/a/b/\"",
        "Message#8.radius = double:4028000000000000",
        "Message#8.scale = double:4004000000000000",
        "Message#8.kindRaw = \"Hello\"",
        "Message#8.kind = case:plain",
        "Message#8.isLong = true",
        "@11 Message#9",
        "Message#9.id = \"Hello\"",
        "Message#9.title = \"  padded text  \"",
        "Message#9.radius = double:4028000000000000",
        "Message#9.scale = double:4004000000000000",
        "Message#9.kindRaw = \"Hello\"",
        "Message#9.kind = case:plain",
        "Message#9.isLong = true",
        "@12 Message#10",
        "Message#10.id = \"Hello\"",
        "Message#10.title = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "Message#10.radius = double:4028000000000000",
        "Message#10.scale = double:4004000000000000",
        "Message#10.kindRaw = \"Hello\"",
        "Message#10.kind = case:plain",
        "Message#10.isLong = false",
        "@13 Message#11",
        "Message#11.id = \"Hello\"",
        "Message#11.title = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "Message#11.radius = double:4028000000000000",
        "Message#11.scale = double:4004000000000000",
        "Message#11.kindRaw = \"Hello\"",
        "Message#11.kind = case:plain",
        "Message#11.isLong = true",
        "@14 Message#12",
        "Message#12.id = \"Hello\"",
        "Message#12.title = \"Hello\"",
        "Message#12.radius = double:0000000000000000",
        "Message#12.scale = double:4004000000000000",
        "Message#12.kindRaw = \"Hello\"",
        "Message#12.kind = case:plain",
        "Message#12.isLong = false",
        "@15 Message#13",
        "Message#13.id = \"Hello\"",
        "Message#13.title = \"Hello\"",
        "Message#13.radius = double:3fe0000000000000",
        "Message#13.scale = double:4004000000000000",
        "Message#13.kindRaw = \"Hello\"",
        "Message#13.kind = case:plain",
        "Message#13.isLong = false",
        "@16 Message#14",
        "Message#14.id = \"Hello\"",
        "Message#14.title = \"Hello\"",
        "Message#14.radius = double:4028000000000000",
        "Message#14.scale = double:0000000000000000",
        "Message#14.kindRaw = \"Hello\"",
        "Message#14.kind = case:plain",
        "Message#14.isLong = false",
        "@17 Message#15",
        "Message#15.id = \"Hello\"",
        "Message#15.title = \"Hello\"",
        "Message#15.radius = double:4028000000000000",
        "Message#15.scale = double:bfe0000000000000",
        "Message#15.kindRaw = \"Hello\"",
        "Message#15.kind = case:plain",
        "Message#15.isLong = false",
        "@18 Message#16",
        "Message#16.id = \"Hello\"",
        "Message#16.title = \"Hello\"",
        "Message#16.radius = double:4028000000000000",
        "Message#16.scale = double:4341c37937e08000",
        "Message#16.kindRaw = \"Hello\"",
        "Message#16.kind = case:plain",
        "Message#16.isLong = false",
        "@19 Message#17",
        "Message#17.id = \"Hello\"",
        "Message#17.title = \"Hello\"",
        "Message#17.radius = double:4028000000000000",
        "Message#17.scale = double:3fb999999999999a",
        "Message#17.kindRaw = \"Hello\"",
        "Message#17.kind = case:plain",
        "Message#17.isLong = false",
        "@20 Message#18",
        "Message#18.id = \"Hello\"",
        "Message#18.title = \"Hello\"",
        "Message#18.radius = double:4028000000000000",
        "Message#18.scale = double:4004000000000000",
        "Message#18.kindRaw = \"\"",
        "Message#18.kind = case:plain",
        "Message#18.isLong = false",
        "@21 Message#19",
        "Message#19.id = \"Hello\"",
        "Message#19.title = \"Hello\"",
        "Message#19.radius = double:4028000000000000",
        "Message#19.scale = double:4004000000000000",
        "Message#19.kindRaw = \"https://example.com/a/b/\"",
        "Message#19.kind = case:plain",
        "Message#19.isLong = false",
        "@22 Message#20",
        "Message#20.id = \"Hello\"",
        "Message#20.title = \"Hello\"",
        "Message#20.radius = double:4028000000000000",
        "Message#20.scale = double:4004000000000000",
        "Message#20.kindRaw = \"  padded text  \"",
        "Message#20.kind = case:plain",
        "Message#20.isLong = false",
        "@23 Message#21",
        "Message#21.id = \"Hello\"",
        "Message#21.title = \"Hello\"",
        "Message#21.radius = double:4028000000000000",
        "Message#21.scale = double:4004000000000000",
        "Message#21.kindRaw = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "Message#21.kind = case:plain",
        "Message#21.isLong = false",
        "@24 Message#22",
        "Message#22.id = \"Hello\"",
        "Message#22.title = \"Hello\"",
        "Message#22.radius = double:4028000000000000",
        "Message#22.scale = double:4004000000000000",
        "Message#22.kindRaw = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "Message#22.kind = case:plain",
        "Message#22.isLong = false",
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
    static func onenativeDescribe_Message(_ v: Message) -> String {
        var parts: [String] = []
        parts.append("id=" + onenativeQuote(v.id))
        parts.append("isLong=" + String(v.isLong))
        parts.append("kind=" + ("case:" + String(describing: v.kind)))
        parts.append("kindRaw=" + onenativeQuote(v.kindRaw))
        parts.append("radius=" + onenativeDouble(Double(v.radius)))
        parts.append("scale=" + onenativeDouble(Double(v.scale)))
        parts.append("title=" + ((v.title).map { (x0: String) -> String in onenativeQuote(x0) } ?? "nil"))
        return "{" + parts.joined(separator: ", ") + "}"
    }
}
