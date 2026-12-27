package com.onenative.ri225.screens

import com.onenative.ri225.support.*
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
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.TextButton
import androidx.compose.material3.Slider
import androidx.compose.material3.SegmentedButton
import androidx.compose.material3.SegmentedButtonDefaults
import androidx.compose.material3.SingleChoiceSegmentedButtonRow
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.ui.draw.alpha
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.width
import androidx.compose.ui.Alignment
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.runtime.DisposableEffect
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import androidx.lifecycle.compose.LocalLifecycleOwner
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension



@OptIn(ExperimentalMaterial3Api::class) @Composable fun Ri225DetailControllerScreen(onBack: () -> Unit = {}, name: String = "") {
    var sliderValue by remember { mutableStateOf(0f) }
    var spinnerAnimating by remember { mutableStateOf(false) }
    var segmentsSelectedIndex by remember { mutableStateOf(0) }
    var labelText by remember { mutableStateOf("") }
    var iosAlertShown by remember { mutableStateOf(false) }
    var iosAlertTitle by remember { mutableStateOf("") }
    var iosAlertMessage by remember { mutableStateOf("") }
    var iosAlertConfirm by remember { mutableStateOf("") }
    var iosAlertDismiss by remember { mutableStateOf<String?>(null) }
    var iosAlertConfirmAction by remember { mutableStateOf<() -> Unit>({}) }
    var iosAlertDismissAction by remember { mutableStateOf<() -> Unit>({}) }
    fun slid() {
        labelText = "${(sliderValue * 100f).toLong()}%"
    }
    fun segmentChanged() {
        labelText = (if (segmentsSelectedIndex.toLong() == 0L) "A" else "B")
        spinnerAnimating = false
    }
    fun deleteTapped() {
        val iosAlert_alert_title = "Delete?"
        val iosAlert_alert_message = ""
        val iosAlert_alert_b0 = "Yes"
        val iosAlert_alert_a0: () -> Unit = fun() {
            onBack()
        }
        val iosAlert_alert_b1 = "No"
        iosAlertTitle = iosAlert_alert_title
        iosAlertMessage = iosAlert_alert_message
        iosAlertConfirm = iosAlert_alert_b0
        iosAlertConfirmAction = iosAlert_alert_a0
        iosAlertDismiss = iosAlert_alert_b1
        iosAlertDismissAction = {}
        iosAlertShown = true
    }
    val appContext = androidx.compose.ui.platform.LocalContext.current
    val appLifecycle = remember(appContext) { generateSequence(appContext) { (it as? android.content.ContextWrapper)?.baseContext }.filterIsInstance<androidx.lifecycle.LifecycleOwner>().firstOrNull()?.lifecycle }
    DisposableEffect(appLifecycle) {
        var added = false
        val observer = LifecycleEventObserver { _, event ->
            if (!added) return@LifecycleEventObserver
            when (event) {
                Lifecycle.Event.ON_RESUME -> {
                    fun reload() {
                        labelText = "Active again"
                        spinnerAnimating = true
                    }
                    reload()
                }
                else -> {}
            }
        }
        appLifecycle?.addObserver(observer)
        added = true
        onDispose { appLifecycle?.removeObserver(observer) }
    }
    LaunchedEffect(Unit) {
        fun viewDidLoad() {
            labelText = name
        }
        viewDidLoad()
    }
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val stack = createRef()
        Column(modifier = Modifier.constrainAs(stack) {
            centerVerticallyTo(parent)
            start.linkTo(parent.start, margin = 16.dp)
            end.linkTo(parent.end, margin = 16.dp)
            width = Dimension.fillToConstraints
        }, verticalArrangement = Arrangement.spacedBy(12.dp)) {
            Text(
                text = labelText,
                modifier = Modifier.fillMaxWidth()
            )
            Slider(
                value = sliderValue,
                onValueChange = { sliderValue = it; slid() },
                valueRange = 0f..1f,
                modifier = Modifier.fillMaxWidth()
            )
            SingleChoiceSegmentedButtonRow(modifier = Modifier.fillMaxWidth()) {
                listOf("A", "B").forEachIndexed { index, label ->
                    SegmentedButton(
                        selected = index == segmentsSelectedIndex,
                        onClick = { if (index != segmentsSelectedIndex) { segmentsSelectedIndex = index; segmentChanged() } },
                        shape = SegmentedButtonDefaults.itemShape(index = index, count = 2)
                    ) { Text(label) }
                }
            }
            CircularProgressIndicator(
                modifier = Modifier.fillMaxWidth().alpha(if (spinnerAnimating) 1f else 0f)
            )
            Button(
                onClick = { deleteTapped() },
                modifier = Modifier.fillMaxWidth()
            ) {
                Text("Delete")
            }
        }
    }
    if (iosAlertShown) {
        val dismissLabel = iosAlertDismiss
        if (dismissLabel == null) {
            AlertDialog(
                onDismissRequest = { },   // an iOS alert closes only through its buttons
                title = { Text(iosAlertTitle) },
                text = { Text(iosAlertMessage) },
                confirmButton = { TextButton(onClick = { iosAlertShown = false; iosAlertConfirmAction() }) { Text(iosAlertConfirm) } },
            )
        } else {
            AlertDialog(
                onDismissRequest = { },   // an iOS alert closes only through its buttons
                title = { Text(iosAlertTitle) },
                text = { Text(iosAlertMessage) },
                confirmButton = { TextButton(onClick = { iosAlertShown = false; iosAlertConfirmAction() }) { Text(iosAlertConfirm) } },
                dismissButton = { TextButton(onClick = { iosAlertShown = false; iosAlertDismissAction() }) { Text(dismissLabel) } },
            )
        }
    }
}
