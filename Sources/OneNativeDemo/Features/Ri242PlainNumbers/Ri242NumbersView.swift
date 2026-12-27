import SwiftUI
import UIKit

/// ri-242: the iPhone run of OneNative's remaining-issues ticket 242, item 1. Swift's `JSONDecoder` reads a plain `Codable` type's numbers strictly (`"1"` is no `Int`, `1.0` is one, `1.5` is not,
/// `"true"` is no `Bool`); kotlinx.serialization took `"1"` for an `Int`. OneNative now reads them as Swift does. `Ri242Models.swift` is the Swift that OneNative converted for the Android side
/// (`android/.../ri242`, untouched apart from its package). The last 12 lines check the cases of `DecodingError` a body catches and throws, `codingPath`, and a generic enum that
/// codes itself (ticket 242, item 3). This page runs the same JSON texts through Swift's decoder and compares each line with what the converted Kotlin printed on the PC.
enum Ri242Run {
    static let texts: [String] = [
        #"{"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}}"#,
        #"{"userID":"1","score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}}"#,
        #"{"userID":1.0,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}}"#,
        #"{"userID":1.5,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}}"#,
        #"{"userID":1,"score":"1.5","on":true,"name":"a","tags":[],"byName":{}}"#,
        #"{"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{}}"#,
        #"{"userID":1,"score":2,"on":"true","name":"a","tags":[],"byName":{}}"#,
        #"{"userID":1,"score":2,"on":true,"name":5,"tags":[],"byName":{}}"#,
        #"{"userID":1,"score":2,"on":true,"name":"a","tags":["1"],"byName":{}}"#,
        #"{"userID":1,"score":2,"on":true,"name":"a","tags":[2.0],"byName":{"y":4.0}}"#,
        #"{"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{"y":"4"}}"#,
        #"{"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"other":"5"}"#,
        #"{"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":"2"}}"#,
        #"{"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":2.0}}"#,
        #"{"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":null}"#
    ]
    static let own: [String] = [
        #"{"pet":{"age":2}}"#,
        #"{"pet":{"age":"2"}}"#,
        #"{"pet":{"age":2.0}}"#
    ]
    /// What the converted Kotlin printed on the PC (the JVM, kotlinx.serialization 1.6.2, models' serializers written as the plugin writes them).
    static let kotlin: [String] = [
        #"plain {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => 1 1.5 true [1] {x=3} null"#,
        #"coder {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => 1 1.5 true [1] {x=3} null"#,
        #"plain {"userID":"1","score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => ERR"#,
        #"coder {"userID":"1","score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => ERR"#,
        #"plain {"userID":1.0,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => 1 1.5 true [1] {x=3} null"#,
        #"coder {"userID":1.0,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => 1 1.5 true [1] {x=3} null"#,
        #"plain {"userID":1.5,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => ERR"#,
        #"coder {"userID":1.5,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => ERR"#,
        #"plain {"userID":1,"score":"1.5","on":true,"name":"a","tags":[],"byName":{}} => ERR"#,
        #"coder {"userID":1,"score":"1.5","on":true,"name":"a","tags":[],"byName":{}} => ERR"#,
        #"plain {"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{}} => 1 2.0 true [] {} null"#,
        #"coder {"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{}} => 1 2.0 true [] {} null"#,
        #"plain {"userID":1,"score":2,"on":"true","name":"a","tags":[],"byName":{}} => ERR"#,
        #"coder {"userID":1,"score":2,"on":"true","name":"a","tags":[],"byName":{}} => ERR"#,
        #"plain {"userID":1,"score":2,"on":true,"name":5,"tags":[],"byName":{}} => ERR"#,
        #"coder {"userID":1,"score":2,"on":true,"name":5,"tags":[],"byName":{}} => ERR"#,
        #"plain {"userID":1,"score":2,"on":true,"name":"a","tags":["1"],"byName":{}} => ERR"#,
        #"coder {"userID":1,"score":2,"on":true,"name":"a","tags":["1"],"byName":{}} => ERR"#,
        #"plain {"userID":1,"score":2,"on":true,"name":"a","tags":[2.0],"byName":{"y":4.0}} => 1 2.0 true [2] {y=4} null"#,
        #"coder {"userID":1,"score":2,"on":true,"name":"a","tags":[2.0],"byName":{"y":4.0}} => 1 2.0 true [2] {y=4} null"#,
        #"plain {"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{"y":"4"}} => ERR"#,
        #"coder {"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{"y":"4"}} => ERR"#,
        #"plain {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"other":"5"} => 1 1.5 true [1] {x=3} null"#,
        #"coder {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"other":"5"} => 1 1.5 true [1] {x=3} null"#,
        #"plain {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":"2"}} => ERR"#,
        #"coder {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":"2"}} => ERR"#,
        #"plain {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":2.0}} => 1 1.5 true [1] {x=3} 2"#,
        #"coder {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":2.0}} => 1 1.5 true [1] {x=3} 2"#,
        #"plain {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":null} => 1 1.5 true [1] {x=3} null"#,
        #"coder {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":null} => 1 1.5 true [1] {x=3} null"#,
        #"own {"pet":{"age":2}} => 2"#,
        #"own {"pet":{"age":"2"}} => ERR"#,
        #"own {"pet":{"age":2.0}} => 2"#,
        #"caught {"id":1} => 1 read"#,
        #"caught {} => -1 missing id"#,
        #"caught {"id":"1"} => -2 mismatch"#,
        #"caught {"id":null} => -3 null"#,
        #"paths {"box":{"list":[1,2]}} => [] [box] [box/list/Index 0] [box/list/Index 1]"#,
        #"checked {"id":1} => 1"#,
        #"checked {"id":-1} => ERR dataCorrupted"#,
        #"checked {} => ERR keyNotFound"#,
        #"checked [] => ERR typeMismatch"#,
        #"slot {"value":3} => one(3) {"value":3}"#,
        #"slot {} => none {}"#,
        #"slot {"value":"3"} => ERR typeMismatch"#
    ]

