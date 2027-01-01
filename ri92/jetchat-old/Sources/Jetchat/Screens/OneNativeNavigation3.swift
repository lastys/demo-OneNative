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

/// A key of the project (`Conversation`) read against a `NavKey` (`key == selectedKey`): the key is erased to `AnyHashable`, as Kotlin's `==` compares them.
func == <Key: Hashable>(lhs: Key, rhs: AnyHashable) -> Bool { AnyHashable(lhs) == rhs }
func == <Key: Hashable>(lhs: AnyHashable, rhs: Key) -> Bool { lhs == AnyHashable(rhs) }
func != <Key: Hashable>(lhs: Key, rhs: AnyHashable) -> Bool { AnyHashable(lhs) != rhs }
func != <Key: Hashable>(lhs: AnyHashable, rhs: Key) -> Bool { lhs != AnyHashable(rhs) }
func == <Key: Hashable>(lhs: AnyHashable?, rhs: Key) -> Bool { lhs == AnyHashable(rhs) }
func != <Key: Hashable>(lhs: AnyHashable?, rhs: Key) -> Bool { lhs != AnyHashable(rhs) }
/// Two `NavKey`s (`currentKey != navKey`): Swift's own `!=` of `AnyHashable` is Equatable's generic one, as generic as the three above, so Xcode found the call ambiguous (ri-53).
func != (lhs: AnyHashable, rhs: AnyHashable) -> Bool { !(lhs == rhs) }

/// Navigation 3's `NavBackStack`: the keys of one back stack, the last one on top.
final class NavBackStack<Key: Hashable>: RandomAccessCollection {
    private(set) var keys: [Key] { didSet { OneNativeNavigation.shared.changed() } }
    init(_ keys: [Key]) { self.keys = keys }
    var startIndex: Int { keys.startIndex }
    var endIndex: Int { keys.endIndex }
    subscript(position: Int) -> Key {
        get { keys[position] }
        set { keys[position] = newValue }
    }
    func removeAll(where shouldBeRemoved: (Key) -> Bool) { keys.removeAll(where: shouldBeRemoved) }
    func lastOrNull() -> Key? { keys.last }
    var size: Int { keys.count }
    func add(_ key: Key) { keys.append(key) }
    func append(_ key: Key) { keys.append(key) }
    @discardableResult func removeLastOrNull() -> Key? { keys.popLast() }
    @discardableResult func popLast() -> Key? { keys.popLast() }
    func removeSubrange(_ range: Range<Int>) { keys.removeSubrange(range) }
}

func rememberNavBackStack(_ keys: NavKey...) -> NavBackStack<NavKey> { NavBackStack(keys) }
func rememberNavBackStack(_ keys: [NavKey]) -> NavBackStack<NavKey> { NavBackStack(keys) }

/// The pane an entry takes in a list-detail scene (`ListDetailScene.list(...)`, `.detail()`): the list's width and the view shown in the detail pane while none is open.
enum NavPane {
    case list(width: CGFloat?, placeholder: AnyView?)
    case detail
}

/// Navigation 3's `NavEntry`: a key and the view it shows.
struct NavEntry<Key: Hashable> {
    let key: Key
    let content: AnyView
    var pane: NavPane? = nil
}

/// Navigation 3's `EntryProviderScope`: the destinations of each key type (`entry<T> { key -> ... }` is `entry(T.self) { key in ... }`).
final class EntryProviderScope<Key: Hashable> {
    fileprivate var destinations: [(Key) -> (view: AnyView, pane: NavPane?)?] = []
    func entry<T: Hashable, V: View>(_ type: T.Type, pane: NavPane? = nil, @ViewBuilder content: @escaping (T) -> V) {
        destinations.append { key in (AnyHashable(key).base as? T).map { (view: AnyView(content($0)), pane: pane) } }
    }
}

