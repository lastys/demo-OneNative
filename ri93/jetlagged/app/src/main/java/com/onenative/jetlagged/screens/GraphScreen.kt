package com.onenative.jetlagged.screens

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

sealed class DataPoint {
    object NoMeasurement : DataPoint()
    data class Measurement(val value1: Int, val value2: Int, val value3: Int, val value4: Int) : DataPoint()
}

// ONENATIVE-REVIEW (confidence: low): not translated — the body uses `if let`/`while let` optional binding. Original Swift:
// func generateSmoothPath(_ data: [HeartRateData], _ size: Size) -> (DrawPath, DrawPath) {
//     let path = DrawPath()
//     let variancePath = DrawPath()
//     let totalSeconds: Int = 60 * 60 * 24
//     let widthPerSecond: CGFloat = size.width / CGFloat(totalSeconds)
//     let maxValue: Int = data.max(by: { (lhs: HeartRateData, rhs: HeartRateData) -> Bool in lhs.amount < rhs.amount })!.amount
//     let minValue: Int = data.min(by: { (lhs: HeartRateData, rhs: HeartRateData) -> Bool in lhs.amount < rhs.amount })!.amount
//     let graphTop: Int = (CGFloat((maxValue + 5)) / 10.0).roundedToInt() * 10
//     let graphBottom: Int = (CGFloat(minValue) / 10.0).truncatedToInt() * 10
//     let range: Int = graphTop - graphBottom
//     let heightPxPerAmount: CGFloat = size.height / CGFloat(range)
//     var previousX: CGFloat = 0.0
//     var previousY: CGFloat = size.height
//     var previousMaxX: CGFloat = 0.0
//     var previousMaxY: CGFloat = size.height
//     let groupedMeasurements: [DataPoint] = Array(stride(from: 0, through: numberEntries, by: 1)).map { (bracketStart: Int) -> [HeartRateData] in heartRateGraphData.filter { (item: HeartRateData) -> Bool in (item.date.toSecondOfDay() >= bracketStart * bracketInSeconds && item.date.toSecondOfDay() <= (bracketStart + 1) * bracketInSeconds) } }.map { (heartRates: [HeartRateData]) -> DataPoint in
//         if heartRates.isEmpty {
//             return DataPoint.NoMeasurement
//         } else {
//             return DataPoint.Measurement(heartRates.map { (item: HeartRateData) -> Int in item.date.toSecondOfDay() }.average().roundedToInt(), heartRates.min(by: { (lhs: HeartRateData, rhs: HeartRateData) -> Bool in lhs.amount < rhs.amount })!.amount, heartRates.max(by: { (lhs: HeartRateData, rhs: HeartRateData) -> Bool in lhs.amount < rhs.amount })!.amount, heartRates.map { (item: HeartRateData) -> Int in item.amount }.average().roundedToInt())
//         }
//     }
//     for (i, dataPoint) in groupedMeasurements.enumerated() {
//         if i == 0, case let .Measurement(_, _, dataPointMaxHeartRate, dataPointAverageHeartRate) = dataPoint {
//             path.moveTo(x: 0.0, y: size.height - CGFloat((dataPointAverageHeartRate - graphBottom)) * heightPxPerAmount)
//             variancePath.moveTo(x: 0.0, y: size.height - CGFloat((dataPointMaxHeartRate - graphBottom)) * heightPxPerAmount)
//         }
//         if case let .Measurement(dataPointAverageMeasurementTime, _, dataPointMaxHeartRate, dataPointAverageHeartRate) = dataPoint {
//             let x: CGFloat = CGFloat(dataPointAverageMeasurementTime) * widthPerSecond
//             let y: CGFloat = size.height - CGFloat((dataPointAverageHeartRate - graphBottom)) * heightPxPerAmount
//             let controlPoint1 = Offset(x: (x + previousX) / 2.0, y: previousY)
//             let controlPoint2 = Offset(x: (x + previousX) / 2.0, y: y)
//             path.cubicTo(x1: controlPoint1.x, y1: controlPoint1.y, x2: controlPoint2.x, y2: controlPoint2.y, x3: x, y3: y)
//             previousX = x
//             previousY = y
//             let maxX: CGFloat = CGFloat(dataPointAverageMeasurementTime) * widthPerSecond
//             let maxY: CGFloat = size.height - CGFloat((dataPointMaxHeartRate - graphBottom)) * heightPxPerAmount
//             let maxControlPoint1 = Offset(x: (maxX + previousMaxX) / 2.0, y: previousMaxY)
//             let maxControlPoint2 = Offset(x: (maxX + previousMaxX) / 2.0, y: maxY)
//             variancePath.cubicTo(x1: maxControlPoint1.x, y1: maxControlPoint1.y, x2: maxControlPoint2.x, y2: maxControlPoint2.y, x3: maxX, y3: maxY)
//             previousMaxX = maxX
//             previousMaxY = maxY
//         }
//     }
//     var previousMinX: CGFloat = size.width
//     var previousMinY: CGFloat = size.height
//     for (index, dataPoint) in Array(groupedMeasurements.reversed()).enumerated() {
//         let i: Int = 47 - index
//         if i == 47, case let .Measurement(_, dataPointMinHeartRate, _, _) = dataPoint {
//             variancePath.moveTo(x: size.width, y: size.height - CGFloat((dataPointMinHeartRate - graphBottom)) * heightPxPerAmount)
//         }
//         if case let .Measurement(dataPointAverageMeasurementTime, dataPointMinHeartRate, _, _) = dataPoint {
//             let minX: CGFloat = CGFloat(dataPointAverageMeasurementTime) * widthPerSecond
//             let minY: CGFloat = size.height - CGFloat((dataPointMinHeartRate - graphBottom)) * heightPxPerAmount
//             let minControlPoint1 = Offset(x: (minX + previousMinX) / 2.0, y: previousMinY)
//             let minControlPoint2 = Offset(x: (minX + previousMinX) / 2.0, y: minY)
//             variancePath.cubicTo(x1: minControlPoint1.x, y1: minControlPoint1.y, x2: minControlPoint2.x, y2: minControlPoint2.y, x3: minX, y3: minY)
//             previousMinX = minX
//             previousMinY = minY
//         }
//     }
//     return (path, variancePath)
// }
fun generateSmoothPath(data: List<HeartRateData>, size: Size): Pair<DrawPath, DrawPath> {
    TODO("Port from Swift: generateSmoothPath")
}

@Composable
fun GraphScreen(listData: List<HeartRateData>, waveLineColors: List<Color> = JetLaggedTheme.extraColors.heartWave, pathBackground: Color = JetLaggedTheme.extraColors.heartWaveBackground) {
    val _: Void = precondition(!(waveLineColors.count() < 2), "waveLineColors requires 2+ colors")
    Box(contentAlignment = Alignment.TopStart, modifier = Modifier.fillMaxSize())
}
