package com.onenative.ri20.screens

import com.onenative.ri20.support.*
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
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Scaffold
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.safeContent
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout



@OptIn(ExperimentalMaterial3Api::class) @Composable fun Ri20DetailViewControllerScreen() {
    val safeInsets = WindowInsets.safeContent.asPaddingValues()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    Scaffold(topBar = {
        TopAppBar(
            title = { Text("Detail") },
        )
    }) { padding ->
        ConstraintLayout(modifier = Modifier.fillMaxSize().padding(padding)) {
        val label1 = createRef()
        Text(
            text = "This is Detail",
            fontSize = 17.sp,
            modifier = Modifier.constrainAs(label1) {
            top.linkTo(parent.top, margin = 20.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
        }
        )
    }
    }
}
