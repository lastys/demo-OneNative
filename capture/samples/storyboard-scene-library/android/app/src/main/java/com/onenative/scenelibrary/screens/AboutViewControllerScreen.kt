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


@Composable fun AboutViewControllerScreen() {
    val safeInsets = WindowInsets.systemBars.union(WindowInsets.displayCutout).asPaddingValues()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (label1, label2) = createRefs()
        Text(
            text = "About",
            fontSize = 17.sp,
            modifier = Modifier.constrainAs(label1) {
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 20.dp))
            height = Dimension.value(30.dp)
            width = Dimension.fillToConstraints
        }
        )
        Text(
            text = "A scene no segue joins",
            fontSize = 17.sp,
            modifier = Modifier.constrainAs(label2) {
            start.linkTo(label1.start)
            end.linkTo(label1.end)
            bottom.linkTo(parent.bottom, margin = (safeInsets.calculateBottomPadding() + 20.dp))
            height = Dimension.value(30.dp)
            width = Dimension.fillToConstraints
        }
        )
    }
}
