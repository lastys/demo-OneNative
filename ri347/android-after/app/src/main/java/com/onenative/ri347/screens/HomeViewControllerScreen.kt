package com.onenative.ri347.screens

import com.onenative.ri347.support.*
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
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Icon
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Search
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.unit.sp
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.displayCutout
import androidx.compose.foundation.layout.systemBars
import androidx.compose.foundation.layout.union
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension


@Composable fun HomeViewControllerScreen(controller: HomeViewController = remember { HomeViewController().also { it.loadIfNeeded() } }) {
    var searchBar1Value by remember { mutableStateOf("") }
    var stopFieldValue by controller.stopField::typed
    var goFieldValue by controller.goField::typed
    var textField1Value by remember { mutableStateOf("") }
    val statusLabelText by controller.statusLabel::shown
    val button1Text by controller.button1::shownTitle
    val button2Text by controller.button2::shownTitle
    val button3Text by controller.button3::shownTitle
    fun beforeTapped() {
        controller.beforeTapped(controller.button1)
    }
    fun afterTapped() {
        controller.afterTapped(controller.button2)
    }
    fun lastTapped() {
        controller.lastTapped(controller.button3)
    }
    val safeInsets = controllerSafeArea()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (statusLabel, button1, stopField, goField, textField1, button2, searchBar1, button3) = createRefs()
        Text(
            text = statusLabelText,
            fontSize = 20.sp,
            modifier = Modifier.constrainAs(statusLabel) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 20.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.outlet(controller.statusLabel)
        )
        Box(modifier = Modifier.constrainAs(button1) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 70.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.outlet(controller.button1), propagateMinConstraints = true) {
        Button(
            onClick = { controller.button1.sendActions(UIControl.Event.touchUpInside); beforeTapped() },
            enabled = controller.button1.isEnabled,
            modifier = Modifier
        ) {
            Text(button1Text)
        }
        OutletSubviews(controller.button1)
        }
        OutlinedTextField(
            value = stopFieldValue,
            onValueChange = { stopFieldValue = it },
            enabled = controller.stopField.isEnabled,
            placeholder = controller.stopField.placeholder?.let { hint -> { Text(hint) } },
            singleLine = true,
            keyboardActions = androidx.compose.foundation.text.KeyboardActions(onAny = { controller.stopField.endOnExit() }),
            textStyle = androidx.compose.ui.text.TextStyle(fontSize = 17.sp),
            modifier = Modifier.constrainAs(stopField) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 120.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.outlet(controller.stopField).oneNativeHardwareEnter { controller.stopField.endOnExit() }
        )
        OutlinedTextField(
            value = goFieldValue,
            onValueChange = { goFieldValue = it },
            enabled = controller.goField.isEnabled,
            placeholder = controller.goField.placeholder?.let { hint -> { Text(hint) } },
            singleLine = true,
            keyboardActions = androidx.compose.foundation.text.KeyboardActions(onAny = { controller.goField.endOnExit() }),
            textStyle = androidx.compose.ui.text.TextStyle(fontSize = 17.sp),
            modifier = Modifier.constrainAs(goField) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 180.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.outlet(controller.goField).oneNativeHardwareEnter { controller.goField.endOnExit() }
        )
        OutlinedTextField(
            value = textField1Value,
            onValueChange = { textField1Value = it },
            singleLine = true,
            visualTransformation = PasswordVisualTransformation(),
            keyboardOptions = KeyboardOptions(imeAction = ImeAction.Next),
            textStyle = androidx.compose.ui.text.TextStyle(fontSize = 17.sp),
            modifier = Modifier.constrainAs(textField1) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 240.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.oneNativeHardwareEnterNext()
        )
        Box(modifier = Modifier.constrainAs(button2) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 300.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.outlet(controller.button2), propagateMinConstraints = true) {
        Button(
            onClick = { controller.button2.sendActions(UIControl.Event.touchUpInside); afterTapped() },
            enabled = controller.button2.isEnabled,
            modifier = Modifier
        ) {
            Text(button2Text)
        }
        OutletSubviews(controller.button2)
        }
        OutlinedTextField(
            value = searchBar1Value,
            onValueChange = { searchBar1Value = it },
            placeholder = { Text("Find") },
            leadingIcon = { Icon(Icons.Default.Search, contentDescription = null) },
            singleLine = true,
            keyboardOptions = KeyboardOptions(imeAction = ImeAction.Next),
            modifier = Modifier.constrainAs(searchBar1) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 350.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.oneNativeHardwareEnterNext()
        )
        Box(modifier = Modifier.constrainAs(button3) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 420.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.outlet(controller.button3), propagateMinConstraints = true) {
        Button(
            onClick = { controller.button3.sendActions(UIControl.Event.touchUpInside); lastTapped() },
            enabled = controller.button3.isEnabled,
            modifier = Modifier
        ) {
            Text(button3Text)
        }
        OutletSubviews(controller.button3)
        }
    }
}
