package com.onenative.ri320light.screens

import com.onenative.ri320light.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.ui.unit.sp
import androidx.compose.ui.graphics.Color
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.displayCutout
import androidx.compose.foundation.layout.systemBars
import androidx.compose.foundation.layout.union
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout


@Composable fun FixedViewControllerScreen(controller: FixedViewController = remember { FixedViewController().also { it.loadIfNeeded() } }) {
    val button1Text by controller.button1::shownTitle
    fun backTapped() {
        controller.backTapped(controller.button1)
    }
    val safeInsets = controllerSafeArea()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    ConstraintLayout(modifier = Modifier.fillMaxSize().background(Color(0xFFFFFFFF))) {
        val (label1, label2, button1) = createRefs()
        Text(
            text = "Dark text on white",
            fontSize = 20.sp,
            color = Color(0xFF000000),
            modifier = Modifier.constrainAs(label1) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 60.dp))
            centerHorizontallyTo(parent)
        }
        )
        Text(
            text = "Black text",
            fontSize = 20.sp,
            color = Color(0xFF000000),
            modifier = Modifier.constrainAs(label2) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 120.dp))
            centerHorizontallyTo(parent)
        }
        )
        Box(modifier = Modifier.constrainAs(button1) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 180.dp))
            centerHorizontallyTo(parent)
        }.outlet(controller.button1), propagateMinConstraints = true) {
        Button(
            onClick = { controller.button1.sendActions(UIControl.Event.touchUpInside); backTapped() },
            enabled = controller.button1.isEnabled,
            modifier = Modifier
        ) {
            Text(button1Text)
        }
        OutletSubviews(controller.button1)
        }
    }
}
