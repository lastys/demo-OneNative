package com.example.taps

import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.unit.dp

@Composable
fun TapsScreen() {
    var liked by remember { mutableStateOf(false) }
    var count by remember { mutableStateOf(0) }
    var enabled by remember { mutableStateOf(true) }
    Column {
        Text("Liked: $liked, count: $count, enabled: $enabled", modifier = Modifier.padding(16.dp))
        Text("1. Double-tap me: liked flips", modifier = Modifier.pointerInput(Unit) { detectTapGestures(onDoubleTap = { liked = !liked }) }.padding(16.dp))
        Text("2. Tap: count + 1. Double-tap: count 0. Long press: liked false", modifier = Modifier.pointerInput(Unit) { detectTapGestures(onTap = { count += 1 }, onDoubleTap = { count = 0 }, onLongPress = { liked = false }) }.padding(16.dp))
        Text("3. Tap: liked flips (no ripple)", modifier = Modifier.clickable(
            indication = null,
            interactionSource = remember { MutableInteractionSource() },
        ) {
            liked = !liked
        }.padding(16.dp))
        Text("4. Play: count + 10 (a button, hint Play video)", modifier = Modifier.clickable(
            role = Role.Button,
            onClickLabel = "Play video",
            onClick = { count += 10 },
        ).padding(16.dp))
        Text("5. Tap: enabled flips", modifier = Modifier.clickable { enabled = !enabled }.padding(16.dp))
        Text("6. Tap: count + 100, only while enabled", modifier = Modifier.clickable(enabled = enabled, role = Role.Button, onClick = { count += 100 }).padding(16.dp))
    }
}
