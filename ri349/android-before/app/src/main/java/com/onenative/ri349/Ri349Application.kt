// onenative:generated-runtime
package com.onenative.ri349

import android.app.Application
import com.onenative.ri349.support.AppStorage

class Ri349Application : Application() {
    override fun onCreate() {
        super.onCreate()
        AppStorage.init(this)
    }
}