package com.onenative.jetlagged.screens

import androidx.compose.ui.geometry.Rect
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

val barHeight: Float = 24.0f
val lineThickness: Float = 2.0f
fun generateSleepPath(canvasSize: Size, sleepData: SleepDayData, width: Float, barHeightPx: Float, heightAnimation: Float, lineThicknessPx: Float): Path {
    val path = Path()
    var previousPeriod: SleepPeriod? = null
    path.moveTo(x = 0.0f, y = 0.0f)
    for (period in sleepData.sleepPeriods) {
        val percentageOfTotal: Float = sleepData.fractionOfTotalTime(sleepPeriod = period)
        val periodWidth: Float = percentageOfTotal.toFloat() * width
        val startOffsetPercentage: Float = sleepData.minutesAfterSleepStart(sleepPeriod = period).toFloat() / sleepData.totalTimeInBed.toMinutes().toFloat()
        val halfBarHeight: Float = canvasSize.height / SleepType.allCases.count().toFloat() / 2.0f
        val offset: Float = if (previousPeriod == null) 0.0f else halfBarHeight
        val offsetY: Float = lerp(0.0f, period.type.heightSleepType().toFloat() * canvasSize.height, heightAnimation)
        previousPeriod?.let { previousPeriod ->
            path.lineTo(x = startOffsetPercentage * width + lineThicknessPx, y = offsetY + offset)
        }
        path.addRect(rect = Rect(offset = Offset(x = startOffsetPercentage * width + lineThicknessPx, y = offsetY), size = canvasSize.copy(width = periodWidth, height = barHeightPx)))
        path.moveTo(x = startOffsetPercentage * width + periodWidth + lineThicknessPx, y = offsetY + halfBarHeight)
        previousPeriod = period
    }
    return path
}
// ONENATIVE-REVIEW (confidence: low): not translated — the body uses a `switch` that isn't the whole body. Original Swift:
// func sleepGradientBarColorStops() -> [(CGFloat, Color)] {
//     return SleepType.allCases.map { (item: SleepType) -> (CGFloat, Color) in
//         ({ () -> CGFloat in
//             switch item {
//             case SleepType.Awake:
//                 return 0.0
//             case SleepType.REM:
//                 return 0.33
//             case SleepType.Light:
//                 return 0.66
//             case SleepType.Deep:
//                 return 1.0
//             }
//         }(), colorForSleepType(item))
//     }
// }
fun sleepGradientBarColorStops(): List<Pair<Float, Color>> {
    TODO("Port from Swift: sleepGradientBarColorStops")
}
fun colorForSleepType(sleepType: SleepType): Color {
    return when (sleepType) {
        SleepType.Awake -> JetLaggedTheme.extraColors.sleepAwake
        SleepType.REM -> JetLaggedTheme.extraColors.sleepRem
        SleepType.Light -> JetLaggedTheme.extraColors.sleepLight
        SleepType.Deep -> JetLaggedTheme.extraColors.sleepDeep
    }
}

@Composable
fun DetailLegendScreen() {
    Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.Top, modifier = Modifier.padding(top = (8).dp)) {
        for (item in SleepType.allCases) {
            LegendItemScreen(sleepType = item)
        }
    }
}
