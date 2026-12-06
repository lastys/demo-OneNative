package com.onenative.barksrc.screens

import com.onenative.demo.R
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

@OptIn(ExperimentalMaterial3Api::class, kotlinx.coroutines.ExperimentalCoroutinesApi::class, kotlinx.coroutines.FlowPreview::class) @Composable fun ServerListViewControllerScreen(onBack: () -> Unit = {}, navigate: (String) -> Unit = {}) {
    val viewModel: ServerListViewModel = viewModel()
    val snackbar = remember { SnackbarHostState() }
    val scope = rememberCoroutineScope()
    val uriHandler = LocalUriHandler.current
    val focusManager = LocalFocusManager.current
    val closeButtonTap = remember { PublishRelay<Unit>() }
    val tableViewSelected = remember { PublishRelay<Any?>() }
    val tableViewSections = remember { mutableStateOf<List<SectionModel<Any?, Any?>>>(emptyList()) }

    LaunchedEffect(Unit) {
        closeButtonTap.asDriver().onEach { onBack() }.launchIn(this)
        val action = tableViewSelected.asObservable().flatMapLatest { indexPath ->
            val relay = PublishRelay<Pair<Server, ServerActionType>>()
            val viewModel = (indexPath as? ServerListTableViewCellViewModel)
            if (viewModel == null) {
                return@flatMapLatest relay.asObservable()
            }
            val alertController = UIAlertController(title = null, message = viewModel.server.host, preferredStyle = UIAlertControllerStyle.ActionSheet)
            alertController.addAction(UIAlertAction(title = "copyAddressAndKey".localized, style = UIAlertActionStyle.Default, handler = { relay.accept(Pair(viewModel.server, ServerActionType.copy)) }))
            alertController.addAction(UIAlertAction(title = "resetKey".localized, style = UIAlertActionStyle.Default, handler = {
                val alertController = UIAlertController(title = "resetKey".localized, message = "resetKeyDesc".localized, preferredStyle = UIAlertControllerStyle.Alert)
                alertController.addTextField() { textField -> textField.placeholder = "resetKeyPlaceholder".localized }
                alertController.addAction(UIAlertAction(title = "confirm".localized, style = UIAlertActionStyle.Default, handler = { relay.accept(Pair(viewModel.server, ServerActionType.reset(key = alertController.textFields?.firstOrNull()?.text))) }))
                alertController.addAction(UIAlertAction(title = "Cancel".localized, style = UIAlertActionStyle.Cancel))
                UiAlerts.present(alertController)
            }))
            alertController.addAction(UIAlertAction(title = "setAsDefaultServer".localized, style = UIAlertActionStyle.Default, handler = { relay.accept(Pair(viewModel.server, ServerActionType.select)) }))
            alertController.addAction(UIAlertAction(title = "setServerName".localized, style = UIAlertActionStyle.Default, handler = {
                val alertController = UIAlertController(title = "setServerName".localized, message = null, preferredStyle = UIAlertControllerStyle.Alert)
                alertController.addTextField() { textField -> textField.text = viewModel.server.name }
                alertController.addAction(UIAlertAction(title = "confirm".localized, style = UIAlertActionStyle.Default, handler = { relay.accept(Pair(viewModel.server, ServerActionType.setName(name = alertController.textFields?.firstOrNull()?.text))) }))
                alertController.addAction(UIAlertAction(title = "Cancel".localized, style = UIAlertActionStyle.Cancel))
                UiAlerts.present(alertController)
            }))
            alertController.addAction(UIAlertAction(title = "deleteServer".localized, style = UIAlertActionStyle.Destructive, handler = {
                val alertController = UIAlertController(title = null, message = "confirmDeleteServer".localized, preferredStyle = UIAlertControllerStyle.Alert)
                alertController.addAction(UIAlertAction(title = "confirm".localized, style = UIAlertActionStyle.Destructive, handler = { relay.accept(Pair(viewModel.server, ServerActionType.delete)) }))
                alertController.addAction(UIAlertAction(title = "Cancel".localized, style = UIAlertActionStyle.Cancel))
                UiAlerts.present(alertController)
            }))
            alertController.addAction(UIAlertAction(title = "Cancel".localized, style = UIAlertActionStyle.Cancel))
            // left out: the iPad idiom block (an Android build has the phone idiom only)
            UiAlerts.present(alertController)
            relay.asObservable()
        }.asDriver()
        val selectServer = action.filter { it.second == ServerActionType.select }.map { it.first }.asDriver()
        val copyServer = action.filter { it.second == ServerActionType.copy }.map { it.first }.asDriver()
        val deleteServer = action.filter { it.second == ServerActionType.delete }.map { it.first }.asDriver()
        val resetServer = action.mapNotNull { r ->
            run {
                val subject0 = r.second
                if (subject0 is ServerActionType.reset) {
                    val key = subject0.key
                    return@mapNotNull Pair(r.first, key)
                }
            }
            null
        }.asDriver()
        val setServerName = action.mapNotNull { r ->
            run {
                val subject1 = r.second
                if (subject1 is ServerActionType.setName) {
                    val name = subject1.name
                    return@mapNotNull Pair(r.first, name)
                }
            }
            null
        }.asDriver()
        val output = viewModel.transform(input = ServerListViewModel.Input(selectServer = selectServer, copyServer = copyServer, deleteServer = deleteServer, resetServer = resetServer, setServerName = setServerName))
        output.servers.onEach { tableViewSections.accept(it) }.launchIn(this)
        output.copy.onEach { text ->
            Clipboard.text = text
            scope.launch { snackbar.showSnackbar("Copy".localized) }
        }.launchIn(this)
        output.showSnackbar.onEach { text -> scope.launch { snackbar.showSnackbar(text) } }.launchIn(this)
    }

    Scaffold(
        snackbarHost = { SnackbarHost(snackbar) },
        topBar = {
            TopAppBar(
                title = { Text("serverList".localized) },
                actions = {
                    IconButton(onClick = { closeButtonTap.accept(Unit) }) { Icon(Icons.Default.Check, contentDescription = null) }
                },
            )
        },
    ) { padding ->
        Column(Modifier.padding(padding)) {
            LazyColumn(Modifier.weight(1f).fillMaxWidth()) {
                tableViewSections.value.forEach { section ->
                    val header = section.model as? String
                    if (!header.isNullOrEmpty()) item { Text(header, modifier = Modifier.padding(16.dp), style = MaterialTheme.typography.labelLarge) }
                    items(section.items) { item -> Box(Modifier.clickable { tableViewSelected.accept(item) }) { tableViewRow(item) } }
                }
            }
        }
    }
}

