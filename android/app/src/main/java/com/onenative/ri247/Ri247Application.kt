package com.onenative.ri247

import com.onenative.ri247.screens.Ri247AppDelegate
import com.onenative.ri247.screens.UNUserNotificationCenter
import com.onenative.ri247.screens.OneNativeAppContext
import com.onenative.ri247.screens.registerSceneTasks
import android.app.Application

class Ri247Application : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        registerSceneTasks()
        // from Ri247AppDelegate.application(_:didFinishLaunchingWithOptions:)
        UNUserNotificationCenter.current().delegate = Ri247AppDelegate.shared
    }
}
