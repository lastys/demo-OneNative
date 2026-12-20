import Foundation

let Settings = BarkSettings.shared

final class BarkSettings: Hashable {
    static func == (lhs: BarkSettings, rhs: BarkSettings) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    static let shared: BarkSettings = BarkSettings()

    init() {
    }

    // from BarkSettings.get
    // ONENATIVE-REVIEW (confidence: low): not translated — a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent. Original Kotlin:
    // KeyedStore.read(kotlin.reflect.typeOf<String>(), key) as String?
    // declined (no iOS form): `String`
    // func get(_ key: String) -> String? {
    // fatalError("TODO: port from Kotlin")
    // }

    // from BarkSettings.set
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // KeyedStore.write(key, newValue)
    // declined (no iOS form): `String`
    // func set(_ key: String, _ newValue: String?) {
    // fatalError("TODO: port from Kotlin")
    // }

    // from BarkSettings.get
    // ONENATIVE-REVIEW (confidence: low): not translated — a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent. Original Kotlin:
    // KeyedStore.read(kotlin.reflect.typeOf<String>(), key.rawValue) as String?
    // declined (no iOS form): `String`
    // func get(_ key: BarkSettingKey) -> String? {
    // fatalError("TODO: port from Kotlin")
    // }

    // from BarkSettings.set
    // ONENATIVE-REVIEW (confidence: low): not translated — an expression body whose type Kotlin infers. Original Kotlin:
    // KeyedStore.write(key.rawValue, newValue)
    // declined (no iOS form): `String`
    // func set(_ key: BarkSettingKey, _ newValue: String?) {
    // fatalError("TODO: port from Kotlin")
    // }
}

