package com.onenative.formatskit.screens

import com.onenative.formatskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class AppDelegate {
    var window: UIWindow? = null
    fun didFinishLaunching() {
        window = UIWindow()
        window?.rootViewController = HomeViewController()
        window?.makeKeyAndVisible()
    }
    companion object {
        val launched: AppDelegate = AppDelegate()
    }
}

