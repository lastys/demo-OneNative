// onenative:generated-runtime
package com.onenative.ri325

import com.onenative.ri325.screens.OneNativeAppContext
import android.app.Application
import com.onenative.ri325.screens.Ri325AppDelegate
import com.onenative.ri325.support.AppStorage

class Ri325Application : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        Ri325AppDelegate.launched.didFinishLaunching()
    }
}