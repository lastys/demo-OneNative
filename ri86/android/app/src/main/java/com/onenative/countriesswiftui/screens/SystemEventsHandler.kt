package com.onenative.countriesswiftui.screens

import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.filter
import kotlinx.coroutines.flow.take
interface SystemEventsHandler {
    fun sceneOpenURLContexts(urlContexts: Set<UIOpenURLContext>)
    fun sceneDidBecomeActive()
    fun sceneWillResignActive()
    fun handlePushRegistration(result: Result<ByteArray>)
    suspend fun appDidReceiveRemoteNotification(payload: Map<AnyHashable, Any>): UIBackgroundFetchResult
}

data class RealSystemEventsHandler(val container: DIContainer, val deepLinksHandler: DeepLinksHandler, val pushNotificationsHandler: PushNotificationsHandler, val pushTokenWebRepository: PushTokenWebRepository) : SystemEventsHandler {
    val cancelBag = CancelBag()
    init {
        installKeyboardHeightObserver()
        installPushNotificationsSubscriberOnLaunch()
    }
    fun installKeyboardHeightObserver() {
        val appState = container.appState
        NotificationCenter.default.keyboardHeightPublisher
            .sink { height ->
                appState[WritableKeyPath({ it.system.keyboardHeight }, { root, value -> root.copy(system = root.system.copy(keyboardHeight = value)) })] = height
            }
            .store(cancelBag)
    }
    fun installPushNotificationsSubscriberOnLaunch() {
        var permissions = container.interactors.userPermissions
        container.appState
            .updates(AppState.permissionKeyPath(Permission.pushNotifications))
            .filter { it != Permission_Status.unknown }.take(1)
            .sink { status ->
                if (status == Permission_Status.granted) {
                    // If the permission was granted on previous launch
                    // requesting the push token again:
                    permissions?.request(permission = Permission.pushNotifications)
                }
            }
            .store(cancelBag)
    }
    override fun sceneOpenURLContexts(urlContexts: Set<UIOpenURLContext>) {
        val url = urlContexts.firstOrNull()?.url ?: return
        handle(url = url)
    }
    fun handle(url: android.net.Uri) {
        val deepLink = DeepLink(url = url) ?: return
        deepLinksHandler.open(deepLink = deepLink)
    }
    override fun sceneDidBecomeActive() {
        container.appState[WritableKeyPath({ it.system.isActive }, { root, value -> root.copy(system = root.system.copy(isActive = value)) })] = true
        container.interactors.userPermissions.resolveStatus(Permission.pushNotifications)
    }
    override fun sceneWillResignActive() {
        container.appState[WritableKeyPath({ it.system.isActive }, { root, value -> root.copy(system = root.system.copy(isActive = value)) })] = false
    }
    override fun handlePushRegistration(result: Result<ByteArray>) {

    }
    override suspend fun appDidReceiveRemoteNotification(payload: Map<AnyHashable, Any>): UIBackgroundFetchResult {
        return UIBackgroundFetchResult.noData
    }
}

val NotificationCenter.keyboardHeightPublisher: kotlinx.coroutines.flow.Flow<Float>
    get() {
        val willShow = publisher(UIApplication.keyboardWillShowNotification)
            .map { it.keyboardHeight }
        val willHide = publisher(UIApplication.keyboardWillHideNotification)
            .map { _ -> 0.toFloat() }
        return kotlinx.coroutines.flow.merge(willShow, willHide)
    }

val Notification.keyboardHeight: Float
    get() = (userInfo?.get(UIResponder.keyboardFrameEndUserInfoKey) as? NSValue)?.cgRectValue?.height ?: 0.toFloat()

