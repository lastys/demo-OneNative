package com.onenative.ri31

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Button
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

/**
 * ri-31: the Kotlin side of the logic vectors the iPhone runs (OneNative remaining-issues ticket 31). `Ri31JetNews.kt`, `Ri31Notes.kt` and `Ri31Models.kt`
 * are what `OneNative logic --embed` wrote, untouched. JetNews's vectors build Google's original models (the app's com.example.jetnews, ri-16's copy);
 * notes's and models's build OneNative's Kotlin for its Swift samples (`com/onenative/notes/screens/Note.kt`, `com/onenative/models/screens/Message.kt`,
 * the measured declarations alone). On the PC these printed exactly what the iPhone compares with; this screen runs them on the phone, so the two Android
 * runs can be compared too. A vector that throws prints `@error`.
 */
private class Ri31Suite(val title: String, val count: Int, val run: (Int, MutableList<String>) -> Unit, val iPhone: List<String>)

private val suites = listOf(
    Ri31Suite("JetNews", Ri31JetNews.count, Ri31JetNews::run, Ri31JetNews.expected),
    Ri31Suite("notes", Ri31Notes.count, Ri31Notes::run, Ri31Notes.expected),
    Ri31Suite("models", Ri31Models.count, Ri31Models::run, Ri31Models.expected),
)

private class Ri31Run(val title: String, val count: Int, val lines: List<String>) {
    val errors: List<String> get() = lines.filter { it.startsWith("@error") }
}

@Composable
fun Ri31LogicScreen() {
    val context = LocalContext.current
    var runs by remember { mutableStateOf<List<Ri31Run>>(emptyList()) }
    var copied by remember { mutableStateOf(false) }

    Column(
        Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        Text("Logic parity (Kotlin side)", fontSize = 20.sp)
        Text("Runs the same vectors as the iPhone's \"Run the vectors\". The iPhone compares its Swift with these values; here they run on Android.", fontSize = 13.sp)
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Button(onClick = {
                runs = suites.map { suite ->
                    val out = mutableListOf<String>()
                    for (i in 0 until suite.count) suite.run(i, out)
                    Ri31Run(suite.title, suite.count, out)
                }
                copied = false
            }) { Text("Run") }
            Button(onClick = {
                val text = (listOf("ri-31 logic parity, Android side") + runs.flatMap { run ->
                    listOf("== ${run.title}: ${run.count} vectors, ${run.lines.size} lines, ${run.errors.size} errors") + run.lines
                }).joinToString("\n")
                val clipboard = context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                clipboard.setPrimaryClip(ClipData.newPlainText("ri-31 logic parity", text))
                copied = true
            }, enabled = runs.isNotEmpty()) { Text(if (copied) "Copied" else "Copy results") }
        }
        for (run in runs) {
            HorizontalDivider()
            Text(run.title, fontSize = 17.sp)
            Text("${run.count} vectors run, ${run.lines.size} lines printed, ${run.errors.size} threw", fontFamily = FontFamily.Monospace, fontSize = 13.sp)
            val iPhone = suites.first { it.title == run.title }.iPhone
            Text(
                if (iPhone.isEmpty()) "No iPhone values are built in yet: compare by copying the iPhone's results." else "iPhone values built in: ${iPhone.size} lines.",
                fontSize = 12.sp,
            )
            for (error in run.errors.take(20)) Text(error, color = Color(0xFFE65100), fontFamily = FontFamily.Monospace, fontSize = 12.sp)
        }
    }
}
