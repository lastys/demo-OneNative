package com.onenative.countriesswiftui.screens

import kotlinx.coroutines.launch
enum class Permission {
    pushNotifications
}

enum class Permission_Status {
    unknown,
    notRequested,
    granted,
    denied
}

interface UserPermissionsInteractor {
    fun resolveStatus(permission: Permission)
    fun request(permission: Permission)
}

interface SystemNotificationsSettings {
    val authorizationStatus: UNAuthorizationStatus
}

interface SystemNotificationsCenter {
    suspend fun currentSettings(): SystemNotificationsSettings
    suspend fun requestAuthorization(options: UNAuthorizationOptions): Boolean
}

class RealUserPermissionsInteractor(val appState: Store<AppState>, val notificationCenter: SystemNotificationsCenter = UNUserNotificationCenter.current(), val openAppSettings: () -> Unit) : UserPermissionsInteractor {
    override fun resolveStatus(permission: Permission) {
        val keyPath = AppState.permissionKeyPath(permission)
                val currentStatus = appState[keyPath]
                if (!(currentStatus == Permission_Status.unknown)) { return }
                val appState = appState
        when (permission) {
            Permission.pushNotifications -> {
                kotlinx.coroutines.CoroutineScope(kotlinx.coroutines.Dispatchers.Main).launch {
                appState[keyPath] = pushNotificationsPermissionStatus()
                }
            }
        }
    }
    override fun request(permission: Permission) {
        val keyPath = AppState.permissionKeyPath(permission)
                val currentStatus = appState[keyPath]
                if (!(currentStatus != Permission_Status.denied)) { openAppSettings()
                    return }
        when (permission) {
            Permission.pushNotifications -> {
                kotlinx.coroutines.CoroutineScope(kotlinx.coroutines.Dispatchers.Default).launch {
                requestPushNotificationsPermission()
                }
            }
        }
    }
}

val UNAuthorizationStatus.map: Permission_Status
    get() {
        return when (this) {
            UNAuthorizationStatus.denied -> Permission_Status.denied
            UNAuthorizationStatus.authorized -> Permission_Status.granted
            UNAuthorizationStatus.notDetermined, UNAuthorizationStatus.provisional, UNAuthorizationStatus.ephemeral -> Permission_Status.notRequested
            else -> Permission_Status.notRequested
        }
    }

suspend fun RealUserPermissionsInteractor.pushNotificationsPermissionStatus(): Permission_Status {
    return notificationCenter
    .currentSettings()
    .authorizationStatus.map
}
suspend fun RealUserPermissionsInteractor.requestPushNotificationsPermission() {
    val center = notificationCenter
            val isGranted = (runCatching({ center.requestAuthorization(options = UNAuthorizationOptions(UNAuthorizationOptions.alert, UNAuthorizationOptions.sound)) }).getOrNull()) ?: false
    appState[WritableKeyPath({ it.permissions.push }, { root, value -> root.copy(permissions = root.permissions.copy(push = value)) })] = if (isGranted) Permission_Status.granted else Permission_Status.denied
}

class StubUserPermissionsInteractor : UserPermissionsInteractor {
    override fun resolveStatus(permission: Permission) {

    }
    override fun request(permission: Permission) {

    }
}

