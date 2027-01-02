package com.onenative.countriesswiftui.screens

data class AppState(val routing: AppState_ViewRouting = AppState_ViewRouting(), val system: AppState_System = AppState_System(), val permissions: AppState_Permissions = AppState_Permissions()) {
    override fun equals(other: Any?): Boolean = other is AppState && routing == other.routing && system == other.system && permissions == other.permissions
    override fun hashCode(): Int = java.util.Objects.hash(routing, system, permissions)
    companion object {
    }
}

data class AppState_ViewRouting(val countriesList: CountriesList_Routing = CountriesList_Routing(), val countryDetails: CountryDetails_Routing = CountryDetails_Routing())

data class AppState_System(val isActive: Boolean = false, val keyboardHeight: Float = 0.0f)

fun AppState.Companion.permissionKeyPath(permission: Permission): WritableKeyPath<AppState, Permission_Status> {
    val pathToPermissions = WritableKeyPath({ it: AppState -> it.permissions }, { root, value -> root.copy(permissions = value) })
    return when (permission) {
        Permission.pushNotifications -> pathToPermissions.appending(path = WritableKeyPath({ it.push }, { root, value -> root.copy(push = value) }))
    }
}
data class AppState_Permissions(val push: Permission_Status = Permission_Status.unknown)

