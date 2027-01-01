import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `CartViewModel` (app/src/main/java/com/example/jetsnack/ui/home/cart/CartViewModel.kt).
final class CartViewModel: ObservableObject {
    private var requestCount: Int = 0

    init() {
    }

    // TODO(OneNative): `shouldRandomlyFail` was not translated — a prefix increment. The Kotlin it came from:
    //   private fun shouldRandomlyFail(): Boolean = ++requestCount % 5 == 0
    private func shouldRandomlyFail() -> Bool {
        fatalError("TODO: port shouldRandomlyFail from Kotlin")
    }

    // TODO(OneNative): `increaseSnackCount` was not translated — the name `_orderLines` isn't a local, parameter or member of this ViewModel. The Kotlin it came from:
    //   fun increaseSnackCount(snackId: Long) {
    //           if (!shouldRandomlyFail()) {
    //               val currentCount = _orderLines.value.first { it.snack.id == snackId }.count
    //               updateSnackCount(snackId, currentCount + 1)
    //           } else {
    //               snackbarManager.showMessage(R.string.cart_increase_error)
    //           }
    //       }
    func increaseSnackCount(_ snackId: Int64) {
        fatalError("TODO: port increaseSnackCount from Kotlin")
    }

    // TODO(OneNative): `decreaseSnackCount` was not translated — the name `_orderLines` isn't a local, parameter or member of this ViewModel. The Kotlin it came from:
    //   fun decreaseSnackCount(snackId: Long) {
    //           if (!shouldRandomlyFail()) {
    //               val currentCount = _orderLines.value.first { it.snack.id == snackId }.count
    //               if (currentCount == 1) {
    //                   // remove snack from cart
    //                   removeSnack(snackId)
    //               } else {
    //                   // update quantity in cart
    //                   updateSnackCount(snackId, currentCount - 1)
    //               }
    //           } else {
    //               snackbarManager.showMessage(R.string.cart_decrease_error)
    //           }
    //       }
    func decreaseSnackCount(_ snackId: Int64) {
        fatalError("TODO: port decreaseSnackCount from Kotlin")
    }

    // TODO(OneNative): `removeSnack` was not translated — the name `_orderLines` isn't a local, parameter or member of this ViewModel. The Kotlin it came from:
    //   fun removeSnack(snackId: Long) {
    //           _orderLines.value = _orderLines.value.filter { it.snack.id != snackId }
    //       }
    func removeSnack(_ snackId: Int64) {
        fatalError("TODO: port removeSnack from Kotlin")
    }

    // TODO(OneNative): `updateSnackCount` was not translated — the name `_orderLines` isn't a local, parameter or member of this ViewModel. The Kotlin it came from:
    //   private fun updateSnackCount(snackId: Long, count: Int) {
    //           _orderLines.value = _orderLines.value.map {
    //               if (it.snack.id == snackId) {
    //                   it.copy(count = count)
    //               } else {
    //                   it
    //               }
    //           }
    //       }
    private func updateSnackCount(_ snackId: Int64, _ count: Int) {
        fatalError("TODO: port updateSnackCount from Kotlin")
    }

    // TODO(OneNative): `snackbarManager` was not translated — the type `SnackbarManager` isn't a primitive, collection or type declared in the project

    // TODO(OneNative): `snackRepository` was not translated — the type `SnackRepo` isn't a primitive, collection or type declared in the project

    // TODO(OneNative): `_orderLines` was not translated — the name `snackRepository` isn't a local, parameter or member of this ViewModel

    // TODO(OneNative): `orderLines` was not translated — a derived flow (`combine`, `map`, `stateIn`, …) or computed property isn't translated

    // TODO(OneNative): `provideFactory()` was not translated — a companion object function: the type `SnackbarManager` isn't a primitive, collection or type declared in the project
}

extension CartViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> CartViewModel {
        CartViewModel()
    }
}
