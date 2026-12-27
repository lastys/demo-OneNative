package com.onenative.ri249.screens

import androidx.compose.foundation.Image
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.*
import androidx.compose.foundation.lazy.grid.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.horizontalScroll
import androidx.compose.material3.*
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material.icons.outlined.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.Alignment
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.draw.scale
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.KeyboardCapitalization
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalUriHandler
import androidx.compose.ui.semantics.*
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.material3.pulltorefresh.PullToRefreshBox
import kotlinx.coroutines.launch
import android.content.Intent
import android.content.Context
import android.net.Uri
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.AnimatedContent
import androidx.compose.animation.ExperimentalSharedTransitionApi
import androidx.compose.animation.SharedTransitionLayout
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.SharedTransitionScope
import androidx.compose.animation.AnimatedVisibilityScope
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.foundation.gestures.snapping.rememberSnapFlingBehavior
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.layout.onGloballyPositioned

@Composable
fun Ri249DevicesViewScreen() {
    var pickingContact by remember { mutableStateOf(false) }
    var pickingNumber by remember { mutableStateOf(false) }
    var mailing by remember { mutableStateOf(false) }
    var picked by remember { mutableStateOf("No contact picked") }
    var number by remember { mutableStateOf("No number picked") }
    val book: Ri249ContactBook = viewModel()
    val message by book.message.collectAsState()
    val count by book.count.collectAsState()
    val agenda: Ri249Agenda = viewModel()
    val agendaMessage by agenda.message.collectAsState()

    Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.fillMaxWidth().verticalScroll(rememberScrollState())) {
        Column(verticalArrangement = Arrangement.spacedBy(12.dp), horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.padding(16.dp)) {
            Text(message)
            TextButton(onClick = { book.ask() }) {
                Text("Ask for the contacts")
            }
            TextButton(onClick = { book.add() }) {
                Text("Save a test contact")
            }
            TextButton(onClick = { book.countTests() }) {
                Text("Count the test contacts")
            }
            TextButton(onClick = { book.rename() }) {
                Text("Rename the test contact")
            }
            TextButton(onClick = { book.removeAll() }) {
                Text("Delete the test contacts")
            }
            Text(agendaMessage)
            TextButton(onClick = { agenda.ask() }) {
                Text("Ask for the calendar")
            }
            TextButton(onClick = { agenda.countToday() }) {
                Text("Count today's events")
            }
            Text(picked)
            TextButton(onClick = { pickingContact = true }) {
                Text("Pick a contact")
            }
            Text(number)
            TextButton(onClick = { pickingNumber = true }) {
                Text("Pick a number")
            }
            TextButton(onClick = { mailing = true }, enabled = !(!MFMailComposeViewController.canSendMail())) {
                Text("Mail a report")
            }
        }
    }
    if (mailing) {
        Ri249AttachedMailScreen(data = Data("name,count\nri249,1\n".utf8), onDismissRequest = { mailing = false })
    }
    if (pickingNumber) {
        Ri249NumberPickerScreen(number = number, onDismissRequest = { pickingNumber = false }, onNumberChange = { number = it })
    }
    if (pickingContact) {
        Ri249ContactPickerScreen(name = picked, onDismissRequest = { pickingContact = false }, onNameChange = { picked = it })
    }
}
