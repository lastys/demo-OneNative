// Remaining-issues 31: logic parity vectors, written by `OneNative logic --embed`. Do not edit: write them again with the command.
import Foundation

public enum Ri31JetNews {
    public static let count = 97

    /// Appends what vector `index` prints to `out`: `@<index> <id>`, then `<id>.<property> = <value>` for each property.
    public static func run(_ index: Int, into out: inout [String]) {
        switch index {
        case 0:
            out.append("@0 InterestSection#0")
            let v: InterestSection = InterestSection(title: "Hello", interests: ["Hello", ""])
            out.append("InterestSection#0.title = " + onenativeQuote(v.title))
            out.append("InterestSection#0.interests = " + ("[" + (v.interests).map { (x7: String) -> String in onenativeQuote(x7) }.joined(separator: ", ") + "]"))
        case 1:
            out.append("@1 InterestSection#1")
            let v: InterestSection = InterestSection(title: "", interests: ["Hello", ""])
            out.append("InterestSection#1.title = " + onenativeQuote(v.title))
            out.append("InterestSection#1.interests = " + ("[" + (v.interests).map { (x8: String) -> String in onenativeQuote(x8) }.joined(separator: ", ") + "]"))
        case 2:
            out.append("@2 InterestSection#2")
            let v: InterestSection = InterestSection(title: "https://example.com/a/b/", interests: ["Hello", ""])
            out.append("InterestSection#2.title = " + onenativeQuote(v.title))
            out.append("InterestSection#2.interests = " + ("[" + (v.interests).map { (x9: String) -> String in onenativeQuote(x9) }.joined(separator: ", ") + "]"))
        case 3:
            out.append("@3 InterestSection#3")
            let v: InterestSection = InterestSection(title: "  padded text  ", interests: ["Hello", ""])
            out.append("InterestSection#3.title = " + onenativeQuote(v.title))
            out.append("InterestSection#3.interests = " + ("[" + (v.interests).map { (x10: String) -> String in onenativeQuote(x10) }.joined(separator: ", ") + "]"))
        case 4:
            out.append("@4 InterestSection#4")
            let v: InterestSection = InterestSection(title: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", interests: ["Hello", ""])
            out.append("InterestSection#4.title = " + onenativeQuote(v.title))
            out.append("InterestSection#4.interests = " + ("[" + (v.interests).map { (x11: String) -> String in onenativeQuote(x11) }.joined(separator: ", ") + "]"))
        case 5:
            out.append("@5 InterestSection#5")
            let v: InterestSection = InterestSection(title: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", interests: ["Hello", ""])
            out.append("InterestSection#5.title = " + onenativeQuote(v.title))
            out.append("InterestSection#5.interests = " + ("[" + (v.interests).map { (x12: String) -> String in onenativeQuote(x12) }.joined(separator: ", ") + "]"))
        case 6:
            out.append("@6 InterestSection#6")
            let v: InterestSection = InterestSection(title: "Hello", interests: [])
            out.append("InterestSection#6.title = " + onenativeQuote(v.title))
            out.append("InterestSection#6.interests = " + ("[" + (v.interests).map { (x13: String) -> String in onenativeQuote(x13) }.joined(separator: ", ") + "]"))
        case 7:
            out.append("@7 TopicSelection#0")
            let v: TopicSelection = TopicSelection(section: "Hello", topic: "Hello")
            out.append("TopicSelection#0.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#0.topic = " + onenativeQuote(v.topic))
        case 8:
            out.append("@8 TopicSelection#1")
            let v: TopicSelection = TopicSelection(section: "", topic: "Hello")
            out.append("TopicSelection#1.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#1.topic = " + onenativeQuote(v.topic))
        case 9:
            out.append("@9 TopicSelection#2")
            let v: TopicSelection = TopicSelection(section: "https://example.com/a/b/", topic: "Hello")
            out.append("TopicSelection#2.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#2.topic = " + onenativeQuote(v.topic))
        case 10:
            out.append("@10 TopicSelection#3")
            let v: TopicSelection = TopicSelection(section: "  padded text  ", topic: "Hello")
            out.append("TopicSelection#3.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#3.topic = " + onenativeQuote(v.topic))
        case 11:
            out.append("@11 TopicSelection#4")
            let v: TopicSelection = TopicSelection(section: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", topic: "Hello")
            out.append("TopicSelection#4.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#4.topic = " + onenativeQuote(v.topic))
        case 12:
            out.append("@12 TopicSelection#5")
            let v: TopicSelection = TopicSelection(section: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", topic: "Hello")
            out.append("TopicSelection#5.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#5.topic = " + onenativeQuote(v.topic))
        case 13:
            out.append("@13 TopicSelection#6")
            let v: TopicSelection = TopicSelection(section: "Hello", topic: "")
            out.append("TopicSelection#6.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#6.topic = " + onenativeQuote(v.topic))
        case 14:
            out.append("@14 TopicSelection#7")
            let v: TopicSelection = TopicSelection(section: "Hello", topic: "https://example.com/a/b/")
            out.append("TopicSelection#7.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#7.topic = " + onenativeQuote(v.topic))
        case 15:
            out.append("@15 TopicSelection#8")
            let v: TopicSelection = TopicSelection(section: "Hello", topic: "  padded text  ")
            out.append("TopicSelection#8.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#8.topic = " + onenativeQuote(v.topic))
        case 16:
            out.append("@16 TopicSelection#9")
            let v: TopicSelection = TopicSelection(section: "Hello", topic: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
            out.append("TopicSelection#9.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#9.topic = " + onenativeQuote(v.topic))
        case 17:
            out.append("@17 TopicSelection#10")
            let v: TopicSelection = TopicSelection(section: "Hello", topic: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
            out.append("TopicSelection#10.section = " + onenativeQuote(v.section))
            out.append("TopicSelection#10.topic = " + onenativeQuote(v.topic))
        case 18:
            out.append("@18 Metadata#0")
            let v: Metadata = Metadata(author: PostAuthor(name: "Hello", url: "Hello"), date: "Hello", readTimeMinutes: 42)
            out.append("Metadata#0.author = " + onenativeDescribe_PostAuthor(v.author))
            out.append("Metadata#0.date = " + onenativeQuote(v.date))
            out.append("Metadata#0.readTimeMinutes = " + String(v.readTimeMinutes))
        case 19:
            out.append("@19 Metadata#1")
            let v: Metadata = Metadata(author: PostAuthor(name: "Hello", url: "Hello"), date: "", readTimeMinutes: 42)
            out.append("Metadata#1.author = " + onenativeDescribe_PostAuthor(v.author))
            out.append("Metadata#1.date = " + onenativeQuote(v.date))
            out.append("Metadata#1.readTimeMinutes = " + String(v.readTimeMinutes))
        case 20:
            out.append("@20 Metadata#2")
            let v: Metadata = Metadata(author: PostAuthor(name: "Hello", url: "Hello"), date: "https://example.com/a/b/", readTimeMinutes: 42)
            out.append("Metadata#2.author = " + onenativeDescribe_PostAuthor(v.author))
            out.append("Metadata#2.date = " + onenativeQuote(v.date))
            out.append("Metadata#2.readTimeMinutes = " + String(v.readTimeMinutes))
        case 21:
            out.append("@21 Metadata#3")
            let v: Metadata = Metadata(author: PostAuthor(name: "Hello", url: "Hello"), date: "  padded text  ", readTimeMinutes: 42)
            out.append("Metadata#3.author = " + onenativeDescribe_PostAuthor(v.author))
            out.append("Metadata#3.date = " + onenativeQuote(v.date))
            out.append("Metadata#3.readTimeMinutes = " + String(v.readTimeMinutes))
        case 22:
            out.append("@22 Metadata#4")
            let v: Metadata = Metadata(author: PostAuthor(name: "Hello", url: "Hello"), date: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", readTimeMinutes: 42)
            out.append("Metadata#4.author = " + onenativeDescribe_PostAuthor(v.author))
            out.append("Metadata#4.date = " + onenativeQuote(v.date))
            out.append("Metadata#4.readTimeMinutes = " + String(v.readTimeMinutes))
        case 23:
            out.append("@23 Metadata#5")
            let v: Metadata = Metadata(author: PostAuthor(name: "Hello", url: "Hello"), date: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", readTimeMinutes: 42)
            out.append("Metadata#5.author = " + onenativeDescribe_PostAuthor(v.author))
            out.append("Metadata#5.date = " + onenativeQuote(v.date))
            out.append("Metadata#5.readTimeMinutes = " + String(v.readTimeMinutes))
        case 24:
            out.append("@24 Metadata#6")
            let v: Metadata = Metadata(author: PostAuthor(name: "Hello", url: "Hello"), date: "Hello", readTimeMinutes: 0)
            out.append("Metadata#6.author = " + onenativeDescribe_PostAuthor(v.author))
            out.append("Metadata#6.date = " + onenativeQuote(v.date))
            out.append("Metadata#6.readTimeMinutes = " + String(v.readTimeMinutes))
        case 25:
            out.append("@25 Metadata#7")
            let v: Metadata = Metadata(author: PostAuthor(name: "Hello", url: "Hello"), date: "Hello", readTimeMinutes: -7)
            out.append("Metadata#7.author = " + onenativeDescribe_PostAuthor(v.author))
            out.append("Metadata#7.date = " + onenativeQuote(v.date))
            out.append("Metadata#7.readTimeMinutes = " + String(v.readTimeMinutes))
        case 26:
            out.append("@26 Metadata#8")
            let v: Metadata = Metadata(author: PostAuthor(name: "Hello", url: "Hello"), date: "Hello", readTimeMinutes: 2147483647)
            out.append("Metadata#8.author = " + onenativeDescribe_PostAuthor(v.author))
            out.append("Metadata#8.date = " + onenativeQuote(v.date))
            out.append("Metadata#8.readTimeMinutes = " + String(v.readTimeMinutes))
        case 27:
            out.append("@27 PostAuthor#0")
            let v: PostAuthor = PostAuthor(name: "Hello", url: "Hello")
            out.append("PostAuthor#0.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#0.url = " + ((v.url).map { (x14: String) -> String in onenativeQuote(x14) } ?? "nil"))
        case 28:
            out.append("@28 PostAuthor#1")
            let v: PostAuthor = PostAuthor(name: "", url: "Hello")
            out.append("PostAuthor#1.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#1.url = " + ((v.url).map { (x15: String) -> String in onenativeQuote(x15) } ?? "nil"))
        case 29:
            out.append("@29 PostAuthor#2")
            let v: PostAuthor = PostAuthor(name: "https://example.com/a/b/", url: "Hello")
            out.append("PostAuthor#2.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#2.url = " + ((v.url).map { (x16: String) -> String in onenativeQuote(x16) } ?? "nil"))
        case 30:
            out.append("@30 PostAuthor#3")
            let v: PostAuthor = PostAuthor(name: "  padded text  ", url: "Hello")
            out.append("PostAuthor#3.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#3.url = " + ((v.url).map { (x17: String) -> String in onenativeQuote(x17) } ?? "nil"))
        case 31:
            out.append("@31 PostAuthor#4")
            let v: PostAuthor = PostAuthor(name: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", url: "Hello")
            out.append("PostAuthor#4.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#4.url = " + ((v.url).map { (x18: String) -> String in onenativeQuote(x18) } ?? "nil"))
        case 32:
            out.append("@32 PostAuthor#5")
            let v: PostAuthor = PostAuthor(name: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", url: "Hello")
            out.append("PostAuthor#5.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#5.url = " + ((v.url).map { (x19: String) -> String in onenativeQuote(x19) } ?? "nil"))
        case 33:
            out.append("@33 PostAuthor#6")
            let v: PostAuthor = PostAuthor(name: "Hello", url: nil)
            out.append("PostAuthor#6.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#6.url = " + ((v.url).map { (x20: String) -> String in onenativeQuote(x20) } ?? "nil"))
        case 34:
            out.append("@34 PostAuthor#7")
            let v: PostAuthor = PostAuthor(name: "Hello", url: "")
            out.append("PostAuthor#7.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#7.url = " + ((v.url).map { (x21: String) -> String in onenativeQuote(x21) } ?? "nil"))
        case 35:
            out.append("@35 PostAuthor#8")
            let v: PostAuthor = PostAuthor(name: "Hello", url: "https://example.com/a/b/")
            out.append("PostAuthor#8.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#8.url = " + ((v.url).map { (x22: String) -> String in onenativeQuote(x22) } ?? "nil"))
        case 36:
            out.append("@36 PostAuthor#9")
            let v: PostAuthor = PostAuthor(name: "Hello", url: "  padded text  ")
            out.append("PostAuthor#9.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#9.url = " + ((v.url).map { (x23: String) -> String in onenativeQuote(x23) } ?? "nil"))
        case 37:
            out.append("@37 PostAuthor#10")
            let v: PostAuthor = PostAuthor(name: "Hello", url: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
            out.append("PostAuthor#10.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#10.url = " + ((v.url).map { (x24: String) -> String in onenativeQuote(x24) } ?? "nil"))
        case 38:
            out.append("@38 PostAuthor#11")
            let v: PostAuthor = PostAuthor(name: "Hello", url: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
            out.append("PostAuthor#11.name = " + onenativeQuote(v.name))
            out.append("PostAuthor#11.url = " + ((v.url).map { (x25: String) -> String in onenativeQuote(x25) } ?? "nil"))
        case 39:
            out.append("@39 Publication#0")
            let v: Publication = Publication(name: "Hello", logoUrl: "Hello")
            out.append("Publication#0.name = " + onenativeQuote(v.name))
            out.append("Publication#0.logoUrl = " + onenativeQuote(v.logoUrl))
        case 40:
            out.append("@40 Publication#1")
            let v: Publication = Publication(name: "", logoUrl: "Hello")
            out.append("Publication#1.name = " + onenativeQuote(v.name))
            out.append("Publication#1.logoUrl = " + onenativeQuote(v.logoUrl))
        case 41:
            out.append("@41 Publication#2")
            let v: Publication = Publication(name: "https://example.com/a/b/", logoUrl: "Hello")
            out.append("Publication#2.name = " + onenativeQuote(v.name))
            out.append("Publication#2.logoUrl = " + onenativeQuote(v.logoUrl))
        case 42:
            out.append("@42 Publication#3")
            let v: Publication = Publication(name: "  padded text  ", logoUrl: "Hello")
            out.append("Publication#3.name = " + onenativeQuote(v.name))
            out.append("Publication#3.logoUrl = " + onenativeQuote(v.logoUrl))
        case 43:
            out.append("@43 Publication#4")
            let v: Publication = Publication(name: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", logoUrl: "Hello")
            out.append("Publication#4.name = " + onenativeQuote(v.name))
            out.append("Publication#4.logoUrl = " + onenativeQuote(v.logoUrl))
        case 44:
            out.append("@44 Publication#5")
            let v: Publication = Publication(name: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", logoUrl: "Hello")
            out.append("Publication#5.name = " + onenativeQuote(v.name))
            out.append("Publication#5.logoUrl = " + onenativeQuote(v.logoUrl))
        case 45:
            out.append("@45 Publication#6")
            let v: Publication = Publication(name: "Hello", logoUrl: "")
            out.append("Publication#6.name = " + onenativeQuote(v.name))
            out.append("Publication#6.logoUrl = " + onenativeQuote(v.logoUrl))
        case 46:
            out.append("@46 Publication#7")
            let v: Publication = Publication(name: "Hello", logoUrl: "https://example.com/a/b/")
            out.append("Publication#7.name = " + onenativeQuote(v.name))
            out.append("Publication#7.logoUrl = " + onenativeQuote(v.logoUrl))
        case 47:
            out.append("@47 Publication#8")
            let v: Publication = Publication(name: "Hello", logoUrl: "  padded text  ")
            out.append("Publication#8.name = " + onenativeQuote(v.name))
            out.append("Publication#8.logoUrl = " + onenativeQuote(v.logoUrl))
        case 48:
            out.append("@48 Publication#9")
            let v: Publication = Publication(name: "Hello", logoUrl: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
            out.append("Publication#9.name = " + onenativeQuote(v.name))
            out.append("Publication#9.logoUrl = " + onenativeQuote(v.logoUrl))
        case 49:
            out.append("@49 Publication#10")
            let v: Publication = Publication(name: "Hello", logoUrl: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
            out.append("Publication#10.name = " + onenativeQuote(v.name))
            out.append("Publication#10.logoUrl = " + onenativeQuote(v.logoUrl))
        case 50:
            out.append("@50 Paragraph#0")
            let v: Paragraph = Paragraph(type: ParagraphType.title, text: "Hello", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#0.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#0.text = " + onenativeQuote(v.text))
            out.append("Paragraph#0.markups = " + ("[" + (v.markups).map { (x26: Markup) -> String in onenativeDescribe_Markup(x26) }.joined(separator: ", ") + "]"))
        case 51:
            out.append("@51 Paragraph#1")
            let v: Paragraph = Paragraph(type: ParagraphType.caption, text: "Hello", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#1.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#1.text = " + onenativeQuote(v.text))
            out.append("Paragraph#1.markups = " + ("[" + (v.markups).map { (x27: Markup) -> String in onenativeDescribe_Markup(x27) }.joined(separator: ", ") + "]"))
        case 52:
            out.append("@52 Paragraph#2")
            let v: Paragraph = Paragraph(type: ParagraphType.header, text: "Hello", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#2.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#2.text = " + onenativeQuote(v.text))
            out.append("Paragraph#2.markups = " + ("[" + (v.markups).map { (x28: Markup) -> String in onenativeDescribe_Markup(x28) }.joined(separator: ", ") + "]"))
        case 53:
            out.append("@53 Paragraph#3")
            let v: Paragraph = Paragraph(type: ParagraphType.subhead, text: "Hello", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#3.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#3.text = " + onenativeQuote(v.text))
            out.append("Paragraph#3.markups = " + ("[" + (v.markups).map { (x29: Markup) -> String in onenativeDescribe_Markup(x29) }.joined(separator: ", ") + "]"))
        case 54:
            out.append("@54 Paragraph#4")
            let v: Paragraph = Paragraph(type: ParagraphType.text, text: "Hello", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#4.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#4.text = " + onenativeQuote(v.text))
            out.append("Paragraph#4.markups = " + ("[" + (v.markups).map { (x30: Markup) -> String in onenativeDescribe_Markup(x30) }.joined(separator: ", ") + "]"))
        case 55:
            out.append("@55 Paragraph#5")
            let v: Paragraph = Paragraph(type: ParagraphType.codeBlock, text: "Hello", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#5.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#5.text = " + onenativeQuote(v.text))
            out.append("Paragraph#5.markups = " + ("[" + (v.markups).map { (x31: Markup) -> String in onenativeDescribe_Markup(x31) }.joined(separator: ", ") + "]"))
        case 56:
            out.append("@56 Paragraph#6")
            let v: Paragraph = Paragraph(type: ParagraphType.quote, text: "Hello", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#6.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#6.text = " + onenativeQuote(v.text))
            out.append("Paragraph#6.markups = " + ("[" + (v.markups).map { (x32: Markup) -> String in onenativeDescribe_Markup(x32) }.joined(separator: ", ") + "]"))
        case 57:
            out.append("@57 Paragraph#7")
            let v: Paragraph = Paragraph(type: ParagraphType.bullet, text: "Hello", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#7.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#7.text = " + onenativeQuote(v.text))
            out.append("Paragraph#7.markups = " + ("[" + (v.markups).map { (x33: Markup) -> String in onenativeDescribe_Markup(x33) }.joined(separator: ", ") + "]"))
        case 58:
            out.append("@58 Paragraph#8")
            let v: Paragraph = Paragraph(type: ParagraphType.title, text: "", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#8.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#8.text = " + onenativeQuote(v.text))
            out.append("Paragraph#8.markups = " + ("[" + (v.markups).map { (x34: Markup) -> String in onenativeDescribe_Markup(x34) }.joined(separator: ", ") + "]"))
        case 59:
            out.append("@59 Paragraph#9")
            let v: Paragraph = Paragraph(type: ParagraphType.title, text: "https://example.com/a/b/", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#9.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#9.text = " + onenativeQuote(v.text))
            out.append("Paragraph#9.markups = " + ("[" + (v.markups).map { (x35: Markup) -> String in onenativeDescribe_Markup(x35) }.joined(separator: ", ") + "]"))
        case 60:
            out.append("@60 Paragraph#10")
            let v: Paragraph = Paragraph(type: ParagraphType.title, text: "  padded text  ", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#10.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#10.text = " + onenativeQuote(v.text))
            out.append("Paragraph#10.markups = " + ("[" + (v.markups).map { (x36: Markup) -> String in onenativeDescribe_Markup(x36) }.joined(separator: ", ") + "]"))
        case 61:
            out.append("@61 Paragraph#11")
            let v: Paragraph = Paragraph(type: ParagraphType.title, text: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#11.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#11.text = " + onenativeQuote(v.text))
            out.append("Paragraph#11.markups = " + ("[" + (v.markups).map { (x37: Markup) -> String in onenativeDescribe_Markup(x37) }.joined(separator: ", ") + "]"))
        case 62:
            out.append("@62 Paragraph#12")
            let v: Paragraph = Paragraph(type: ParagraphType.title, text: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", markups: [Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")])
            out.append("Paragraph#12.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#12.text = " + onenativeQuote(v.text))
            out.append("Paragraph#12.markups = " + ("[" + (v.markups).map { (x38: Markup) -> String in onenativeDescribe_Markup(x38) }.joined(separator: ", ") + "]"))
        case 63:
            out.append("@63 Paragraph#13")
            let v: Paragraph = Paragraph(type: ParagraphType.title, text: "Hello", markups: [])
            out.append("Paragraph#13.type = " + ("case:" + String(describing: v.type)))
            out.append("Paragraph#13.text = " + onenativeQuote(v.text))
            out.append("Paragraph#13.markups = " + ("[" + (v.markups).map { (x39: Markup) -> String in onenativeDescribe_Markup(x39) }.joined(separator: ", ") + "]"))
        case 64:
            out.append("@64 Markup#0")
            let v: Markup = Markup(type: MarkupType.link, start: 42, end: 42, href: "Hello")
            out.append("Markup#0.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#0.start = " + String(v.start))
            out.append("Markup#0.end = " + String(v.end))
            out.append("Markup#0.href = " + ((v.href).map { (x40: String) -> String in onenativeQuote(x40) } ?? "nil"))
        case 65:
            out.append("@65 Markup#1")
            let v: Markup = Markup(type: MarkupType.code, start: 42, end: 42, href: "Hello")
            out.append("Markup#1.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#1.start = " + String(v.start))
            out.append("Markup#1.end = " + String(v.end))
            out.append("Markup#1.href = " + ((v.href).map { (x41: String) -> String in onenativeQuote(x41) } ?? "nil"))
        case 66:
            out.append("@66 Markup#2")
            let v: Markup = Markup(type: MarkupType.italic, start: 42, end: 42, href: "Hello")
            out.append("Markup#2.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#2.start = " + String(v.start))
            out.append("Markup#2.end = " + String(v.end))
            out.append("Markup#2.href = " + ((v.href).map { (x42: String) -> String in onenativeQuote(x42) } ?? "nil"))
        case 67:
            out.append("@67 Markup#3")
            let v: Markup = Markup(type: MarkupType.bold, start: 42, end: 42, href: "Hello")
            out.append("Markup#3.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#3.start = " + String(v.start))
            out.append("Markup#3.end = " + String(v.end))
            out.append("Markup#3.href = " + ((v.href).map { (x43: String) -> String in onenativeQuote(x43) } ?? "nil"))
        case 68:
            out.append("@68 Markup#4")
            let v: Markup = Markup(type: MarkupType.link, start: 0, end: 42, href: "Hello")
            out.append("Markup#4.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#4.start = " + String(v.start))
            out.append("Markup#4.end = " + String(v.end))
            out.append("Markup#4.href = " + ((v.href).map { (x44: String) -> String in onenativeQuote(x44) } ?? "nil"))
        case 69:
            out.append("@69 Markup#5")
            let v: Markup = Markup(type: MarkupType.link, start: -7, end: 42, href: "Hello")
            out.append("Markup#5.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#5.start = " + String(v.start))
            out.append("Markup#5.end = " + String(v.end))
            out.append("Markup#5.href = " + ((v.href).map { (x45: String) -> String in onenativeQuote(x45) } ?? "nil"))
        case 70:
            out.append("@70 Markup#6")
            let v: Markup = Markup(type: MarkupType.link, start: 2147483647, end: 42, href: "Hello")
            out.append("Markup#6.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#6.start = " + String(v.start))
            out.append("Markup#6.end = " + String(v.end))
            out.append("Markup#6.href = " + ((v.href).map { (x46: String) -> String in onenativeQuote(x46) } ?? "nil"))
        case 71:
            out.append("@71 Markup#7")
            let v: Markup = Markup(type: MarkupType.link, start: 42, end: 0, href: "Hello")
            out.append("Markup#7.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#7.start = " + String(v.start))
            out.append("Markup#7.end = " + String(v.end))
            out.append("Markup#7.href = " + ((v.href).map { (x47: String) -> String in onenativeQuote(x47) } ?? "nil"))
        case 72:
            out.append("@72 Markup#8")
            let v: Markup = Markup(type: MarkupType.link, start: 42, end: -7, href: "Hello")
            out.append("Markup#8.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#8.start = " + String(v.start))
            out.append("Markup#8.end = " + String(v.end))
            out.append("Markup#8.href = " + ((v.href).map { (x48: String) -> String in onenativeQuote(x48) } ?? "nil"))
        case 73:
            out.append("@73 Markup#9")
            let v: Markup = Markup(type: MarkupType.link, start: 42, end: 2147483647, href: "Hello")
            out.append("Markup#9.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#9.start = " + String(v.start))
            out.append("Markup#9.end = " + String(v.end))
            out.append("Markup#9.href = " + ((v.href).map { (x49: String) -> String in onenativeQuote(x49) } ?? "nil"))
        case 74:
            out.append("@74 Markup#10")
            let v: Markup = Markup(type: MarkupType.link, start: 42, end: 42, href: nil)
            out.append("Markup#10.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#10.start = " + String(v.start))
            out.append("Markup#10.end = " + String(v.end))
            out.append("Markup#10.href = " + ((v.href).map { (x50: String) -> String in onenativeQuote(x50) } ?? "nil"))
        case 75:
            out.append("@75 Markup#11")
            let v: Markup = Markup(type: MarkupType.link, start: 42, end: 42, href: "")
            out.append("Markup#11.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#11.start = " + String(v.start))
            out.append("Markup#11.end = " + String(v.end))
            out.append("Markup#11.href = " + ((v.href).map { (x51: String) -> String in onenativeQuote(x51) } ?? "nil"))
        case 76:
            out.append("@76 Markup#12")
            let v: Markup = Markup(type: MarkupType.link, start: 42, end: 42, href: "https://example.com/a/b/")
            out.append("Markup#12.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#12.start = " + String(v.start))
            out.append("Markup#12.end = " + String(v.end))
            out.append("Markup#12.href = " + ((v.href).map { (x52: String) -> String in onenativeQuote(x52) } ?? "nil"))
        case 77:
            out.append("@77 Markup#13")
            let v: Markup = Markup(type: MarkupType.link, start: 42, end: 42, href: "  padded text  ")
            out.append("Markup#13.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#13.start = " + String(v.start))
            out.append("Markup#13.end = " + String(v.end))
            out.append("Markup#13.href = " + ((v.href).map { (x53: String) -> String in onenativeQuote(x53) } ?? "nil"))
        case 78:
            out.append("@78 Markup#14")
            let v: Markup = Markup(type: MarkupType.link, start: 42, end: 42, href: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
            out.append("Markup#14.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#14.start = " + String(v.start))
            out.append("Markup#14.end = " + String(v.end))
            out.append("Markup#14.href = " + ((v.href).map { (x54: String) -> String in onenativeQuote(x54) } ?? "nil"))
        case 79:
            out.append("@79 Markup#15")
            let v: Markup = Markup(type: MarkupType.link, start: 42, end: 42, href: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
            out.append("Markup#15.type = " + ("case:" + String(describing: v.type)))
            out.append("Markup#15.start = " + String(v.start))
            out.append("Markup#15.end = " + String(v.end))
            out.append("Markup#15.href = " + ((v.href).map { (x55: String) -> String in onenativeQuote(x55) } ?? "nil"))
        case 80:
            out.append("@80 MarkupType#0")
            let v: MarkupType = MarkupType.link
            out.append("MarkupType#0.self = " + ("case:" + String(describing: v)))
        case 81:
            out.append("@81 MarkupType#1")
            let v: MarkupType = MarkupType.code
            out.append("MarkupType#1.self = " + ("case:" + String(describing: v)))
        case 82:
            out.append("@82 MarkupType#2")
            let v: MarkupType = MarkupType.italic
            out.append("MarkupType#2.self = " + ("case:" + String(describing: v)))
        case 83:
            out.append("@83 MarkupType#3")
            let v: MarkupType = MarkupType.bold
            out.append("MarkupType#3.self = " + ("case:" + String(describing: v)))
        case 84:
            out.append("@84 ParagraphType#0")
            let v: ParagraphType = ParagraphType.title
            out.append("ParagraphType#0.self = " + ("case:" + String(describing: v)))
        case 85:
            out.append("@85 ParagraphType#1")
            let v: ParagraphType = ParagraphType.caption
            out.append("ParagraphType#1.self = " + ("case:" + String(describing: v)))
        case 86:
            out.append("@86 ParagraphType#2")
            let v: ParagraphType = ParagraphType.header
            out.append("ParagraphType#2.self = " + ("case:" + String(describing: v)))
        case 87:
            out.append("@87 ParagraphType#3")
            let v: ParagraphType = ParagraphType.subhead
            out.append("ParagraphType#3.self = " + ("case:" + String(describing: v)))
        case 88:
            out.append("@88 ParagraphType#4")
            let v: ParagraphType = ParagraphType.text
            out.append("ParagraphType#4.self = " + ("case:" + String(describing: v)))
        case 89:
            out.append("@89 ParagraphType#5")
            let v: ParagraphType = ParagraphType.codeBlock
            out.append("ParagraphType#5.self = " + ("case:" + String(describing: v)))
        case 90:
            out.append("@90 ParagraphType#6")
            let v: ParagraphType = ParagraphType.quote
            out.append("ParagraphType#6.self = " + ("case:" + String(describing: v)))
        case 91:
            out.append("@91 ParagraphType#7")
            let v: ParagraphType = ParagraphType.bullet
            out.append("ParagraphType#7.self = " + ("case:" + String(describing: v)))
        case 92:
            out.append("@92 InterestsUiState#0")
            let v: InterestsUiState = InterestsUiState(topics: [InterestSection(title: "Hello", interests: ["Hello", ""])], people: ["Hello", ""], publications: ["Hello", ""], loading: true)
            out.append("InterestsUiState#0.topics = " + ("[" + (v.topics).map { (x56: InterestSection) -> String in onenativeDescribe_InterestSection(x56) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#0.people = " + ("[" + (v.people).map { (x57: String) -> String in onenativeQuote(x57) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#0.publications = " + ("[" + (v.publications).map { (x58: String) -> String in onenativeQuote(x58) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#0.loading = " + String(v.loading))
        case 93:
            out.append("@93 InterestsUiState#1")
            let v: InterestsUiState = InterestsUiState(topics: [], people: ["Hello", ""], publications: ["Hello", ""], loading: true)
            out.append("InterestsUiState#1.topics = " + ("[" + (v.topics).map { (x59: InterestSection) -> String in onenativeDescribe_InterestSection(x59) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#1.people = " + ("[" + (v.people).map { (x60: String) -> String in onenativeQuote(x60) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#1.publications = " + ("[" + (v.publications).map { (x61: String) -> String in onenativeQuote(x61) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#1.loading = " + String(v.loading))
        case 94:
            out.append("@94 InterestsUiState#2")
            let v: InterestsUiState = InterestsUiState(topics: [InterestSection(title: "Hello", interests: ["Hello", ""])], people: [], publications: ["Hello", ""], loading: true)
            out.append("InterestsUiState#2.topics = " + ("[" + (v.topics).map { (x62: InterestSection) -> String in onenativeDescribe_InterestSection(x62) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#2.people = " + ("[" + (v.people).map { (x63: String) -> String in onenativeQuote(x63) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#2.publications = " + ("[" + (v.publications).map { (x64: String) -> String in onenativeQuote(x64) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#2.loading = " + String(v.loading))
        case 95:
            out.append("@95 InterestsUiState#3")
            let v: InterestsUiState = InterestsUiState(topics: [InterestSection(title: "Hello", interests: ["Hello", ""])], people: ["Hello", ""], publications: [], loading: true)
            out.append("InterestsUiState#3.topics = " + ("[" + (v.topics).map { (x65: InterestSection) -> String in onenativeDescribe_InterestSection(x65) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#3.people = " + ("[" + (v.people).map { (x66: String) -> String in onenativeQuote(x66) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#3.publications = " + ("[" + (v.publications).map { (x67: String) -> String in onenativeQuote(x67) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#3.loading = " + String(v.loading))
        case 96:
            out.append("@96 InterestsUiState#4")
            let v: InterestsUiState = InterestsUiState(topics: [InterestSection(title: "Hello", interests: ["Hello", ""])], people: ["Hello", ""], publications: ["Hello", ""], loading: false)
            out.append("InterestsUiState#4.topics = " + ("[" + (v.topics).map { (x68: InterestSection) -> String in onenativeDescribe_InterestSection(x68) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#4.people = " + ("[" + (v.people).map { (x69: String) -> String in onenativeQuote(x69) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#4.publications = " + ("[" + (v.publications).map { (x70: String) -> String in onenativeQuote(x70) }.joined(separator: ", ") + "]"))
            out.append("InterestsUiState#4.loading = " + String(v.loading))
        default: break
        }
    }

    /// The lines the other platform printed for the same vectors.
    public static let expected: [String] = [
        "@0 InterestSection#0",
        "InterestSection#0.title = \"Hello\"",
        "InterestSection#0.interests = [\"Hello\", \"\"]",
        "@1 InterestSection#1",
        "InterestSection#1.title = \"\"",
        "InterestSection#1.interests = [\"Hello\", \"\"]",
        "@2 InterestSection#2",
        "InterestSection#2.title = \"https://example.com/a/b/\"",
        "InterestSection#2.interests = [\"Hello\", \"\"]",
        "@3 InterestSection#3",
        "InterestSection#3.title = \"  padded text  \"",
        "InterestSection#3.interests = [\"Hello\", \"\"]",
        "@4 InterestSection#4",
        "InterestSection#4.title = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "InterestSection#4.interests = [\"Hello\", \"\"]",
        "@5 InterestSection#5",
        "InterestSection#5.title = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "InterestSection#5.interests = [\"Hello\", \"\"]",
        "@6 InterestSection#6",
        "InterestSection#6.title = \"Hello\"",
        "InterestSection#6.interests = []",
        "@7 TopicSelection#0",
        "TopicSelection#0.section = \"Hello\"",
        "TopicSelection#0.topic = \"Hello\"",
        "@8 TopicSelection#1",
        "TopicSelection#1.section = \"\"",
        "TopicSelection#1.topic = \"Hello\"",
        "@9 TopicSelection#2",
        "TopicSelection#2.section = \"https://example.com/a/b/\"",
        "TopicSelection#2.topic = \"Hello\"",
        "@10 TopicSelection#3",
        "TopicSelection#3.section = \"  padded text  \"",
        "TopicSelection#3.topic = \"Hello\"",
        "@11 TopicSelection#4",
        "TopicSelection#4.section = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "TopicSelection#4.topic = \"Hello\"",
        "@12 TopicSelection#5",
        "TopicSelection#5.section = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "TopicSelection#5.topic = \"Hello\"",
        "@13 TopicSelection#6",
        "TopicSelection#6.section = \"Hello\"",
        "TopicSelection#6.topic = \"\"",
        "@14 TopicSelection#7",
        "TopicSelection#7.section = \"Hello\"",
        "TopicSelection#7.topic = \"https://example.com/a/b/\"",
        "@15 TopicSelection#8",
        "TopicSelection#8.section = \"Hello\"",
        "TopicSelection#8.topic = \"  padded text  \"",
        "@16 TopicSelection#9",
        "TopicSelection#9.section = \"Hello\"",
        "TopicSelection#9.topic = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "@17 TopicSelection#10",
        "TopicSelection#10.section = \"Hello\"",
        "TopicSelection#10.topic = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "@18 Metadata#0",
        "Metadata#0.author = {name=\"Hello\", url=\"Hello\"}",
        "Metadata#0.date = \"Hello\"",
        "Metadata#0.readTimeMinutes = 42",
        "@19 Metadata#1",
        "Metadata#1.author = {name=\"Hello\", url=\"Hello\"}",
        "Metadata#1.date = \"\"",
        "Metadata#1.readTimeMinutes = 42",
        "@20 Metadata#2",
        "Metadata#2.author = {name=\"Hello\", url=\"Hello\"}",
        "Metadata#2.date = \"https://example.com/a/b/\"",
        "Metadata#2.readTimeMinutes = 42",
        "@21 Metadata#3",
        "Metadata#3.author = {name=\"Hello\", url=\"Hello\"}",
        "Metadata#3.date = \"  padded text  \"",
        "Metadata#3.readTimeMinutes = 42",
        "@22 Metadata#4",
        "Metadata#4.author = {name=\"Hello\", url=\"Hello\"}",
        "Metadata#4.date = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "Metadata#4.readTimeMinutes = 42",
        "@23 Metadata#5",
        "Metadata#5.author = {name=\"Hello\", url=\"Hello\"}",
        "Metadata#5.date = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "Metadata#5.readTimeMinutes = 42",
        "@24 Metadata#6",
        "Metadata#6.author = {name=\"Hello\", url=\"Hello\"}",
        "Metadata#6.date = \"Hello\"",
        "Metadata#6.readTimeMinutes = 0",
        "@25 Metadata#7",
        "Metadata#7.author = {name=\"Hello\", url=\"Hello\"}",
        "Metadata#7.date = \"Hello\"",
        "Metadata#7.readTimeMinutes = -7",
        "@26 Metadata#8",
        "Metadata#8.author = {name=\"Hello\", url=\"Hello\"}",
        "Metadata#8.date = \"Hello\"",
        "Metadata#8.readTimeMinutes = 2147483647",
        "@27 PostAuthor#0",
        "PostAuthor#0.name = \"Hello\"",
        "PostAuthor#0.url = \"Hello\"",
        "@28 PostAuthor#1",
        "PostAuthor#1.name = \"\"",
        "PostAuthor#1.url = \"Hello\"",
        "@29 PostAuthor#2",
        "PostAuthor#2.name = \"https://example.com/a/b/\"",
        "PostAuthor#2.url = \"Hello\"",
        "@30 PostAuthor#3",
        "PostAuthor#3.name = \"  padded text  \"",
        "PostAuthor#3.url = \"Hello\"",
        "@31 PostAuthor#4",
        "PostAuthor#4.name = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "PostAuthor#4.url = \"Hello\"",
        "@32 PostAuthor#5",
        "PostAuthor#5.name = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "PostAuthor#5.url = \"Hello\"",
        "@33 PostAuthor#6",
        "PostAuthor#6.name = \"Hello\"",
        "PostAuthor#6.url = nil",
        "@34 PostAuthor#7",
        "PostAuthor#7.name = \"Hello\"",
        "PostAuthor#7.url = \"\"",
        "@35 PostAuthor#8",
        "PostAuthor#8.name = \"Hello\"",
        "PostAuthor#8.url = \"https://example.com/a/b/\"",
        "@36 PostAuthor#9",
        "PostAuthor#9.name = \"Hello\"",
        "PostAuthor#9.url = \"  padded text  \"",
        "@37 PostAuthor#10",
        "PostAuthor#10.name = \"Hello\"",
        "PostAuthor#10.url = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "@38 PostAuthor#11",
        "PostAuthor#11.name = \"Hello\"",
        "PostAuthor#11.url = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "@39 Publication#0",
        "Publication#0.name = \"Hello\"",
        "Publication#0.logoUrl = \"Hello\"",
        "@40 Publication#1",
        "Publication#1.name = \"\"",
        "Publication#1.logoUrl = \"Hello\"",
        "@41 Publication#2",
        "Publication#2.name = \"https://example.com/a/b/\"",
        "Publication#2.logoUrl = \"Hello\"",
        "@42 Publication#3",
        "Publication#3.name = \"  padded text  \"",
        "Publication#3.logoUrl = \"Hello\"",
        "@43 Publication#4",
        "Publication#4.name = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "Publication#4.logoUrl = \"Hello\"",
        "@44 Publication#5",
        "Publication#5.name = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "Publication#5.logoUrl = \"Hello\"",
        "@45 Publication#6",
        "Publication#6.name = \"Hello\"",
        "Publication#6.logoUrl = \"\"",
        "@46 Publication#7",
        "Publication#7.name = \"Hello\"",
        "Publication#7.logoUrl = \"https://example.com/a/b/\"",
        "@47 Publication#8",
        "Publication#8.name = \"Hello\"",
        "Publication#8.logoUrl = \"  padded text  \"",
        "@48 Publication#9",
        "Publication#9.name = \"Hello\"",
        "Publication#9.logoUrl = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "@49 Publication#10",
        "Publication#10.name = \"Hello\"",
        "Publication#10.logoUrl = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "@50 Paragraph#0",
        "Paragraph#0.type = case:Title",
        "Paragraph#0.text = \"Hello\"",
        "Paragraph#0.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@51 Paragraph#1",
        "Paragraph#1.type = case:Caption",
        "Paragraph#1.text = \"Hello\"",
        "Paragraph#1.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@52 Paragraph#2",
        "Paragraph#2.type = case:Header",
        "Paragraph#2.text = \"Hello\"",
        "Paragraph#2.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@53 Paragraph#3",
        "Paragraph#3.type = case:Subhead",
        "Paragraph#3.text = \"Hello\"",
        "Paragraph#3.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@54 Paragraph#4",
        "Paragraph#4.type = case:Text",
        "Paragraph#4.text = \"Hello\"",
        "Paragraph#4.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@55 Paragraph#5",
        "Paragraph#5.type = case:CodeBlock",
        "Paragraph#5.text = \"Hello\"",
        "Paragraph#5.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@56 Paragraph#6",
        "Paragraph#6.type = case:Quote",
        "Paragraph#6.text = \"Hello\"",
        "Paragraph#6.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@57 Paragraph#7",
        "Paragraph#7.type = case:Bullet",
        "Paragraph#7.text = \"Hello\"",
        "Paragraph#7.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@58 Paragraph#8",
        "Paragraph#8.type = case:Title",
        "Paragraph#8.text = \"\"",
        "Paragraph#8.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@59 Paragraph#9",
        "Paragraph#9.type = case:Title",
        "Paragraph#9.text = \"https://example.com/a/b/\"",
        "Paragraph#9.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@60 Paragraph#10",
        "Paragraph#10.type = case:Title",
        "Paragraph#10.text = \"  padded text  \"",
        "Paragraph#10.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@61 Paragraph#11",
        "Paragraph#11.type = case:Title",
        "Paragraph#11.text = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "Paragraph#11.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@62 Paragraph#12",
        "Paragraph#12.type = case:Title",
        "Paragraph#12.text = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "Paragraph#12.markups = [{end=42, href=\"Hello\", start=42, type=case:Link}]",
        "@63 Paragraph#13",
        "Paragraph#13.type = case:Title",
        "Paragraph#13.text = \"Hello\"",
        "Paragraph#13.markups = []",
        "@64 Markup#0",
        "Markup#0.type = case:Link",
        "Markup#0.start = 42",
        "Markup#0.end = 42",
        "Markup#0.href = \"Hello\"",
        "@65 Markup#1",
        "Markup#1.type = case:Code",
        "Markup#1.start = 42",
        "Markup#1.end = 42",
        "Markup#1.href = \"Hello\"",
        "@66 Markup#2",
        "Markup#2.type = case:Italic",
        "Markup#2.start = 42",
        "Markup#2.end = 42",
        "Markup#2.href = \"Hello\"",
        "@67 Markup#3",
        "Markup#3.type = case:Bold",
        "Markup#3.start = 42",
        "Markup#3.end = 42",
        "Markup#3.href = \"Hello\"",
        "@68 Markup#4",
        "Markup#4.type = case:Link",
        "Markup#4.start = 0",
        "Markup#4.end = 42",
        "Markup#4.href = \"Hello\"",
        "@69 Markup#5",
        "Markup#5.type = case:Link",
        "Markup#5.start = -7",
        "Markup#5.end = 42",
        "Markup#5.href = \"Hello\"",
        "@70 Markup#6",
        "Markup#6.type = case:Link",
        "Markup#6.start = 2147483647",
        "Markup#6.end = 42",
        "Markup#6.href = \"Hello\"",
        "@71 Markup#7",
        "Markup#7.type = case:Link",
        "Markup#7.start = 42",
        "Markup#7.end = 0",
        "Markup#7.href = \"Hello\"",
        "@72 Markup#8",
        "Markup#8.type = case:Link",
        "Markup#8.start = 42",
        "Markup#8.end = -7",
        "Markup#8.href = \"Hello\"",
        "@73 Markup#9",
        "Markup#9.type = case:Link",
        "Markup#9.start = 42",
        "Markup#9.end = 2147483647",
        "Markup#9.href = \"Hello\"",
        "@74 Markup#10",
        "Markup#10.type = case:Link",
        "Markup#10.start = 42",
        "Markup#10.end = 42",
        "Markup#10.href = nil",
        "@75 Markup#11",
        "Markup#11.type = case:Link",
        "Markup#11.start = 42",
        "Markup#11.end = 42",
        "Markup#11.href = \"\"",
        "@76 Markup#12",
        "Markup#12.type = case:Link",
        "Markup#12.start = 42",
        "Markup#12.end = 42",
        "Markup#12.href = \"https://example.com/a/b/\"",
        "@77 Markup#13",
        "Markup#13.type = case:Link",
        "Markup#13.start = 42",
        "Markup#13.end = 42",
        "Markup#13.href = \"  padded text  \"",
        "@78 Markup#14",
        "Markup#14.type = case:Link",
        "Markup#14.start = 42",
        "Markup#14.end = 42",
        "Markup#14.href = \"\\u{DC}n\\u{EF}c\\u{F6}d\\u{E9}\"",
        "@79 Markup#15",
        "Markup#15.type = case:Link",
        "Markup#15.start = 42",
        "Markup#15.end = 42",
        "Markup#15.href = \"\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\\u{1F44D}\\u{1F3FD}\"",
        "@80 MarkupType#0",
        "MarkupType#0.self = case:Link",
        "@81 MarkupType#1",
        "MarkupType#1.self = case:Code",
        "@82 MarkupType#2",
        "MarkupType#2.self = case:Italic",
        "@83 MarkupType#3",
        "MarkupType#3.self = case:Bold",
        "@84 ParagraphType#0",
        "ParagraphType#0.self = case:Title",
        "@85 ParagraphType#1",
        "ParagraphType#1.self = case:Caption",
        "@86 ParagraphType#2",
        "ParagraphType#2.self = case:Header",
        "@87 ParagraphType#3",
        "ParagraphType#3.self = case:Subhead",
        "@88 ParagraphType#4",
        "ParagraphType#4.self = case:Text",
        "@89 ParagraphType#5",
        "ParagraphType#5.self = case:CodeBlock",
        "@90 ParagraphType#6",
        "ParagraphType#6.self = case:Quote",
        "@91 ParagraphType#7",
        "ParagraphType#7.self = case:Bullet",
        "@92 InterestsUiState#0",
        "InterestsUiState#0.topics = [{interests=[\"Hello\", \"\"], title=\"Hello\"}]",
        "InterestsUiState#0.people = [\"Hello\", \"\"]",
        "InterestsUiState#0.publications = [\"Hello\", \"\"]",
        "InterestsUiState#0.loading = true",
        "@93 InterestsUiState#1",
        "InterestsUiState#1.topics = []",
        "InterestsUiState#1.people = [\"Hello\", \"\"]",
        "InterestsUiState#1.publications = [\"Hello\", \"\"]",
        "InterestsUiState#1.loading = true",
        "@94 InterestsUiState#2",
        "InterestsUiState#2.topics = [{interests=[\"Hello\", \"\"], title=\"Hello\"}]",
        "InterestsUiState#2.people = []",
        "InterestsUiState#2.publications = [\"Hello\", \"\"]",
        "InterestsUiState#2.loading = true",
        "@95 InterestsUiState#3",
        "InterestsUiState#3.topics = [{interests=[\"Hello\", \"\"], title=\"Hello\"}]",
        "InterestsUiState#3.people = [\"Hello\", \"\"]",
        "InterestsUiState#3.publications = []",
        "InterestsUiState#3.loading = true",
        "@96 InterestsUiState#4",
        "InterestsUiState#4.topics = [{interests=[\"Hello\", \"\"], title=\"Hello\"}]",
        "InterestsUiState#4.people = [\"Hello\", \"\"]",
        "InterestsUiState#4.publications = [\"Hello\", \"\"]",
        "InterestsUiState#4.loading = false",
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
    static func onenativeDescribe_InterestSection(_ v: InterestSection) -> String {
        var parts: [String] = []
        parts.append("interests=" + ("[" + (v.interests).map { (x0: String) -> String in onenativeQuote(x0) }.joined(separator: ", ") + "]"))
        parts.append("title=" + onenativeQuote(v.title))
        return "{" + parts.joined(separator: ", ") + "}"
    }
    static func onenativeDescribe_TopicSelection(_ v: TopicSelection) -> String {
        var parts: [String] = []
        parts.append("section=" + onenativeQuote(v.section))
        parts.append("topic=" + onenativeQuote(v.topic))
        return "{" + parts.joined(separator: ", ") + "}"
    }
    static func onenativeDescribe_Metadata(_ v: Metadata) -> String {
        var parts: [String] = []
        parts.append("author=" + onenativeDescribe_PostAuthor(v.author))
        parts.append("date=" + onenativeQuote(v.date))
        parts.append("readTimeMinutes=" + String(v.readTimeMinutes))
        return "{" + parts.joined(separator: ", ") + "}"
    }
    static func onenativeDescribe_PostAuthor(_ v: PostAuthor) -> String {
        var parts: [String] = []
        parts.append("name=" + onenativeQuote(v.name))
        parts.append("url=" + ((v.url).map { (x1: String) -> String in onenativeQuote(x1) } ?? "nil"))
        return "{" + parts.joined(separator: ", ") + "}"
    }
    static func onenativeDescribe_Publication(_ v: Publication) -> String {
        var parts: [String] = []
        parts.append("logoUrl=" + onenativeQuote(v.logoUrl))
        parts.append("name=" + onenativeQuote(v.name))
        return "{" + parts.joined(separator: ", ") + "}"
    }
    static func onenativeDescribe_Paragraph(_ v: Paragraph) -> String {
        var parts: [String] = []
        parts.append("markups=" + ("[" + (v.markups).map { (x2: Markup) -> String in onenativeDescribe_Markup(x2) }.joined(separator: ", ") + "]"))
        parts.append("text=" + onenativeQuote(v.text))
        parts.append("type=" + ("case:" + String(describing: v.type)))
        return "{" + parts.joined(separator: ", ") + "}"
    }
    static func onenativeDescribe_Markup(_ v: Markup) -> String {
        var parts: [String] = []
        parts.append("end=" + String(v.end))
        parts.append("href=" + ((v.href).map { (x3: String) -> String in onenativeQuote(x3) } ?? "nil"))
        parts.append("start=" + String(v.start))
        parts.append("type=" + ("case:" + String(describing: v.type)))
        return "{" + parts.joined(separator: ", ") + "}"
    }
    static func onenativeDescribe_InterestsUiState(_ v: InterestsUiState) -> String {
        var parts: [String] = []
        parts.append("loading=" + String(v.loading))
        parts.append("people=" + ("[" + (v.people).map { (x4: String) -> String in onenativeQuote(x4) }.joined(separator: ", ") + "]"))
        parts.append("publications=" + ("[" + (v.publications).map { (x5: String) -> String in onenativeQuote(x5) }.joined(separator: ", ") + "]"))
        parts.append("topics=" + ("[" + (v.topics).map { (x6: InterestSection) -> String in onenativeDescribe_InterestSection(x6) }.joined(separator: ", ") + "]"))
        return "{" + parts.joined(separator: ", ") + "}"
    }
}
