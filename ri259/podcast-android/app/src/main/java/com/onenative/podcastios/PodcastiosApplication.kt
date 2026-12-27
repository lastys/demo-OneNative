// onenative:generated-runtime
package com.onenative.podcastios

import com.onenative.podcastios.screens.OneNativeAppContext
import android.app.Application
import com.onenative.podcastios.screens.AppDelegate
import com.onenative.podcastios.support.AppStorage

class PodcastiosApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
        AppStorage.init(this)
        AppDelegate.launched.didFinishLaunching()
    }
}