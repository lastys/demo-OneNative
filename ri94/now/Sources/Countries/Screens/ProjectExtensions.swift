import Foundation
import RxSwift

extension AppState {
    static func permissionKeyPath(_ permission: Permission) -> WritableKeyPath<AppState, Permission_Status> {
        let pathToPermissions = WritableKeyPath({ (it: AppState) in it.permissions }, { root, value in { var copy = $0; copy.permissions = $1; return copy }(root, value) })
        switch permission {
        case Permission.pushNotifications:
            return pathToPermissions.appending(path: WritableKeyPath({ $0.push }, { root, value in { var copy = $0; copy.push = $1; return copy }(root, value) }))
        }
    }
}

extension DBModel_Country {
    func name(_ locale: java.util.Locale) -> String {
        // declined: a `when` used as a block's value: `run { val localizedName = value if (localizedName != null) { return localizedName } }`
        // val localeId = locale.shortIdentifier
        // (translations[localeId])?.let { value ->
        // value?.let { localizedName ->
        // return localizedName
        // 
        // }
        // }
        // return name
        fatalError("Port from Kotlin: name")
    }
}

extension DBModel_Currency {
    var title: String {
        return name + (symbol?.let {" " + $0} ?? "")
    }
}
