package com.onenative.s321.screens

import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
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

@Composable
fun DetailControllerScreen(name: String = "", onDetailControllerDidPick: (String) -> Unit = {}, onDetailControllerDidCancel: () -> Unit = {}) {
    var labelText by remember { mutableStateOf("") }
    fun picked() {
        onDetailControllerDidPick(name)
    }
    fun cancelled() {
        onDetailControllerDidCancel()
    }
    LaunchedEffect(Unit) {
        fun viewDidLoad() {
            labelText = name
        }
        viewDidLoad()
    }
    val safeInsets = WindowInsets.systemBars.union(WindowInsets.displayCutout).asPaddingValues()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (label, pick, cancel) = createRefs()
        Text(
            text = labelText,
            modifier = Modifier.constrainAs(label) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 0.dp))
            start.linkTo(parent.start)
        }
        )
        Button(
            onClick = { picked() },
            modifier = Modifier.constrainAs(pick) {
            top.linkTo(label.bottom)
            start.linkTo(parent.start)
        }
        ) {
            Text("Pick")
        }
        Button(
            onClick = { cancelled() },
            modifier = Modifier.constrainAs(cancel) {
            top.linkTo(pick.bottom)
            start.linkTo(parent.start)
        }
        ) {
            Text("Cancel")
        }
    }
}
