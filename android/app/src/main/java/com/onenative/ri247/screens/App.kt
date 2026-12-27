package com.onenative.ri247.screens

class Ri247AppDelegate : UNUserNotificationCenterDelegate {
    override suspend fun userNotificationCenter(center: UNUserNotificationCenter, didReceive: UNNotificationResponse) {
        println(didReceive.notification.request.content.userInfo)
    }
    companion object {
        val shared: Ri247AppDelegate = Ri247AppDelegate()
    }
}

class Ri247Feed {
    var items: List<String> = emptyList()
    suspend fun reload() {
        items = listOf("a")
    }
    companion object {
        val shared = Ri247Feed()
        fun schedule() {
            val request = BGAppRefreshTaskRequest("ri247.refresh")
            request.earliestBeginDate = java.util.Date(System.currentTimeMillis() + (900 * 1000.0).toLong())
            runCatching { BGTaskScheduler.shared.submit(request) }.getOrNull()
        }
    }
}

