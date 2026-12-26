package com.onenative.original.screens

import androidx.compose.foundation.Image
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.*
import androidx.compose.foundation.lazy.grid.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.horizontalScroll
import androidx.compose.material3.*
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material.icons.outlined.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.Alignment
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.draw.scale
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.KeyboardCapitalization
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalUriHandler
import androidx.compose.ui.semantics.*
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.material3.pulltorefresh.PullToRefreshBox
import kotlinx.coroutines.launch
import android.content.Intent
import android.content.Context
import android.net.Uri
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.compose.ui.input.nestedscroll.nestedScroll
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.AnimatedContent
import androidx.compose.animation.ExperimentalSharedTransitionApi
import androidx.compose.animation.SharedTransitionLayout
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.SharedTransitionScope
import androidx.compose.animation.AnimatedVisibilityScope
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.foundation.gestures.snapping.rememberSnapFlingBehavior
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.layout.onGloballyPositioned

data class Recipe(val id: Int, val title: String, val cookedAt: java.util.Date, val price: Double)

enum class RecipeSort {
    byTitle,
    byPrice
}

fun ActionSheet.Companion.sorts(onSort: (RecipeSort) -> Unit): ActionSheet {
    return ActionSheet(title = "Sort by", message = "Pick one", buttons = listOf(Alert.Button.default("Title") { onSort(RecipeSort.byTitle) }, Alert.Button.destructive("Price") { onSort(RecipeSort.byPrice) }, Alert.Button.cancel()))
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun RecipesViewScreen() {
    val navController = rememberNavController()
    var recipes by remember { mutableStateOf(listOf(Recipe(id = 1, title = "Bread", cookedAt = java.util.Date(1700000000 * 1000L), price = 3.5), Recipe(id = 2, title = "Apple pie", cookedAt = java.util.Date(1710000000 * 1000L), price = 12.0), Recipe(id = 3, title = "Curry", cookedAt = java.util.Date(1720000000 * 1000L), price = 8.25))) }
    var sort by remember { mutableStateOf(RecipeSort.byTitle) }
    var isSorting by remember { mutableStateOf(false) }
    fun cheapestGetter(): List<Recipe> {
        return recipes.sortedWith(Comparator { a, b -> if (if (sort == RecipeSort.byPrice) a.price < b.price else a.title < b.title) -1 else if (if (sort == RecipeSort.byPrice) b.price < a.price else b.title < a.title) 1 else 0 })
    }
    val cheapest: List<Recipe> by OneNativeComputed(::cheapestGetter)
    fun titleGetter(): String {
        return "${cheapest.count()} recipes"
    }
    val title: String by OneNativeComputed(::titleGetter)

    var selectedRecipe by rememberRowSelection { cheapest }
    NavHost(navController = navController, startDestination = "root") {
        composable("root") {
            val scrollBehavior = TopAppBarDefaults.exitUntilCollapsedScrollBehavior()
            Scaffold(
                modifier = Modifier.nestedScroll(scrollBehavior.nestedScrollConnection),
                topBar = {
                    LargeTopAppBar(
                        title = { Text(title) },
                        navigationIcon = {
                        },
                        actions = {
                        TextButton(onClick = { OneNativeHaptics.impact("soft", 0.5)
                isSorting = true }) {
                            Text("Sort")
                        }
                        },
                        expandedHeight = 104.dp,
                        scrollBehavior = scrollBehavior
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    LazyColumn(contentPadding = PaddingValues(vertical = 10.dp)) {
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    for ((recipeIndex, recipe) in (cheapest).withIndex()) {
                                        if (recipeIndex > 0) HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                        TextButton(onClick = { selectedRecipe = recipe; navController.navigate("recipeView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                            Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                                Text(recipe.title, color = Color.brandGold, modifier = Modifier.weight(1f))
                                                Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                            }
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("boxesView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Boxes", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("shopView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Shop", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                    }
                    if (isSorting) {
                        OneNativeActionSheet(ActionSheet.sorts { sort = it }, onDismiss = { isSorting = false })
                    }
                }
            }
        }
        composable("recipeView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text(LocalOneNativeBackLabel.current)
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    RecipeViewScreen(recipe = selectedRecipe!!)
                }
            }
        }
        composable("boxesView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text(LocalOneNativeBackLabel.current)
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    BoxesViewScreen()
                }
            }
        }
        composable("shopView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text(LocalOneNativeBackLabel.current)
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    ShopViewScreen()
                }
            }
        }
    }
}
