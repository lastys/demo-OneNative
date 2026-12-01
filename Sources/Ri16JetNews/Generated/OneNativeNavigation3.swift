import SwiftUI

// Navigation 3 (androidx.navigation3) in Swift, for the code written from a Compose app that keeps its own navigation state (OneNative, remaining-issues 28).

/// A Navigation 3 key: any Hashable value; its type is the destination it shows.
typealias NavKey = AnyHashable

/// The back stacks and states below tell the views that show them (a NavDisplay, the screen that holds the state) when they change.
final class OneNativeNavigation: ObservableObject {
    static let shared = OneNativeNavigation()
    func changed() { objectWillChange.send() }
}

/// Compose's `MutableState`: a value that the views reading it follow.
final class MutableState<Value> {
    var value: Value { didSet { OneNativeNavigation.shared.changed() } }
    init(_ value: Value) { self.value = value }
}

func mutableStateOf<Value>(_ value: Value) -> MutableState<Value> { MutableState(value) }

/// Navigation 3's `NavBackStack`: the keys of one back stack, the last one on top.
final class NavBackStack<Key: Hashable>: RandomAccessCollection {
    private(set) var keys: [Key] { didSet { OneNativeNavigation.shared.changed() } }
    init(_ keys: [Key]) { self.keys = keys }
    var startIndex: Int { keys.startIndex }
    var endIndex: Int { keys.endIndex }
    subscript(position: Int) -> Key { keys[position] }
    var size: Int { keys.count }
    func add(_ key: Key) { keys.append(key) }
    func append(_ key: Key) { keys.append(key) }
    @discardableResult func removeLastOrNull() -> Key? { keys.popLast() }
    @discardableResult func popLast() -> Key? { keys.popLast() }
    func removeSubrange(_ range: Range<Int>) { keys.removeSubrange(range) }
}

func rememberNavBackStack(_ keys: NavKey...) -> NavBackStack<NavKey> { NavBackStack(keys) }
func rememberNavBackStack(_ keys: [NavKey]) -> NavBackStack<NavKey> { NavBackStack(keys) }

/// Navigation 3's `NavEntry`: a key and the view it shows.
struct NavEntry<Key: Hashable> {
    let key: Key
    let content: AnyView
}

/// Navigation 3's `EntryProviderScope`: the destinations of each key type (`entry<T> { key -> ... }` is `entry(T.self) { key in ... }`).
final class EntryProviderScope<Key: Hashable> {
    fileprivate var destinations: [(Key) -> AnyView?] = []
    func entry<T: Hashable, V: View>(_ type: T.Type, @ViewBuilder content: @escaping (T) -> V) {
        destinations.append { key in (AnyHashable(key).base as? T).map { AnyView(content($0)) } }
    }
}

extension EntryProviderScope {
    /// `entryProvider { ... }`: the entry of a key, from the first destination of its type (a key no destination takes shows nothing).
    static func provider(_ build: (EntryProviderScope<Key>) -> Void) -> (Key) -> NavEntry<Key> {
        let scope = EntryProviderScope<Key>()
        build(scope)
        return { key in NavEntry(key: key, content: scope.destinations.lazy.compactMap { $0(key) }.first ?? AnyView(EmptyView())) }
    }
}

func rememberDecoratedNavEntries<Key: Hashable>(backStack: NavBackStack<Key>, entryProvider: (Key) -> NavEntry<Key>) -> [NavEntry<Key>] {
    backStack.map(entryProvider)
}

/// An entry decorator (`rememberSaveableStateHolderNavEntryDecorator()`): SwiftUI keeps the state of a view in a NavigationStack itself, so a decorator is kept and changes nothing.
struct NavEntryDecorator<Key: Hashable> {}

func rememberSaveableStateHolderNavEntryDecorator<Key: Hashable>() -> NavEntryDecorator<Key> { NavEntryDecorator() }

func rememberDecoratedNavEntries<Key: Hashable>(backStack: NavBackStack<Key>, entryDecorators: [NavEntryDecorator<Key>], entryProvider: (Key) -> NavEntry<Key>) -> [NavEntry<Key>] {
    backStack.map(entryProvider)
}

/// Navigation 3's `NavDisplay(entries:, onBack:)`: the first entry is the root, the others are pushed on it; a pop (the back button, the edge swipe) calls `onBack` once per entry popped.
struct NavDisplay<Key: Hashable>: View {
    let entries: [NavEntry<Key>]
    var onBack: () -> Void = {}
    @ObservedObject private var navigation = OneNativeNavigation.shared

    init(entries: [NavEntry<Key>], onBack: @escaping () -> Void = {}) {
        self.entries = entries
        self.onBack = onBack
    }

    init(backStack: NavBackStack<Key>, onBack: @escaping () -> Void = {}, entryProvider: @escaping (Key) -> NavEntry<Key>) {
        self.init(entries: backStack.map(entryProvider), onBack: onBack)
    }

    var body: some View {
        NavigationStack(path: Binding(
            get: { Array(entries.indices.dropFirst()) },
            set: { path in for _ in 0..<max(0, entries.count - 1 - path.count) { onBack() } }
        )) {
            // Navigation 3 places an entry at the top-start corner (NavDisplay's contentAlignment is TopStart); SwiftUI would centre it
            Group {
                if let root = entries.first { root.content } else { EmptyView() }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .toolbar(.hidden, for: .navigationBar)
                    .background(EdgeSwipeBack())
            .navigationDestination(for: Int.self) { index in
                Group {
                    if index < entries.count { entries[index].content } else { EmptyView() }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .toolbar(.hidden, for: .navigationBar)
                    .background(EdgeSwipeBack())
            }
        }
    }
}

/// The edge swipe back of a NavigationStack whose bar is hidden (UIKit turns it off with the bar): it begins when there is a screen to go back to.
private struct EdgeSwipeBack: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> Controller { Controller() }
    func updateUIViewController(_ controller: Controller, context: Context) {}

    final class Controller: UIViewController, UIGestureRecognizerDelegate {
        override func viewDidAppear(_ animated: Bool) {
            super.viewDidAppear(animated)
            navigationController?.interactivePopGestureRecognizer?.isEnabled = true
            navigationController?.interactivePopGestureRecognizer?.delegate = self
        }

        func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
            (navigationController?.viewControllers.count ?? 0) > 1
        }
    }
}
