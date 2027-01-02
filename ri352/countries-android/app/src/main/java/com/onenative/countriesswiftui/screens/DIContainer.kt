package com.onenative.countriesswiftui.screens

data class DIContainer(val appState: Store<AppState>, val interactors: DIContainer_Interactors) {
    constructor(appState: AppState, interactors: DIContainer_Interactors) : this(appState = Store<AppState>(appState), interactors = interactors)
}

data class DIContainer_WebRepositories(val images: ImagesWebRepository, val countries: CountriesWebRepository, val pushToken: PushTokenWebRepository)
data class DIContainer_DBRepositories(val countries: CountriesDBRepository)
data class DIContainer_Interactors(val images: ImagesInteractor, val countries: CountriesInteractor, val userPermissions: UserPermissionsInteractor) {
    companion object {
        val stub: DIContainer_Interactors
            get() {
                return DIContainer_Interactors(images = StubImagesInteractor(),
                countries = StubCountriesInteractor(),
                userPermissions = StubUserPermissionsInteractor())
            }
    }
}

