package com.onenative.ri225.screens

import com.onenative.ri225.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.runtime.Composable
import androidx.navigation.NavType
import androidx.navigation.navArgument
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController


@Composable fun Ri225MenuControllerNavScreen() {
    val navController = rememberNavController()
    NavHost(navController = navController, startDestination = "Ri225MenuController") {
        composable("Ri225DetailController?name={name}", arguments = listOf(navArgument("name") { type = NavType.StringType; nullable = true; defaultValue = null })) { Ri225DetailControllerScreen(onBack = { navController.popBackStack() }, name = it.arguments?.getString("name")?.removePrefix("_") ?: "") }
        composable("Ri225GridController") { Ri225GridControllerScreen() }
        composable("Ri225MenuController") { Ri225MenuControllerScreen(onNavigate = { navController.navigate(it) }) }
        composable("Ri225PagesController") { Ri225PagesControllerScreen(onBack = { navController.popBackStack() }) }
        composable("Ri225SearchController") { Ri225SearchControllerScreen(onNavigate = { navController.navigate(it) }) }
    }
}