@Composable private fun tableViewRow(item: Any?) {
    when (item) {
        is ServerListTableViewCellViewModel -> ServerListTableViewCellRow(item)
        else -> Text(item.toString(), modifier = Modifier.fillMaxWidth().padding(16.dp))
    }
}

@Composable private fun ServerListTableViewCellRow(item: ServerListTableViewCellViewModel) {
    val state = item.state.observedValue() as? Boolean
    Row(Modifier.fillMaxWidth().padding(start = 18.dp, end = 18.dp, top = 5.dp, bottom = 5.dp).clip(androidx.compose.foundation.shape.RoundedCornerShape(percent = 50)).background(androidx.compose.ui.graphics.Color(BKColor.background.secondary.argb)).border(1.dp, androidx.compose.ui.graphics.Color(BKColor.grey.lighten3.argb), androidx.compose.foundation.shape.RoundedCornerShape(percent = 50)).padding(start = 13.dp), verticalAlignment = Alignment.CenterVertically) {
        val (iconAlpha, iconImage) = when (state) {
            true -> 1f to R.drawable.online
            false -> 1f to R.drawable.offline
            else -> 0.3f to R.drawable.online
        }
        androidx.compose.foundation.Image(painter = androidx.compose.ui.res.painterResource(id = iconImage), contentDescription = null, modifier = Modifier.size(30.dp).alpha(iconAlpha))
        Column(Modifier.weight(1f).padding(start = 8.dp, top = 10.dp, end = 18.dp, bottom = 10.dp)) {
            Text(item.name.observedText(), style = MaterialTheme.typography.bodyMedium)
            Spacer(Modifier.height(1.dp))
            Text(item.key.observedText(), style = MaterialTheme.typography.bodySmall)
        }
    }
}

sealed class ServerActionType {
    object select                         : ServerActionType()
    object copy                         : ServerActionType()
    data class reset(val key: String?) : ServerActionType()
    object delete                         : ServerActionType()
    data class setName(val name: String?) : ServerActionType()
}
