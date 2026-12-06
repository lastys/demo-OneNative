package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Client {
    var deviceToken = BehaviorRelay<String?>(value = null)
    init {
        
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — it uses `UIWindow`, which has no Android counterpart in this project. Original Kotlin as generated:
    // val window: UIWindow?
    // get() = UIApplication.shared.connectedScenes.mapNotNull { it as? UIWindowScene }.flatMapMerge { it.windows }.firstOrNull { it.isKeyWindow }
    val window: Any?
        get() = TODO("Port from Swift: window")
    val currentSnackbarController: BarkSnackbarController?
        get() = BarkSnackbarController.shared
    val currentTabBarController: StateRestoringTabBarContr?
        get() = StateRestoringTabBarContr.shared
    var currentTabPage: TabPage
        get() {
            val tabBarController = this.currentTabBarController ?: return TabPage.unknown
            return TabPage.values().firstOrNull { it.rawValue == tabBarController.selectedIndex } ?: TabPage.unknown
        }
        set(value) {
            val tabBarController = this.currentTabBarController ?: return
            tabBarController.currentSelectedIndex = value.rawValue
        }
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Suspend function 'suspend fun requestAuthorization(options: List<UNAuthorizationOptions> = ...): Boolean' should be called only from a coroutine or another suspend function. Original Kotlin as generated:
    // fun registerForRemoteNotifications() {
    // val center = UNUserNotificationCenter.current()
    // center.requestAuthorization(options = listOf(UNAuthorizationOptions.alert, UNAuthorizationOptions.sound, UNAuthorizationOptions.badge, UNAuthorizationOptions.criticalAlert))
    // }
    fun registerForRemoteNotifications() {
        TODO("Port from Swift: registerForRemoteNotifications")
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Suspend function 'suspend fun open(url: Any): Boolean' should be called only from a coroutine or another suspend function. Original Kotlin as generated:
    // fun openUrl(url: android.net.Uri) {
    // if (listOf("http", "https").contains(url.scheme?.lowercased() ?: "")) {
    // UIApplication.shared.open(url, options = mapOf(UIApplication.OpenExternalURLOptionsKey.universalLinksOnly to true)) { success ->
    // if (!success) {
    // UIApplication.shared.open(url, options = emptyMap(), completionHandler = null)
    // }
    // }
    // } else {
    // UIApplication.shared.open(url, options = emptyMap(), completionHandler = null)
    // }
    // }
    fun openUrl(url: android.net.Uri) {
        TODO("Port from Swift: openUrl")
    }
    companion object {
        val shared = Client()
    }
}

