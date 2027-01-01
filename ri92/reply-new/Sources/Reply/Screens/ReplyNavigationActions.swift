import SwiftUI

/// Translated by OneNative from the Kotlin class `ReplyNavigationActions` (app/src/main/java/com/example/reply/ui/navigation/ReplyNavigationActions.kt): it owns the NavigationStack's path, as the NavController did on Android.
final class ReplyNavigationActions: ObservableObject {
    @Published var path = NavigationPath()

    func navigateTo(_ destination: ReplyTopLevelDestination) {
        // Kotlin:
        // navController.navigate(destination.route) {
        // // Pop up to the start destination of the graph to
        // // avoid building up a large stack of destinations
        // // on the back stack as users select items
        // popUpTo(navController.graph.findStartDestination().id) {
        // saveState = true
        // }
        // // Avoid multiple copies of the same destination when
        // // reselecting the same item
        // launchSingleTop = true
        // // Restore state when reselecting a previously selected item
        // restoreState = true
        // }
        fatalError("TODO: port navigateTo from Kotlin")
    }
}
