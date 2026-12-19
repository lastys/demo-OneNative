package com.onenative.ri50.screens

import com.onenative.ri50.support.*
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


@Composable fun Ri50LibraryNavScreen() {
    val navController = rememberNavController()
    NavHost(navController = navController, startDestination = "Ri50ListViewController") {
        composable("Ri50DetailViewController") { Ri50DetailViewControllerScreen() }
        composable("Ri50ListViewController") { Ri50ListViewControllerScreen(onNavigate = { navController.navigate(it) }) }
    }
}
