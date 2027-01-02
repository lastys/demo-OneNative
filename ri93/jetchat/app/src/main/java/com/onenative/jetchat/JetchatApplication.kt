package com.onenative.jetchat

import com.onenative.jetchat.screens.OneNativeAppContext
import android.app.Application

class JetchatApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
    }
}
