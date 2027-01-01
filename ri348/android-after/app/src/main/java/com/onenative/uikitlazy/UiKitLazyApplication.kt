// onenative:generated-runtime
package com.onenative.uikitlazy

import com.onenative.uikitlazy.screens.OneNativeAppContext
import android.app.Application
import com.onenative.uikitlazy.screens.AppDelegate
import com.onenative.uikitlazy.support.AppStorage

class UiKitLazyApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        AppDelegate.launched.didFinishLaunching()
    }
}