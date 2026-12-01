import Foundation

// Kotlin's MutableStateFlow in Swift, for a class (not a ViewModel) that keeps its state in one (OneNative, remaining-issues 28).

/// A value that is read and set, and observed: `stream` gives the value now and then each new one, as a Kotlin StateFlow does to a collector.
final class MutableStateFlow<Value> {
    private let lock = NSLock()
    private var current: Value
    private var continuations: [UUID: AsyncStream<Value>.Continuation] = [:]

    init(_ value: Value) {
        current = value
    }

    var value: Value {
        get {
            lock.lock()
            defer { lock.unlock() }
            return current
        }
        set {
            lock.lock()
            current = newValue
            let collectors = Array(continuations.values)
            lock.unlock()
            for collector in collectors { collector.yield(newValue) }
        }
    }

    /// Kotlin's `update { }`: the new value made from the current one.
    func update(_ transform: (Value) -> Value) {
        value = transform(value)
    }

    /// Kotlin's `asStateFlow()`: the same flow (Swift does not tell a read-only view apart here).
    func asStateFlow() -> MutableStateFlow<Value> { self }

    /// The value now, then each new value, until the collector stops.
    var stream: AsyncStream<Value> {
        AsyncStream { continuation in
            let id = UUID()
            lock.lock()
            continuations[id] = continuation
            let now = current
            lock.unlock()
            continuation.yield(now)
            continuation.onTermination = { [weak self] _ in
                guard let self else { return }
                self.lock.lock()
                self.continuations[id] = nil
                self.lock.unlock()
            }
        }
    }
}
