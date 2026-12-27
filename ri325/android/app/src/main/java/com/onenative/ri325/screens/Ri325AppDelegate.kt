package com.onenative.ri325.screens

import com.onenative.ri325.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri325AppDelegate {
    var window: UIWindow? = null
    fun didFinishLaunching() {
        window = UIWindow()
        window?.rootViewController = UINavigationController(rootViewController = Ri325HomeViewController())
        window?.makeKeyAndVisible()
    }
    companion object {
        val launched: Ri325AppDelegate = Ri325AppDelegate()
    }
}

