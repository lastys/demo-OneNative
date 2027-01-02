// onenative:generated-runtime
package com.onenative.formatskit

import com.onenative.formatskit.screens.OneNativeAppContext
import android.app.Application
import com.onenative.formatskit.screens.AppDelegate
import com.onenative.formatskit.support.AppStorage

class FormatsKitApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        AppDelegate.launched.didFinishLaunching()
    }
}