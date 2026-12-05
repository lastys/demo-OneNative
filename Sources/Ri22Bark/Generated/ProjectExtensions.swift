import Foundation
import RxSwift

extension BarkApi {
    var baseURL: URL {
        switch self {
        case .ping(let self_baseURL):
            let urlStr = self_baseURL
            if let url = URL(string: urlStr ?? "") {
                return url
            }
        case .register(let self_address, _, _):
            let address = self_address
            if let url = URL(string: address) {
                return url
            }
        }
        return URL(string: ServerManager.shared.currentServer.address)!
    }
    var parameters: [String: Any]? {
        // declined: the body has no Swift form this pass translates
        // when (this) {
        // is BarkApi.register -> {
        // val key = (this as BarkApi.register).key
        // val devicetoken = (this as BarkApi.register).devicetoken
        // val deviceType = "ios"
        // var params: MutableMap<String, Any> = mutableMapOf("devicetoken" to devicetoken, "device_type" to deviceType)
        // key?.let { key ->
        // params["key"] = key
        // }
        // return params
        // }
        // else -> {
        // return null
        // }
        // }
        fatalError("Port from Kotlin: parameters")
    }
    var path: String {
        switch self {
        case .ping:
            return "/ping"
        case .register:
            return "/register"
        }
    }
    func request() -> Observable<HttpResponse> {
        return Http.send(HttpRequest(String(describing: baseURL), path, HttpMethod.GET, parameters ?? [:]))
    }
}
