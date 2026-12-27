package com.onenative.ri256.screens

import com.onenative.ri256.support.*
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
import androidx.compose.ui.unit.sp
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.graphics.Color
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Scaffold
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension



@OptIn(ExperimentalMaterial3Api::class) @Composable fun Ri256MainViewControllerScreen() {
    fun messageTapped() {
        AppDelegate.shared.showSaved()
    }
    fun errorTapped() {
        AppDelegate.shared.showRefused()
    }
    fun failureTapped() {
        AppDelegate.shared.showFailure()
    }
    fun helpTapped() {
        AppDelegate.shared.openHelp()
    }
    fun topicTapped() {
        AppDelegate.shared.openTopic()
    }
    Scaffold(topBar = {
        TopAppBar(
            title = { Text("ri-256") },
        )
    }) { padding ->
        ConstraintLayout(modifier = Modifier.fillMaxSize().padding(padding)) {
        val (button1, button2, button3, button4, button5, messageLabel) = createRefs()
        Button(
            onClick = { messageTapped() },
            modifier = Modifier.constrainAs(button1) {
            start.linkTo(parent.start, margin = 20.dp)
            top.linkTo(parent.top, margin = 120.dp)
        }
        ) {
            Text("Show a message from a helper")
        }
        Button(
            onClick = { errorTapped() },
            modifier = Modifier.constrainAs(button2) {
            start.linkTo(parent.start, margin = 20.dp)
            top.linkTo(parent.top, margin = 180.dp)
        }
        ) {
            Text("Show an error from a helper")
        }
        Button(
            onClick = { failureTapped() },
            modifier = Modifier.constrainAs(button3) {
            start.linkTo(parent.start, margin = 20.dp)
            top.linkTo(parent.top, margin = 240.dp)
        }
        ) {
            Text("Show a failure from a helper")
        }
        Button(
            onClick = { helpTapped() },
            modifier = Modifier.constrainAs(button4) {
            start.linkTo(parent.start, margin = 20.dp)
            top.linkTo(parent.top, margin = 300.dp)
        }
        ) {
            Text("Open Help from a helper")
        }
        Button(
            onClick = { untilNotTranslated { topicTapped() } },
            modifier = Modifier.constrainAs(button5) {
            start.linkTo(parent.start, margin = 20.dp)
            top.linkTo(parent.top, margin = 360.dp)
        }
        ) {
            Text("Open Help with a topic")
        }
        Text(
            text = "",
            fontSize = 15.sp,
            color = Color(0xFFFFFFFF),
            textAlign = TextAlign.Center,
            modifier = Modifier.constrainAs(messageLabel) {
            start.linkTo(parent.start)
            end.linkTo(parent.end)
            bottom.linkTo(parent.bottom, margin = 20.dp)
            height = Dimension.value(44.dp)
            width = Dimension.fillToConstraints
        }
        )
    }
    }
}
