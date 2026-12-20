import Foundation

extension Array {
    /// Kotlin's `getOrNull(index)`: the element, or nil outside the list.
    func getOrNull(_ index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
