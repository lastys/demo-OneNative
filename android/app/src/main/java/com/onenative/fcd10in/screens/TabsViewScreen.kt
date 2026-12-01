package com.onenative.fcd10in.screens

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
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.text.TextStyle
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

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun TabsViewScreen() {
    val navController = rememberNavController()
    val navController2 = rememberNavController()

    var selectedTab by androidx.compose.runtime.saveable.rememberSaveable { mutableStateOf(0) }
    Scaffold(
        bottomBar = {
            NavigationBar(containerColor = MaterialTheme.colorScheme.surface, tonalElevation = 0.dp, modifier = Modifier.drawBehind { drawLine(Color.Black.copy(alpha = 0.12f), Offset(0f, 0f), Offset(size.width, 0f), 1.dp.toPx()) }) {
                NavigationBarItem(
                    selected = selectedTab == 0,
                    onClick = { selectedTab = 0 },
                    icon = { Icon(imageVector = Icons.Default.Home, contentDescription = null) },
                    label = { Text("Home", fontSize = 10.5.sp) },
                    colors = NavigationBarItemDefaults.colors(indicatorColor = Color.Transparent, selectedIconColor = MaterialTheme.colorScheme.primary, selectedTextColor = MaterialTheme.colorScheme.primary, unselectedIconColor = Color(0xFF8E8E93), unselectedTextColor = Color(0xFF8E8E93))
                )
                NavigationBarItem(
                    selected = selectedTab == 1,
                    onClick = { selectedTab = 1 },
                    icon = { Icon(imageVector = Icons.Default.Search, contentDescription = null) },
                    label = { Text("Search", fontSize = 10.5.sp) },
                    colors = NavigationBarItemDefaults.colors(indicatorColor = Color.Transparent, selectedIconColor = MaterialTheme.colorScheme.primary, selectedTextColor = MaterialTheme.colorScheme.primary, unselectedIconColor = Color(0xFF8E8E93), unselectedTextColor = Color(0xFF8E8E93))
                )
            }
        }
    ) { innerPadding ->
        Box(modifier = Modifier.padding(innerPadding)) {
            when (selectedTab) {
                0 -> {
                    NavHost(navController = navController, startDestination = "root") {
                        composable("root") {
                            val scrollBehavior = TopAppBarDefaults.exitUntilCollapsedScrollBehavior()
                            Scaffold(
                                modifier = Modifier.nestedScroll(scrollBehavior.nestedScrollConnection),
                                topBar = {
                                    LargeTopAppBar(
                                        title = { Text("Home") },
                                        navigationIcon = {
                                        },
                                        actions = {
                                        CloseButtonScreen(navController = navController)
                                        },
                                        expandedHeight = 104.dp,
                                        scrollBehavior = scrollBehavior
                                    )
                                }
                            ) { innerPadding ->
                                Box(modifier = Modifier.padding(innerPadding)) {
                                    LazyColumn(contentPadding = PaddingValues(vertical = 10.dp)) {
                                        item {
                                            Text("Featured".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                                        }
                                        item {
                                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                                Column {
                                                    TextButton(onClick = { navController.navigate("detail") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                                            Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.Top, modifier = Modifier.fillMaxWidth().weight(1f)) {
                                                                Icon(imageVector = Icons.Outlined.AutoAwesome, contentDescription = null, tint = MaterialTheme.colorScheme.primary)
                                                                Column(verticalArrangement = Arrangement.spacedBy(2.dp), horizontalAlignment = Alignment.Start) {
                                                                    Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                                                        Text("Staff pick of the week", style = MaterialTheme.typography.bodyLarge.copy(fontWeight = FontWeight.Medium))
                                                                        Spacer(modifier = Modifier.weight(1f))
                                                                    }
                                                                    Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                                                        Text("A short story collection we can't put down", style = MaterialTheme.typography.bodySmall, color = Color.inkSoft)
                                                                        Spacer(modifier = Modifier.weight(1f))
                                                                    }
                                                                }
                                                            }
                                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        composable("detail") {
                            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
                            Scaffold(
                                topBar = {
                                    CenterAlignedTopAppBar(
                                        title = { Text("Featured") },
                                        navigationIcon = {
                                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                                Text("Home")
                                            }
                                        },
                                        actions = {
                                        }
                                    )
                                }
                            ) { innerPadding ->
                                Box(modifier = Modifier.padding(innerPadding)) {
                                    Column(verticalArrangement = Arrangement.spacedBy(8.dp), horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.background(Color.paper).padding(16.dp).fillMaxSize()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Staff pick of the week", style = TextStyle.display(20f, weight = FontWeight.Bold))
                                            Spacer(modifier = Modifier.weight(1f))
                                        }
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Hand-picked by our team, restocked every Monday.", style = MaterialTheme.typography.titleSmall, color = Color.inkSoft)
                                            Spacer(modifier = Modifier.weight(1f))
                                        }
                                        Spacer(modifier = Modifier.weight(1f))
                                    }
                                }
                            }
                        }
                    }
                }
                1 -> {
                    NavHost(navController = navController2, startDestination = "root") {
                        composable("root") {
                            val scrollBehavior2 = TopAppBarDefaults.exitUntilCollapsedScrollBehavior()
                            Scaffold(
                                modifier = Modifier.nestedScroll(scrollBehavior2.nestedScrollConnection),
                                topBar = {
                                    LargeTopAppBar(
                                        title = { Text("Search") },
                                        navigationIcon = {
                                        },
                                        actions = {
                                        CloseButtonScreen(navController = navController2)
                                        },
                                        expandedHeight = 104.dp,
                                        scrollBehavior = scrollBehavior2
                                    )
                                }
                            ) { innerPadding ->
                                Box(modifier = Modifier.padding(innerPadding)) {
                                    Column(verticalArrangement = Arrangement.spacedBy(16.dp), horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.background(Color.paper).padding(16.dp).fillMaxSize()) {
                                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Icon(imageVector = Icons.Outlined.Search, contentDescription = null)
                                            Text("Search the shelves", style = MaterialTheme.typography.titleMedium)
                                            Spacer(modifier = Modifier.weight(1f))
                                        }
                                        TextButton(onClick = { navController2.navigate("result") }, colors = ButtonDefaults.textButtonColors(contentColor = MaterialTheme.colorScheme.primary), contentPadding = PaddingValues(0.dp), shape = RoundedCornerShape((16).dp), modifier = Modifier.fillMaxWidth().shadow(elevation = (10).dp, shape = RoundedCornerShape((16).dp), ambientColor = Color.Black.copy(alpha = 0.06f), spotColor = Color.Black.copy(alpha = 0.06f))) {
                                            Column(horizontalAlignment = Alignment.Start, modifier = Modifier.background(Color.surfaceCard, RoundedCornerShape((16).dp)).fillMaxWidth().padding((14).dp)) {
                                                Text("Try: \"science fiction\"")
                                            }
                                        }
                                        Spacer(modifier = Modifier.weight(1f))
                                    }
                                }
                            }
                        }
                        composable("result") {
                            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
                            Scaffold(
                                topBar = {
                                    CenterAlignedTopAppBar(
                                        title = { Text("Results") },
                                        navigationIcon = {
                                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                                Text("Search")
                                            }
                                        },
                                        actions = {
                                        }
                                    )
                                }
                            ) { innerPadding ->
                                Box(modifier = Modifier.padding(innerPadding)) {
                                    Column(verticalArrangement = Arrangement.spacedBy(8.dp), horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.background(Color.paper).padding(16.dp).fillMaxSize()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("3 results for \"science fiction\"", style = TextStyle.display(20f, weight = FontWeight.Bold))
                                            Spacer(modifier = Modifier.weight(1f))
                                        }
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Dune, Neuromancer, and 1 more title.", style = MaterialTheme.typography.titleSmall, color = Color.inkSoft)
                                            Spacer(modifier = Modifier.weight(1f))
                                        }
                                        Spacer(modifier = Modifier.weight(1f))
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
