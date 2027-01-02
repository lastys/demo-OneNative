package com.onenative.recyclerviewkotlin.screens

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

@Composable
fun ActivityMainViewScreen() {
    var flowersItems: List<Flower> by remember { mutableStateOf(listOf()) }
    var newfloweractivityrequestcodeLauncherPending by remember { mutableStateOf(false) }
    var newfloweractivityrequestcodeLauncherResult: OneNativeActivityResult? by remember { mutableStateOf(null) }
    var showAddFlowerActivity by remember { mutableStateOf(false) }
    val flowersListViewModel: FlowersListViewModel = viewModel(factory = FlowersListViewModel.factory(dataSource = DataSource.getDataSource(Resources.main)))
    fun onFabClick() {
        newfloweractivityrequestcodeLauncherResult = null
        newfloweractivityrequestcodeLauncherPending = true
        showAddFlowerActivity = true
    }
    fun onNewfloweractivityrequestcodeLauncherResult(result: OneNativeActivityResult) {
        if (result.resultCode == OneNativeActivityResult.ok) {
            val flowerName: String? = (result.data?.get("name") as? String)
            val flowerDescription: String? = (result.data?.get("description") as? String)
            flowersListViewModel.insertFlower(flowerName, flowerDescription)
        }
    }
    fun returnFromAddFlowerActivity() {
        if (newfloweractivityrequestcodeLauncherPending) {
            newfloweractivityrequestcodeLauncherPending = false
            onNewfloweractivityrequestcodeLauncherResult(newfloweractivityrequestcodeLauncherResult ?: OneNativeActivityResult(resultCode = OneNativeActivityResult.canceled, data = null))
        }
    }

    Box(modifier = Modifier.fillMaxSize().safeDrawingPadding(), contentAlignment = Alignment.TopCenter) {
        Box(contentAlignment = Alignment.TopStart, modifier = Modifier.fillMaxSize()) {
            Box(modifier = Modifier.fillMaxSize()) {
                FlowersListViewScreen(items = flowersItems, columns = 1)
            }
            IconButton(onClick = { onFabClick() }, colors = IconButtonDefaults.iconButtonColors(contentColor = MaterialTheme.colorScheme.primary), modifier = Modifier.padding((16).dp).fillMaxSize().clip(CircleShape).background(Color(0xFF03DAC5)).size(width = (56).dp, height = (56).dp).semantics { contentDescription = "fab" }) {
                Icon(imageVector = Icons.Outlined.Add, contentDescription = null, tint = Color(0xFF000000))
            }
        }
        val previousShowAddFlowerActivity = remember { mutableStateOf(showAddFlowerActivity) }
        LaunchedEffect(showAddFlowerActivity) {
            if (previousShowAddFlowerActivity.value == showAddFlowerActivity) return@LaunchedEffect
            previousShowAddFlowerActivity.value = showAddFlowerActivity
            val shown = showAddFlowerActivity
            if (!shown) { returnFromAddFlowerActivity() }
        }
    }
}
