import Foundation

// Kotlin's synchronized(lock) { } in Swift (OneNative, remaining-issues 27).

private let synchronizedGuard = NSLock()
private var synchronizedLocks: [ObjectIdentifier: NSRecursiveLock] = [:]

/// Runs `body` holding the one lock of `target` (a class instance or a metatype, as Kotlin's `X::class`), and returns its value.
func synchronized<Result>(_ target: Any, _ body: () throws -> Result) rethrows -> Result {
    let key: ObjectIdentifier
    if let object = target as? AnyObject { key = ObjectIdentifier(object) }
    else if let type = target as? Any.Type { key = ObjectIdentifier(type) }
    else { key = ObjectIdentifier(synchronizedGuard) }
    synchronizedGuard.lock()
    let lock = synchronizedLocks[key] ?? NSRecursiveLock()
    synchronizedLocks[key] = lock
    synchronizedGuard.unlock()
    lock.lock()
    defer { lock.unlock() }
    return try body()
}
