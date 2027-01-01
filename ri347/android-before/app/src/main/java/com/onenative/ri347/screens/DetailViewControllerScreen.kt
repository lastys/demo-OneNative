package com.onenative.ri347.screens

import com.onenative.ri347.support.*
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
import androidx.constraintlayout.compose.Dimension


@Composable fun DetailViewControllerScreen(controller: DetailViewController = remember { DetailViewController().also { it.loadIfNeeded() } }) {
    val detailLabelText by controller.detailLabel::shown
    val button1Text by controller.button1::shownTitle
    fun detailTapped() {
        controller.detailTapped(controller.button1)
    }
    val safeInsets = controllerSafeArea()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (detailLabel, button1) = createRefs()
        Text(
            text = detailLabelText,
            fontSize = 20.sp,
            modifier = Modifier.constrainAs(detailLabel) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 20.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.outlet(controller.detailLabel)
        )
        Box(modifier = Modifier.constrainAs(button1) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 70.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.outlet(controller.button1), propagateMinConstraints = true) {
        Button(
            onClick = { controller.button1.sendActions(UIControl.Event.touchUpInside); detailTapped() },
            enabled = controller.button1.isEnabled,
            modifier = Modifier
        ) {
            Text(button1Text)
        }
        OutletSubviews(controller.button1)
        }
    }
}
