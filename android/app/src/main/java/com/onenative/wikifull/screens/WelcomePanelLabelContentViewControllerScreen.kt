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
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension


@Composable fun WelcomePanelLabelContentViewControllerScreen() {
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val label = createRef()
        Text(
            text = "Label",
            style = MaterialTheme.typography.titleSmall,
            modifier = Modifier.constrainAs(label) {
            bottom.linkTo(parent.bottom, margin = 50.dp)
            start.linkTo(parent.start)
            top.linkTo(parent.top)
            end.linkTo(parent.end)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        }
        )
    }
}
