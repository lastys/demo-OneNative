package com.onenative.numbers.screens

import com.onenative.numbers.R
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.res.pluralStringResource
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

enum class Level(val rawValue: Int) {
    high(20000)
}

data class Visit(val id: Long, val steps: Int)

data class City(val id: Int, val name: String, val population: Int, val visits: List<Visit> = emptyList()) {
    val half: Int
        get() = population / 2
}

@Composable
fun NumbersViewScreen() {
    var count by remember { mutableStateOf(43851043) }
    var small by remember { mutableStateOf(1234) }
    var optional: Int? by remember { mutableStateOf(1500) }
    var level by remember { mutableStateOf(Level.high) }
    var ratio by remember { mutableStateOf(12.5) }
    val year = 2027
    val store: CityStore = viewModel()
    val cities by store.cities.collectAsState()
    val clicks by store.clicks.collectAsState()

    Box(modifier = Modifier.fillMaxSize().safeDrawingPadding(), contentAlignment = Alignment.TopCenter) {
        Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.fillMaxWidth().verticalScroll(rememberScrollState())) {
            Column(verticalArrangement = Arrangement.spacedBy(2.dp), horizontalAlignment = Alignment.Start) {
                Text("A1 ${oneNativeGrouped(count)}")
                Text("A2 ${oneNativeGrouped(small)} ${oneNativeGrouped(year)}")
                Text("A3 ${oneNativeGrouped(-small * 1000)} ${oneNativeGrouped((ratio * 1000).toInt())}")
                Text("A4 ${oneNativeGrouped(level.rawValue)} ${oneNativeGrouped(optional ?: 0)}")
                Text("A5 ${oneNativeGrouped(clicks)} ${oneNativeGrouped(cities.count())}")
                Text("A6 ${oneNativeGrouped(count)}")
                Text(if (count > 1) "A7 ${oneNativeGrouped(count)} items" else "one")
                if (optional != null) {
                    val n = optional!!
                    Text("A8 ${oneNativeGrouped(n)}")
                }
                Text("B1 ${count}")
                Text("B2 " + String(count))
                Text("B3 %d".format(count))
                Text("B4 ${String(count)}")
                Text(stringResource(R.string.table_lld, oneNativeGrouped(count)))
                Text(stringResource(R.string.padded_lld, small))
                Text(pluralStringResource(R.plurals.items_lld, count.toInt(), oneNativeGrouped(count)))
                Text(stringResource(R.string.swapped_lld_lld, oneNativeGrouped(small), oneNativeGrouped(count)))
                Text(stringResource(R.string.table_lld, count))
                for (city in cities) {
                    Text("D ${city.name} ${oneNativeGrouped(city.population)} ${oneNativeGrouped(city.half)}")
                }
                for ((index, city) in cities.withIndex()) {
                    Text("E ${oneNativeGrouped(index + 1)}. ${oneNativeGrouped(city.population)}")
                }
                for (item in cities[0].visits) {
                    Text("F ${oneNativeGrouped(item.steps)} ${oneNativeGrouped(item.id)}")
                }
                TextButton(onClick = { count += 1 }) {
                    Text("G ${oneNativeGrouped(count)}")
                }
                Row {
                    Icon(imageVector = Icons.Default.StarBorder, contentDescription = null)
                    Spacer(modifier = Modifier.width(4.dp))
                    Text("H ${oneNativeGrouped(count)}")
                }
                Text("I ${oneNativeGrouped(count)} x", style = MaterialTheme.typography.bodySmall)
            }
        }
    }
}
