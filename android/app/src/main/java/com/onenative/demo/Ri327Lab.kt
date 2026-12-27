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
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.onenative.ri327.screens.Ri327Chat
import com.onenative.ri327.screens.Ri327Login
import com.onenative.ri327.screens.Ri327Network
import com.onenative.ri327.screens.Ri327Uploader

/**
 * ri-327: the screen of the phone run, written for it like the iPhone's Ri327ServicesView, and not converted. It only calls OneNative's Kotlin for the classes of the
 * iPhone's `Original/` (`com.onenative.ri327.screens.Ri327Services.kt`), converted in UIKit app mode and untouched, with the support library and runtimes that
 * conversion wrote beside it.
 */
@Composable
fun Ri327Lab() {
    val chat = remember { Ri327Chat() }
    val uploader = remember { Ri327Uploader() }
    val network = remember { Ri327Network() }
    val login = remember { Ri327Login() }
    var socketText by remember { mutableStateOf("Not open") }
    var pingText by remember { mutableStateOf("") }
    var stateText by remember { mutableStateOf("") }
    var uploadText by remember { mutableStateOf("") }
    var networkText by remember { mutableStateOf("Waiting") }
    var loginText by remember { mutableStateOf("Signed out") }
    DisposableEffect(Unit) {
        network.watch { text -> networkText = text }
        onDispose { network.monitor.cancel() }
    }
    Column(
        Modifier.fillMaxWidth().verticalScroll(rememberScrollState()).padding(16.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        Text(socketText)
        Button(onClick = {
            chat.onText = { text -> socketText = text }
            chat.open()
        }) { Text("Open the socket") }
        Button(onClick = { chat.ping { text -> pingText = text } }) { Text("Ping") }
        Text(pingText)
        Button(onClick = { stateText = chat.state() }) { Text("Read the state") }
        Text(stateText)
        Button(onClick = { chat.close() }) { Text("Close the socket") }
        Text(networkText)
        Button(onClick = {
            uploadText = "Sending"
            uploader.send { text -> uploadText = text }
        }) { Text("Upload") }
        Text(uploadText)
        Button(onClick = { login.start { text -> loginText = text } }) { Text("Sign in") }
        Text(loginText)
    }
}
