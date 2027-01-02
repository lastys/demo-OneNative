package com.onenative.jetchat.screens

import com.onenative.jetchat.R
import androidx.compose.ui.res.stringResource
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
fun ChatItemBubbleScreen(message: Message, isUserMe: Boolean, authorClicked: (String) -> Unit, onVideoClick: (videoUri: String, messageText: String) -> Unit = { _, _ -> }, onLikeToggled: (messageId: String) -> Unit = { _ -> }) {
    var motionsEnd by remember { mutableStateOf(Date.distantPast) }
    // ONENATIVE-REVIEW (confidence: low): not translated — the project's Swift does not state its type here. Original Swift: .tween(duration = 0.35, delay = 0, easing = (0.4, 0, 0.2, 1))
    var likeProgressMotion by remember { mutableStateOf(ChatItemBubbleOneNativeMotion(TODO("Port from Swift: .tween"), threshold = 0.01)) }
    fun toggleLiked() {
        OneNativeHaptics.impact("heavy")
        onLikeToggled(message.id)
    }

    val isLiked = message.isLiked
    val backgroundBubbleColor = if (isUserMe) MaterialTheme.colorScheme.inversePrimary else MaterialTheme.colorScheme.primaryContainer
    val likeProgressTarget: Float = if (isLiked) 1 else 0
    // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
    // TimelineView(.animation(minimumInterval: nil, paused: Date() >= motionsEnd)) { timeline in
    //             let now = Date()
    //             let likeProgress: CGFloat = CGFloat(likeProgressMotion.current(at: now, target: Double(likeProgressTarget)))
    //             VStack(alignment: .leading, spacing: 0) {
    //                 let hasText = message.content.isNotBlank() || (message.image == nil && message.videoUri == nil)
    //                 if hasText {
    //                     ZStack(alignment: .topLeading) {
    //                         ClickableMessage(message: message, authorClicked: authorClicked)
    //                     }
    //                         .background(isLiked ? Color.clear : backgroundBubbleColor)
    //                         /* declined (no iOS form): .graphicsLayer({ val scale = if (isLiked) 1f + LikeBounceScale * sin(PI.toFloat() * likeProgress) else 1f scaleX = scale scaleY = scale // Grow away from the avatar, anchored at the bubble's pointed corner. transformOrigin = TransformOrigin(pivotFractionX = if (isUserMe) 1f else 0f, pivotFractionY = 0f) }) */
    //                         .onTapGesture(count: 2, perform: { toggleLiked() })
    //                 }
    //                 // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
    //                 // .image?.let { imageRes ->
    //                 //             if (hasText) {
    //                 //                 Spacer(modifier = Modifier.height(4.dp))
    //                 //             }
    //                 //             val painter = painterResource(imageRes)
    //                 //             val intrinsicSize = painter.intrinsicSize
    //                 //             val aspectRatio = if (intrinsicSize.width > 0f && intrinsicSize.height > 0f) {
    //                 //                 intrinsicSize.width / intrinsicSize.height
    //                 //             } else {
    //                 //                 1f
    //                 //             }
    //                 //             Surface(
    //                 //                 color = if (isLiked) Color.Transparent else backgroundBubbleColor,
    //                 //                 shape = bubbleShape,
    //                 //                 border = bubbleBorder,
    //                 //                 modifier = Modifier.pointerInput(Unit) {
    //                 //                     detectTapGestures(onDoubleTap = { toggleLiked() })
    //                 //                 },
    //                 //             ) {
    //                 //                 Box(
    //                 //                     // Animates the 8dp frame that reveals the heart mesh around a liked image.
    //                 //                     modifier = Modifier
    //                 //                         .animateContentSize()
    //                 //                         .then(
    //                 //                             if (heartMeshPainter != null) {
    //                 //                                 Modifier
    //                 //                                     .background(MaterialTheme.colorScheme.surface)
    //                 //                                     .paint(heartMeshPainter, contentScale = ContentScale.FillBounds)
    //                 //                             } else {
    //                 //                                 Modifier
    //                 //                             },
    //                 //                         ),
    //                 //                 ) {
    //                 //                     Image(
    //                 //                         painter = painter,
    //                 //                         contentScale = ContentScale.Crop,
    //                 //                         modifier = Modifier
    //                 //                             .padding(if (isLiked) 8.dp else 0.dp)
    //                 //                             .sizeIn(maxWidth = 240.dp, maxHeight = 260.dp)
    //                 //                             .aspectRatio(aspectRatio, matchHeightConstraintsFirst = aspectRatio < 1f)
    //                 //                             .clip(bubbleShape),
    //                 //                         contentDescription = stringResource(id = R.string.attached_image),
    //                 //                     )
    //                 //                 }
    //                 //             }
    //                 //         }
    //                 // 
    //                 //         message.videoUri?.let { videoUri ->
    //                 //             if (hasText || message.image != null) {
    //                 //                 Spacer(modifier = Modifier.height(4.dp))
    //                 //             }
    //                 //             Surface(
    //                 //                 color = if (isLiked) Color.Transparent else backgroundBubbleColor,
    //                 //                 shape = bubbleShape,
    //                 //                 border = bubbleBorder,
    //                 //                 modifier = Modifier.pointerInput(Unit) {
    //                 //                     detectTapGestures(onDoubleTap = { toggleLiked() })
    //                 //                 },
    //                 //             ) {
    //                 //                 Box(
    //                 //                     // Animates the 8dp frame that reveals the heart mesh around a liked video.
    //                 //                     modifier = Modifier
    //                 //                         .animateContentSize()
    //                 //                         .then(
    //                 //                             if (heartMeshPainter != null) {
    //                 //                                 Modifier
    //                 //                                     .background(MaterialTheme.colorScheme.surface)
    //                 //                                     .paint(heartMeshPainter, contentScale = ContentScale.FillBounds)
    //                 //                             } else {
    //                 //                                 Modifier
    //                 //                             },
    //                 //                         ),
    //                 //                 ) {
    //                 //                     VideoThumbnail(
    //                 //                         videoUri = videoUri,
    //                 //                         onClick = { onVideoClick(videoUri, message.content) },
    //                 //                         shape = bubbleShape,
    //                 //                         modifier = Modifier
    //                 //                             .padding(if (isLiked) 8.dp else 0.dp)
    //                 //                             .widthIn(max = 260.dp)
    //                 //                             .fillMaxWidth()
    //                 //                             .height(200.dp)
    //                 //                             .clip(bubbleShape),
    //                 //                     )
    //                 //                 }
    //                 //             }
    //                 //         }
    //                 // 
    //                 //         // Liked reaction badge attached to bubble corner
    //                 //         this@Column.AnimatedVisibility(
    //                 //             visible = isLiked,
    //                 // 
    //                 //             enter = expandVertically(expandFrom = Alignment.Top, clip = false) +
    //                 //                 scaleIn(spring(dampingRatio = Spring.DampingRatioMediumBouncy)) +
    //                 //                 fadeIn(),
    //                 //             exit = shrinkVertically(shrinkTowards = Alignment.Top, clip = false) + scaleOut() + fadeOut(),
    //                 //             modifier = Modifier
    //                 //                 .align(Alignment.End)
    //                 //                 .offset(y = (-8).dp)
    //                 //                 .padding(end = 4.dp),
    //                 //         ) {
    //                 //             val badgeShape = RoundedCornerShape(12.dp)
    //                 //             Text(
    //                 //                 text = "❤️",
    //                 //                 fontSize = 12.sp,
    //                 //                 modifier = Modifier
    //                 //                     .border(1.dp, MaterialTheme.colorScheme.onSurface.copy(alpha = 0.15f), badgeShape)
    //                 //                     .background(MaterialTheme.colorScheme.surface, badgeShape)
    //                 //                     .padding(horizontal = 6.dp, vertical = 2.dp),
    //                 //             )
    //                 //         }
    //                 EmptyView()
    //             }
    //         }
    // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
    // .onAppear {
    //             likeProgressMotion.seed(Double(likeProgressTarget))
    //         }
    //         .onChange(of: likeProgressTarget) { target in
    //             likeProgressMotion.retarget(to: Double(target), at: Date())
    //             motionsEnd = max(motionsEnd, likeProgressMotion.end)
    //         }
    //         .task(id: motionsEnd) {
    //             // Pauses the timeline once every motion is settled: the body reads motionsEnd.
    //             let wait = motionsEnd.timeIntervalSinceNow
    //             guard wait > 0 else { return }
    //             try? await kotlinx.coroutines.delay((wait * 1000).toLong())
    //             if !Task.isCancelled { motionsEnd = .distantPast }
    //         }
}
