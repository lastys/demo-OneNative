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
    // declined (no iOS form): `String`
    // var parameters: [String: Any]? {
    // switch self {
    // case .register(_, let self_key, let self_devicetoken):
    // let key = self_key
    // let devicetoken = self_devicetoken
    // let deviceType = "ios"
    // var params: [String: Any] = ["devicetoken": devicetoken, "device_type": deviceType]
    // if let key = key {
    // params["key"] = key
    // }
    // return params
    // default:
    // return nil
    // }
    // }
    // declined (no iOS form): `String`
    // var path: String {
    // switch self {
    // case .ping:
    // return "/ping"
    // case .register:
    // return "/register"
    // }
    // }
    func request() -> Observable<HttpResponse> {
        // declined (no iOS form): `String` has no iOS counterpart. The Swift that was here:
        // return Http.send(HttpRequest(String(describing: baseURL), path, HttpMethod.GET, parameters ?? [:]))
        // 
        fatalError("declined (no iOS form): String")
    }
}

extension Date {
    // declined (no iOS form): `String`
    // var expiryTimeSinceNow: String {
    // let timeInterval = timeIntervalSinceNow
    // if (timeInterval > 60 * 60 * 24 * 365) {
    // return "expiryTimeYear".localized(Int((timeInterval / (60 * 60 * 24 * 365))))
    // }
    // if (timeInterval > 60 * 60 * 24 * 30) {
    // return "expiryTimeMonth".localized(Int((timeInterval / (60 * 60 * 24 * 30))))
    // }
    // if (timeInterval > 60 * 60 * 24) {
    // return "expiryTimeDay".localized(Int((timeInterval / (60 * 60 * 24))))
    // }
    // if (timeInterval > 60 * 60) {
    // return "expiryTimeHour".localized(Int((timeInterval / (60 * 60))))
    // }
    // if (timeInterval > 60) {
    // return "expiryTimeMinute".localized(Int((timeInterval / 60)))
    // }
    // if (timeInterval > 0) {
    // return "expiryTimeSecond".localized(Int(timeInterval))
    // }
    // return "expired".localized
    // }
    // declined (no iOS form): `month`
    // var month: Int {
    // return Calendar.current.component(Calendar.Component.month, from: self)
    // }
    // declined (no iOS form): `timeInterval`
    // var timeInterval: Int {
    // return Int(timeIntervalSince1970)
    // }
    var isLastDayOfMonth: Bool {
        // declined (no iOS form): `month`
        // return dayAfter.month != month
        fatalError("declined (no iOS form): the getter's Swift is in the comment above")
    }
    // declined (no iOS form): `String`
    // func formatString(_ format: String) -> String {
    // let formatter = DateFormatter()
    // formatter.dateFormat = format
    // return formatter.string(from: self) ?? ""
    // }
    // declined (no iOS form): `String`
    // func agoFormatString() -> String {
    // let clendar = NSCalendar(calendarIdentifier: NSCalendar.Identifier.gregorian)
    // let cps = clendar?.components([NSCalendar.Unit.hour, NSCalendar.Unit.minute, NSCalendar.Unit.second, NSCalendar.Unit.day, NSCalendar.Unit.month, NSCalendar.Unit.year], from: self, to: Date(), options: NSCalendar.Options.wrapComponents)
    // let year = cps!.year!
    // let month = cps!.month!
    // let day = cps!.day!
    // let hour = cps!.hour!
    // let minute = cps!.minute!
    // if (year > 0 || month > 0 || day > 0 || hour > 12) {
    // return formatString(format: "yyyy-MM-dd HH:mm")
    // }
    // if (hour > 1) {
    // return formatString(format: "HH:mm")
    // }
    // if (hour > 0) {
    // if (minute > 0) {
    // return "timeMinHourAgo".localized(hour, minute)
    // }
    // return "timeHourAgo".localized
    // }
    // if (minute > 1) {
    // return "timeMinAgo".localized
    // }
    // return "timeJustNow".localized
    // }
    var dayBefore: Date {
        return Calendar.current.date(byAdding: Calendar.Component.day, value: -1, to: startOfDay)!
    }
    var dayAfter: Date {
        return Calendar.current.date(byAdding: Calendar.Component.day, value: 1, to: startOfDay)!
    }
    var startOfDay: Date {
        // declined (no iOS form): `minute`
        // return Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: self)!
        fatalError("declined (no iOS form): the getter's Swift is in the comment above")
    }
    var endOfDay: Date {
        // declined (no iOS form): `minute`
        // return Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: self)!
        fatalError("declined (no iOS form): the getter's Swift is in the comment above")
    }
    static var yesterday: Date {
        return Date().dayBefore
    }
    static var lastHour: Date {
        return Calendar.current.date(byAdding: Calendar.Component.hour, value: -1, to: Date())!
    }
    static var lastMonth: Date {
        return Calendar.current.date(byAdding: Calendar.Component.month, value: -1, to: Date())!
    }
}

extension Object {
    // declined (no iOS form): `String`
    // func toDictionary() -> [String: Any] {
    // // declined: the body uses a loop
    // // var dicProps = mutableMapOf<String, Any>()
    // // this.objectSchema.properties.forEach() { property ->
    // // if (property.isArray) {
    // // var arr: MutableList<Map<String, Any>> = mutableListOf()
    // // for (obj in this.dynamicList(property.name)) {
    // // arr.add(obj.toDictionary())
    // // }
    // // dicProps[property.name] = arr.asAnyObject()
    // // } else {
    // // run {
    // // val value = this[property.name] as? RealmObject
    // // if (value != null) {
    // // dicProps[property.name] = value.toDictionary().asAnyObject()
    // // } else {
    // // run {
    // // val value = this[property.name] as? Date
    // // if (value != null) {
    // // dicProps[property.name] = Int64(value.timeIntervalSince1970).asAnyObject()
    // // } else {
    // // val value = this[property.name]
    // // dicProps[property.name] = value.asAnyObject()
    // // }
    // // }
    // // }
    // // }
    // // }
    // // }
    // // return dicProps
    // fatalError("Port from Kotlin: toDictionary")
    // }
}
