package com.onenative.jetlagged

import com.onenative.jetlagged.screens.OneNativeAppContext
import android.app.Application

class JetLaggedApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
    }
}
