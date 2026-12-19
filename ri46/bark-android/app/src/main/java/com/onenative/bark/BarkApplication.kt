// onenative:generated-runtime
package com.onenative.bark

import android.app.Application
import com.onenative.bark.support.AppStorage

class BarkApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        AppStorage.init(this)
    }
}