package com.onenative.ri33

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Build
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

/**
 * ri-33: the Kotlin side of the iPhone's "Run the forms" (OneNative remaining-issues ticket 33). Each call runs on a new `Ri33Forms`, OneNative's
 * conversion of the iPhone's Swift, and is compared with the value Swift gives (the same expected values as the iPhone's Ri33Cases.swift). Written for the run.
 */
private class Ri33Case(val id: String, val call: String, val expected: String, val run: (Ri33Forms) -> String)

private fun list(xs: List<Int>): String = xs.toString()
private fun bytes(data: ByteArray): String = data.toList().toString()
private val xs = listOf(0, 1, 2, 3, 4)

private val cases = listOf(
    Ri33Case("F01", "insert(contentsOf: [8, 9], at: 1) on [1, 2, 3]", "[1, 8, 9, 2, 3]") { list(it.insertContents(listOf(1, 2, 3))) },
    Ri33Case("F02", "insert(5, at: 0) on [1, 2]", "[5, 1, 2]") { list(it.insertOne(listOf(1, 2))) },
    Ri33Case("F03", "self.items.insert(contentsOf: [7], at: 3)", "[1, 2, 3, 7]") { list(it.insertIntoProperty()) },
    Ri33Case("F04", "sort(by: { \$0 > \$1 }) on [2, 3, 1]", "[3, 2, 1]") { list(it.sortDescending(listOf(2, 3, 1))) },
    Ri33Case("F05", "sort { \$0 < \$1 } on a [Int] var", "[1, 2, 3]") { list(it.sortTrailing(listOf(2, 3, 1))) },
    Ri33Case("F06", "sort() on [2, 3, 1]", "[1, 2, 3]") { list(it.sortPlain(listOf(2, 3, 1))) },
    Ri33Case("F07", "self.pairs.sort(by: { \$0.0 < \$1.0 })", "[1, 2]") { list(it.sortPairs()) },
    Ri33Case("F08", "removeSubrange(1 ..< 3) on [0, 1, 2, 3, 4]", "[0, 3, 4]") { list(it.removeMiddle(xs)) },
    Ri33Case("F09", "removeSubrange(2...) on [0, 1, 2, 3, 4]", "[0, 1]") { list(it.removeTail(xs, 2)) },
    Ri33Case("F10", "removeSubrange(...1) on [0, 1, 2, 3, 4]", "[2, 3, 4]") { list(it.removeHead(xs)) },
    Ri33Case("F11", "Data(count: 3)", "[0, 0, 0]") { bytes(it.zeroBytes(3)) },
    Ri33Case("F12", "Data(repeating: 7, count: 2)", "[7, 7]") { bytes(it.sevens()) },
    Ri33Case("F13", "Array(xs[1 ..< 3])", "[1, 2]") { list(it.middle(xs)) },
    Ri33Case("F14", "Array(xs[2...])", "[2, 3, 4]") { list(it.fromTwo(xs)) },
    Ri33Case("F15", "Array(xs[..<2])", "[0, 1]") { list(it.firstTwo(xs)) },
    Ri33Case("F16", "Array(xs[0 ... xs.count - 2])", "[0, 1, 2, 3]") { list(it.upToLast(xs)) },
    Ri33Case("F17", "data[0 ..< 2] of [9, 8, 7]", "[9, 8]") { bytes(it.header(byteArrayOf(9, 8, 7))) },
)

@Composable
fun Ri33FormsScreen() {
    val context = LocalContext.current
    var results by remember { mutableStateOf<Map<String, String>>(emptyMap()) }
    val agree = cases.count { results[it.id] == it.expected }

    Column(
        Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        Text("Array and Data forms (Kotlin side)", fontSize = 20.sp)
        Text("Runs OneNative's Kotlin of the iPhone's Ri33Forms.swift, each call compared with the value Swift gives.", fontSize = 13.sp)
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Button(onClick = {
                results = cases.associate { c -> c.id to runCatching { c.run(Ri33Forms()) }.getOrElse { e -> "threw ${e::class.simpleName}" } }
            }) { Text("Run") }
            if (results.isNotEmpty()) Button(onClick = {
                val lines = listOf("ri-33 array and data forms (Android, Kotlin)", "Android ${Build.VERSION.RELEASE}", "$agree of ${cases.size} give the expected value") +
                    cases.map { "${it.id} ${results[it.id] ?: "not run"} (expected ${it.expected})" }
                (context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager).setPrimaryClip(ClipData.newPlainText("ri-33", lines.joinToString("\n")))
            }) { Text("Copy results") }
        }
        if (results.isNotEmpty()) Text("$agree of ${cases.size} give the expected value", fontSize = 16.sp)
        cases.forEach { c ->
            Column {
                Text("${c.id} · ${c.call}", fontSize = 14.sp)
                Text("expected ${c.expected}", fontSize = 12.sp, color = Color.Gray)
                results[c.id]?.let { got ->
                    val same = got == c.expected
                    Text(if (same) "Kotlin $got: same" else "Kotlin $got: DIFFERENT", fontSize = 12.sp, color = if (same) Color(0xFF2E7D32) else Color.Red)
                }
            }
        }
    }
}
