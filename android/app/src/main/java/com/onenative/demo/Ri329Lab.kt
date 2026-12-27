package com.onenative.demo

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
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
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.onenative.ri329.screens.Ri329Chat
import com.onenative.ri329.screens.Ri329Watcher

/**
 * ri-329: the screen of the phone run, written for it like the iPhone's Ri329DelegatesView, and not converted. It only calls OneNative's Kotlin for the classes of the
 * iPhone's `Original/` (`com.onenative.ri329.screens.Ri329Services.kt`), converted in UIKit app mode and untouched apart from their package, with the socket and session
 * runtimes that conversion wrote beside it (the support library is ri-327's, which is the same).
 */
@Composable
fun Ri329Lab() {
    val chat = remember { Ri329Chat() }
    val watcher = remember { Ri329Watcher() }
    var told by remember { mutableStateOf(listOf<String>()) }
    Column(
        Modifier.fillMaxWidth().verticalScroll(rememberScrollState()).padding(16.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        Text(if (told.isEmpty()) "Nothing told yet" else told.joinToString("\n"))
        Button(onClick = {
            chat.onEvent = { text -> told = told + text }
            chat.open("wss://echo.websocket.org")
        }) { Text("Open with the session's delegate") }
        Button(onClick = { chat.close() }) { Text("Close") }
        Button(onClick = {
            chat.onEvent = { text -> told = told + text }
            chat.open("wss://ri329.invalid")
        }) { Text("Open a socket that is refused") }
        Button(onClick = {
            watcher.onEvent = { text -> told = told + text }
            watcher.open()
        }) { Text("Open with its own delegate") }
        Button(onClick = { watcher.cancel() }) { Text("Cancel it") }
        Button(onClick = { told = emptyList() }) { Text("Clear") }
    }
}
