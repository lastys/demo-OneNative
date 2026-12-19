package com.onenative.scenelibrary.screens

import com.onenative.scenelibrary.support.*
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


@Composable fun LibraryNavScreen() {
    val navController = rememberNavController()
    NavHost(navController = navController, startDestination = "ListViewController") {
        composable("DetailViewController") { DetailViewControllerScreen() }
        composable("ListViewController") { ListViewControllerScreen(onNavigate = { navController.navigate(it) }) }
    }
}
