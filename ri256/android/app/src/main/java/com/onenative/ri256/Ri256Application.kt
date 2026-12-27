// onenative:generated-runtime
package com.onenative.ri256

import android.app.Application
import com.onenative.ri256.support.AppStorage

class Ri256Application : Application() {
    override fun onCreate() {
        super.onCreate()
        AppStorage.init(this)
    }
}