import Foundation
import RxSwift
import RealmSwift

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

extension Date {
    var expiryTimeSinceNow: String {
        let timeInterval = timeIntervalSinceNow
        if (timeInterval > 60 * 60 * 24 * 365) {
            return "expiryTimeYear".localized(Int((timeInterval / (60 * 60 * 24 * 365))))
        }
        if (timeInterval > 60 * 60 * 24 * 30) {
            return "expiryTimeMonth".localized(Int((timeInterval / (60 * 60 * 24 * 30))))
        }
        if (timeInterval > 60 * 60 * 24) {
            return "expiryTimeDay".localized(Int((timeInterval / (60 * 60 * 24))))
        }
        if (timeInterval > 60 * 60) {
            return "expiryTimeHour".localized(Int((timeInterval / (60 * 60))))
        }
        if (timeInterval > 60) {
            return "expiryTimeMinute".localized(Int((timeInterval / 60)))
        }
        if (timeInterval > 0) {
            return "expiryTimeSecond".localized(Int(timeInterval))
        }
        return "expired".localized
    }
    var month: Int {
        return Calendar.current.component(Calendar.Component.month, from: self)
    }
    var timeInterval: Int {
        return Int(timeIntervalSince1970)
    }
    var isLastDayOfMonth: Bool {
        return dayAfter.month != month
    }
    func formatString(_ format: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.string(from: self) ?? ""
    }
    func agoFormatString() -> String {
        fatalError("Port from Swift: agoFormatString")
    }
    var dayBefore: Date {
        return Calendar.current.date(byAdding: Calendar.Component.day, value: -1, to: startOfDay)!
    }
    var dayAfter: Date {
        return Calendar.current.date(byAdding: Calendar.Component.day, value: 1, to: startOfDay)!
    }
    var startOfDay: Date {
        return Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: self)!
    }
    var endOfDay: Date {
        return Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: self)!
    }
}

extension Object {
    func toDictionary() -> [String: Any] {
        // declined: the body has no Swift form this pass translates
        // var dicProps = mutableMapOf<String, Any>()
        // this.objectSchema.properties.forEach() { property ->
        // if (property.isArray) {
        // var arr: MutableList<Map<String, Any>> = mutableListOf()
        // for (obj in this.dynamicList(property.name)) {
        // arr.add(obj.toDictionary())
        // }
        // dicProps[property.name] = arr as Any
        // } else {
        // run {
        // val value = this[property.name] as? Object
        // if (value != null) {
        // dicProps[property.name] = value.toDictionary() as Any
        // } else {
        // run {
        // val value = this[property.name] as? Date
        // if (value != null) {
        // dicProps[property.name] = Int64(value.timeIntervalSince1970) as Any
        // } else {
        // val value = this[property.name]
        // dicProps[property.name] = value as Any
        // }
        // }
        // }
        // }
        // }
        // }
        // return dicProps
        fatalError("Port from Kotlin: toDictionary")
    }
}
