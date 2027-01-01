// onenative:generated-runtime
package com.onenative.ri347

import com.onenative.ri347.screens.OneNativeAppContext
import android.app.Application
import com.onenative.ri347.screens.AppDelegate
import com.onenative.ri347.screens.SceneDelegate
import com.onenative.ri347.support.AppStorage

class Ri347Application : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        AppDelegate.launched.didFinishLaunching()
        SceneDelegate.launched.didFinishLaunching()
    }
}