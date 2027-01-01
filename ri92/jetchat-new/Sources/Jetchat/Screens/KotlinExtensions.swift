import Foundation

extension Array {
    /// Kotlin's `getOrNull(index)`: the element, or nil outside the list.
    func getOrNull(_ index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}

extension String {
    /// Kotlin's `removePrefix` / `removeSuffix`.
    func removePrefix(_ prefix: String) -> String { hasPrefix(prefix) ? String(dropFirst(prefix.count)) : self }
    func removeSuffix(_ suffix: String) -> String { hasSuffix(suffix) ? String(dropLast(suffix.count)) : self }
}

extension String {
    /// Kotlin's `isBlank()` / `isNotBlank()`.
    var isBlank: Bool { trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
    func isNotBlank() -> Bool { !isBlank }
}

extension Array {
    /// Kotlin's `toMutableStateList()`: an array is a value in Swift, and the property that holds it is observed, so the copy is the array.
    func toMutableStateList() -> [Element] { self }
}
