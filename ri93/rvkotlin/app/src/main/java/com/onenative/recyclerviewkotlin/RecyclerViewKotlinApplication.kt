package com.onenative.recyclerviewkotlin

import com.onenative.recyclerviewkotlin.screens.OneNativeAppContext
import android.app.Application

class RecyclerViewKotlinApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
    }
}
