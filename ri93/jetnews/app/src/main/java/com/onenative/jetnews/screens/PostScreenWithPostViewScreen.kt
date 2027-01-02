package com.onenative.jetnews.screens

import com.onenative.jetnews.R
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
fun PostScreenWithPostViewScreen(post: Post, isExpandedScreen: Boolean, onBack: () -> (), isFavorite: Boolean, onToggleFavorite: () -> (), lazyListState: LazyListState = rememberLazyListState()) {
    var showUnimplementedActionDialog by remember { mutableStateOf(false) }
    val context: Any? = null

    Column(verticalArrangement = Arrangement.spacedBy(8.dp), horizontalAlignment = Alignment.CenterHorizontally) {
        if (showUnimplementedActionDialog) {
            Box(contentAlignment = Alignment.Center, modifier = Modifier.weight(1f)) {
                FunctionalityNotAvailablePopupScreen(onDismiss = { showUnimplementedActionDialog = false })
            }
        }
        Box(contentAlignment = Alignment.TopStart, modifier = Modifier.weight(1f)) {
            PostScreenContentScreen(post = post, lazyListState = lazyListState, showTopAppBar = !isExpandedScreen, navigationIconContent = {
                if (!isExpandedScreen) {
                    TextButton(onClick = onBack, modifier = Modifier.size(width = (48).dp, height = (48).dp)) {
                        Image(painterResource(R.drawable.ic_arrow_back), contentDescription = null, colorFilter = androidx.compose.ui.graphics.ColorFilter.tint(MaterialTheme.colorScheme.primary), modifier = Modifier.semantics { contentDescription = OneNativeStrings.string("cd_navigate_up") })
                    }
                }
            }, bottomBarContent = {
                if (!isExpandedScreen) {
                    Row(horizontalArrangement = Arrangement.spacedBy(0.dp), verticalAlignment = Alignment.CenterVertically, modifier = Modifier.background(IosColors.secondarySystemBackground).fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally).padding(horizontal = (4).dp).height((80).dp).fillMaxWidth()) {
                        FavoriteButtonViewScreen(onClick = { showUnimplementedActionDialog = true })
                        BookmarkButtonScreen(isBookmarked = isFavorite, onClick = onToggleFavorite)
                        ShareButtonScreen(onClick = { sharePost(post, context) })
                        TextSettingsButtonScreen(onClick = { showUnimplementedActionDialog = true })
                        Spacer(modifier = Modifier.weight(1f))
                    }
                }
            })
            if (isExpandedScreen) {
                Box(modifier = Modifier.fillMaxWidth()) {
                    PostTopBarScreen(isFavorite = isFavorite, onToggleFavorite = onToggleFavorite, onSharePost = { sharePost(post, context) })
                }
            }
        }
    }
}
