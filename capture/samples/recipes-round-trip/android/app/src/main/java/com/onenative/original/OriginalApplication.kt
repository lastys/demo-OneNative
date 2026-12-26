package com.onenative.original

import com.onenative.original.screens.OneNativeAppContext
import android.app.Application

class OriginalApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
    }
}
