import Foundation

// OneNative remaining-issues 354: sends one request for each line of cases.txt (`name|value`, `\u{..}` is a code point) with `setValue(_:forHTTPHeaderField:)`, and prints
// `<path>\t<status, or the error>\t<what the request says the header is>`. The servers write what was on the wire.
// Usage: probe <cases> <HTTP/1.1 port> <HTTP/2 port> <how many cases are not random>
func unescaped(_ line: String) -> String {
    var result = String.UnicodeScalarView(), rest = Substring(line)
    while let open = rest.range(of: "\\u{"), let close = rest[open.upperBound...].firstIndex(of: "}") {
        result.append(contentsOf: rest[..<open.lowerBound].unicodeScalars)
        result.append(Unicode.Scalar(UInt32(rest[open.upperBound..<close], radix: 16)!) ?? "?")
        rest = rest[rest.index(after: close)...]
    }
    result.append(contentsOf: rest.unicodeScalars)
    return String(result)
}
func escaped(_ text: String?) -> String {
    guard let text = text else { return "nil" }
    return "\"" + text.unicodeScalars.map { $0.value >= 0x20 && $0.value < 0x7F && $0 != "\\" ? String($0) : "\\u{" + String($0.value, radix: 16, uppercase: true) + "}" }.joined() + "\""
}
final class Trusting: NSObject, URLSessionDelegate {
    func urlSession(_ session: URLSession, didReceive challenge: URLAuthenticationChallenge, completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
        if let trust = challenge.protectionSpace.serverTrust { completionHandler(.useCredential, URLCredential(trust: trust)) } else { completionHandler(.performDefaultHandling, nil) }
    }
}
var cases = try! String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8).components(separatedBy: "\n").dropLast().map { line -> (String, String) in
    let bar = line.firstIndex(of: "|")!
    return (unescaped(String(line[..<bar])), unescaped(String(line[line.index(after: bar)...])))
}
let plain = "http://127.0.0.1:" + CommandLine.arguments[2], secure = "https://127.0.0.1:" + CommandLine.arguments[3]
let configuration = URLSessionConfiguration.ephemeral
configuration.timeoutIntervalForRequest = 10
let session = URLSession(configuration: configuration, delegate: Trusting(), delegateQueue: nil)

func outcome(_ error: Error?, _ response: URLResponse?) -> String {
    if let error = error as NSError? { return "error " + error.domain + " " + String(error.code) }
    return String((response as? HTTPURLResponse)?.statusCode ?? 0)
}
func send(_ session: URLSession, _ request: URLRequest) -> String {
    let done = DispatchSemaphore(value: 0)
    var result = ""
    session.dataTask(with: request) { _, response, error in result = outcome(error, response); done.signal() }.resume()
    done.wait()
    return result
}
func show(_ path: String, _ outcome: String, _ value: String?) { FileHandle.standardOutput.write((path + "\t" + outcome + "\t" + escaped(value) + "\n").data(using: .utf8)!) }

for (mode, base) in [("h1", plain), ("h2", secure)] {
    show("/" + mode + "/none", send(session, URLRequest(url: URL(string: base + "/" + mode + "/none")!)), nil)
    for (i, (name, value)) in cases.enumerated() {
        let path = "/" + mode + "/" + String(i)
        var request = URLRequest(url: URL(string: base + path)!)
        request.setValue(value, forHTTPHeaderField: name)
        show(path, send(session, request), request.value(forHTTPHeaderField: name))
    }
}
// the other ways a header is set, a web socket's first request and an upload: the cases before the random ones
for (i, (name, value)) in cases.prefix(Int(CommandLine.arguments[4])!).enumerated() {
    func request(_ mode: String) -> URLRequest { URLRequest(url: URL(string: plain + "/" + mode + "/" + String(i))!) }
    let own = URLSessionConfiguration.ephemeral
    own.httpAdditionalHeaders = [name: value]
    own.timeoutIntervalForRequest = 10
    let configured = URLSession(configuration: own)
    show("/cfg/" + String(i), send(configured, request("cfg")), nil)
    configured.invalidateAndCancel()
    var added = request("add")   // a second value
    added.setValue("first", forHTTPHeaderField: name)
    added.addValue(value, forHTTPHeaderField: name)
    show("/add/" + String(i), send(session, added), added.value(forHTTPHeaderField: name))
    var again = request("set")   // in place of a value, by the same name in lower case
    again.setValue("first", forHTTPHeaderField: name.lowercased())
    again.setValue(value, forHTTPHeaderField: name)
    show("/set/" + String(i), send(session, again), again.value(forHTTPHeaderField: name))
    var all = request("all")
    all.allHTTPHeaderFields = [name: value, "X-Other": "other"]
    show("/all/" + String(i), send(session, all), all.value(forHTTPHeaderField: name))
    var posted = request("post")   // with a body
    posted.httpMethod = "POST"
    posted.httpBody = Data("{}".utf8)
    posted.setValue(value, forHTTPHeaderField: name)
    show("/post/" + String(i), send(session, posted), posted.value(forHTTPHeaderField: name))
    var wide = request("utf16")   // the text as Objective-C has it
    wide.setValue(NSMutableString(string: value).copy() as? String, forHTTPHeaderField: name)
    show("/utf16/" + String(i), send(session, wide), wide.value(forHTTPHeaderField: name))
    var socket = URLRequest(url: URL(string: plain.replacingOccurrences(of: "http:", with: "ws:") + "/ws/" + String(i))!)
    socket.setValue(value, forHTTPHeaderField: name)
    let task = session.webSocketTask(with: socket), done = DispatchSemaphore(value: 0)
    var result = ""
    task.receive { received in
        if case .failure(let error) = received { result = outcome(error, nil) } else { result = "message" }
        done.signal()
    }
    task.resume()
    done.wait()
    show("/ws/" + String(i), result, nil)
}
