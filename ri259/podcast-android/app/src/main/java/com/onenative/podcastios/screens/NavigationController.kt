package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class NavigationController(rootViewController: UIViewController) : UINavigationController(rootViewController = rootViewController) {
    init {
        navigationBar.prefersLargeTitles = true
        navigationBar.barTintColor = UIColor.black
        navigationBar.tintColor = UIColor.white
        navigationBar.isOpaque = true
        navigationBar.isTranslucent = false
        val textAttributes = mapOf(NSAttributedString.Key.foregroundColor to UIColor.white)
        navigationBar.titleTextAttributes = textAttributes
        navigationBar.largeTitleTextAttributes = textAttributes
    }
}

