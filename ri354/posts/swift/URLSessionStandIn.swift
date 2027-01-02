import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

// remaining-issues 89: OneNative's stand-in for URLSession. It sends nothing: a request is recorded as the app made it and answered with the
// recorded response (200, `{}`); one that is not http or https is refused, as URLSession refuses it. A class of this module is found before
// Foundation's, so the app's code calls this one.
var onenativeRequests: [URLRequest] = []

/// As URLSession: a request whose URL is not http or https is not sent (`URLError(.unsupportedURL)`).
func onenativeCheck(_ request: URLRequest) throws {
    guard let scheme = request.url?.scheme?.lowercased(), scheme == "http" || scheme == "https" else { throw URLError(.unsupportedURL) }
}

func onenativeAnswer(_ request: URLRequest) -> (Data, URLResponse) {
    onenativeRequests.append(request)
    let url = request.url ?? URL(string: "https://onenative.invalid")!
    return (Data("{}".utf8), HTTPURLResponse(url: url, statusCode: 200, httpVersion: "HTTP/1.1", headerFields: ["Content-Type": "application/json"])!)
}

class URLSessionDataTask {
    private let work: () -> Void
    private var started = false
    init(_ work: @escaping () -> Void) { self.work = work }
    func resume() {
        if started { return }
        started = true
        work()
    }
    func cancel() {}
}

class URLSession {
    static let shared = URLSession()
    let configuration: URLSessionConfiguration

    init(configuration: URLSessionConfiguration = .default) { self.configuration = configuration }
    init(configuration: URLSessionConfiguration, delegate: (any URLSessionDelegate)?, delegateQueue: OperationQueue?) { self.configuration = configuration }

    func data(for request: URLRequest, delegate: (any URLSessionTaskDelegate)? = nil) async throws -> (Data, URLResponse) {
        try onenativeCheck(request)
        return onenativeAnswer(request)
    }
    func data(from url: URL, delegate: (any URLSessionTaskDelegate)? = nil) async throws -> (Data, URLResponse) { try await data(for: URLRequest(url: url)) }
    func upload(for request: URLRequest, from bodyData: Data, delegate: (any URLSessionTaskDelegate)? = nil) async throws -> (Data, URLResponse) {
        var sent = request
        sent.httpBody = bodyData
        return try await data(for: sent)
    }
    func dataTask(with request: URLRequest, completionHandler: @escaping (Data?, URLResponse?, Error?) -> Void) -> URLSessionDataTask {
        URLSessionDataTask {
            do { try onenativeCheck(request) } catch { completionHandler(nil, nil, error); return }
            let (data, response) = onenativeAnswer(request)
            completionHandler(data, response, nil)
        }
    }
    func dataTask(with url: URL, completionHandler: @escaping (Data?, URLResponse?, Error?) -> Void) -> URLSessionDataTask {
        dataTask(with: URLRequest(url: url), completionHandler: completionHandler)
    }
}

func onenativeQuote(_ s: String) -> String {
    var r = "\""
    for u in s.unicodeScalars {
        if u == "\"" { r += "\\\"" } else if u == "\\" { r += "\\\\" }
        else if u.value < 0x20 || u.value > 0x7E { r += "\\u{" + String(u.value, radix: 16, uppercase: true) + "}" }
        else { r.unicodeScalars.append(u) }
    }
    return r + "\""
}

// FileHandle writes at once (no buffer), so what a vector printed before a trap is kept.
func onenativePrint(_ line: String) {
    FileHandle.standardOutput.write((line + "\n").data(using: .utf8)!)
}

/// A JSON text with its objects' keys sorted and no spaces, each string with the escapes both sides write alike (`\/` is `/`); a number as written.
/// Nil when the text is no JSON.
func onenativeCanonicalJSON(_ text: String) -> String? {
    let s = Array(text.unicodeScalars)
    var i = 0
    func skip() { while i < s.count, s[i] == " " || s[i] == "\n" || s[i] == "\r" || s[i] == "\t" { i += 1 } }
    func hex4() -> UInt32? {
        guard i + 4 <= s.count, let n = UInt32(String(String.UnicodeScalarView(s[i..<(i + 4)])), radix: 16) else { return nil }
        i += 4
        return n
    }
    func string() -> String? {
        guard i < s.count, s[i] == "\"" else { return nil }
        i += 1
        var out = String.UnicodeScalarView()
        while i < s.count {
            let c = s[i]
            i += 1
            if c == "\"" { return onenativeJSONString(String(out)) }
            if c != "\\" { out.append(c); continue }
            guard i < s.count else { return nil }
            let e = s[i]
            i += 1
            switch e {
            case "\"": out.append("\"")
            case "\\": out.append("\\")
            case "/": out.append("/")
            case "b": out.append("\u{8}")
            case "f": out.append("\u{C}")
            case "n": out.append("\n")
            case "r": out.append("\r")
            case "t": out.append("\t")
            case "u":
                guard var n = hex4() else { return nil }
                if n >= 0xD800 && n < 0xDC00, i + 1 < s.count, s[i] == "\\", s[i + 1] == "u" {
                    i += 2
                    guard let low = hex4() else { return nil }
                    n = 0x10000 + ((n - 0xD800) << 10) + (low - 0xDC00)
                }
                out.append(Unicode.Scalar(n) ?? "\u{FFFD}")
            default: return nil
            }
        }
        return nil
    }
    func value() -> String? {
        skip()
        guard i < s.count else { return nil }
        switch s[i] {
        case "{":
            i += 1
            var members: [(String, String)] = []
            skip()
            if i < s.count, s[i] == "}" { i += 1; return "{}" }
            while true {
                skip()
                guard let key = string() else { return nil }
                skip()
                guard i < s.count, s[i] == ":" else { return nil }
                i += 1
                guard let v = value() else { return nil }
                members.append((key, v))
                skip()
                guard i < s.count else { return nil }
                if s[i] == "," { i += 1; continue }
                if s[i] == "}" { i += 1; break }
                return nil
            }
            return "{" + members.sorted { Array($0.0.utf16).lexicographicallyPrecedes(Array($1.0.utf16)) }.map { $0.0 + ":" + $0.1 }.joined(separator: ",") + "}"
        case "[":
            i += 1
            var items: [String] = []
            skip()
            if i < s.count, s[i] == "]" { i += 1; return "[]" }
            while true {
                guard let v = value() else { return nil }
                items.append(v)
                skip()
                guard i < s.count else { return nil }
                if s[i] == "," { i += 1; continue }
                if s[i] == "]" { i += 1; break }
                return nil
            }
            return "[" + items.joined(separator: ",") + "]"
        case "\"":
            return string()
        default:
            var token = String.UnicodeScalarView()
            while i < s.count, !(s[i] == "," || s[i] == "]" || s[i] == "}" || s[i] == " " || s[i] == "\n" || s[i] == "\r" || s[i] == "\t") { token.append(s[i]); i += 1 }
            let t = String(token)
            return t.isEmpty ? nil : t
        }
    }
    guard let v = value() else { return nil }
    skip()
    return i == s.count ? v : nil
}

