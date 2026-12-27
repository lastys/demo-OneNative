package com.onenative.ri241.screens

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
fun Ri241ChangesViewScreen() {
    var stack by remember { mutableStateOf(Ri241Stack()) }
    var counter by remember { mutableStateOf(Ri241Counter()) }
    var meter by remember { mutableStateOf(Ri241Meter()) }
    var grid by remember { mutableStateOf(Ri241Grid()) }
    var bag by remember { mutableStateOf(Ri241Bag()) }
    var lines by remember { mutableStateOf(Ri241Lines()) }
    var popped by remember { mutableStateOf(0) }
    var size by remember { mutableStateOf(0) }

    Box(modifier = Modifier.fillMaxSize().safeDrawingPadding(), contentAlignment = Alignment.Center) {
        Column(verticalArrangement = Arrangement.spacedBy(12.dp), horizontalAlignment = Alignment.CenterHorizontally) {
            Text("S1 stack ${stack.items.count()} items, last popped ${popped}, size ${size}")
            Text("S2 counter ${counter.n}")
            Text("S3 level ${meter.level}, changes ${meter.changes}, clamped ${meter.clamped}")
            Text("S4 cells ${grid[0]} ${grid[1]} ${grid[2]}")
            Text("S5 list ${bag.xs.count()} first ${bag.xs.firstOrNull() ?: -1}, tags ${bag.tags.sorted().joinToString(",")}")
            Text("S6 copies ${lines.copiesChanged()}, list ${lines.counts.count()}")
            TextButton(onClick = { val (popped2, top) = stack.pop()
                stack = popped2
                popped = top ?: -1 }) {
                Text("Pop")
            }
            TextButton(onClick = { val (pushed, count) = stack.push(9)
                stack = pushed
                size = count }) {
                Text("Push 9")
            }
            TextButton(onClick = { counter = counter.bump() }) {
                Text("Bump")
            }
            TextButton(onClick = { meter = meter.settingLevel(meter.level + 1) }) {
                Text("Level up")
            }
            TextButton(onClick = { meter = meter.settingClamped(30) }) {
                Text("Clamp 30")
            }
            TextButton(onClick = { grid = grid.setting(1, grid[1] + 5) }) {
                Text("Cell")
            }
            TextButton(onClick = { bag = bag.tidy() }) {
                Text("Tidy")
            }
        }
    }
}
