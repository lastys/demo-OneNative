import Foundation

struct isLoading<T> {
    let last: T?
    let cancelBag: CancelBag
}

struct loaded<T> {
    let loadedValue: T
}

struct failed {
    let failedValue: Error
}

