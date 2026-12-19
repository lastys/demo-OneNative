package com.onenative.scenelibrary.screens

import com.onenative.scenelibrary.support.*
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
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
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


@Composable fun ListViewControllerScreen(onNavigate: (String) -> Unit = {}) {
    val safeInsets = WindowInsets.systemBars.union(WindowInsets.displayCutout).asPaddingValues()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (label1, button1) = createRefs()
        Text(
            text = "Libraries",
            fontSize = 17.sp,
            modifier = Modifier.constrainAs(label1) {
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 20.dp))
            width = Dimension.value(200.dp)
            height = Dimension.value(30.dp)
        }
        )
        Button(
            onClick = { onNavigate("DetailViewController") },
            modifier = Modifier.constrainAs(button1) {
            start.linkTo(label1.start)
            top.linkTo(label1.bottom, margin = 20.dp)
            width = Dimension.value(160.dp)
            height = Dimension.value(44.dp)
        }
        ) {
            Text("Open detail")
        }
    }
}
