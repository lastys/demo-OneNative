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
import com.onenative.barksrc.screens.MessageSettingsViewController.*

@OptIn(ExperimentalMaterial3Api::class, kotlinx.coroutines.ExperimentalCoroutinesApi::class, kotlinx.coroutines.FlowPreview::class) @Composable fun MessageSettingsViewControllerScreen(onBack: () -> Unit = {}, navigate: (String) -> Unit = {}) {
    val viewModel: MessageSettingsViewModel = viewModel()
    val snackbar = remember { SnackbarHostState() }
    val scope = rememberCoroutineScope()
    val uriHandler = LocalUriHandler.current
    val focusManager = LocalFocusManager.current
    val tableViewSelected = remember { PublishRelay<Any?>() }
    val backupOrRestoreActionRelay = remember { PublishRelay<BackupOrRestoreActionEnum>() }
    var headers by remember { mutableStateOf<List<String?>>(listOf()) }
    var footers by remember { mutableStateOf<List<String?>>(listOf()) }
    val tableViewSections = remember { mutableStateOf<List<SectionModel<Any?, Any?>>>(emptyList()) }
    val viewDidAppearEvent = remember { PublishRelay<Unit>() }

    LaunchedEffect(Unit) {
        // declined: it uses `SwiftyStoreKit`, which has no Android counterpart in this project
        val actions = Pair(
            backupOrRestoreActionRelay.asObservable().filter { it is BackupOrRestoreActionEnum.export }.map { Unit }.asDriver(),
            backupOrRestoreActionRelay.asObservable().filterIsInstance<BackupOrRestoreActionEnum.import>().map { it.data }.asDriver(),
        )
        tableViewSelected.asObservable().filterIsInstance<MessageSettingItem.backup>().onEach {
            val sheet = UIAlertController(null, null, UIAlertControllerStyle.ActionSheet)
            sheet.addAction(UIAlertAction("export".localized) { backupOrRestoreActionRelay.accept(BackupOrRestoreActionEnum.export) })
            sheet.addAction(UIAlertAction("import".localized) {
                scope.launch {
                    val picked = DocumentPicker.open(arrayOf("application/json"))
                    val bytes = if (picked == null) null else AppStorage.applicationContext().contentResolver.openInputStream(android.net.Uri.parse(picked.uri))?.use { it.readBytes() }
                    if (bytes != null) backupOrRestoreActionRelay.accept(BackupOrRestoreActionEnum.import(Data(bytes)))
                }
            })
            sheet.addAction(UIAlertAction("Cancel".localized, UIAlertActionStyle.Cancel))
            UiAlerts.present(sheet)
        }.launchIn(this)
        val output = viewModel.transform(input = MessageSettingsViewModel.Input(itemSelected = tableViewSelected.asObservable().filterIsInstance<MessageSettingItem>().asDriver(), deviceToken = Client.shared.deviceToken.asDriver(), backupAction = actions.first, restoreAction = actions.second, viewDidAppear = viewDidAppearEvent.asDriver().map { Unit }, archiveSettingRelay = ArchiveSettingRelay.shared.isArchiveRelay))
        output.settings.onEach { settings ->
            headers = emptyList()
            footers = emptyList()
            for (section in settings) {
                headers = headers + listOf(section.model.header)
                footers = footers + listOf(section.model.footer)
            }
        }.launchIn(this)
        output.settings.onEach { tableViewSections.accept(it) }.launchIn(this)
        output.openUrl.onEach { url -> uriHandler.openSafe(url.toString()) }.launchIn(this)
        output.copyDeviceToken.onEach { deviceToken ->
            Clipboard.text = deviceToken
            scope.launch { snackbar.showSnackbar("Copy".localized) }
        }.launchIn(this)
        output.exportData.onEach { data ->
            val fileManager = FileManager.default
            val tempDirectoryURL = fileManager.temporaryDirectory
            val fileName = "bark_messages_${Date().formatString(format = "yyyy_MM_dd_HH_mm_ss")}.json"
            val linkURL = tempDirectoryURL.appendingPathComponent(fileName)
            try {
                fileManager.contentsOfDirectory(at = tempDirectoryURL, includingPropertiesForKeys = null, options = FileManager.DirectoryEnumerationOptions.skipsSubdirectoryDescendants).forEach() { file -> runCatching { fileManager.removeItem(atPath = file.path) }.getOrNull() }
                data.write(to = linkURL)
            } catch (error: Exception) {
            }
            val activityController = UIActivityViewController(activityItems = listOf(linkURL))
            // left out: the iPad idiom block (an Android build has the phone idiom only)
            UiShare.present(activityController)
        }.launchIn(this)
        kotlinx.coroutines.yield()
        viewDidAppearEvent.accept(Unit)
    }

    Scaffold(
        snackbarHost = { SnackbarHost(snackbar) },
        topBar = {
            TopAppBar(
                title = { Text("settings".localized) },
                actions = {
                },
            )
        },
    ) { padding ->
        Column(Modifier.padding(padding)) {
            LazyColumn(Modifier.weight(1f).fillMaxWidth()) {
                tableViewSections.value.forEach { section ->
                    val sectionInfo = section.model as? MessageSettingSection
                    val header = sectionInfo?.header
                    if (!header.isNullOrEmpty()) item { tableViewSectionHeader(header) }
                    items(section.items) { item -> tableViewRow(item, onSelect = { tableViewSelected.accept(it) }) }
                    val footer = sectionInfo?.footer
                    if (!footer.isNullOrEmpty()) item { tableViewSectionFooter(footer) }
                }
                item { tableViewFooter() }
            }
        }
    }
}

