package com.onenative.wikifull.screens

import com.onenative.wikifull.support.*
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
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.safeContent
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension


@Composable fun WMFBarButtonItemPopoverMessageViewControllerScreen() {
    val safeInsets = WindowInsets.safeContent.asPaddingValues()
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val container1 = createRef()
        ConstraintLayout(modifier = Modifier.constrainAs(container1) {
            start.linkTo(parent.start, margin = 8.dp)
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 10.dp))
            end.linkTo(parent.end, margin = 8.dp)
            bottom.linkTo(parent.bottom, margin = (safeInsets.calculateBottomPadding() + 10.dp))
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        }) {
            val (titleLabel, messageLabel) = createRefs()
            Text(
                text = "Title",
                fontSize = 16.sp,
                modifier = Modifier.constrainAs(titleLabel) {
                end.linkTo(parent.end)
                top.linkTo(parent.top)
                start.linkTo(parent.start)
                width = Dimension.fillToConstraints
            }
            )
            Text(
                text = "Message",
                fontSize = 14.sp,
                modifier = Modifier.constrainAs(messageLabel) {
                top.linkTo(titleLabel.bottom, margin = 4.dp)
                start.linkTo(parent.start)
                end.linkTo(parent.end)
                bottom.linkTo(parent.bottom)
                width = Dimension.fillToConstraints
                height = Dimension.fillToConstraints
            }
            )
        }
    }
}
