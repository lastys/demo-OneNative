package com.onenative.jetlagged.screens

import androidx.compose.ui.geometry.Rect
import java.util.Date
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

data class SleepRoundedBarOneNativeMotion(val curve: Curve, val threshold: Double, val from: Double = 0.0, val to: Double = 0.0, val velocity: Double = 0.0, val start: Any = Date.distantPast, val seeded: Boolean = false, val end: Any = Date.distantPast) {
    fun current(at: java.util.Date, target: Double): Double {
        return if (seeded) state(at = at).first else target
    }
    fun seed(value: Double): SleepRoundedBarOneNativeMotion {
        var changed = this
        if (!(!changed.seeded)) { return changed }
        changed = changed.copy(from = value)
        changed = changed.copy(to = value)
        changed = changed.copy(seeded = true)
        return changed
    }
    fun retarget(to: Double, at: java.util.Date): SleepRoundedBarOneNativeMotion {
        var changed = this
        val current = if (changed.seeded) changed.state(at = at) else Pair(to, 0.0)
        changed = changed.copy(from = current.first)
        changed = changed.copy(velocity = current.second)
        changed = changed.copy(to = to)
        changed = changed.copy(start = at)
        changed = changed.copy(seeded = true)
        changed = changed.copy(end = java.util.Date(at.time + ((changed.settleTime()) * 1000.0).toLong()))
        return changed
    }
    fun state(at: java.util.Date): Pair<Double, Double> {
        if (at >= end) { return Pair(to, 0) }
                    val t = maxOf(0, ((at.time - start.time) / 1000.0))
        when (curve) {
            is Curve.tween -> {
                val duration = (curve as Curve.tween).duration
                val delay = (curve as Curve.tween).delay
                val easing = (curve as Curve.tween).easing
                val p = minOf(1, maxOf(0, (t - delay) / maxOf(duration, 0.000_001)))
                val eased = easing?.let { SleepRoundedBarOneNativeMotion.ease(p, it) } ?: p
                return Pair(from + (to - from) * eased, 0)
            }
            is Curve.spring -> {
                val stiffness = (curve as Curve.spring).stiffness
                val damping = (curve as Curve.spring).damping
                val s = SleepRoundedBarOneNativeMotion.spring(x0 = from - to, v0 = velocity, stiffness = stiffness, damping = damping, t = t)
                return Pair(to + s.first, s.second)
            }
            else -> throw IllegalStateException("unreachable")
        }
    }
    fun settleTime(): Double {
        when (curve) {
            is Curve.tween -> {
                val duration = (curve as Curve.tween).duration
                val delay = (curve as Curve.tween).delay
                return duration + delay
            }
            is Curve.spring -> {
                val stiffness = (curve as Curve.spring).stiffness
                val damping = (curve as Curve.spring).damping
                var t = 0.0
                while (t < 30) {
                val s = SleepRoundedBarOneNativeMotion.spring(x0 = from - to, v0 = velocity, stiffness = stiffness, damping = damping, t = t)
                if (kotlin.math.abs(s.first) < threshold && kotlin.math.abs(s.second) < threshold) { return t }
                t += 1.0 / 240
                }
                return 30.0
            }
            else -> throw IllegalStateException("unreachable")
        }
    }
    sealed class Curve {
        data class spring(val stiffness: Double, val damping: Double) : Curve()
        data class tween(val duration: Double, val delay: Double, val easing: Tuple4<Double, Double, Double, Double>?) : Curve()
    }
    companion object {
        fun spring(x0: Double, v0: Double, stiffness: Double, damping: Double, t: Double): Pair<Double, Double> {
            val w0 = stiffness.squareRoot()
            val zeta = damping / (2 * w0)
            if (zeta < 1 - 1e-9) {
                val wd = w0 * (1 - zeta * zeta).squareRoot()
                val b = (v0 + zeta * w0 * x0) / wd
                val decay = exp(-zeta * w0 * t)
                val c = cos(wd * t)
                val s = sin(wd * t)
                return Pair(decay * (x0 * c + b * s), decay * ((b * wd - zeta * w0 * x0) * c - (x0 * wd + zeta * w0 * b) * s))
            } else if (zeta <= 1 + 1e-9) {
                val decay = exp(-w0 * t)
                val b = v0 + w0 * x0
                return Pair((x0 + b * t) * decay, (b - w0 * (x0 + b * t)) * decay)
            } else {
                val root = (zeta * zeta - 1).squareRoot()
                val r1 = -w0 * (zeta - root)
                val r2 = -w0 * (zeta + root)
                val c2 = (v0 - r1 * x0) / (r2 - r1)
                val c1 = x0 - c2
                return Pair(c1 * exp(r1 * t) + c2 * exp(r2 * t), c1 * r1 * exp(r1 * t) + c2 * r2 * exp(r2 * t))
            }
        }
        // ONENATIVE-REVIEW (confidence: low): not translated — the body uses a nested function declaration. Original Swift:
        // func ease(_ x: Double, _ points: (Double, Double, Double, Double)) -> Double {
        //     func curve(_ t: Double, _ a: Double, _ b: Double) -> Double {
        //         let u = 1 - t
        //         return 3 * u * u * t * a + 3 * u * t * t * b + t * t * t
        //     }
        //     var low = 0.0
        //     var high = 1.0
        //     for _ in 0..<32 {
        //         let mid = (low + high) / 2
        //         if curve(mid, points.0, points.2) < x { low = mid } else { high = mid }
        //     }
        //     return curve((low + high) / 2, points.1, points.3)
        // }
        fun ease(x: Double, points: Tuple4<Double, Double, Double, Double>): Double {
            TODO("Port from Swift: ease")
        }
    }
}

val barHeight: Float = 24.0f
val lineThickness: Float = 2.0f
fun generateSleepPath(canvasSize: Size, sleepData: SleepDayData, width: Float, barHeightPx: Float, heightAnimation: Float, lineThicknessPx: Float): DrawPath {
    val path = DrawPath()
    var previousPeriod: SleepPeriod? = null
    path.moveTo(x = 0.0, y = 0.0)
    for (period in sleepData.sleepPeriods) {
        val percentageOfTotal: Float = sleepData.fractionOfTotalTime(sleepPeriod = period)
        val periodWidth: Float = percentageOfTotal.toFloat() * width
        val startOffsetPercentage: Float = sleepData.minutesAfterSleepStart(sleepPeriod = period).toFloat() / sleepData.totalTimeInBed.toMinutes().toFloat()
        val halfBarHeight: Float = canvasSize.height / SleepType.allCases.count().toFloat() / 2.0
        val offset: Float = if (previousPeriod == null) 0.0 else halfBarHeight
        val offsetY: Float = lerp(0.0, period.type.heightSleepType().toFloat() * canvasSize.height, heightAnimation)
        previousPeriod?.let { previousPeriod ->
            path.lineTo(x = startOffsetPercentage * width + lineThicknessPx, y = offsetY + offset)
        }
        path.addRect(rect = Rect(offset = Offset(x = startOffsetPercentage * width + lineThicknessPx, y = offsetY), size = { a, b, c -> var copy = a
        copy.width = b; copy.height = c; copy }(canvasSize, periodWidth, barHeightPx)))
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
