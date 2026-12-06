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
// (import removed: it names a declaration that was declined) import com.onenative.barksrc.screens.SoundsViewController.*

@OptIn(ExperimentalMaterial3Api::class, kotlinx.coroutines.ExperimentalCoroutinesApi::class, kotlinx.coroutines.FlowPreview::class) @Composable fun SoundsViewControllerScreen(onBack: () -> Unit = {}, navigate: (String) -> Unit = {}) {
    val viewModel: SoundsViewModel = viewModel()
    val snackbar = remember { SnackbarHostState() }
    val scope = rememberCoroutineScope()
    val uriHandler = LocalUriHandler.current
    val focusManager = LocalFocusManager.current
    val closeButtonTap = remember { PublishRelay<Unit>() }
    val tableViewSelected = remember { PublishRelay<Any?>() }
    val tableViewDeleted = remember { PublishRelay<Any?>() }
    val importSoundActionRelay = remember { PublishRelay<URL>() }
    var currentSoundID by remember { mutableStateOf<SystemSoundID>(0) }
    var playingAudio by remember { mutableStateOf<CFURL?>(null) }
    val tableViewSections = remember { mutableStateOf<List<SectionModel<Any?, Any?>>>(emptyList()) }

    LaunchedEffect(Unit) {
        closeButtonTap.asDriver().onEach { onBack() }.launchIn(this)
        val output = viewModel.transform(input = SoundsViewModel.Input(soundSelected = tableViewSelected.asObservable().filterIsInstance<SoundItem>().asDriver(), importSound = importSoundActionRelay.asDriver(), soundDeleted = tableViewDeleted.asObservable().filterIsInstance<SoundItem>().asDriver()))
        output.audios.onEach { tableViewSections.accept(it) }.launchIn(this)
        output.copyNameAction.onEach { name ->
            Clipboard.text = name.trimmingCharacters(`in` = CharacterSet.whitespacesAndNewlines)
            scope.launch { snackbar.showSnackbar("Copy".localized) }
        }.launchIn(this)
        output.playAction.onEach { url ->
            AudioServicesDisposeSystemSoundID(currentSoundID)
            if (playingAudio == url) {
                playingAudio = null
                currentSoundID = 0
                return@onEach
            }
            playingAudio = url
            currentSoundID = AudioServicesCreateSystemSoundID(url)
            AudioServicesPlaySystemSoundWithCompletion(currentSoundID) {
                if (playingAudio == url) {
                    AudioServicesDisposeSystemSoundID(currentSoundID)
                    playingAudio = null
                    currentSoundID = 0
                }
            }
        }.launchIn(this)
        output.pickerFile.onEach {
            scope.launch {
                val pickedDocument = DocumentPicker.open(arrayOf("audio/*"))
                if (pickedDocument != null) importSoundActionRelay.accept(android.net.Uri.parse(pickedDocument.uri))
            }
        }.launchIn(this)
    }

    Scaffold(
        snackbarHost = { SnackbarHost(snackbar) },
        topBar = {
            TopAppBar(
                title = { Text("notificationSound".localized) },
                actions = {
                    IconButton(onClick = { closeButtonTap.accept(Unit) }) { Icon(Icons.Default.Check, contentDescription = null) }
                },
            )
        },
    ) { padding ->
        Column(Modifier.padding(padding)) {
            LazyColumn(Modifier.weight(1f).fillMaxWidth()) {
                tableViewSections.value.forEachIndexed { sectionIndex, section ->
                    val header = section.model as? String
                    if (!header.isNullOrEmpty()) item { Text(header, modifier = Modifier.padding(16.dp), style = MaterialTheme.typography.labelLarge) }
                    items(section.items) { item -> tableViewRow(item, onDelete = { tableViewDeleted.accept(it) }, onSelect = { tableViewSelected.accept(it) }) }
                    if (sectionIndex == 0) item { tableViewSectionFooter("uploadSoundNoticeFullText".localized, "uploadSoundNoticeHighlightText".localized, "https://convertio.co/mp3-caf/") }
                }
            }
        }
    }
}

@Composable private fun tableViewRow(item: Any?, onDelete: (Any?) -> Unit = {}, onSelect: (Any?) -> Unit) {
    when (item) {
        is SoundItem.sound -> {
            val model = item.model
            Row(Modifier.fillMaxWidth().clickable { onSelect(item) }, verticalAlignment = androidx.compose.ui.Alignment.CenterVertically) {
                Box(Modifier.weight(1f)) { SoundCellRow(model) }
                IconButton(onClick = { onDelete(item) }) { Icon(androidx.compose.material.icons.Icons.Default.Delete, contentDescription = null) }
            }
            HorizontalDivider()
        }
        is SoundItem.addSound -> {
            // nothing in the cell factory shows this case
        }
        else -> {}
    }
}

@Composable private fun SoundCellRow(item: SoundCellViewModel) {
    Row(Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 8.dp), verticalAlignment = androidx.compose.ui.Alignment.CenterVertically) {
        Column(Modifier.weight(1f)) {
            Text(item.name.observedText(), style = MaterialTheme.typography.bodyMedium)
            Text(item.duration.observed().let { swiftFormat("%.2g second(s)", CMTimeGetSeconds(it)) }, style = MaterialTheme.typography.bodySmall)
        }
        IconButton(onClick = { item.copyNameAction.accept(item.name.value) }) { Icon(androidx.compose.material.icons.Icons.Default.ContentCopy, contentDescription = null) }
    }
}

@Composable private fun tableViewSectionFooter(full: String, highlight: String, url: String) {
    val uriHandler = LocalUriHandler.current
    val start = full.indexOf(highlight)
    val text = androidx.compose.ui.text.buildAnnotatedString {
        append(full)
        if (start >= 0 && highlight.isNotEmpty()) addStyle(androidx.compose.ui.text.SpanStyle(color = MaterialTheme.colorScheme.primary), start, start + highlight.length)
    }
    Text(text, style = MaterialTheme.typography.bodySmall, modifier = Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 12.dp).clickable { uriHandler.openUri(url) })
}
