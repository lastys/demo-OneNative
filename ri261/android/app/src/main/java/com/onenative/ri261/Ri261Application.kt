// onenative:generated-runtime
package com.onenative.ri261

import com.onenative.ri261.screens.OneNativeAppContext
import android.app.Application
import com.onenative.ri261.screens.Ri261AppDelegate
import com.onenative.ri261.support.AppStorage

class Ri261Application : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        Ri261AppDelegate.launched.didFinishLaunching()
    }
}