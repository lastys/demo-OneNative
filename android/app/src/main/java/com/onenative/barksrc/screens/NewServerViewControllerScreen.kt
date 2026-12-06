package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Check
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.QrCodeScanner
import androidx.compose.material.icons.filled.ContentCopy
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.ui.Alignment
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.platform.LocalUriHandler
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.viewmodel.compose.viewModel
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.launch

@OptIn(ExperimentalMaterial3Api::class, kotlinx.coroutines.ExperimentalCoroutinesApi::class, kotlinx.coroutines.FlowPreview::class) @Composable fun NewServerViewControllerScreen(onBack: () -> Unit = {}, navigate: (String) -> Unit = {}) {
    val viewModel: NewServerViewModel = viewModel()
    val snackbar = remember { SnackbarHostState() }
    val scope = rememberCoroutineScope()
    val uriHandler = LocalUriHandler.current
    val focusManager = LocalFocusManager.current
    val addressTextFieldText = remember { mutableStateOf("") }
    val addressTextFieldFocus = remember { FocusRequester() }
    val noticeLabelTap = remember { PublishRelay<Unit>() }
    val doneButtonTap = remember { PublishRelay<Unit>() }
    val scanButtonTap = remember { PublishRelay<Unit>() }
    val viewDidAppearEvent = remember { PublishRelay<Unit>() }

    LaunchedEffect(Unit) {
        val noticeTap = noticeLabelTap.asDriver().map { Unit }.asDriver(Unit)
        val done = doneButtonTap.asDriver().map { addressTextFieldText.value ?: "" }.asDriver()
        val viewDidAppear = viewDidAppearEvent.asDriver().map { Unit }.asDriver()
        val scannerDidScan = scanButtonTap.asDriver().flatMapLatest {
            flow {
                val scanResult = CodeScanner.scan(listOf(CodeFormat.Qr))
                if (scanResult.isScanned) emit(scanResult.code!!) else if (scanResult.isUnavailable) scope.launch { snackbar.showSnackbar("QR scanning is not available on this device") }
            }
        }.asDriver()
        val output = viewModel.transform(input = NewServerViewModel.Input(noticeClick = noticeTap, done = done, viewDidAppear = viewDidAppear, didScan = scannerDidScan))
        output.showKeyboard.onEach { show ->
            if (show) {
                addressTextFieldFocus.requestFocus()
            } else {
                focusManager.clearFocus()
            }
        }.launchIn(this)
        output.notice.onEach { url -> uriHandler.openSafe(url.toString()) }.launchIn(this)
        output.urlText.onEach { addressTextFieldText.accept(it) }.launchIn(this)
        output.pop.onEach { onBack() }.launchIn(this)
        output.showSnackbar.onEach { text -> scope.launch { snackbar.showSnackbar(text) } }.launchIn(this)
        kotlinx.coroutines.yield()
        viewDidAppearEvent.accept(Unit)
    }

    Scaffold(
        snackbarHost = { SnackbarHost(snackbar) },
        topBar = {
            TopAppBar(
                title = { Text("AddServer".localized) },
                actions = {
                    IconButton(onClick = { doneButtonTap.accept(Unit) }) { Icon(Icons.Default.Check, contentDescription = null) }
                },
            )
        },
    ) { padding ->
        Column(Modifier.padding(padding).padding(horizontal = 16.dp).verticalScroll(rememberScrollState())) {
            var addressTextFieldField by remember { mutableStateOf(androidx.compose.ui.text.input.TextFieldValue(addressTextFieldText.value)) }
            if (addressTextFieldField.text != addressTextFieldText.value) addressTextFieldField = androidx.compose.ui.text.input.TextFieldValue(addressTextFieldText.value, androidx.compose.ui.text.TextRange(addressTextFieldText.value.length))
            OutlinedTextField(
                value = addressTextFieldField,
                onValueChange = { addressTextFieldField = it; addressTextFieldText.value = it.text },
                label = { Text("ServerAddress".localized) },
                supportingText = { Text("ServerExample".localized) },
                trailingIcon = { IconButton(onClick = { scanButtonTap.accept(Unit) }) { Icon(Icons.Filled.QrCodeScanner, contentDescription = null) } },
                singleLine = true,
                modifier = Modifier.padding(top = 40.dp).fillMaxWidth().focusRequester(addressTextFieldFocus),
            )
            Text("DeploymentDocuments".localized, modifier = Modifier.padding(top = 40.dp).clickable { noticeLabelTap.accept(Unit) }, fontSize = 12.sp, color = MaterialTheme.colorScheme.primary)
        }
    }
}
