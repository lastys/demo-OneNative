package com.onenative.ri242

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
 * ri-242: the Kotlin side of the JSON texts the iPhone reads (OneNative remaining-issues ticket 242, item 1). `Ri242Models.kt`, `OneNativeJson.kt`, `OneNativeCoding.kt` and
 * `OneNativeSerializers.kt` are what OneNative wrote for the iPhone's `Ri242Models.swift`, untouched apart from their package. On the PC these printed [pc] (on the JVM, without the
 * serialization plugin); this screen runs them with the plugin and kotlinx.serialization 1.7.3.
 */
private val texts = listOf(
    """{"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}}""",
    """{"userID":"1","score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}}""",
    """{"userID":1.0,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}}""",
    """{"userID":1.5,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}}""",
    """{"userID":1,"score":"1.5","on":true,"name":"a","tags":[],"byName":{}}""",
    """{"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{}}""",
    """{"userID":1,"score":2,"on":"true","name":"a","tags":[],"byName":{}}""",
    """{"userID":1,"score":2,"on":true,"name":5,"tags":[],"byName":{}}""",
    """{"userID":1,"score":2,"on":true,"name":"a","tags":["1"],"byName":{}}""",
    """{"userID":1,"score":2,"on":true,"name":"a","tags":[2.0],"byName":{"y":4.0}}""",
    """{"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{"y":"4"}}""",
    """{"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"other":"5"}""",
    """{"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":"2"}}""",
    """{"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":2.0}}""",
    """{"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":null}"""
)

private val own = listOf(
    """{"pet":{"age":2}}""",
    """{"pet":{"age":"2"}}""",
    """{"pet":{"age":2.0}}"""
)

private val pc = listOf(
    """plain {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => 1 1.5 true [1] {x=3} null""",
    """coder {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => 1 1.5 true [1] {x=3} null""",
    """plain {"userID":"1","score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => ERR""",
    """coder {"userID":"1","score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => ERR""",
    """plain {"userID":1.0,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => 1 1.5 true [1] {x=3} null""",
    """coder {"userID":1.0,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => 1 1.5 true [1] {x=3} null""",
    """plain {"userID":1.5,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => ERR""",
    """coder {"userID":1.5,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3}} => ERR""",
    """plain {"userID":1,"score":"1.5","on":true,"name":"a","tags":[],"byName":{}} => ERR""",
    """coder {"userID":1,"score":"1.5","on":true,"name":"a","tags":[],"byName":{}} => ERR""",
    """plain {"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{}} => 1 2.0 true [] {} null""",
    """coder {"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{}} => 1 2.0 true [] {} null""",
    """plain {"userID":1,"score":2,"on":"true","name":"a","tags":[],"byName":{}} => ERR""",
    """coder {"userID":1,"score":2,"on":"true","name":"a","tags":[],"byName":{}} => ERR""",
    """plain {"userID":1,"score":2,"on":true,"name":5,"tags":[],"byName":{}} => ERR""",
    """coder {"userID":1,"score":2,"on":true,"name":5,"tags":[],"byName":{}} => ERR""",
    """plain {"userID":1,"score":2,"on":true,"name":"a","tags":["1"],"byName":{}} => ERR""",
    """coder {"userID":1,"score":2,"on":true,"name":"a","tags":["1"],"byName":{}} => ERR""",
    """plain {"userID":1,"score":2,"on":true,"name":"a","tags":[2.0],"byName":{"y":4.0}} => 1 2.0 true [2] {y=4} null""",
    """coder {"userID":1,"score":2,"on":true,"name":"a","tags":[2.0],"byName":{"y":4.0}} => 1 2.0 true [2] {y=4} null""",
    """plain {"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{"y":"4"}} => ERR""",
    """coder {"userID":1,"score":2,"on":true,"name":"a","tags":[],"byName":{"y":"4"}} => ERR""",
    """plain {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"other":"5"} => 1 1.5 true [1] {x=3} null""",
    """coder {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"other":"5"} => 1 1.5 true [1] {x=3} null""",
    """plain {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":"2"}} => ERR""",
    """coder {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":"2"}} => ERR""",
    """plain {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":2.0}} => 1 1.5 true [1] {x=3} 2""",
    """coder {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":{"age":2.0}} => 1 1.5 true [1] {x=3} 2""",
    """plain {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":null} => 1 1.5 true [1] {x=3} null""",
    """coder {"userID":1,"score":1.5,"on":true,"name":"a","tags":[1],"byName":{"x":3},"pet":null} => 1 1.5 true [1] {x=3} null""",
    """own {"pet":{"age":2}} => 2""",
    """own {"pet":{"age":"2"}} => ERR""",
    """own {"pet":{"age":2.0}} => 2"""
)

private fun shown(u: Ri242User) = "${u.userID} ${u.score} ${u.on} ${u.tags} ${u.byName.toSortedMap()} ${u.pet?.age}"

private fun lines(): List<String> {
    val reader = Ri242Reader()
    val lines = mutableListOf<String>()
    for (text in texts) {
        lines += "plain $text => " + (runCatching { shown(reader.plain(text.toByteArray())) }.getOrNull() ?: "ERR")
        lines += "coder $text => " + (runCatching { shown(reader.coder(text.toByteArray())) }.getOrNull() ?: "ERR")
    }
    for (text in own) lines += "own $text => " + (runCatching { reader.own(text.toByteArray()).pet.age.toString() }.getOrNull() ?: "ERR")
    return lines
}

@Composable
fun Ri242NumbersScreen() {
    val context = LocalContext.current
    var run by remember { mutableStateOf<List<String>>(emptyList()) }
    var copied by remember { mutableStateOf(false) }
    val differences = run.zip(pc).filter { it.first != it.second }
    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Text("Plain Codable numbers (Kotlin side)", fontSize = 20.sp)
        Text("Reads the iPhone's JSON texts through OneNative's converted Kotlin and compares each result with what it printed on the PC.", fontSize = 13.sp)
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Button(onClick = { run = lines(); copied = false }) { Text("Run") }
            Button(enabled = run.isNotEmpty(), onClick = {
                val text = (listOf("ri-242 plain numbers", "Android ${android.os.Build.VERSION.RELEASE}", "${run.size - differences.size} of ${run.size} agree with the PC")
                    + differences.flatMap { listOf("Android: ${it.first}", "PC: ${it.second}") }).joinToString("\n")
                (context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager).setPrimaryClip(ClipData.newPlainText("ri-242", text))
                copied = true
            }) { Text(if (copied) "Copied" else "Copy results") }
        }
        if (run.isNotEmpty()) {
            Text("${run.size - differences.size} of ${run.size} agree with the PC", fontSize = 16.sp)
            for ((phone, computer) in differences) {
                Text("Android: $phone", color = Color.Red, fontSize = 12.sp, fontFamily = FontFamily.Monospace)
                Text("PC: $computer", fontSize = 12.sp, fontFamily = FontFamily.Monospace)
            }
            HorizontalDivider()
            for (line in run) Text(line, fontSize = 11.sp, fontFamily = FontFamily.Monospace)
        }
    }
}
