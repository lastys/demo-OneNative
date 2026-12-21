package com.onenative.ri26.screens

class AppDelegate {
    var environment = AppEnvironment.bootstrap()
    val systemEventsHandler: SystemEventsHandler
        get() = environment.systemEventsHandler
}

