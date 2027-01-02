import Foundation

struct RealDeepLinksHandler {
    let container: DIContainer

    // from RealDeepLinksHandler.open
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses coroutines. Original Kotlin:
    // when (deepLink) {
    //             is DeepLink.showCountryFlag -> {
    //                 val alpha3Code = (deepLink as DeepLink.showCountryFlag).alpha3Code
    //                 val routeToDestination = {
    //                 this@RealDeepLinksHandler.container.appState.bulkUpdate {
    //                 var state = it
    //                 state = state.copy(routing = state.routing.copy(countriesList = state.routing.countriesList.copy(countryCode = alpha3Code)))
    //                 state = state.copy(routing = state.routing.copy(countryDetails = state.routing.countryDetails.copy(detailsSheet = true)))
    //                 state
    //                 }
    //                 }
    // 
    // 
    // 
    // 
    // 
    //                 val defaultRouting = AppState_ViewRouting()
    //                 if (container.appState.value.routing != defaultRouting) {
    //                 this@RealDeepLinksHandler.container.appState[WritableKeyPath({ it.routing }, { root, value -> root.copy(routing = value) })] = defaultRouting
    //                 val delay = (if (ProcessInfo.processInfo.isRunningTests) 0.0 else 1.5)
    //                 kotlinx.coroutines.CoroutineScope(kotlinx.coroutines.Dispatchers.Main).launch {
    //                 kotlinx.coroutines.delay((delay * 1000).toLong())
    //                 routeToDestination()
    //                 }
    //                 } else {
    //                 routeToDestination()
    //                 }
    //             }
    //         }
    func open(deepLink: DeepLink) {
        fatalError("TODO: port from Kotlin")
    }
}

