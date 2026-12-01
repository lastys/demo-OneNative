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
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.ui.draw.alpha
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension


@Composable fun InsertMediaSearchResultPreviewingViewControllerScreen() {
    var activityIndicatorAnimating by remember { mutableStateOf(true) }
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (imageView, imageInfoViewContainer, activityIndicator) = createRefs()
        Box(modifier = Modifier.constrainAs(imageView) {
            top.linkTo(parent.top)
            start.linkTo(parent.start)
            end.linkTo(parent.end)
            width = Dimension.fillToConstraints
        }) // ONENATIVE-REVIEW: UIImageView 'imageView' — no image asset resolved
        Box(modifier = Modifier.constrainAs(imageInfoViewContainer) {
            start.linkTo(parent.start)
            bottom.linkTo(imageView.bottom)
            bottom.linkTo(parent.bottom)
            end.linkTo(parent.end)
            width = Dimension.fillToConstraints
        })
        CircularProgressIndicator(
            modifier = Modifier.constrainAs(activityIndicator) {
            centerVerticallyTo(parent)
            centerHorizontallyTo(parent)
        }.alpha(if (activityIndicatorAnimating) 1f else 0f)
        )
    }
}
