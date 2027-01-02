package com.onenative.countriesswiftui.screens

data class AppEnvironment(val isRunningTests: Boolean, val diContainer: DIContainer, val modelContainer: AppDatabase, val systemEventsHandler: SystemEventsHandler) {
    companion object {
    }
}

fun AppEnvironment.Companion.bootstrap(): AppEnvironment {
    val appState = Store<AppState>(AppState())
    /*
     To see the deep linking in action:

     1. Launch the app in iOS 13.4 simulator (or newer)
     2. Subscribe on Push Notifications with "Allow Push" button
     3. Minimize the app
     4. (Drag and drop) "push_with_deeplink.apns" into the Simulator window
     5. Tap on the push notification

     Alternatively, just copy the code below before the "return" and launch:

        DispatchQueue.main.async {
            deepLinksHandler.open(deepLink: .showCountryFlag(alpha3Code: "AFG"))
        }
    */
    val session = configuredURLSession()
    val webRepositories = configuredWebRepositories(session = session)
    val modelContainer = configuredModelContainer()
    val dbRepositories = configuredDBRepositories(modelContainer = modelContainer)
    val interactors = configuredInteractors(appState = appState, webRepositories = webRepositories, dbRepositories = dbRepositories)
    val diContainer = DIContainer(appState = appState, interactors = interactors)
    val deepLinksHandler = RealDeepLinksHandler(container = diContainer)
    val pushNotificationsHandler = RealPushNotificationsHandler(deepLinksHandler = deepLinksHandler)
    val systemEventsHandler = RealSystemEventsHandler(
        container = diContainer,
        deepLinksHandler = deepLinksHandler,
        pushNotificationsHandler = pushNotificationsHandler,
        pushTokenWebRepository = webRepositories.pushToken)
    return AppEnvironment(
        isRunningTests = ProcessInfo.processInfo.isRunningTests,
        diContainer = diContainer,
        modelContainer = modelContainer,
        systemEventsHandler = systemEventsHandler)
}
fun AppEnvironment.Companion.configuredURLSession(): URLSession {
    val configuration = URLSessionConfiguration.default
    configuration.timeoutIntervalForRequest = 60.0
    configuration.timeoutIntervalForResource = 120.0
    configuration.waitsForConnectivity = true
    configuration.httpMaximumConnectionsPerHost = 5
    configuration.requestCachePolicy = URLRequestCachePolicy.returnCacheDataElseLoad
    configuration.urlCache = URLCache.shared
    return URLSession(configuration = configuration)
}
fun AppEnvironment.Companion.configuredWebRepositories(session: URLSession): DIContainer_WebRepositories {
    val images = RealImagesWebRepository(session = session)
    val countries = RealCountriesWebRepository(session = session)
    val pushToken = RealPushTokenWebRepository(session = session)
    return DIContainer_WebRepositories(images = images,
                 countries = countries,
                 pushToken = pushToken)
}
fun AppEnvironment.Companion.configuredDBRepositories(modelContainer: AppDatabase): DIContainer_DBRepositories {
    val mainDBRepository = MainDBRepository(modelContainer = modelContainer)
    return DIContainer_DBRepositories(countries = mainDBRepository)
}
fun AppEnvironment.Companion.configuredModelContainer(): AppDatabase {
    try {
        return AppDatabase.appModelContainer()
    } catch (error: Exception) {
        // Log the error
        return AppDatabase.stub
    }
}
fun AppEnvironment.Companion.configuredInteractors(appState: Store<AppState>, webRepositories: DIContainer_WebRepositories, dbRepositories: DIContainer_DBRepositories): DIContainer_Interactors {
    val images = RealImagesInteractor(webRepository = webRepositories.images)
    val countries = RealCountriesInteractor(
        webRepository = webRepositories.countries,
        dbRepository = dbRepositories.countries)
    val userPermissions = RealUserPermissionsInteractor(
        appState = appState, openAppSettings = {
            swiftUrl(UIApplication.openSettingsURLString)?.let {
                UIApplication.shared.open(it, options = emptyMap(), completionHandler = null)
            }
        })
    return DIContainer_Interactors(images = images,
                 countries = countries,
                 userPermissions = userPermissions)
}

