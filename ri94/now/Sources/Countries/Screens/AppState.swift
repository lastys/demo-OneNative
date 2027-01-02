import Foundation

struct AppState: Hashable {
    var routing: AppState_ViewRouting = AppState_ViewRouting()
    var system: AppState_System = AppState_System()
    var permissions: AppState_Permissions = AppState_Permissions()

    // from AppState.equals
    func equals(other: Any?) -> Bool {
        other is AppState && routing == other.routing && system == other.system && permissions == other.permissions
    }

    // from AppState.hashCode
    // ONENATIVE-REVIEW (confidence: low): not translated — a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent. Original Kotlin:
    // java.util.Objects.hash(routing, system, permissions)
    func hashCode() -> Int {
        fatalError("TODO: port from Kotlin")
    }
}

struct AppState_ViewRouting: Hashable {
    var countriesList: CountriesList_Routing = CountriesList_Routing()
    var countryDetails: CountryDetails_Routing = CountryDetails_Routing()
}

struct AppState_System: Hashable {
    var isActive: Bool = false
    var keyboardHeight: Float = 0.0
}

struct AppState_Permissions: Hashable {
    var push: Permission_Status = Permission_Status.unknown
}

