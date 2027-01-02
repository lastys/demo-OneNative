package com.x

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.Column
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewmodel.compose.viewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.asStateFlow
import java.util.Locale

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { MeterScreen() }
    }
}

class MeterViewModel : ViewModel() {
    private val _text = MutableStateFlow("")
    val text = _text.asStateFlow()
    private var level = 2.5
    fun update() { _text.value = String.format(Locale.US, "%.1f dB", level) }
    fun other() { _text.value = "%.1f dB".format(level) }
}

@Composable
fun MeterScreen(model: MeterViewModel = viewModel()) {
    var level by remember { mutableStateOf(2.5) }
    var note by remember { mutableStateOf("") }
    val text by model.text.collectAsState()
    val shown = String.format(Locale.US, "%.2f km", level)
    Column {
        Text(String.format(Locale.US, "%.2f", level))
        Text("%.2f".format(Locale.US, level))
        Text("%.2f".format(java.util.Locale.ROOT, level))
        Text("%.2f".format(level))
        Text("Level ${"%.1f".format(Locale.US, level)}")
        Text("Level ${String.format(Locale.US, "%.1f", level)}")
        Text(text = String.format(Locale.getDefault(), "%.2f", level))
        Text(shown)
        Text(text)
        Button(onClick = { note = String.format(Locale.US, "%.2f", level); model.update() }) { Text("Go") }
    }
}
