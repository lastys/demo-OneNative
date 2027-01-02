package com.onenative.countriesswiftui.screens

class AppDelegate {
    var environment = AppEnvironment.bootstrap()
    val systemEventsHandler: SystemEventsHandler
        get() = environment.systemEventsHandler
}

