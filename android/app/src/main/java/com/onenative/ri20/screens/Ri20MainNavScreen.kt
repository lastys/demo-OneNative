package com.onenative.ri20.screens

import com.onenative.ri20.support.*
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


@Composable fun Ri20MainNavScreen() {
    val navController = rememberNavController()
    NavHost(navController = navController, startDestination = "Ri20HomeViewController") {
        composable("Ri20DetailViewController") { Ri20DetailViewControllerScreen() }
        composable("Ri20HomeViewController") { Ri20HomeViewControllerScreen(onNavigate = { navController.navigate(it) }) }
    }
}
