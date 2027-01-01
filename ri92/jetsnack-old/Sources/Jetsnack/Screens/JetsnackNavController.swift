import SwiftUI

/// Translated by OneNative from the Kotlin class `JetsnackNavController` (app/src/main/java/com/example/jetsnack/ui/navigation/JetsnackNavController.kt): it owns the NavigationStack's path, as the NavController did on Android.
final class JetsnackNavController: ObservableObject {
    @Published var path = NavigationPath()

    func upPress() {
        path.removeLast()
    }

    func navigateToBottomBarRoute(_ route: String) {
        // Kotlin:
        // if (route != navController.currentDestination?.route) {
        // navController.navigate(route) {
        // launchSingleTop = true
        // restoreState = true
        // // Pop up backstack to the first destination and save state. This makes going back
        // // to the start destination when pressing back in any other bottom tab.
        // popUpTo(findStartDestination(navController.graph).id) {
        // saveState = true
        // }
        // }
        // }
        fatalError("TODO: port navigateToBottomBarRoute from Kotlin")
    }

    func navigateToSnackDetail(_ snackId: Int64, _ origin: String, _ from: NavBackStackEntry) {
        // Kotlin:
        // // In order to discard duplicated navigation events, we check the Lifecycle
        // if (from.lifecycleIsResumed()) {
        // navController.navigate("${MainDestinations.SNACK_DETAIL_ROUTE}/$snackId?origin=$origin")
        // }
        fatalError("TODO: port navigateToSnackDetail from Kotlin")
    }
}
