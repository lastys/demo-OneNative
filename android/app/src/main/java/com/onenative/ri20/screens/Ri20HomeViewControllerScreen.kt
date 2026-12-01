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
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.material3.OutlinedTextField
import androidx.compose.ui.unit.sp
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Scaffold
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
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



@OptIn(ExperimentalMaterial3Api::class) @Composable fun Ri20HomeViewControllerScreen(onNavigate: (String) -> Unit = {}) {
    var codeFieldValue by remember { mutableStateOf("") }
    val safeInsets = WindowInsets.safeContent.asPaddingValues()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    Scaffold(topBar = {
        TopAppBar(
            title = { Text("Code") },
        )
    }) { padding ->
        ConstraintLayout(modifier = Modifier.fillMaxSize().padding(padding)) {
        val (label1, codeField, button1) = createRefs()
        Text(
            text = "Type a code (letters and digits only), then Continue.",
            fontSize = 17.sp,
            modifier = Modifier.constrainAs(label1) {
            top.linkTo(parent.top, margin = 20.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }
        )
        OutlinedTextField(
            value = codeFieldValue,
            onValueChange = { if (it.length < codeFieldValue.length || it.all { c -> c.isLetterOrDigit() || c.category in listOf(CharCategory.NON_SPACING_MARK, CharCategory.COMBINING_SPACING_MARK, CharCategory.ENCLOSING_MARK, CharCategory.LETTER_NUMBER, CharCategory.OTHER_NUMBER) }) { codeFieldValue = it } },
            textStyle = androidx.compose.ui.text.TextStyle(fontSize = 14.sp),
            modifier = Modifier.constrainAs(codeField) {
            top.linkTo(label1.bottom, margin = 20.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }
        )
        Button(
            onClick = { if (!codeFieldValue.isEmpty()) onNavigate("Ri20DetailViewController") },
            modifier = Modifier.constrainAs(button1) {
            top.linkTo(codeField.bottom, margin = 20.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }
        ) {
            Text("Continue")
        }
    }
    }
}