@Composable private fun tableViewRow(item: Any?, onDelete: (Any?) -> Unit = {}, onSelect: (Any?) -> Unit) {
    when (item) {
        is MessageSettingItem.label -> {
            val text = item.text
            ListItem(
                headlineContent = { Text("${text ?: ""}") },
                modifier = Modifier.clickable { onSelect(item) },
            )
            HorizontalDivider()
        }
        is MessageSettingItem.backup -> {
            val viewModel = item.viewModel
            Box(Modifier.fillMaxWidth().clickable { onSelect(item) }) { MutableTextCellRow(viewModel) }
            HorizontalDivider()
        }
        is MessageSettingItem.archiveSetting -> {
            val viewModel = item.viewModel
            Box(Modifier.fillMaxWidth().clickable { onSelect(item) }) { ArchiveSettingCellRow(viewModel) }
            HorizontalDivider()
        }
        is MessageSettingItem.detail -> {
            val title = item.title
            val text = item.text
            val textColor = item.textColor
            ListItem(
                headlineContent = { Text("${title ?: ""}") },
                trailingContent = { Text("${text ?: ""}") },
                modifier = Modifier.clickable { onSelect(item) },
            )
            HorizontalDivider()
        }
        is MessageSettingItem.deviceToken -> {
            val viewModel = item.viewModel
            Box(Modifier.fillMaxWidth().clickable { onSelect(item) }) { MutableTextCellRow(viewModel) }
            HorizontalDivider()
        }
        is MessageSettingItem.spacer -> {
            val height = item.height
            val color = item.color
            Spacer(Modifier.fillMaxWidth().height((height).dp))
        }
        is MessageSettingItem.donate -> {
            val title = item.title
            val productId = item.productId
            // in-app purchases (StoreKit) are not translated: this row is not shown
        }
        else -> {}
    }
}

@Composable private fun ArchiveSettingCellRow(item: ArchiveSettingCellViewModel) {
    val checked by item.on.asDriver().collectAsState(item.on.value)
    ListItem(
        headlineContent = { Text("defaultArchiveSettings".localized) },
        trailingContent = { Switch(checked = checked, onCheckedChange = { item.on.accept(it) }) },
    )
}

@Composable private fun MutableTextCellRow(item: MutableTextCellViewModel) {
    ListItem(
        headlineContent = { Text("${item.title ?: ""}") },
        trailingContent = { Text(item.text.observedText()) },
    )
}

@Composable private fun tableViewSectionHeader(text: String) {
    Text(text, modifier = Modifier.fillMaxWidth().padding(start = 29.dp, end = 29.dp, top = 12.dp, bottom = 12.dp), fontSize = 12.sp, color = (AssetColors.named("grey_darken1")?.resolve() ?: MaterialTheme.colorScheme.onSurfaceVariant))
}

@Composable private fun tableViewSectionFooter(text: String) {
    Text(text, modifier = Modifier.fillMaxWidth().padding(start = 28.dp, end = 28.dp, top = 8.dp, bottom = 6.dp), fontSize = 12.sp, color = (AssetColors.named("grey_darken1")?.resolve() ?: MaterialTheme.colorScheme.onSurfaceVariant))
}

@Composable private fun tableViewFooter() {
    val uriHandler = LocalUriHandler.current
    val context = androidx.compose.ui.platform.LocalContext.current
    val version = try { context.packageManager.getPackageInfo(context.packageName, 0).let { "${it.versionName} (${it.longVersionCode})" } } catch (e: Exception) { "" }
    Column(Modifier.fillMaxWidth().padding(vertical = 16.dp), horizontalAlignment = androidx.compose.ui.Alignment.CenterHorizontally) {
        Text("${"version".localized} $version", fontSize = 12.sp, color = (AssetColors.named("grey_darken1")?.resolve() ?: MaterialTheme.colorScheme.onSurfaceVariant), textAlign = androidx.compose.ui.text.style.TextAlign.Center)
        Row(Modifier.padding(top = 6.dp)) {
            Text("privacyPolicy".localized, Modifier.clickable { uriHandler.openSafe("https://api.day.app/privacy") }, fontSize = 12.sp, color = (AssetColors.named("grey_darken1")?.resolve() ?: MaterialTheme.colorScheme.onSurfaceVariant), textDecoration = androidx.compose.ui.text.style.TextDecoration.Underline)
            Text("  ·  ", fontSize = 12.sp, color = (AssetColors.named("grey_darken1")?.resolve() ?: MaterialTheme.colorScheme.onSurfaceVariant))
            Text("userAgreement".localized, Modifier.clickable { uriHandler.openSafe("https://www.apple.com/legal/internet-services/itunes/dev/stdeula") }, fontSize = 12.sp, color = (AssetColors.named("grey_darken1")?.resolve() ?: MaterialTheme.colorScheme.onSurfaceVariant), textDecoration = androidx.compose.ui.text.style.TextDecoration.Underline)
        }
    }
}

class MessageSettingsViewController {
    sealed class BackupOrRestoreActionEnum {
        object export                         : BackupOrRestoreActionEnum()
        data class import(val data: Data) : BackupOrRestoreActionEnum()
    }
}
