import SwiftUI

// Compose's state holders (androidx.compose.foundation / material3) in Swift, for the code written from a Compose app that keeps them (OneNative, remaining-issues 28).
// They hold the values the app reads and sets; SwiftUI's List, drawer and navigation bar do not read them.

/// Kotlin's `Pair(a, b)` and `run { }`, which the converted code keeps (remaining-issues 18).
struct Pair<A, B> {
    let first: A
    let second: B
    init(_ first: A, _ second: B) { self.first = first; self.second = second }
}

extension Pair: Equatable where A: Equatable, B: Equatable {}
extension Pair: Hashable where A: Hashable, B: Hashable {}

/// Kotlin's `Triple(a, b, c)`.
struct Triple<A, B, C> {
    let first: A
    let second: B
    let third: C
    init(_ first: A, _ second: B, _ third: C) { self.first = first; self.second = second; self.third = third }
}

extension Triple: Equatable where A: Equatable, B: Equatable, C: Equatable {}
extension Triple: Hashable where A: Hashable, B: Hashable, C: Hashable {}

/// Compose's `Brush.horizontalGradient(listOf(a, b))`, and `Modifier.background(brush, shape)` as SwiftUI's `background(_:in:)`.
enum Brush {
    static func horizontalGradient(_ colors: [Color]) -> LinearGradient { LinearGradient(colors: colors, startPoint: .leading, endPoint: .trailing) }
    static func verticalGradient(_ colors: [Color]) -> LinearGradient { LinearGradient(colors: colors, startPoint: .top, endPoint: .bottom) }
}

extension View {
    func background<S: ShapeStyle, T: Shape>(_ style: S, _ shape: T) -> some View { background(style, in: shape) }
}

func run<T>(_ block: () -> T) -> T { block() }

/// Compose's `RoundedCornerShape(8)` (a shape a modifier clips or backs with).
func RoundedCornerShape(_ radius: CGFloat) -> RoundedRectangle { RoundedRectangle(cornerRadius: radius) }

/// The system clipboard as Compose's `Clipboard.text = x` reads and writes it.
enum Clipboard {
    // declined (no iOS form): `String`
    // static var text: String? {
    // get { UIPasteboard.general.string }
    // set { UIPasteboard.general.string = newValue }
    // }
}

/// A lazy list's scroll position (`rememberLazyListState()`).
final class LazyListState: ObservableObject {
    @Published var firstVisibleItemIndex: Int
    @Published var firstVisibleItemScrollOffset: Int

    init(firstVisibleItemIndex: Int = 0, firstVisibleItemScrollOffset: Int = 0) {
        self.firstVisibleItemIndex = firstVisibleItemIndex
        self.firstVisibleItemScrollOffset = firstVisibleItemScrollOffset
    }

    func scrollToItem(_ index: Int, _ scrollOffset: Int = 0) {
        firstVisibleItemIndex = index
        firstVisibleItemScrollOffset = scrollOffset
    }

    func animateScrollToItem(_ index: Int, _ scrollOffset: Int = 0) {
        scrollToItem(index, scrollOffset)
    }
}

func rememberLazyListState(initialFirstVisibleItemIndex: Int = 0, initialFirstVisibleItemScrollOffset: Int = 0) -> LazyListState {
    LazyListState(firstVisibleItemIndex: initialFirstVisibleItemIndex, firstVisibleItemScrollOffset: initialFirstVisibleItemScrollOffset)
}

/// Navigation's controller (`navController: NavHostController`): a screen holds it and calls `navigate`; SwiftUI navigates by its own stack, so these do nothing here (remaining-issues 18).
final class NavHostController: ObservableObject {
    // declined (no iOS form): `String`
    // func navigate(_ route: String) {}
    func popBackStack() -> Bool { false }
    func navigateUp() -> Bool { false }
}

/// Whether a navigation drawer is open (Compose's spelling of the cases).
enum DrawerValue: Hashable {
    case Closed
    case Open
}

/// A navigation drawer's state (`rememberDrawerState(DrawerValue.Closed)`).
final class DrawerState: ObservableObject {
    @Published var currentValue: DrawerValue

    init(_ initialValue: DrawerValue = .Closed) {
        currentValue = initialValue
    }

    var isOpen: Bool { currentValue == .Open }
    var isClosed: Bool { currentValue == .Closed }

    // Compose suspends until the drawer has moved; here the value changes at once (a Kotlin `launch { drawerState.close() }` needs no await)
    func open() { currentValue = .Open }
    func close() { currentValue = .Closed }
}

func rememberDrawerState(_ initialValue: DrawerValue) -> DrawerState {
    DrawerState(initialValue)
}

/// A modal navigation drawer (`ModalNavigationDrawer(drawerContent = { }, drawerState = s) { content }`): the content, with the drawer sliding in from the leading edge over a scrim while `s` is open;
/// a tap on the scrim closes it. `gesturesEnabled` (a swipe from the edge to open it) is kept, not read.
struct ModalNavigationDrawer<Drawer: View, Content: View>: View {
    @ObservedObject var drawerState: DrawerState
    let gesturesEnabled: Bool
    let drawerContent: () -> Drawer
    let content: () -> Content

