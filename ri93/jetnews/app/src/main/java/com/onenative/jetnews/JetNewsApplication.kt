package com.onenative.jetnews

import com.onenative.jetnews.screens.OneNativeAppContext
import android.app.Application

class JetNewsApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
    }
}
