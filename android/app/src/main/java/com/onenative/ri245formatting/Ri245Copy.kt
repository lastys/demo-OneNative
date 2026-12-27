package com.onenative.ri245formatting

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalClipboardManager
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.unit.dp
import com.onenative.ri245formatting.screens.Ri245FormattingViewScreen
import com.onenative.ri245formatting.screens.Ri245Samples

/** ri-245, written by hand: OneNative's converted screen (`screens/`, untouched) with a Copy texts button above it, as on the iPhone. */
@Composable
fun Ri245CopyTexts() {
    val clipboard = LocalClipboardManager.current
    var copied by remember { mutableStateOf(false) }
    Column(horizontalAlignment = Alignment.CenterHorizontally) {
        Button(onClick = {
            val lines = listOf("ri-245 texts", "Android ${android.os.Build.VERSION.RELEASE} (API ${android.os.Build.VERSION.SDK_INT}), ${java.util.Locale.getDefault().toLanguageTag()}") +
                Ri245Samples.all().map { "${it.id}\t${it.text}" }
            clipboard.setText(AnnotatedString(lines.joinToString("\n")))
            copied = true
        }, modifier = Modifier.padding(8.dp)) { Text(if (copied) "Copied" else "Copy texts") }
        Ri245FormattingViewScreen()
    }
}
