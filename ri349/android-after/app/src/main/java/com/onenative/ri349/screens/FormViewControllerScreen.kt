package com.onenative.ri349.screens

import com.onenative.ri349.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.material3.Text
import androidx.compose.material3.OutlinedTextField
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.KeyboardCapitalization
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.unit.sp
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


@Composable fun FormViewControllerScreen() {
    var textField1Value by remember { mutableStateOf("") }
    var textField2Value by remember { mutableStateOf("") }
    var textField3Value by remember { mutableStateOf("") }
    var textField4Value by remember { mutableStateOf("") }
    var textField5Value by remember { mutableStateOf("") }
    val safeInsets = WindowInsets.systemBars.union(WindowInsets.displayCutout).asPaddingValues()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (label1, textField1, textField2, textField3, textField4, textField5) = createRefs()
        Text(
            text = "Form",
            fontSize = 20.sp,
            modifier = Modifier.constrainAs(label1) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 20.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }
        )
        OutlinedTextField(
            value = textField1Value,
            onValueChange = { textField1Value = it },
            placeholder = { Text("Full name", fontSize = 17.sp) },
            singleLine = true,
            textStyle = androidx.compose.ui.text.TextStyle(fontSize = 17.sp),
            modifier = Modifier.constrainAs(textField1) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 60.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }
        )
        OutlinedTextField(
            value = textField2Value,
            onValueChange = { textField2Value = it },
            placeholder = { Text("PIN", fontSize = 17.sp) },
            singleLine = true,
            visualTransformation = PasswordVisualTransformation(),
            textStyle = androidx.compose.ui.text.TextStyle(fontSize = 17.sp),
            modifier = Modifier.constrainAs(textField2) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 140.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }
        )
        OutlinedTextField(
            value = textField3Value,
            onValueChange = { textField3Value = it },
            placeholder = { Text("you@example.com", fontSize = 17.sp) },
            singleLine = true,
            keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Email, capitalization = KeyboardCapitalization.None, imeAction = ImeAction.Next),
            textStyle = androidx.compose.ui.text.TextStyle(fontSize = 17.sp),
            modifier = Modifier.constrainAs(textField3) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 220.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }.oneNativeHardwareEnterNext()
        )
        OutlinedTextField(
            value = textField4Value,
            onValueChange = { textField4Value = it },
            placeholder = { Text("Price in \$ or \"free\"", fontSize = 24.sp) },
            singleLine = true,
            textStyle = androidx.compose.ui.text.TextStyle(fontSize = 24.sp),
            modifier = Modifier.constrainAs(textField4) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 300.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            width = Dimension.fillToConstraints
        }
        )
        OutlinedTextField(
            value = textField5Value,
            onValueChange = { textField5Value = it },
            placeholder = { Text("Search city", fontSize = 14.sp) },
            singleLine = true,
            textStyle = androidx.compose.ui.text.TextStyle(fontSize = 14.sp),
            modifier = Modifier.constrainAs(textField5) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 390.dp))
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 20.dp)
            height = Dimension.value(40.dp)
            width = Dimension.fillToConstraints
        }
        )
    }
}
