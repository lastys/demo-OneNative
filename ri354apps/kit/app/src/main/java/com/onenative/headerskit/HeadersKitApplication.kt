// onenative:generated-runtime
package com.onenative.headerskit

import com.onenative.headerskit.screens.OneNativeAppContext
import android.app.Application
import com.onenative.headerskit.screens.AppDelegate
import com.onenative.headerskit.support.AppStorage

class HeadersKitApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        AppDelegate.launched.didFinishLaunching()
    }
}