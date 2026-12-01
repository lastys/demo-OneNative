import Foundation

final class NavigationState: Hashable {
    static func == (lhs: NavigationState, rhs: NavigationState) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var primaryTopLevelKey: NavKey
    var topLevelKeys: Set<NavKey>
    var backStacks: [NavKey: NavBackStack<NavKey>]
    private let _topLevelKey: MutableState<NavKey>
    var topLevelKey: NavKey {
        get { _topLevelKey.value }
        set { _topLevelKey.value = newValue }
    }

    init(primaryTopLevelKey: NavKey, topLevelKey: MutableState<NavKey>, topLevelKeys: Set<NavKey>, backStacks: [NavKey: NavBackStack<NavKey>]) {
        self.primaryTopLevelKey = primaryTopLevelKey
        self.topLevelKeys = topLevelKeys
        self.backStacks = backStacks
        self._topLevelKey = topLevelKey
    }

    init(_ primaryTopLevelKey: NavKey, _ topLevelKey: MutableState<NavKey>, _ topLevelKeys: Set<NavKey>, _ backStacks: [NavKey: NavBackStack<NavKey>]) {
        self.primaryTopLevelKey = primaryTopLevelKey
        self.topLevelKeys = topLevelKeys
        self.backStacks = backStacks
        self._topLevelKey = topLevelKey
    }

    // from NavigationState.currentTopLevelKeys
    var currentTopLevelKeys: [NavKey] {
        topLevelKey == primaryTopLevelKey ? [primaryTopLevelKey] : [primaryTopLevelKey, topLevelKey]
    }

    // from NavigationState.toDecoratedEntries
    func toDecoratedEntries(_ entryProvider: (NavKey) -> NavEntry<NavKey>, _ entryDecorators: [NavEntryDecorator<NavKey>] = [rememberSaveableStateHolderNavEntryDecorator()]) -> [NavEntry<NavKey>] {
        let decoratedEntries = backStacks.mapValues { stack in
                    rememberDecoratedNavEntries(
                        backStack: stack,
                        entryDecorators: entryDecorators,
                        entryProvider: entryProvider,
                    )
                }
        return currentTopLevelKeys
        .flatMap { decoratedEntries[$0] ?? [] }
    }
}

// from global.rememberNavigationState
func rememberNavigationState(_ primaryTopLevelKey: NavKey, _ topLevelKeys: Set<NavKey>, _ initialBackStack: [NavKey]) -> NavigationState {
    let initialTopLevelKey = initialBackStack.first!
    let topLevelKey = mutableStateOf(initialTopLevelKey)
    var backStacks = [NavKey: NavBackStack<NavKey>]()
    topLevelKeys.forEach { key in
            let backStack = key == initialTopLevelKey ? initialBackStack : [key]
            backStacks[key] = rememberNavBackStack(backStack)
        }
    return NavigationState(primaryTopLevelKey, topLevelKey, topLevelKeys, backStacks)
}

