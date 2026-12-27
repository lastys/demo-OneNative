package com.onenative.ri256.screens

import com.onenative.ri256.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.runtime.Composable
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController


@Composable fun MainNavScreen() {
    val navController = rememberNavController()
    NavHost(navController = navController, startDestination = "Ri256MainViewController") {
        composable("Ri256HelpViewController") { Ri256HelpViewControllerScreen() }
        composable("Ri256MainViewController") { Ri256MainViewControllerScreen() }
    }
}
