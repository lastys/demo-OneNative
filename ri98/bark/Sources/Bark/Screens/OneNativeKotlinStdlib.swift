import Foundation
import RxSwift

extension Sequence {
    /// Kotlin's `filterNot`.
    func filterNot(_ isExcluded: (Element) throws -> Bool) rethrows -> [Element] {
        try filter { !(try isExcluded($0)) }
    }
}

extension Array {
    /// Kotlin's `indexOfFirst`: -1 when no element matches.
    func indexOfFirst(_ predicate: (Element) throws -> Bool) rethrows -> Int {
        try firstIndex(where: predicate) ?? -1
    }

    /// Kotlin's `indexOfLast`: -1 when no element matches.
    func indexOfLast(_ predicate: (Element) throws -> Bool) rethrows -> Int {
        try lastIndex(where: predicate) ?? -1
    }

    /// Kotlin's `takeLast(n)`.
    func takeLast(_ n: Int) -> [Element] { Array(suffix(n)) }

    /// Kotlin's `take(n)`.
    func take(_ n: Int) -> [Element] { Array(prefix(n)) }
}

extension String {
    /// Kotlin's `takeLast(n)`.
    func takeLast(_ n: Int) -> String { String(suffix(n)) }

    /// Kotlin's `take(n)` (the rewrite of the code leaves the ones inside a string interpolation).
    func take(_ n: Int) -> String { String(prefix(n)) }

    /// Kotlin's `indexOf(text)`: -1 when the text is not in the string.
    func indexOf(_ text: String) -> Int {
        guard let range = range(of: text) else { return -1 }
        return distance(from: startIndex, to: range.lowerBound)
    }
}

extension Result {
    /// Kotlin's `onSuccess`: the block runs with the value, and the result goes on to the next one.
    @discardableResult
    func onSuccess(_ block: (Success) -> Void) -> Result { if case .success(let value) = self { block(value) }; return self }

    /// Kotlin's `onFailure`.
    @discardableResult
    func onFailure(_ block: (Failure) -> Void) -> Result { if case .failure(let error) = self { block(error) }; return self }
}

/// The shared code's own error with a message (`throw StringError("Invalid Mode")`); its text is what `rawString()` shows.
struct StringError: LocalizedError {
    let text: String
    init(_ text: String) { self.text = text }
    var errorDescription: String? { text }
}

/// `String(format:)` as the shared code calls it: `swiftFormat("%d keys", count)`.
func swiftFormat(_ format: String, _ arguments: CVarArg...) -> String {
    String(format: format, arguments: arguments)
}

/// What Kotlin's scope functions (`takeIf`, `takeUnless`, `also`) are called on.
protocol KotlinScoped {}

extension KotlinScoped {
    func takeIf(_ predicate: (Self) -> Bool) -> Self? { predicate(self) ? self : nil }
    func takeUnless(_ predicate: (Self) -> Bool) -> Self? { predicate(self) ? nil : self }

    /// The receiver, after the block has changed it.
    func also(_ block: (inout Self) -> Void) -> Self {
        var copy = self
        block(&copy)
        return copy
    }
}

extension Int: KotlinScoped {}
extension Int64: KotlinScoped {}
extension Double: KotlinScoped {}
extension Bool: KotlinScoped {}
extension String: KotlinScoped {}
extension Array: KotlinScoped {}
extension Dictionary: KotlinScoped {}
extension Set: KotlinScoped {}
extension Optional: KotlinScoped {}
extension Array where Element: ObservableType {
    /// Kotlin's `Observable.merge(list)` of flows.
    func merge() -> Observable<Element.Element> { Observable.merge(map { $0.asObservable() }) }
}
