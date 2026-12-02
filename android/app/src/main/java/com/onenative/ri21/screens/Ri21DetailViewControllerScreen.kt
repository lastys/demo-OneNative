package com.onenative.ri21.screens

import com.onenative.ri21.support.*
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
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Scaffold
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.safeContent
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension



@OptIn(ExperimentalMaterial3Api::class) @Composable fun Ri21DetailViewControllerScreen(contactName: String = "") {
    var nameLabelText by remember { mutableStateOf("Name") }
    LaunchedEffect(Unit) {
        fun viewDidLoad() {
            nameLabelText = contactName
        }
        viewDidLoad()
    }
    val safeInsets = WindowInsets.safeContent.asPaddingValues()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    Scaffold(topBar = {
        TopAppBar(
            title = { Text("Contact") },
        )
    }) { padding ->
        ConstraintLayout(modifier = Modifier.fillMaxSize().padding(padding)) {
        val (nameLabel, badgeView) = createRefs()
        Text(
            text = nameLabelText,
            fontSize = 24.sp,
            fontWeight = FontWeight.Bold,
            modifier = Modifier.constrainAs(nameLabel) {
            top.linkTo(parent.top, margin = 20.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
        }
        )
        Box(modifier = Modifier.constrainAs(badgeView) {
            top.linkTo(nameLabel.bottom, margin = 20.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            width = Dimension.value(200.dp)
            height = Dimension.value(44.dp)
        }) {
            Ri21BadgeViewScreen()
        }
    }
    }
}
