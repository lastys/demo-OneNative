import Foundation

final class Navigator: Hashable {
    static func == (lhs: Navigator, rhs: Navigator) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var state: NavigationState

    init(state: NavigationState) {
        self.state = state
    }

    init(_ state: NavigationState) {
        self.state = state
    }

    // from Navigator.currentStack
    var currentStack: NavBackStack<NavKey> {
        state.backStacks[state.topLevelKey] ?? { fatalError("Stack for \(state.topLevelKey) not found") }()
    }

    // from Navigator.currentKey
    var currentKey: NavKey {
        currentStack.last!
    }

    // from Navigator.navigate
    func navigate(_ navKey: NavKey, _ popUpTo: PopUpTo? = nil) {
        if (state.topLevelKeys.contains(navKey)) {
            state.topLevelKey = navKey
        }
        if (currentKey == navKey && popUpTo == nil) {
            return
        }
        if (popUpTo != nil) {
            let index = currentStack.lastIndex(where: { $0 == popUpTo!.navKey }) ?? -1
            if (index != -1) {
                let fromIndex = popUpTo!.inclusive ? index : index + 1
                if (fromIndex < currentStack.count) {
                    currentStack.removeSubrange(fromIndex..<currentStack.count)
                }
            }
        }
        if (!state.topLevelKeys.contains(navKey) && currentKey != navKey) {
            currentStack.append(navKey)
        }
    }

    // from Navigator.goUp
    func goUp() {
        if (currentKey == state.topLevelKey) {
            state.topLevelKey = state.primaryTopLevelKey
        } else {
            currentStack.removeLastOrNull()
        }
    }
}

