// onenative:generated-runtime
package com.onenative.ri346

import com.onenative.ri346.screens.OneNativeAppContext
import android.app.Application
import com.onenative.ri346.screens.AppDelegate
import com.onenative.ri346.support.AppStorage

class Ri346Application : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        AppDelegate.launched.didFinishLaunching()
    }
}