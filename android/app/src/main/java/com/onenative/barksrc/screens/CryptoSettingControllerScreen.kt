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
import androidx.compose.material.icons.filled.ContentCopy
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.ui.Alignment
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.foundation.background
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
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

@OptIn(ExperimentalMaterial3Api::class, kotlinx.coroutines.ExperimentalCoroutinesApi::class, kotlinx.coroutines.FlowPreview::class) @Composable fun CryptoSettingControllerScreen(onBack: () -> Unit = {}, navigate: (String) -> Unit = {}) {
    val viewModel: CryptoSettingViewModel = viewModel()
    val snackbar = remember { SnackbarHostState() }
    val scope = rememberCoroutineScope()
    val uriHandler = LocalUriHandler.current
    val focusManager = LocalFocusManager.current
    val keyTextFieldText = remember { mutableStateOf("") }
    val keyTextFieldFocus = remember { FocusRequester() }
    val copyButtonTap = remember { PublishRelay<Unit>() }
    val doneButtonTap = remember { PublishRelay<Unit>() }
    val keyTextFieldPlaceholder = remember { mutableStateOf("enterKey".localized(16)) }
    val algorithmFeild = remember { DropDownFieldState(listOf("AES128", "AES192", "AES256")) }
    val modeFeild = remember { DropDownFieldState(listOf("CBC", "ECB", "GCM")) }
    val paddingField = remember { DropDownFieldState(listOf("pkcs7")) }

    LaunchedEffect(Unit) {
        val output = viewModel.transform(input = CryptoSettingViewModel.Input(algorithmChanged = algorithmFeild.currentValueChanged.mapNotNull { it }.asDriver(), modeChanged = modeFeild.currentValueChanged.mapNotNull { it }.asDriver(), copyScript = copyButtonTap.asDriver().map { CryptoSettingFields(algorithm = algorithmFeild.currentValue!!, mode = modeFeild.currentValue!!, padding = paddingField.currentValue!!, key = keyTextFieldText.value) }.asDriver(), done = doneButtonTap.asDriver().map { CryptoSettingFields(algorithm = algorithmFeild.currentValue!!, mode = modeFeild.currentValue!!, padding = paddingField.currentValue!!, key = keyTextFieldText.value) }.asDriver()))
        output.initial.onEach { `val` ->
            algorithmFeild.values = `val`.algorithmList.map { it.rawValue }
            modeFeild.values = `val`.modeList
            paddingField.values = `val`.paddingList
            run {
                val fields = `val`.initialFields
                if (fields != null) {
                    algorithmFeild.currentValue = fields.algorithm
                    modeFeild.currentValue = fields.mode
                    paddingField.currentValue = fields.padding
                    keyTextFieldText.value = fields.key ?: ""
                }
            }
        }.launchIn(this)
        output.modeListChanged.onEach { modeFeild.accept(it) }.launchIn(this)
        output.paddingListChanged.onEach { paddingField.accept(it) }.launchIn(this)
        output.keyLengthChanged.onEach { keyLength -> keyTextFieldPlaceholder.value = "enterKey".localized(keyLength) ?: "" }.launchIn(this)
        output.showSnackbar.onEach { text -> HUDError(text) }.launchIn(this)
        output.done.onEach { onBack() }.launchIn(this)
        output.copy.onEach { text ->
            Clipboard.text = text
            HUDSuccess("Copy".localized)
        }.launchIn(this)
    }

    Scaffold(
        snackbarHost = { SnackbarHost(snackbar) },
        topBar = {
            TopAppBar(
                title = { Text("encryptionSettings".localized) },
                actions = {
                    IconButton(onClick = { doneButtonTap.accept(Unit) }) { Icon(Icons.Default.Check, contentDescription = null) }
                },
            )
        },
    ) { padding ->
        Column(Modifier.padding(padding).padding(horizontal = 0.dp).verticalScroll(rememberScrollState())) {
            Column(modifier = Modifier.fillMaxWidth()) {
                Text("algorithm".localized, modifier = Modifier, fontSize = 12.sp, color = MaterialTheme.colorScheme.primary)
                DropDownField(algorithmFeild, modifier = Modifier.fillMaxWidth())
                Text("mode".localized, modifier = Modifier, fontSize = 12.sp, color = MaterialTheme.colorScheme.primary)
                DropDownField(modeFeild, modifier = Modifier.fillMaxWidth())
                Text("Padding", modifier = Modifier, fontSize = 12.sp, color = MaterialTheme.colorScheme.primary)
                DropDownField(paddingField, modifier = Modifier.fillMaxWidth())
                Text("Key", modifier = Modifier, fontSize = 12.sp, color = MaterialTheme.colorScheme.primary)
                var keyTextFieldField by remember { mutableStateOf(androidx.compose.ui.text.input.TextFieldValue(keyTextFieldText.value)) }
                if (keyTextFieldField.text != keyTextFieldText.value) keyTextFieldField = androidx.compose.ui.text.input.TextFieldValue(keyTextFieldText.value, androidx.compose.ui.text.TextRange(keyTextFieldText.value.length))
                OutlinedTextField(
                    value = keyTextFieldField,
                    onValueChange = { keyTextFieldField = it; keyTextFieldText.value = it.text },
                    label = { Text(keyTextFieldPlaceholder.value) },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth().focusRequester(keyTextFieldFocus),
                )
                Button(onClick = { copyButtonTap.accept(Unit) }, modifier = Modifier.background(Brush.horizontalGradient(listOf(Color(0xFF2433EC), Color(0xFF462CE9))), RoundedCornerShape(8.dp)), shape = RoundedCornerShape(8.dp), colors = ButtonDefaults.buttonColors(containerColor = Color.Transparent, contentColor = Color.White)) { Text("copyExample".localized) }
            }
        }
    }
}
