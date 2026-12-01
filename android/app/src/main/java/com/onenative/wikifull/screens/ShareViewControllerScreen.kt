package com.onenative.wikifull.screens

import com.onenative.demo.R
import com.onenative.wikifull.support.*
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
import androidx.compose.material3.MaterialTheme
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.Image
import androidx.compose.ui.res.painterResource
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.safeContent
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension
import androidx.constraintlayout.compose.atLeast


@Composable fun ShareViewControllerScreen(onBack: () -> Unit = {}) {
    fun cancel() {
        onBack()
    }
    val safeInsets = WindowInsets.safeContent.asPaddingValues()
    val isRegularWidth = LocalConfiguration.current.screenWidthDp >= 600 && LocalConfiguration.current.screenHeightDp >= 480
    val isCompactHeight = LocalConfiguration.current.screenHeightDp < 480
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (busyView, cancelButton, imageView) = createRefs()
        ConstraintLayout(modifier = Modifier.constrainAs(busyView) {
            centerVerticallyTo(parent)
            centerHorizontallyTo(parent)
        }) {
            val (imageView1, busyLabel) = createRefs()
            Image(
                painter = painterResource(id = R.drawable.share_building),
                contentDescription = null,
                modifier = Modifier.constrainAs(imageView1) {
                centerHorizontallyTo(parent)
                top.linkTo(parent.top)
                width = Dimension.value(134.dp)
                height = Dimension.value(76.dp)
            }
            )
            Text(
                text = "Building Share-a-fact card...",
                style = MaterialTheme.typography.titleMedium,
                modifier = Modifier.constrainAs(busyLabel) {
                end.linkTo(parent.end, margin = 8.dp)
                bottom.linkTo(parent.bottom, margin = 23.dp)
                start.linkTo(parent.start, margin = 8.dp)
                top.linkTo(imageView1.bottom, margin = 23.dp)
                width = Dimension.preferredWrapContent.atLeast(225.dp)
                height = Dimension.fillToConstraints
            }
            )
        }
        Button(
            onClick = { cancel() },
            modifier = Modifier.constrainAs(cancelButton) {
            centerHorizontallyTo(parent)
            bottom.linkTo(parent.bottom, margin = (safeInsets.calculateBottomPadding() + 27.dp))
        }
        ) {
            Text("Cancel", style = MaterialTheme.typography.titleMedium)
        }
        Box(modifier = Modifier.constrainAs(imageView) {
            centerHorizontallyTo(parent)
            centerVerticallyTo(parent)
        }) // ONENATIVE-REVIEW: UIImageView 'imageView' — no image asset resolved
    }
}
