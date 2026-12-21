import Foundation

/// ri-26: restcountries.com v2, the backend of the original countries app, no longer exists (every call of v2 and v3 answers "This API version has been deprecated"; v5 needs an API key).
/// This stands in for it: `Fixtures/countries.json` and `Fixtures/details.json` (written by `tools/ri26-fixtures.js` in v2's shape, from mledoze/countries and the World Bank's population)
/// answer `GET /v2/all?...` and `GET /v2/name/<name>` of restcountries.com, in the session the original builds (one line of `DependencyInjection/AppEnvironment.swift` lists this protocol).
/// Everything else (the flag images from flagcdn.com) goes to the network as before.
final class Ri26FixtureProtocol: URLProtocol {
    private static let bundle = Bundle(for: Ri26FixtureProtocol.self)

    private static func file(_ name: String) -> Data? {
        bundle.url(forResource: name, withExtension: "json").flatMap { try? Data(contentsOf: $0) }
    }

    private static let countries = file("countries")
    private static let details: [String: Any] = {
        guard let data = file("details"), let object = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else { return [:] }
        return object
    }()

    override class func canInit(with request: URLRequest) -> Bool {
        request.url?.host == "restcountries.com"
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        guard let url = request.url else { return fail(400) }
        let parts = url.pathComponents.filter { $0 != "/" }   // ["v2", "all"] or ["v2", "name", "Afghanistan"]
        if parts.count == 2, parts[1] == "all", let data = Self.countries {
            return reply(url, data)
        }
        if parts.count == 3, parts[1] == "name", let one = Self.details[parts[2]],
           let data = try? JSONSerialization.data(withJSONObject: [one]) {
            return reply(url, data)
        }
        fail(404)
    }

    override func stopLoading() {}

    private func reply(_ url: URL, _ data: Data) {
        let response = HTTPURLResponse(url: url, statusCode: 200, httpVersion: "HTTP/1.1", headerFields: ["Content-Type": "application/json"])!
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: data)
        client?.urlProtocolDidFinishLoading(self)
    }

    private func fail(_ status: Int) {
        let response = HTTPURLResponse(url: request.url ?? URL(fileURLWithPath: "/"), statusCode: status, httpVersion: "HTTP/1.1", headerFields: nil)!
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocolDidFinishLoading(self)
    }
}