extension EntryProviderScope {
    /// `entryProvider { ... }`: the entry of a key, from the first destination of its type (a key no destination takes shows nothing).
    static func provider(_ build: (EntryProviderScope<Key>) -> Void) -> (Key) -> NavEntry<Key> {
        let scope = EntryProviderScope<Key>()
        build(scope)
        return { key in
            let made = scope.destinations.lazy.compactMap { $0(key) }.first
            return NavEntry(key: key, content: made?.view ?? AnyView(EmptyView()), pane: made?.pane)
        }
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

/// A ViewModel an entry owns (`val viewModel = viewModel { X(key.id) }`, scoped to the entry): made once per entry view, handed to the rest of the entry.
struct EntryViewModel<Model: ObservableObject, Content: View>: View {
    @StateObject private var model: Model
    let content: (Model) -> Content

    init(_ make: @autoclosure @escaping () -> Model, @ViewBuilder content: @escaping (Model) -> Content) {
        _model = StateObject(wrappedValue: make())
        self.content = content
    }

    @State private var isEnabled = false

    var body: some View { content(model) }
}

/// Navigation 3's `NavDisplay(entries:, onBack:)`: the first entry is the root, the others are pushed on it; a pop (the back button, the edge swipe) calls `onBack` once per entry popped.
/// On a wide screen (`isExpandedScreen`) a list entry and the detail entry right above it are one scene, two panes side by side (Navigation 3's list-detail scene strategy):
/// the list at its width, the detail (or the list's placeholder) filling the rest; going back from the scene pops the entries it shows.
struct NavDisplay<Key: Hashable>: View {
    let entries: [NavEntry<Key>]
    var onBack: () -> Void = {}
    var isExpandedScreen: Bool = false
    @ObservedObject private var navigation = OneNativeNavigation.shared

    init(entries: [NavEntry<Key>], onBack: @escaping () -> Void = {}, isExpandedScreen: Bool = false) {
        self.entries = entries
        self.onBack = onBack
        self.isExpandedScreen = isExpandedScreen
    }

    init(backStack: NavBackStack<Key>, onBack: @escaping () -> Void = {}, isExpandedScreen: Bool = false, entryProvider: @escaping (Key) -> NavEntry<Key>) {
        self.init(entries: backStack.map(entryProvider), onBack: onBack, isExpandedScreen: isExpandedScreen)
    }

    /// What one screen of the stack shows: the entries it covers (one, or a list with its detail) and the view.
    private struct Scene {
        let covers: Int
        let content: AnyView
    }

    private var scenes: [Scene] {
        var list = entries.indices.last(where: { if case .list = entries[$0].pane { return true } else { return false } })
        if !isExpandedScreen || entries.last?.pane == nil { list = nil }
        guard let listIndex = list, case let .list(width, placeholder)? = entries[listIndex].pane else { return entries.map { Scene(covers: 1, content: $0.content) } }
        var detail: NavEntry<Key>? = nil
        if listIndex + 1 < entries.count, case .detail? = entries[listIndex + 1].pane { detail = entries[listIndex + 1] }
        let pane = AnyView(
            HStack(spacing: 0) {
                entries[listIndex].content.frame(width: width).frame(maxHeight: .infinity, alignment: .topLeading)
                ZStack {
                    if let detail { detail.content.id(detail.key).transition(.opacity) } else if let placeholder { placeholder.transition(.opacity) }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .animation(.easeInOut, value: detail?.key)
            }
        )
        return entries[..<listIndex].map { Scene(covers: 1, content: $0.content) } + [Scene(covers: entries.count - listIndex, content: pane)]
    }

    @State private var isEnabled = false

    var body: some View {
        let screens = scenes
        NavigationStack(path: Binding(
            get: { Array(screens.indices.dropFirst()) },
            set: { path in
                let kept = screens.prefix(path.count + 1).reduce(0) { $0 + $1.covers }
                for _ in 0..<max(0, entries.count - kept) { onBack() }
            }
        )) {
            // Navigation 3 places an entry at the top-start corner (NavDisplay's contentAlignment is TopStart); SwiftUI would centre it
            Group {
                if let root = screens.first { root.content } else { EmptyView() }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .toolbar(.hidden, for: .navigationBar)
                    .background(EdgeSwipeBack())
            .navigationDestination(for: Int.self) { index in
                Group {
                    if index < screens.count { screens[index].content } else { EmptyView() }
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