/// A string as JSON writes it, with the fewest escapes: `"`, `\` and the control characters.
func onenativeJSONString(_ text: String) -> String {
    var r = "\""
    for u in text.unicodeScalars {
        switch u {
        case "\"": r += "\\\""
        case "\\": r += "\\\\"
        case "\n": r += "\\n"
        case "\r": r += "\\r"
        case "\t": r += "\\t"
        default:
            if u.value < 0x20 { r += "\\u" + String(repeating: "0", count: 4 - String(u.value, radix: 16).count) + String(u.value, radix: 16) }
            else { r.unicodeScalars.append(u) }
        }
    }
    return r + "\""
}

func onenativeBody(_ data: Data?) -> String {
    guard let data = data, !data.isEmpty else { return "nil" }
    guard let text = String(data: data, encoding: .utf8) else { return "bytes:" + data.map { String(format: "%02x", $0) }.joined() }
    return onenativeQuote(onenativeCanonicalJSON(text) ?? text)
}

/// A header's value as an iPhone's URLSession sends it (remaining-issues 354): the text up to the first character that Latin-1 does not have, a letter joined with its accent first.
func onenativeSentHeader(_ value: String) -> String {
    let scalars = Array(value.unicodeScalars)
    let accents = Array("\u{300}\u{301}\u{302}\u{303}\u{304}\u{306}\u{307}\u{308}\u{30A}\u{30B}\u{30C}\u{30F}\u{311}\u{31B}\u{327}\u{328}".unicodeScalars)
    var sent = String.UnicodeScalarView(), at = 0
    while at < scalars.count, scalars[at].value <= 0xFF {
        var letter = scalars[at]
        at += 1
        if at < scalars.count, accents.contains(scalars[at]) {
            let first = at
            while at < scalars.count, accents.contains(scalars[at]) {
                let joined = Array((String(letter) + String(scalars[at])).precomposedStringWithCanonicalMapping.unicodeScalars)
                if joined.count > 1 { break }
                letter = joined[0]
                at += 1
            }
            if at == first || letter.value > 0xFF { break }
        }
        sent.append(letter)
    }
    return String(sent)
}

func onenativeShowRequest(_ id: String, _ prefix: String, _ request: URLRequest) {
    onenativePrint(id + "." + prefix + "url = " + (request.url.map { onenativeQuote($0.absoluteString) } ?? "nil"))
    onenativePrint(id + "." + prefix + "method = " + onenativeQuote(request.httpMethod ?? "GET"))
    let headers = (request.allHTTPHeaderFields ?? [:]).map { ($0.key.lowercased(), onenativeSentHeader($0.value)) }.sorted { $0.0 < $1.0 }
    for (name, value) in headers { onenativePrint(id + "." + prefix + "header " + name + " = " + onenativeQuote(value)) }
    onenativePrint(id + "." + prefix + "body = " + onenativeBody(request.httpBody))
}

func onenativeOutcome(_ id: String, _ error: Error?) {
    onenativePrint(id + ".outcome = " + (error == nil ? "returned" : "threw"))
    if let error = error { onenativePrint(id + ".!error = " + onenativeQuote(String(describing: type(of: error)) + ": " + String(describing: error))) }
}

/// A function that sends: every request it made, in order, then how it ended.
func onenativeSend(_ id: String, _ call: () async throws -> Void) async {
    onenativeRequests = []
    var thrown: Error? = nil
    do { try await call() } catch { thrown = error }
    onenativePrint(id + ".requests = " + String(onenativeRequests.count))
    for (index, request) in onenativeRequests.enumerated() { onenativeShowRequest(id, "request" + String(index + 1) + ".", request) }
    onenativeOutcome(id, thrown)
}

/// A function that gives back a URL.
func onenativeURL(_ id: String, _ call: () async throws -> URL?) async {
    do {
        let url = try await call()
        onenativePrint(id + ".url = " + (url.map { onenativeQuote($0.absoluteString) } ?? "nil"))
        onenativeOutcome(id, nil)
    } catch { onenativeOutcome(id, error) }
}

/// A function that gives back a request.
func onenativeRequest(_ id: String, _ call: () async throws -> URLRequest?) async {
    do {
        if let request = try await call() { onenativeShowRequest(id, "", request) } else { onenativePrint(id + ".url = nil") }
        onenativeOutcome(id, nil)
    } catch { onenativeOutcome(id, error) }
}
