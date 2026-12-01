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
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.LinearProgressIndicator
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


@Composable fun SavedProgressViewControllerScreen() {
    var progressViewProgress by remember { mutableStateOf(0.5f) }
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val container1 = createRef()
        ConstraintLayout(modifier = Modifier.constrainAs(container1) {
            top.linkTo(parent.top)
            bottom.linkTo(parent.bottom)
            start.linkTo(parent.start)
            end.linkTo(parent.end)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        }) {
            val (progressView, label) = createRefs()
            LinearProgressIndicator(
                progress = { progressViewProgress },
                modifier = Modifier.constrainAs(progressView) {
                centerHorizontallyTo(parent)
                bottom.linkTo(parent.bottom, margin = 10.dp)
                width = Dimension.value(260.dp)
            }
            )
            Text(
                text = "Progress Message",
                style = MaterialTheme.typography.bodySmall,
                modifier = Modifier.constrainAs(label) {
                start.linkTo(parent.start, margin = 10.dp)
                top.linkTo(parent.top, margin = 10.dp)
                end.linkTo(parent.end, margin = 10.dp)
                bottom.linkTo(progressView.top, margin = 10.dp)
                width = Dimension.fillToConstraints
                height = Dimension.fillToConstraints
            }
            )
        }
    }
}
