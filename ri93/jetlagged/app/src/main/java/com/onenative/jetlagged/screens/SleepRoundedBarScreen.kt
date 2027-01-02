package com.onenative.jetlagged.screens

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

@Composable
fun SleepRoundedBarScreen(sleepData: SleepDayData, transition: OneNativeTransition<Boolean>) {
    var motionsEnd by remember { mutableStateOf(Date.distantPast) }
    // ONENATIVE-REVIEW (confidence: low): not translated — the project's Swift does not state its type here. Original Swift: .spring(stiffness = 200, damping = 21.213)
    var heightMotion by remember { mutableStateOf(SleepRoundedBarOneNativeMotion(TODO("Port from Swift: .spring"), threshold = 0.1)) }
    // ONENATIVE-REVIEW (confidence: low): not translated — the project's Swift does not state its type here. Original Swift: .spring(stiffness = 200, damping = 21.213)
    var animationProgressMotion by remember { mutableStateOf(SleepRoundedBarOneNativeMotion(TODO("Port from Swift: .spring"), threshold = 0.01)) }
    fun heightTargetGetter(): Float {
        return if (transition.targetState) 100f else 24f
    }
    val heightTarget: CGFloat by OneNativeComputed(::heightTargetGetter)
    fun animationProgressTargetGetter(): Float {
        return if (transition.targetState) 1f else 0f
    }
    val animationProgressTarget: CGFloat by OneNativeComputed(::animationProgressTargetGetter)

    // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
    // TimelineView(.animation(minimumInterval: nil, paused: Date() >= motionsEnd)) { timeline in
    //             let now = Date()
    //             let height: CGFloat = CGFloat(heightMotion.current(at: now, target: Double(heightTarget)))
    //             let animationProgress: CGFloat = CGFloat(animationProgressMotion.current(at: now, target: Double(animationProgressTarget)))
    //             Spacer()
    //                 .frame(maxWidth: .infinity)
    //                 .frame(height: height)
    //                 .drawWithCache { cache in
    //                     let sleepGradientBarColorStopsValue: [(CGFloat, Color)] = sleepGradientBarColorStops()
    //                     let textMeasurer: TextMeasurer = TextMeasurer()
    //                     let width: CGFloat = cache.canvasSize.width
    //                     let cornerRadiusStartPx: CGFloat = cache.toPx(2)
    //                     let collapsedCornerRadiusPx: CGFloat = cache.toPx(10)
    //                     let animatedCornerRadius = CornerRadius(x: lerp(cornerRadiusStartPx, collapsedCornerRadiusPx, (1 - animationProgress)))
    //                     let lineThicknessPx: CGFloat = cache.toPx(lineThickness)
    //                     let roundedRectPath = DrawPath()
    //                     roundedRectPath.addRoundRect(roundRect: RoundRect(rect: Rect(offset: Offset(x: 0.0, y: -lineThicknessPx / 2.0), size: Size(width: cache.canvasSize.width + lineThicknessPx * 2, height: cache.canvasSize.height + lineThicknessPx)), cornerRadius: animatedCornerRadius))
    //                     let roundedCornerStroke = DrawStyle.stroke(width: lineThicknessPx, cap: StrokeCap.Round, join: StrokeJoin.Round, pathEffect: PathEffect.cornerPathEffect(radius: cornerRadiusStartPx * animationProgress))
    //                     let barHeightPx: CGFloat = cache.toPx(barHeight)
    //                     let sleepGraphPath = generateSleepPath(cache.canvasSize, sleepData, width, barHeightPx, animationProgress, cache.toPx(lineThickness) / 2.0)
    //                     let gradientBrush = Brush.verticalGradient(colorStops: sleepGradientBarColorStopsValue, startY: 0.0, endY: CGFloat(SleepType.allCases.count) * barHeightPx)
    //                     let textResult = textMeasurer.measure(text: AnnotatedString(sleepData.sleepScoreEmoji))
    //                     return cache.onDrawBehind { scope in
    //                         scope.drawSleepBar(roundedRectPath, sleepGraphPath, gradientBrush, roundedCornerStroke, animationProgress, textResult, cornerRadiusStartPx)
    //                     }
    //                 }
    //         }
    // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
    // .onAppear {
    //             heightMotion.seed(Double(heightTarget))
    //             animationProgressMotion.seed(Double(animationProgressTarget))
    //         }
    //         .onChange(of: heightTarget) { target in
    //             heightMotion.retarget(to: Double(target), at: Date())
    //             motionsEnd = max(motionsEnd, heightMotion.end)
    //         }
    //         .onChange(of: animationProgressTarget) { target in
    //             animationProgressMotion.retarget(to: Double(target), at: Date())
    //             motionsEnd = max(motionsEnd, animationProgressMotion.end)
    //         }
    //         .task(id: motionsEnd) {
    //             // Pauses the timeline once every motion is settled: the body reads motionsEnd.
    //             let wait = motionsEnd.timeIntervalSinceNow
    //             guard wait > 0 else { return }
    //             try? await kotlinx.coroutines.delay((wait * 1000).toLong())
    //             if !Task.isCancelled { motionsEnd = .distantPast }
    //         }
}
