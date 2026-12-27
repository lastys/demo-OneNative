package com.onenative.swiftuiforms

import com.onenative.swiftuiforms.screens.OneNativeAppContext
import android.app.Application

class SwiftUiFormsApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
    }
}
