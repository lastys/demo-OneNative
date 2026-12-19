// ri-52 capture harness (not OneNative output): the three drawings side by side with the iOS app, each in a 200 x 120 dp grey frame.
//   1. BadgeViewCanvas: OneNative's output for the UIKit BadgeView (iOS shows the original).
//   2. SwiftCanvasViewScreen: OneNative's output for the SwiftUI Canvas (iOS shows the original).
//   3. ComposeCanvasScreen: the original Compose Canvas (iOS shows OneNative's ComposeCanvasScreenView).
package com.onenative.canvasunits

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.foundation.layout.size
import androidx.compose.ui.ExperimentalComposeUiApi
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.testTagsAsResourceId
import androidx.compose.ui.unit.dp
import com.onenative.canvasunits.screens.BadgeViewCanvas
import com.onenative.canvasunits.screens.SwiftCanvasViewScreen

class MainActivity : ComponentActivity() {
    @OptIn(ExperimentalComposeUiApi::class)
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val frame = Color(0xFFE0E0E0)
        setContent {
            Column(
                modifier = Modifier.fillMaxSize().background(Color.White).safeDrawingPadding().padding(start = 24.dp, top = 24.dp).semantics { testTagsAsResourceId = true },
                verticalArrangement = Arrangement.spacedBy(24.dp),
            ) {
                Box(Modifier.size(200.dp, 120.dp).background(frame).testTag("uikit")) {
                    BadgeViewCanvas(Modifier.size(200.dp, 120.dp))
                }
                Box(Modifier.background(frame).testTag("swiftui")) { SwiftCanvasViewScreen() }
                Box(Modifier.background(frame).testTag("compose")) { ComposeCanvasScreen() }
            }
        }
    }
}
