package com.onenative.countriesswiftui

import com.onenative.countriesswiftui.screens.OneNativeAppContext
import android.app.Application

class CountriesSwiftUIApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        OneNativeAppContext.application = this
    }
}
