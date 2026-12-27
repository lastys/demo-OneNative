// onenative:generated-runtime
package com.onenative.ri319

import android.app.Application
import com.onenative.ri319.support.AppStorage

class Ri319Application : Application() {
    override fun onCreate() {
        super.onCreate()
        AppStorage.init(this)
    }
}