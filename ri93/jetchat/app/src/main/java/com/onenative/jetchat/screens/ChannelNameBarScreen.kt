package com.onenative.jetchat.screens

import com.onenative.jetchat.R
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.draw.clipToBounds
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

val ConversationTestTag: String = "ConversationTestTag"

@Composable
fun ChannelNameBarScreen(channelName: String, channelMembers: Int, scrollBehavior: TopAppBarScrollBehavior? = null, onNavIconPressed: () -> Unit = { }) {
    var functionalityNotAvailablePopupShown by remember { mutableStateOf(false) }

    Column(verticalArrangement = Arrangement.spacedBy(8.dp), horizontalAlignment = Alignment.CenterHorizontally) {
        if (functionalityNotAvailablePopupShown) {
            Box(contentAlignment = Alignment.Center, modifier = Modifier.weight(1f)) {
                FunctionalityNotAvailablePopupViewScreen(onDismiss = { functionalityNotAvailablePopupShown = false })
            }
        }
        JetchatAppBarViewScreen(scrollBehavior = scrollBehavior, onNavIconPressed = onNavIconPressed, title = {
            val navDrawerDescription = stringResource(R.string.navigation_drawer_open)
            Column(verticalArrangement = Arrangement.spacedBy(0.dp), horizontalAlignment = Alignment.Start, modifier = Modifier.padding(vertical = (8).dp).padding(horizontal = (16).dp).fillMaxHeight().semantics { contentDescription = navDrawerDescription }.clip(RoundedCornerShape((20).dp)).background(IosColors.systemBackground.opacity(0.65))) {
                Text(channelName.removePrefix("#"), style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold, color = MaterialTheme.colorScheme.onSurface)
                Spacer(modifier = Modifier.height((4).dp))
                Row(horizontalArrangement = Arrangement.spacedBy(((-4)).dp), verticalAlignment = Alignment.CenterVertically) {
                    Image(painterResource(R.drawable.ali), contentDescription = "Ali Conors", contentScale = ContentScale.Crop, modifier = Modifier.clip(CircleShape).border((1).dp, IosColors.systemBackground, CircleShape).size(width = (24).dp, height = (24).dp).clipToBounds())
                    Image(painterResource(R.drawable.someone_else), contentDescription = "Taylor Brooks", contentScale = ContentScale.Crop, modifier = Modifier.clip(CircleShape).border((1).dp, IosColors.systemBackground, CircleShape).size(width = (24).dp, height = (24).dp).clipToBounds())
                    Image(painterResource(R.drawable.placeholder), contentDescription = "John Glenn", contentScale = ContentScale.Crop, modifier = Modifier.clip(CircleShape).border((1).dp, IosColors.systemBackground, CircleShape).size(width = (24).dp, height = (24).dp).clipToBounds())
                }
            }
        }, actions = {
            FilledIconButton(onClick = { functionalityNotAvailablePopupShown = true }, colors = IconButtonDefaults.filledIconButtonColors(
                    containerColor = MaterialTheme.colorScheme.primary,
                    contentColor = Color.White,
                ), modifier = Modifier.size(width = (40).dp, height = (40).dp)) {
                Image(painterResource(R.drawable.ic_search), contentDescription = stringResource(R.string.search), colorFilter = androidx.compose.ui.graphics.ColorFilter.tint(LocalContentColor.current), modifier = Modifier.size(width = (20).dp, height = (20).dp))
            }
            Spacer(modifier = Modifier.width((8).dp))
            FilledIconButton(onClick = { functionalityNotAvailablePopupShown = true }, colors = IconButtonDefaults.filledIconButtonColors(
                    containerColor = MaterialTheme.colorScheme.primary,
                    contentColor = Color.White,
                ), modifier = Modifier.size(width = (40).dp, height = (40).dp)) {
                Image(painterResource(R.drawable.ic_info), contentDescription = stringResource(R.string.info), colorFilter = androidx.compose.ui.graphics.ColorFilter.tint(LocalContentColor.current), modifier = Modifier.size(width = (20).dp, height = (20).dp))
            }
            Spacer(modifier = Modifier.width((8).dp))
        }, navigationIcon = {
        })
    }
}