    static func shown(_ u: Ri242User) -> String {
        let tags = "[" + u.tags.map(String.init).joined(separator: ", ") + "]"
        let byName = "{" + u.byName.keys.sorted().map { "\($0)=\(u.byName[$0]!)" }.joined(separator: ", ") + "}"
        return "\(u.userID) \(u.score) \(u.on) \(tags) \(byName) \(u.pet.map { String($0.age) } ?? "null")"
    }

    static func kind(_ error: Error) -> String {
        switch error {
        case DecodingError.typeMismatch: return "typeMismatch"
        case DecodingError.valueNotFound: return "valueNotFound"
        case DecodingError.keyNotFound: return "keyNotFound"
        case DecodingError.dataCorrupted: return "dataCorrupted"
        default: return "other"
        }
    }

    static func lines() -> [String] {
        let reader = Ri242Reader()
        var lines: [String] = []
        for text in texts {
            let data = Data(text.utf8)
            lines.append("plain \(text) => " + ((try? shown(reader.plain(data))) ?? "ERR"))
            lines.append("coder \(text) => " + ((try? shown(reader.coder(data))) ?? "ERR"))
        }
        for text in own { lines.append("own \(text) => " + ((try? String(reader.own(Data(text.utf8)).pet.age)) ?? "ERR")) }
        // the cases of DecodingError, codingPath and a generic enum: a failure names its case
        func read(_ label: String, _ texts: [String], _ made: (Data) throws -> String) {
            for text in texts {
                do { lines.append("\(label) \(text) => " + (try made(Data(text.utf8)))) } catch { lines.append("\(label) \(text) => ERR \(kind(error))") }
            }
        }
        read("caught", [#"{"id":1}"#, "{}", #"{"id":"1"}"#, #"{"id":null}"#]) { let c = try reader.caught($0); return "\(c.id) \(c.note)" }
        read("paths", [#"{"box":{"list":[1,2]}}"#]) { let p = try reader.paths($0); return "[\(p.outer)] [\(p.inner)] [\(p.first)] [\(p.second)]" }
        read("checked", [#"{"id":1}"#, #"{"id":-1}"#, "{}", "[]"]) { String(try reader.checked($0).id) }
        read("slot", [#"{"value":3}"#, "{}", #"{"value":"3"}"#]) {
            let slot = try reader.slot($0)
            let shown: String
            switch slot { case .one(let v): shown = "one(\(v))"; case .none: shown = "none" }
            return shown + " " + String(decoding: try reader.written(slot), as: UTF8.self)
        }
        return lines
    }
}

struct Ri242NumbersView: View {
    @State private var lines: [String] = []
    @State private var copied = false

    private var differences: [(String, String)] { zip(lines, Ri242Run.kotlin).filter { $0.0 != $0.1 }.map { ($0.0, $0.1) } }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text("Plain Codable numbers").font(.title2)
                Text("Reads \(Ri242Run.kotlin.count) JSON texts with Swift's JSONDecoder and compares each result with the converted Kotlin's.").font(.footnote)
                HStack {
                    Button("Run") { lines = Ri242Run.lines(); copied = false }.buttonStyle(.borderedProminent)
                    Button(copied ? "Copied" : "Copy results") {
                        UIPasteboard.general.string = (["ri-242 plain numbers", "iOS \(UIDevice.current.systemVersion)", "\(lines.count - differences.count) of \(lines.count) agree with Kotlin"]
                            + differences.flatMap { ["iPhone: \($0.0)", "Kotlin: \($0.1)"] }).joined(separator: "\n")
                        copied = true
                    }.disabled(lines.isEmpty)
                }
                if !lines.isEmpty {
                    Text("\(lines.count - differences.count) of \(lines.count) agree with Kotlin").font(.headline)
                    ForEach(Array(differences.enumerated()), id: \.offset) { _, d in
                        VStack(alignment: .leading) {
                            Text("iPhone: \(d.0)").foregroundColor(.red)
                            Text("Kotlin: \(d.1)")
                        }.font(.system(.caption, design: .monospaced))
                    }
                    Divider()
                    ForEach(Array(lines.enumerated()), id: \.offset) { _, line in Text(line).font(.system(.caption2, design: .monospaced)) }
                }
            }.padding()
        }
    }
}
