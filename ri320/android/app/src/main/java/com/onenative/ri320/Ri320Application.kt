// onenative:generated-runtime
package com.onenative.ri320

import com.onenative.ri320.screens.OneNativeAppContext
import android.app.Application
import com.onenative.ri320.screens.AppDelegate
import com.onenative.ri320.screens.SceneDelegate
import com.onenative.ri320.support.AppStorage

class Ri320Application : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        AppDelegate.launched.didFinishLaunching()
        SceneDelegate.launched.didFinishLaunching()
    }
}