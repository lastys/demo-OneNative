package com.onenative.ri21.screens

import com.onenative.ri21.support.*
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


@Composable fun Ri21MainNavScreen() {
    val navController = rememberNavController()
    NavHost(navController = navController, startDestination = "Ri21ContactsViewController") {
        composable("Ri21ContactsViewController") { Ri21ContactsViewControllerScreen(onNavigate = { navController.navigate(it) }) }
        composable("Ri21DetailViewController?contactName={contactName}", arguments = listOf(navArgument("contactName") { type = NavType.StringType; nullable = true; defaultValue = null })) { Ri21DetailViewControllerScreen(contactName = it.arguments?.getString("contactName")?.removePrefix("_") ?: "") }
    }
}
