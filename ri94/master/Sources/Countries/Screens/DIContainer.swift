import Foundation

struct DIContainer {
    let appState: Store<AppState>
    let interactors: DIContainer_Interactors
}

struct DIContainer_WebRepositories {
    let images: ImagesWebRepository
    let countries: CountriesWebRepository
    let pushToken: PushTokenWebRepository
}

struct DIContainer_DBRepositories {
    let countries: CountriesDBRepository
}

struct DIContainer_Interactors {
    let images: ImagesInteractor
    let countries: CountriesInteractor
    let userPermissions: UserPermissionsInteractor
}

