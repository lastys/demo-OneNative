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

enum class Demo(val rawValue: String) {
    stack("Your Account"),
    back("Track Your Order"),
    legacy("About OneNative"),
    byValue("Browse the Catalog"),
    tabs("Discover"),
    split("Messages"),
    deepLinkSwift("Shareable Links"),
    router("Order Alerts");

    val id: String
        get() = rawValue
    val subtitle: String
        get() {
            return when (this) {
                Demo.stack -> "Profile, preferences, and settings"
                Demo.back -> "Follow an order from confirmed to delivered"
                Demo.legacy -> "Our story, and how we can help"
                Demo.byValue -> "New arrivals, staff picks, and more"
                Demo.tabs -> "Browse featured picks or search the shelves"
                Demo.split -> "Order updates and notes from our team"
                Demo.deepLinkSwift -> "Open a book or order from a shared link"
                Demo.router -> "Tap a notification and we'll bring you right here"
            }
        }
    companion object {
        val allCases: List<Demo> get() = entries.toList()
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun ContentViewScreen(navController: NavHostController) {
    var selectedDemo: Demo? by androidx.compose.runtime.saveable.rememberSaveable { mutableStateOf(null) }

    val coverNavController = rememberNavController()
    val coverEntry by coverNavController.currentBackStackEntryAsState()
    var coverWasShown by remember { mutableStateOf(false) }
    // The item stays available while the cover slides away (the binding is already nil by then).
    var selectedDemoPresented by remember { mutableStateOf(selectedDemo) }
    if (selectedDemo != null) selectedDemoPresented = selectedDemo
    LaunchedEffect(selectedDemo != null) {
        val showing = coverNavController.currentDestination?.route == "cover"
        if (selectedDemo != null && !showing) coverNavController.navigate("cover")
        else if (!(selectedDemo != null) && showing) coverNavController.popBackStack()
    }
    LaunchedEffect(coverEntry?.destination?.route) {
        val route = coverEntry?.destination?.route
        if (route == "cover") coverWasShown = true
        else if (route == "main" && coverWasShown) {
            coverWasShown = false
            if (selectedDemo != null) selectedDemo = null
        }
    }
    NavHost(navController = coverNavController, startDestination = "main") {
        composable("main", exitTransition = { androidx.compose.animation.ExitTransition.None }, popEnterTransition = { androidx.compose.animation.EnterTransition.None }) {
            val scrollBehavior = TopAppBarDefaults.exitUntilCollapsedScrollBehavior()
            Scaffold(
                modifier = Modifier.nestedScroll(scrollBehavior.nestedScrollConnection),
                topBar = {
                    LargeTopAppBar(
                        title = { Text("OneNative") },
                        navigationIcon = {
                        },
                        actions = {
                        },
                        expandedHeight = 104.dp,
                        scrollBehavior = scrollBehavior
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding)) {
                    LazyColumn(contentPadding = PaddingValues(vertical = 10.dp)) {
                        item {
                            Text("Shop".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { selectedDemo = Demo.byValue }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(0.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.Top, modifier = Modifier.padding(16.dp).fillMaxWidth()) {
                                            Column(verticalArrangement = Arrangement.spacedBy(2.dp), horizontalAlignment = Alignment.Start) {
                                                Text(Demo.byValue.rawValue, style = MaterialTheme.typography.bodyLarge)
                                                Text(Demo.byValue.subtitle, style = MaterialTheme.typography.bodySmall, color = Color.inkSoft)
                                            }
                                            Spacer(modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = Color.inkFaint, modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { selectedDemo = Demo.back }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(0.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.Top, modifier = Modifier.padding(16.dp).fillMaxWidth()) {
                                            Column(verticalArrangement = Arrangement.spacedBy(2.dp), horizontalAlignment = Alignment.Start) {
                                                Text(Demo.back.rawValue, style = MaterialTheme.typography.bodyLarge)
                                                Text(Demo.back.subtitle, style = MaterialTheme.typography.bodySmall, color = Color.inkSoft)
                                            }
                                            Spacer(modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = Color.inkFaint, modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                        item { Spacer(modifier = Modifier.height(22.dp)) }
                        item {
                            Text("Explore".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { selectedDemo = Demo.tabs }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(0.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.Top, modifier = Modifier.padding(16.dp).fillMaxWidth()) {
                                            Column(verticalArrangement = Arrangement.spacedBy(2.dp), horizontalAlignment = Alignment.Start) {
                                                Text(Demo.tabs.rawValue, style = MaterialTheme.typography.bodyLarge)
                                                Text(Demo.tabs.subtitle, style = MaterialTheme.typography.bodySmall, color = Color.inkSoft)
                                            }
                                            Spacer(modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = Color.inkFaint, modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { selectedDemo = Demo.split }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(0.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.Top, modifier = Modifier.padding(16.dp).fillMaxWidth()) {
                                            Column(verticalArrangement = Arrangement.spacedBy(2.dp), horizontalAlignment = Alignment.Start) {
                                                Text(Demo.split.rawValue, style = MaterialTheme.typography.bodyLarge)
                                                Text(Demo.split.subtitle, style = MaterialTheme.typography.bodySmall, color = Color.inkSoft)
                                            }
                                            Spacer(modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = Color.inkFaint, modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                        item { Spacer(modifier = Modifier.height(22.dp)) }
                        item {
                            Text("You".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { selectedDemo = Demo.stack }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(0.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.Top, modifier = Modifier.padding(16.dp).fillMaxWidth()) {
                                            Column(verticalArrangement = Arrangement.spacedBy(2.dp), horizontalAlignment = Alignment.Start) {
                                                Text(Demo.stack.rawValue, style = MaterialTheme.typography.bodyLarge)
                                                Text(Demo.stack.subtitle, style = MaterialTheme.typography.bodySmall, color = Color.inkSoft)
                                            }
                                            Spacer(modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = Color.inkFaint, modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                        item { Spacer(modifier = Modifier.height(22.dp)) }
                        item {
                            Text("Stay Connected".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { selectedDemo = Demo.deepLinkSwift }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(0.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.Top, modifier = Modifier.padding(16.dp).fillMaxWidth()) {
                                            Column(verticalArrangement = Arrangement.spacedBy(2.dp), horizontalAlignment = Alignment.Start) {
                                                Text(Demo.deepLinkSwift.rawValue, style = MaterialTheme.typography.bodyLarge)
                                                Text(Demo.deepLinkSwift.subtitle, style = MaterialTheme.typography.bodySmall, color = Color.inkSoft)
                                            }
                                            Spacer(modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = Color.inkFaint, modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { selectedDemo = Demo.router }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(0.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.Top, modifier = Modifier.padding(16.dp).fillMaxWidth()) {
                                            Column(verticalArrangement = Arrangement.spacedBy(2.dp), horizontalAlignment = Alignment.Start) {
                                                Text(Demo.router.rawValue, style = MaterialTheme.typography.bodyLarge)
                                                Text(Demo.router.subtitle, style = MaterialTheme.typography.bodySmall, color = Color.inkSoft)
                                            }
                                            Spacer(modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = Color.inkFaint, modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                        item { Spacer(modifier = Modifier.height(22.dp)) }
                        item {
                            Text("Support".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { selectedDemo = Demo.legacy }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(0.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.Top, modifier = Modifier.padding(16.dp).fillMaxWidth()) {
                                            Column(verticalArrangement = Arrangement.spacedBy(2.dp), horizontalAlignment = Alignment.Start) {
                                                Text(Demo.legacy.rawValue, style = MaterialTheme.typography.bodyLarge)
                                                Text(Demo.legacy.subtitle, style = MaterialTheme.typography.bodySmall, color = Color.inkSoft)
                                            }
                                            Spacer(modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = Color.inkFaint, modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        composable("cover", enterTransition = { androidx.compose.animation.slideInVertically(initialOffsetY = { it }) }, popExitTransition = { androidx.compose.animation.slideOutVertically(targetOffsetY = { it }) }) {
            val demo = selectedDemoPresented ?: return@composable
            Surface(modifier = Modifier.fillMaxSize(), color = MaterialTheme.colorScheme.background) {
                CompositionLocalProvider(LocalOneNativeDismiss provides { selectedDemo = null }) {
                    when (demo) {
                        Demo.stack -> {
                            StackViewScreen()
                        }
                        Demo.back -> {
                            DeepBackHomeViewScreen()
                        }
                        Demo.legacy -> {
                            LegacyLinkViewScreen()
                        }
                        Demo.byValue -> {
                            CatalogViewScreen()
                        }
                        Demo.tabs -> {
                            TabsViewScreen()
                        }
                        Demo.split -> {
                            Text("Mail (needs material3-adaptive)")
                        }
                        Demo.deepLinkSwift -> {
                            ShopViewScreen()
                        }
                        Demo.router -> {
                            RouterViewScreen(navController = navController)
                        }
                    }
                }
            }
        }
    }
}
