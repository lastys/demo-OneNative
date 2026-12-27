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
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Scaffold
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout



@OptIn(ExperimentalMaterial3Api::class) @Composable fun Ri256HelpViewControllerScreen() {
    fun closeTapped() {
        AppDelegate.shared.closeHelp()
    }
    Scaffold(topBar = {
        TopAppBar(
            title = { Text("Help") },
        )
    }) { padding ->
        ConstraintLayout(modifier = Modifier.fillMaxSize().padding(padding)) {
        val button1 = createRef()
        Button(
            onClick = { closeTapped() },
            modifier = Modifier.constrainAs(button1) {
            start.linkTo(parent.start, margin = 20.dp)
            top.linkTo(parent.top, margin = 120.dp)
        }
        ) {
            Text("Go back from a helper")
        }
    }
    }
}
