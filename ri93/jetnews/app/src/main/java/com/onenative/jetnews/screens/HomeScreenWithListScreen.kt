package com.onenative.jetnews.screens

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
fun HomeScreenWithListScreen(uiState: HomeUiState, showTopAppBar: Boolean, onRefreshPosts: () -> (), onErrorDismiss: (Long) -> (), openDrawer: () -> (), snackbarHostState: SnackbarHostState, hasPostsContent: @Composable (HomeUiState.HasPosts, EdgeInsets) -> Unit) {
    var topAppBarState by remember { mutableStateOf(rememberTopAppBarState()) }

    val scrollBehavior: TopAppBarScrollBehavior = TopAppBarDefaults.pinnedScrollBehavior(topAppBarState)
    Column(verticalArrangement = Arrangement.spacedBy(8.dp), horizontalAlignment = Alignment.CenterHorizontally) {
        Box(contentAlignment = Alignment.BottomCenter) {
            Column(modifier = Modifier.fillMaxSize()) {
                if (showTopAppBar) {
                    HomeTopAppBarScreen(openDrawer = openDrawer, topAppBarState = topAppBarState)
                }
                Box(modifier = Modifier.weight(1f)) {
                    Box(contentAlignment = Alignment.Center, modifier = Modifier.fillMaxSize()) {
                        val innerPadding = EdgeInsets()
                        LoadingContentScreen(empty = { switch uiState { case is HomeUiState.HasPosts: return false; case let uiState as HomeUiState.NoPosts: return uiState.isLoading; default: fatalError("no branch of the `when` matched") } }(), loading = uiState.isLoading, onRefresh = onRefreshPosts, emptyContent = {
                            FullScreenLoadingScreen()
                        }, content = {
                            if (uiState as? HomeUiState.HasPosts != null) {
                                val uiState = uiState as? HomeUiState.HasPosts!!
                                hasPostsContent(uiState, innerPadding)
                            }
                            else {
                                if (uiState as? HomeUiState.NoPosts != null) {
                                    val uiState = uiState as? HomeUiState.NoPosts!!
                                    if (uiState.errorMessages.isEmpty()) {
                                        TextButton(onClick = onRefreshPosts, modifier = Modifier.padding((innerPadding).dp).fillMaxSize()) {
                                            Text(OneNativeStrings.string("home_tap_to_load_content"), textAlign = TextAlign.Center)
                                        }
                                    }
                                    else {
                                        Box(contentAlignment = Alignment.TopStart)
                                    }
                                }
                            }
                        })
                    }
                }
            }
            JetnewsSnackbarHostViewScreen(hostState = snackbarHostState)
        }
        if (!uiState.errorMessages.isEmpty()) {
            val errorMessage = uiState.errorMessages[0]
            val errorMessageText: String = OneNativeStrings.string(errorMessage.messageId)
            val retryMessageText = OneNativeStrings.string("retry")
            Box(modifier = Modifier.size(width = (0).dp, height = (0).dp).fillMaxSize().background(Color.Transparent))
            LaunchedEffect(errorMessageText) {
                val snackbarResult = snackbarHostState.showSnackbar(errorMessageText,
                    actionLabel = retryMessageText)
                if (snackbarResult == SnackbarResult.ActionPerformed) {
                    onRefreshPosts()
                }
                // Once the message is displayed and dismissed, notify the ViewModel
                onErrorDismiss(errorMessage.id)
            }
        }
    }
}
