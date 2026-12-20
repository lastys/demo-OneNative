import Foundation
import RxSwift
import SwiftyJSON

// declined (no iOS form): `String`
// enum HttpMethod: String {
// case GET, POST, PUT, DELETE, PATCH
// }

/// What a Moya `TargetType` describes: where to send the request and with which parameters.
struct HttpRequest {
    // declined (no iOS form): `String`
    // var baseUrl: String
    // declined (no iOS form): `String`
    // var path: String
    var method: HttpMethod
    // declined (no iOS form): `String`
    // var parameters: [String: Any]

    // declined (no iOS form): `String`
    // init(_ baseUrl: String, _ path: String, _ method: HttpMethod = .GET, _ parameters: [String: Any] = [:]) {
    // self.baseUrl = baseUrl
    // self.path = path
    // self.method = method
    // self.parameters = parameters
    // }
}

struct HttpResponse {
    var statusCode: Int
    var data: Data
}

struct ApiFailure: Error {
    // declined (no iOS form): `String`
    // var info: String

    // declined (no iOS form): `String`
    // init(_ info: String) {
    // self.info = info
    // }
}

extension Error {
    /// The text of an error as the shared code reads it (`error.rawString()`).
    // declined (no iOS form): `String`
    // func rawString() -> String {
    // if let failure = self as? ApiFailure { return failure.info }
    // return localizedDescription
    // }
}

enum Http {
    /// Sends the request; a transport failure (no network, timeout, bad URL) is a response with status 599.
    static func send(_ request: HttpRequest) -> Observable<HttpResponse> {
        // declined (no iOS form): `path` has no iOS counterpart. The Swift that was here:
        // Observable.create { observer in
        // let query = encodeParameters(request.parameters)
        // let inUrl = request.method == .GET || request.method == .DELETE
        // var base = request.baseUrl
        // if !request.path.isEmpty {
        // var trimmed = base
        // while trimmed.hasSuffix("/") { trimmed.removeLast() }
        // var path = request.path
        // while path.hasPrefix("/") { path.removeFirst() }
        // base = trimmed + "/" + path
        // }
        // let withQuery = inUrl && !query.isEmpty ? base + "?" + query : base
        // guard let url = URL(string: withQuery) else {
        // observer.onNext(HttpResponse(statusCode: 599, data: Data()))
        // observer.onCompleted()
        // return Disposables.create()
        // }
        // var urlRequest = URLRequest(url: url)
        // urlRequest.httpMethod = request.method.rawValue
        // urlRequest.timeoutInterval = 30
        // if !inUrl && !query.isEmpty {
        // urlRequest.httpBody = query.data(using: .utf8)
        // urlRequest.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        // }
        // let task = URLSession.shared.dataTask(with: urlRequest) { data, response, error in
        // let status = (response as? HTTPURLResponse)?.statusCode ?? 599
        // observer.onNext(HttpResponse(statusCode: error == nil ? status : 599, data: data ?? Data()))
        // observer.onCompleted()
        // }
        // task.resume()
        // return Disposables.create { task.cancel() }
        // }
        // 
        fatalError("declined (no iOS form): path")
    }

    /// Alamofire's `URLEncoding`: arrays as `k[]=a&k[]=b`, nested dictionaries as `k[sub]=v`, booleans as 1/0, spaces as %20.
    // declined (no iOS form): `String`
    // static func encodeParameters(_ parameters: [String: Any]) -> String {
    // parameters.keys.sorted().flatMap { key in pairs(key, parameters[key]) }
    // .map { "\(escape($0.0))=\(escape($0.1))" }.joined(separator: "&")
    // }

    // declined (no iOS form): `String`
    // private static func pairs(_ key: String, _ value: Any?) -> [(String, String)] {
    // // declined (no iOS form): `String` has no iOS counterpart. The Swift that was here:
    // // switch value {
    // // case nil: return []
    // // case let dictionary as [String: Any]:
    // // return dictionary.keys.sorted().flatMap { pairs("\(key)[\($0)]", dictionary[$0]) }
    // // case let array as [Any]:
    // // return array.flatMap { pairs("\(key)[]", $0) }
    // // case let flag as Bool:
    // // return [(key, flag ? "1" : "0")]
    // // case let other?:
    // // return [(key, "\(other)")]
    // // }
    // //
    // fatalError("declined (no iOS form): String")
    // }

    // declined (no iOS form): `String`
    // private static func escape(_ value: String) -> String {
    // value.addingPercentEncoding(withAllowedCharacters: CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-._~")) ?? value
    // }
}

extension ObservableType where Element == HttpResponse {
    /// Keeps 2xx responses.
    func filterHttpError() -> Observable<Result<HttpResponse, Error>> {
        map { response in
            200...299 ~= response.statusCode ? .success(response) : .failure(ApiFailure("Network error"))
        }
    }

    /// Also requires the JSON `code` to be 200; the failure carries the JSON `message`.
    func filterResponseError() -> Observable<Result<JSON, Error>> {
        filterHttpError().map { result in
            switch result {
            case .success(let response):
                let json = JSON(response.data)
                if json["code"].intValue == 200 { return .success(json) }
                return .failure(ApiFailure(json["message"].exists() ? json["message"].stringValue : ""))
            case .failure(let error):
                return .failure(error)
            }
        }
    }
}
