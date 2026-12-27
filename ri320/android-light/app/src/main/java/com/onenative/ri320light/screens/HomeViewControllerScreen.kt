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


@Composable fun HomeViewControllerScreen(controller: HomeViewController = remember { HomeViewController().also { it.loadIfNeeded() } }) {
    val countLabelText by controller.countLabel::shown
    val button1Text by controller.button1::shownTitle
    val button2Text by controller.button2::shownTitle
    val button3Text by controller.button3::shownTitle
    val button4Text by controller.button4::shownTitle
    fun addTapped() {
        controller.addTapped(controller.button1)
    }
    fun buyTapped() {
        controller.buyTapped(controller.button2)
    }
    fun helpTapped() {
        controller.helpTapped(controller.button3)
    }
    fun fixedTapped() {
        controller.fixedTapped(controller.button4)
    }
    val safeInsets = controllerSafeArea()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (countLabel, button1, button2, button3, button4) = createRefs()
        Text(
            text = countLabelText,
            fontSize = 20.sp,
            modifier = Modifier.constrainAs(countLabel) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 60.dp))
            centerHorizontallyTo(parent)
        }.outlet(controller.countLabel)
        )
        Box(modifier = Modifier.constrainAs(button1) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 120.dp))
            centerHorizontallyTo(parent)
        }.outlet(controller.button1), propagateMinConstraints = true) {
        Button(
            onClick = { controller.button1.sendActions(UIControl.Event.touchUpInside); addTapped() },
            enabled = controller.button1.isEnabled,
            modifier = Modifier
        ) {
            Text(button1Text)
        }
        OutletSubviews(controller.button1)
        }
        Box(modifier = Modifier.constrainAs(button2) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 180.dp))
            centerHorizontallyTo(parent)
        }.outlet(controller.button2), propagateMinConstraints = true) {
        Button(
            onClick = { controller.button2.sendActions(UIControl.Event.touchUpInside); buyTapped() },
            enabled = controller.button2.isEnabled,
            modifier = Modifier
        ) {
            Text(button2Text)
        }
        OutletSubviews(controller.button2)
        }
        Box(modifier = Modifier.constrainAs(button3) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 240.dp))
            centerHorizontallyTo(parent)
        }.outlet(controller.button3), propagateMinConstraints = true) {
        Button(
            onClick = { controller.button3.sendActions(UIControl.Event.touchUpInside); helpTapped() },
            enabled = controller.button3.isEnabled,
            modifier = Modifier
        ) {
            Text(button3Text)
        }
        OutletSubviews(controller.button3)
        }
        Box(modifier = Modifier.constrainAs(button4) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 300.dp))
            centerHorizontallyTo(parent)
        }.outlet(controller.button4), propagateMinConstraints = true) {
        Button(
            onClick = { controller.button4.sendActions(UIControl.Event.touchUpInside); fixedTapped() },
            enabled = controller.button4.isEnabled,
            modifier = Modifier
        ) {
            Text(button4Text)
        }
        OutletSubviews(controller.button4)
        }
    }
}
