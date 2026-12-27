package com.onenative.ri320light.screens

import com.onenative.ri320light.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class SceneDelegate {
    var window: UIWindow? = null
    var coordinator: MainCoordinator? = null
    fun didFinishLaunching() {
        val navigationController = UINavigationController()
        coordinator = MainCoordinator(navigationController = navigationController)
        coordinator?.start()
        window = UIWindow()
        window?.rootViewController = navigationController
        window?.makeKeyAndVisible()
    }
    companion object {
        val launched: SceneDelegate = SceneDelegate()
    }
}

class AppDelegate {
    fun didFinishLaunching() {

    }
    companion object {
        val launched: AppDelegate = AppDelegate()
    }
}

