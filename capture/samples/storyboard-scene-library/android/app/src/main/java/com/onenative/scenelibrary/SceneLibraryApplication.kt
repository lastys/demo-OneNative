// onenative:generated-runtime
package com.onenative.scenelibrary

import android.app.Application
import com.onenative.scenelibrary.support.AppStorage

class SceneLibraryApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        AppStorage.init(this)
    }
}