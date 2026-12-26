import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `Shop` (app/src/main/java/com/onenative/j1/screens/Shop.kt).
final class Shop: ObservableObject {
    @Published private(set) var on: Bool = false
    @Published private(set) var count: Int = 0
    @Published private(set) var options: Options = Options()
    @Published private(set) var flags: [Bool] = [false, true]
    @Published private(set) var items: [Item] = [Item(id: 1, name: "Milk"), Item(id: 2, name: "Bread")]

    init() {
    }

    func setOn(_ value: Bool) {
        on = value
    }

    func setCount(_ value: Int) {
        count = value
    }

    func setOptions(_ value: Options) {
        options = value
    }

    func setFlags(_ value: [Bool]) {
        flags = value
    }

    func setItems(_ value: [Item]) {
        items = value
    }

    func flip() {
        on = !on
    }

    func flipFlag(_ i: Int) {
        flags[i] = !flags[i]
    }

    func complete(_ id: Int) {
        let index = items.firstIndex(where: { $0.id == id })
        if let index = index {
            items[index] = { var copy = $0; copy.done = $1; return copy }(items[index], !items[index].done)
        }
    }
}

extension Shop {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> Shop {
        Shop()
    }
}