    init(drawerContent: @escaping () -> Drawer, drawerState: DrawerState, gesturesEnabled: Bool = true, @ViewBuilder content: @escaping () -> Content) {
        self.drawerContent = drawerContent
        self._drawerState = ObservedObject(wrappedValue: drawerState)
        self.gesturesEnabled = gesturesEnabled
        self.content = content
    }

    /// The order a call is written in when the arguments are named (`drawerState = s, drawerContent = { }`).
    init(drawerState: DrawerState, gesturesEnabled: Bool = true, drawerContent: @escaping () -> Drawer, @ViewBuilder content: @escaping () -> Content) {
        self.drawerContent = drawerContent
        self._drawerState = ObservedObject(wrappedValue: drawerState)
        self.gesturesEnabled = gesturesEnabled
        self.content = content
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            content()
            if drawerState.isOpen {
                Color.black.opacity(0.32)
                    .ignoresSafeArea()
                    .onTapGesture { drawerState.close() }
                drawerContent()
                    .frame(maxWidth: 360, maxHeight: .infinity, alignment: .topLeading)
                    .background(Color(white: 0.97))
                    .transition(.move(edge: .leading))
            }
        }
        .animation(.default, value: drawerState.isOpen)
    }
}

/// A top app bar's collapse offsets (`rememberTopAppBarState()`).
final class TopAppBarState: ObservableObject {
    @Published var heightOffset: CGFloat = 0
    @Published var contentOffset: CGFloat = 0
    init() {}
}

func rememberTopAppBarState() -> TopAppBarState {
    TopAppBarState()
}

/// How a top app bar reacts to scrolling (`TopAppBarDefaults.pinnedScrollBehavior(state)`): kept as the app's value; SwiftUI's navigation bar collapses on its own.
final class TopAppBarScrollBehavior {
    let state: TopAppBarState
    init(state: TopAppBarState) { self.state = state }
}

enum TopAppBarDefaults {
    static func pinnedScrollBehavior(_ state: TopAppBarState = TopAppBarState()) -> TopAppBarScrollBehavior { TopAppBarScrollBehavior(state: state) }
    static func enterAlwaysScrollBehavior(_ state: TopAppBarState = TopAppBarState()) -> TopAppBarScrollBehavior { TopAppBarScrollBehavior(state: state) }
    static func exitUntilCollapsedScrollBehavior(_ state: TopAppBarState = TopAppBarState()) -> TopAppBarScrollBehavior { TopAppBarScrollBehavior(state: state) }
}

/// How a snackbar went away (Compose's spelling of the cases).
enum SnackbarResult: Hashable {
    case Dismissed
    case ActionPerformed
}

/// The message a snackbar host shows (`snackbarHostState.showSnackbar(message, actionLabel)`), one at a time; `showSnackbar` returns when it goes away.

final class SnackbarHostState: ObservableObject {
    final class Shown: Identifiable {
        // declined (no iOS form): `String`
        // let message: String
        // declined (no iOS form): `String`
        // let actionLabel: String?
        private var resume: ((SnackbarResult) -> Void)?

        // declined (no iOS form): `String`
        // init(message: String, actionLabel: String?, resume: @escaping (SnackbarResult) -> Void) {
        // self.message = message
        // self.actionLabel = actionLabel
        // self.resume = resume
        // }

        /// Ends the message once (a tap on the action, or the timeout, whichever is first).
        func finish(_ result: SnackbarResult) {
            let resume = self.resume
            self.resume = nil
            resume?(result)
        }
    }

    @Published private(set) var current: Shown?

    init() {}

    /// Compose's named form (`showSnackbar(message = m, actionLabel = a)`).
    @discardableResult
    // declined (no iOS form): `String`
    // func showSnackbar(message: String, actionLabel: String? = nil) async -> SnackbarResult {
    // await showSnackbar(message, actionLabel: actionLabel)
    // }

    @discardableResult
    // declined (no iOS form): `String`
    // func showSnackbar(_ message: String, actionLabel: String? = nil) async -> SnackbarResult {
    // current?.finish(.Dismissed)
    // return await withCheckedContinuation { continuation in
    // var made: Shown?
    // made = Shown(message: message, actionLabel: actionLabel) { [weak self] result in
    // if let self, self.current === made { self.current = nil }
    // continuation.resume(returning: result)
    // }
    // current = made
    // }
    // }
}

/// Where the snackbars of a `SnackbarHostState` show (`SnackbarHost(hostState)`): a bar at the bottom with the message and its action, gone after four seconds.
struct SnackbarHost: View {
    @ObservedObject var hostState: SnackbarHostState

    init(hostState: SnackbarHostState) {
        self._hostState = ObservedObject(wrappedValue: hostState)
    }

    var body: some View {
        if let shown = hostState.current {
            HStack(spacing: 12) {
                Text(shown.message)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                if let label = shown.actionLabel {
                    Button(label) { shown.finish(.ActionPerformed) }
                        .foregroundColor(Color.accentColor)
                }
            }
            .padding(14)
            .background(RoundedRectangle(cornerRadius: 4).fill(Color(white: 0.2)))
            .padding(12)
            .transition(.move(edge: .bottom).combined(with: .opacity))
            .task(id: ObjectIdentifier(shown)) {
                try? await Task.sleep(nanoseconds: 4_000_000_000)
                shown.finish(.Dismissed)
            }
        }
    }
}
