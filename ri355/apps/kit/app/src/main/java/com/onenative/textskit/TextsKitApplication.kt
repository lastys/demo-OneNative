// onenative:generated-runtime
package com.onenative.textskit

import com.onenative.textskit.screens.OneNativeAppContext
import android.app.Application
import com.onenative.textskit.screens.AppDelegate
import com.onenative.textskit.support.AppStorage

class TextsKitApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        AppDelegate.launched.didFinishLaunching()
    }
}