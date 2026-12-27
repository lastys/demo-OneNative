package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri261AppDelegate {
    var window: UIWindow? = null
    fun didFinishLaunching() {
        window = UIWindow()
        window?.rootViewController = UINavigationController(rootViewController = Ri261MenuController())
        window?.makeKeyAndVisible()
    }
    companion object {
        val launched: Ri261AppDelegate = Ri261AppDelegate()
    }
}

