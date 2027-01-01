import Foundation

// Kotlin's LiveData and MutableLiveData in Swift, for a class (not a ViewModel) that holds one (OneNative, remaining-issues 27).

/// Android's `Resources`: a string is found by its name (`R.string.x` is `"x"` in Swift), in the app's string catalog.
final class Resources {
    static let main = Resources()

    func getString(_ name: String) -> String {
        NSLocalizedString(name, comment: "")
    }
}

/// A value that may be absent, read and observed. `observe` calls back with the value now (when there is one) and with each new one.
class LiveData<Value> {
    private let lock = NSLock()
    private var current: Value?
    private var observers: [UUID: (Value) -> Void] = [:]

    init() {}

    init(_ value: Value) {
        current = value
    }

    var value: Value? {
        get {
            lock.lock()
            defer { lock.unlock() }
            return current
        }
        set { publish(newValue) }
    }

    fileprivate func publish(_ newValue: Value?) {
        lock.lock()
        current = newValue
        let callbacks = Array(observers.values)
        lock.unlock()
        if let newValue { for callback in callbacks { callback(newValue) } }
    }

    /// Starts observing; the returned closure stops it.
    @discardableResult
    func observe(_ callback: @escaping (Value) -> Void) -> () -> Void {
        let id = UUID()
        lock.lock()
        observers[id] = callback
        let now = current
        lock.unlock()
        if let now { callback(now) }
        return { [weak self] in
            guard let self else { return }
            self.lock.lock()
            self.observers[id] = nil
            self.lock.unlock()
        }
    }
}

/// The LiveData that its owner writes to.
final class MutableLiveData<Value>: LiveData<Value> {
    func postValue(_ newValue: Value) { publish(newValue) }
    func setValue(_ newValue: Value) { publish(newValue) }
}
