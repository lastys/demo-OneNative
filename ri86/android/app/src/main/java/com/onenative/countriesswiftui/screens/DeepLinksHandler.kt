package com.onenative.countriesswiftui.screens

import kotlinx.coroutines.launch
sealed class DeepLink {
    data class showCountryFlag(val alpha3Code: String) : DeepLink()

    companion object {
        operator fun invoke(url: android.net.Uri): DeepLink? {
            val components = URLComponents(url = url, resolvingAgainstBaseURL = true) ?: return null
            if (!(components.host == "www.example.com")) { return null }
            val query = components.queryItems ?: return null
                    (query.firstOrNull { it.name == "alpha3code" })?.let { item ->
                    item.value?.let { alpha3Code ->
                        return DeepLink.showCountryFlag(alpha3Code = alpha3Code)
                    
                    }
                    }
                    return null
        }
    }
}

interface DeepLinksHandler {
    fun open(deepLink: DeepLink)
}

data class RealDeepLinksHandler(val container: DIContainer) : DeepLinksHandler {
    override fun open(deepLink: DeepLink) {
        when (deepLink) {
            is DeepLink.showCountryFlag -> {
                val alpha3Code = (deepLink as DeepLink.showCountryFlag).alpha3Code
                val routeToDestination = {
                this@RealDeepLinksHandler.container.appState.bulkUpdate {
                var state = it
                state = state.copy(routing = state.routing.copy(countriesList = state.routing.countriesList.copy(countryCode = alpha3Code)))
                state = state.copy(routing = state.routing.copy(countryDetails = state.routing.countryDetails.copy(detailsSheet = true)))
                state
                }
                }
                /*
                SwiftUI is unable to perform complex navigation involving
                simultaneous dismissal or older screens and presenting new ones.
                A work around is to perform the navigation in two steps:
                */
                val defaultRouting = AppState_ViewRouting()
                if (container.appState.value.routing != defaultRouting) {
                this@RealDeepLinksHandler.container.appState[WritableKeyPath({ it.routing }, { root, value -> root.copy(routing = value) })] = defaultRouting
                val delay = (if (ProcessInfo.processInfo.isRunningTests) 0.0 else 1.5)
                kotlinx.coroutines.CoroutineScope(kotlinx.coroutines.Dispatchers.Main).launch {
                kotlinx.coroutines.delay((delay * 1000).toLong())
                routeToDestination()
                }
                } else {
                routeToDestination()
                }
            }
        }
    }
}

