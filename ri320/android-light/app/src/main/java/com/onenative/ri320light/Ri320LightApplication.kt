// onenative:generated-runtime
package com.onenative.ri320light

import com.onenative.ri320light.screens.OneNativeAppContext
import android.app.Application
import com.onenative.ri320light.screens.AppDelegate
import com.onenative.ri320light.screens.SceneDelegate
import com.onenative.ri320light.support.AppStorage

class Ri320LightApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        AppDelegate.launched.didFinishLaunching()
        SceneDelegate.launched.didFinishLaunching()
    }
}