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
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.material3.MaterialTheme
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
import androidx.constraintlayout.compose.atLeast


@Composable fun WMFTodayContinueReadingWidgetViewControllerScreen() {
    val safeInsets = WindowInsets.safeContent.asPaddingValues()
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (imageView, titleLabel, textLabel, daysAgoView, emptyView) = createRefs()
        Box(modifier = Modifier.constrainAs(imageView) {
            end.linkTo(parent.end, margin = 15.dp)
            start.linkTo(titleLabel.end, margin = 8.dp)
            centerVerticallyTo(parent)
            height = Dimension.value(86.dp)
            width = Dimension.value(86.dp)
        }) // ONENATIVE-REVIEW: UIImageView 'imageView' — no image asset resolved
        Text(
            text = " ",
            style = MaterialTheme.typography.titleMedium,
            modifier = Modifier.constrainAs(titleLabel) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 10.dp))
            start.linkTo(parent.start, margin = 16.dp)
        }
        )
        Text(
            text = " ",
            style = MaterialTheme.typography.titleSmall,
            modifier = Modifier.constrainAs(textLabel) {
            top.linkTo(titleLabel.bottom)
            start.linkTo(parent.start, margin = 16.dp)
        }
        )
        ConstraintLayout(modifier = Modifier.constrainAs(daysAgoView) {
            bottom.linkTo(parent.bottom, margin = (safeInsets.calculateBottomPadding() + 10.dp))
            start.linkTo(parent.start, margin = 16.dp)
            height = Dimension.value(20.dp)
        }.alpha(0f).clearAndSetSemantics { }.pointerInput(Unit) { awaitPointerEventScope { while (true) { awaitPointerEvent(androidx.compose.ui.input.pointer.PointerEventPass.Initial).changes.forEach { it.consume() } } } }) {
            val daysAgoLabel = createRef()
            Text(
                text = " ",
                style = MaterialTheme.typography.labelMedium,
                modifier = Modifier.constrainAs(daysAgoLabel) {
                start.linkTo(parent.start, margin = 6.dp)
                top.linkTo(parent.top)
                end.linkTo(parent.end, margin = 6.dp)
                bottom.linkTo(parent.bottom)
                width = Dimension.fillToConstraints
                height = Dimension.fillToConstraints
            }
            )
        }
        ConstraintLayout(modifier = Modifier.constrainAs(emptyView) {
            start.linkTo(parent.start, margin = 16.dp)
            centerVerticallyTo(parent)
            end.linkTo(parent.end, margin = 16.dp)
            width = Dimension.fillToConstraints
        }) {
            val (emptyDescriptionLabel, emptyTitleLabel) = createRefs()
            Text(
                text = "Explore Wikipedia for more articles to read",
                style = MaterialTheme.typography.titleSmall,
                modifier = Modifier.constrainAs(emptyDescriptionLabel) {
                top.linkTo(emptyTitleLabel.bottom)
                start.linkTo(parent.start)
                top.linkTo(emptyTitleLabel.bottom)
                end.linkTo(parent.end)
                bottom.linkTo(parent.bottom)
                height = Dimension.preferredWrapContent.atLeast(21.dp)
                width = Dimension.fillToConstraints
            }
            )
            Text(
                text = "No recently read articles",
                style = MaterialTheme.typography.titleMedium,
                modifier = Modifier.constrainAs(emptyTitleLabel) {
                top.linkTo(parent.top)
                end.linkTo(parent.end)
                start.linkTo(parent.start)
                height = Dimension.preferredWrapContent.atLeast(21.dp)
                width = Dimension.fillToConstraints
            }
            )
        }
    }
}
