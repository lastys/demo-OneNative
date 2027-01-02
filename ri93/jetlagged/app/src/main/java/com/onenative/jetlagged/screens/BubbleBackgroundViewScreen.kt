package com.onenative.jetlagged.screens

import kotlinx.coroutines.flow.map
import androidx.compose.animation.core.EaseInOut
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
fun BubbleBackgroundViewScreen(numberBubbles: Int, bubbleColor: Color) {
    var animationStart by remember { mutableStateOf(Date()) }

    val bubbles: List<BackgroundBubbleData> = bubblesKept.value(listOf(numberBubbles)) { val made: List<BackgroundBubbleData> = (0 until numberBubbles step 1).toList().map { _ -> BackgroundBubbleData(startPosition = Offset(x = CGFloat.random(0..<1), y = CGFloat.random(0..<1)), endPosition = Offset(x = CGFloat.random(0..<1), y = CGFloat.random(0..<1)), durationMillis = Int64.random(3000..<10000), easingFunction = EaseInOut, radius = CGFloat.random(0..<1) * 30 + 20) }
    made }
    Box(contentAlignment = Alignment.TopStart) {
        for (bubble in bubbles) {
            // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // TimelineView(.animation) { timeline in
            //                     let elapsed = timeline.date.timeIntervalSince(animationStart)
            //                     let xValueRaw: Double = elapsed / (Double(Int(bubble.durationMillis)) / 1000)
            //                     let xValueFraction: Double = Int(floor(xValueRaw)) % 2 == 0 ? xValueRaw - floor(xValueRaw) : 1 - (xValueRaw - floor(xValueRaw))
            //                     let xValue: CGFloat = lerp(CGFloat(bubble.startPosition.x), CGFloat(bubble.endPosition.x), CGFloat(bubble.easingFunction.transform(xValueFraction)))
            //                     let yValueRaw: Double = elapsed / (Double(Int(bubble.durationMillis)) / 1000)
            //                     let yValueFraction: Double = Int(floor(yValueRaw)) % 2 == 0 ? yValueRaw - floor(yValueRaw) : 1 - (yValueRaw - floor(yValueRaw))
            //                     let yValue: CGFloat = lerp(CGFloat(bubble.startPosition.y), CGFloat(bubble.endPosition.y), CGFloat(bubble.easingFunction.transform(yValueFraction)))
            //                     DrawingView { scope in
            //                         scope.drawCircle(color: bubbleColor, radius: scope.toPx(bubble.radius), center: Offset(x: xValue * scope.canvasSize.width, y: yValue * scope.canvasSize.height))
            //                     }
            //                         .frame(maxWidth: .infinity, maxHeight: .infinity)
            //                 }
        }
    }
}
