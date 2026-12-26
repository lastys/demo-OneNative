package com.onenative.original

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import com.onenative.original.screens.BoxesViewScreen
import com.onenative.original.screens.Recipe
import com.onenative.original.screens.RecipeViewScreen
import com.onenative.original.screens.ShopViewScreen
import com.onenative.original.ui.theme.OriginalTheme

/** Written by hand for the capture: one screen per activity. */
class BoxesActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { OriginalTheme { Box(Modifier.fillMaxSize().safeDrawingPadding(), Alignment.Center) { BoxesViewScreen() } } }
    }
}

class RecipeActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val recipe = Recipe(id = 1, title = "Bread", cookedAt = java.util.Date(1700000000 * 1000L), price = 3.5)
        setContent { OriginalTheme { Box(Modifier.fillMaxSize().safeDrawingPadding(), Alignment.Center) { RecipeViewScreen(recipe = recipe) } } }
    }
}

class ShopActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { OriginalTheme { Box(Modifier.fillMaxSize().safeDrawingPadding(), Alignment.Center) { ShopViewScreen() } } }
    }
}
