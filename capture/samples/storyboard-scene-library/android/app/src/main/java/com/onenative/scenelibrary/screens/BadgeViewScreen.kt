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
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension


@Composable fun BadgeViewScreen() {
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (titleLabel, countLabel) = createRefs()
        Text(
            text = "New",
            fontSize = 17.sp,
            modifier = Modifier.constrainAs(titleLabel) {
            start.linkTo(parent.start, margin = 12.dp)
            top.linkTo(parent.top, margin = 10.dp)
            width = Dimension.value(100.dp)
            height = Dimension.value(24.dp)
        }
        )
        Text(
            text = "3 items",
            fontSize = 17.sp,
            modifier = Modifier.constrainAs(countLabel) {
            end.linkTo(parent.end, margin = 12.dp)
            bottom.linkTo(parent.bottom, margin = 10.dp)
            width = Dimension.value(100.dp)
            height = Dimension.value(24.dp)
        }
        )
    }
}
