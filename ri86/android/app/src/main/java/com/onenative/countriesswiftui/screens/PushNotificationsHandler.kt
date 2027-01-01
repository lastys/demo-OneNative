package com.onenative.countriesswiftui.screens

import kotlinx.coroutines.launch
interface PushNotificationsHandler {
}

class RealPushNotificationsHandler(val deepLinksHandler: DeepLinksHandler) : PushNotificationsHandler, UNUserNotificationCenterDelegate {
    init {
        UNUserNotificationCenter.current().delegate = this
    }
    override fun userNotificationCenter(center: UNUserNotificationCenter, willPresent: UNNotification, withCompletionHandler: (UNNotificationPresentationOptions) -> Unit) {
        withCompletionHandler(UNNotificationPresentationOptions(UNNotificationPresentationOptions.list, UNNotificationPresentationOptions.banner, UNNotificationPresentationOptions.sound))
    }
    override fun userNotificationCenter(center: UNUserNotificationCenter, didReceive: UNNotificationResponse, withCompletionHandler: () -> Unit) {
        val userInfo = didReceive.notification.request.content.userInfo
        handleNotification(userInfo = userInfo, completionHandler = withCompletionHandler)
    }
    fun handleNotification(userInfo: Map<AnyHashable, Any>, completionHandler: () -> Unit) {
        val payload = userInfo["aps"] as? Map<AnyHashable, Any> ?: run { completionHandler(); return }
        val countryCode = payload["country"] as? String ?: run { completionHandler(); return }
                kotlinx.coroutines.CoroutineScope(kotlinx.coroutines.Dispatchers.Main).launch {
                    deepLinksHandler.open(deepLink = DeepLink.showCountryFlag(alpha3Code = countryCode))
                    completionHandler()
                }
    }
}


