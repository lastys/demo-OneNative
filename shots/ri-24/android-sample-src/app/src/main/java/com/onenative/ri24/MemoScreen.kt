package com.onenative.ri24

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

@Composable
fun MemoScreen() {
    Column(modifier = Modifier.padding(16.dp)) {
        Text("Memos")
        Button(onClick = { }) { Text("New memo") }
    }
}
