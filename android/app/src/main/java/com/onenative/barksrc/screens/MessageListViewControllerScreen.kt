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
import androidx.compose.animation.animateContentSize
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material.icons.filled.Close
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
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material3.pulltorefresh.PullToRefreshBox
// (import removed: it names a declaration that was declined) import com.onenative.barksrc.screens.MessageListViewController.*

@OptIn(ExperimentalMaterial3Api::class, kotlinx.coroutines.ExperimentalCoroutinesApi::class, kotlinx.coroutines.FlowPreview::class) @Composable fun MessageListViewControllerScreen(onBack: () -> Unit = {}, navigate: (String) -> Unit = {}, group: String? = null, filtered: Boolean = false) {
    val viewModel: MessageListViewModel = viewModel(key = if (filtered) "group:${group.orEmpty()}" else null)
    remember { if (filtered) viewModel.sourceType = MessageSourceType.group(group); Unit }
    var viewAll by remember { mutableStateOf<String?>(null) }
    var viewAllOpen by remember { mutableStateOf(false) }
    val snackbar = remember { SnackbarHostState() }
    val scope = rememberCoroutineScope()
    val uriHandler = LocalUriHandler.current
    val focusManager = LocalFocusManager.current
    val tableViewDeleted = remember { PublishRelay<Any?>() }
    val tableViewLoadMore = remember { PublishRelay<Unit>() }
    val searchBarText = remember { mutableStateOf("") }
    val screenTitle = remember { mutableStateOf("") }
    val itemDeleteInGroupRelay = remember { PublishRelay<MessageItemModel>() }
    val refreshRelay = remember { PublishRelay<Unit>() }
    val initialLoadRelay = remember { PublishRelay<Unit>() }
    val reloadRelay = remember { PublishRelay<Unit>() }
    val clearRelay = remember { PublishRelay<MessageDeleteTimeRange>() }
    val listState = androidx.compose.foundation.lazy.rememberLazyListState()
    val screenScrollToTop: () -> Unit = { scope.launch { listState.animateScrollToItem(0) } }
    var hasFinishedInitialLoadingTransition by remember { mutableStateOf(false) }
    val finishInitialLoadingTransition: () -> Unit = { if (!hasFinishedInitialLoadingTransition) hasFinishedInitialLoadingTransition = true }
    val foregroundOwner = androidx.lifecycle.compose.LocalLifecycleOwner.current
    DisposableEffect(foregroundOwner) {
        val observer = androidx.lifecycle.LifecycleEventObserver { _, event ->
            if (event == androidx.lifecycle.Lifecycle.Event.ON_RESUME) scope.launch { kotlinx.coroutines.delay(500); if (hasFinishedInitialLoadingTransition) reloadRelay.accept(Unit) }
        }
        foregroundOwner.lifecycle.addObserver(observer)
        onDispose { foregroundOwner.lifecycle.removeObserver(observer) }
    }
    val messageActions: (MessageItemModel, () -> Unit) -> Unit = { message, remove ->
        val sheet = UIAlertController(null, null, UIAlertControllerStyle.ActionSheet)
        sheet.addAction(UIAlertAction("Copy2".localized) { Clipboard.text = message.attributedText?.string ?: ""; scope.launch { snackbar.showSnackbar("Copy".localized) } })
        sheet.addAction(UIAlertAction("removeMessage".localized, UIAlertActionStyle.Destructive) { remove() })
        sheet.addAction(UIAlertAction("Cancel".localized, UIAlertActionStyle.Cancel))
        UiAlerts.present(sheet)
    }
    val groupButtonTap = remember { PublishRelay<Unit>() }
    val groupButtonSelected = remember { mutableStateOf(false) }
    val groupButtonHidden = remember { mutableStateOf(true) }
    val clearAlert: (MessageDeleteTimeRange) -> Unit = { range ->
        val alert = UIAlertController(null, "${"clearFrom".localized}\n${range.string}", UIAlertControllerStyle.Alert)
        alert.addAction(UIAlertAction("clear".localized, UIAlertActionStyle.Destructive) { clearRelay.accept(range) })
        alert.addAction(UIAlertAction("Cancel".localized, UIAlertActionStyle.Cancel))
        UiAlerts.present(alert)
    }
    val tableViewSections = remember { mutableStateOf<List<Any?>>(emptyList()) }
    var tableViewRefreshing by remember { mutableStateOf(false) }

    LaunchedEffect(Unit) {
        (Client.shared.currentTabBarController?.tabBarItemDidClick?.asObservable() ?: emptyFlow()).filter { it == TabPage.messageHistory }.onEach { screenScrollToTop() }.launchIn(this)
        val output = viewModel.transform(input = MessageListViewModel.Input(initialLoad = initialLoadRelay.asDriver(), refresh = refreshRelay.asDriver(), loadMore = tableViewLoadMore.asObservable().asDriver(), itemDelete = tableViewDeleted.asObservable().filterIsInstance<MessageListCellItem>().asDriver(), itemDeleteInGroup = itemDeleteInGroupRelay.asDriver(), delete = clearRelay.asDriver(), groupToggleTap = groupButtonTap.asDriver().asDriver(), searchText = snapshotFlow { searchBarText.value as String? }.asObservable(), reload = reloadRelay.asDriver()))
        output.refreshAction.onEach { action -> if (action == MJRefreshAction.endRefresh) tableViewRefreshing = false else if (action == MJRefreshAction.begainRefresh) tableViewRefreshing = true }.launchIn(this)
        output.messages.onEach { tableViewSections.accept(it) }.launchIn(this)
        output.messages.asObservable().drop(1).take(1).onEach { finishInitialLoadingTransition() }.launchIn(this)
        output.type.onEach { type -> groupButtonSelected.value = type == MessageListType.group }.launchIn(this)
        output.title.onEach { screenTitle.accept(it) }.launchIn(this)
        output.errorAlert.onEach { error ->
            finishInitialLoadingTransition()
            val alertController = UIAlertController(title = "Error", message = error, preferredStyle = UIAlertControllerStyle.Alert)
            alertController.addAction(UIAlertAction(title = "Copy2".localized, style = UIAlertActionStyle.Default, handler = { Clipboard.text = error }))
            alertController.addAction(UIAlertAction(title = "Cancel".localized, style = UIAlertActionStyle.Cancel))
            UiAlerts.present(alertController)
        }.launchIn(this)
        output.groupToggleButtonHidden.onEach { isHidden -> groupButtonHidden.value = isHidden }.launchIn(this)
        this.launch { kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.Main) { initialLoadRelay.accept(Unit) } }
    }

    Scaffold(
        snackbarHost = { SnackbarHost(snackbar) },
        topBar = {
            TopAppBar(
                title = { Text(screenTitle.value) },
                navigationIcon = { if (filtered) IconButton(onClick = onBack) { Icon(androidx.compose.material.icons.Icons.AutoMirrored.Filled.ArrowBack, contentDescription = null) } },
                actions = {
                    Box {
                        var deleteButtonMenuOpen by remember { mutableStateOf(false) }
                        IconButton(onClick = { deleteButtonMenuOpen = true }) { Icon(painter = androidx.compose.ui.res.painterResource(id = R.drawable.baseline_delete_outline_black_24pt), contentDescription = "clear".localized) }
                        DropdownMenu(expanded = deleteButtonMenuOpen, onDismissRequest = { deleteButtonMenuOpen = false }) {
                            Text("clearFrom".localized, modifier = Modifier.padding(horizontal = 16.dp, vertical = 6.dp), style = MaterialTheme.typography.labelSmall)
                            listOf(MessageDeleteTimeRange.lastHour, MessageDeleteTimeRange.today, MessageDeleteTimeRange.todayAndYesterday, MessageDeleteTimeRange.lastMonth, MessageDeleteTimeRange.allTime).forEach { range -> DropdownMenuItem(text = { Text(range.string) }, onClick = { deleteButtonMenuOpen = false; clearAlert(range) }) }
                            HorizontalDivider()
                            Text("more".localized, modifier = Modifier.padding(horizontal = 16.dp, vertical = 6.dp), style = MaterialTheme.typography.labelSmall)
                            listOf(MessageDeleteTimeRange.beforeOneHour, MessageDeleteTimeRange.beforeToday, MessageDeleteTimeRange.beforeYesterday, MessageDeleteTimeRange.beforeOneMonth).forEach { range -> DropdownMenuItem(text = { Text(range.string) }, onClick = { deleteButtonMenuOpen = false; clearAlert(range) }) }
                        }
                    }
                    if (!groupButtonHidden.value) IconButton(onClick = { groupButtonTap.accept(Unit) }) { Icon(painter = androidx.compose.ui.res.painterResource(id = if (groupButtonSelected.value) R.drawable.group_collapse else R.drawable.group_expand), contentDescription = "toggle".localized) }
                },
            )
        },
    ) { padding ->
        Column(Modifier.padding(padding)) {
            OutlinedTextField(
                value = searchBarText.value,
                onValueChange = { searchBarText.value = it },
                leadingIcon = { Icon(androidx.compose.material.icons.Icons.Default.Search, contentDescription = null) },
                singleLine = true,
                modifier = Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 8.dp),
            )
            PullToRefreshBox(isRefreshing = tableViewRefreshing, onRefresh = { tableViewRefreshing = true; refreshRelay.accept(Unit) }, modifier = Modifier.weight(1f)) {
            LazyColumn(Modifier.fillMaxSize(), state = listState) {
                tableViewSections.value.forEach { section ->
                    items((section as MessageSection).messages) { item -> tableViewRow(item, onDelete = { tableViewDeleted.accept(it) }, onSelect = {  }, onMessageTap = { cellItem, message, inGroup -> messageActions(message) { if (inGroup) itemDeleteInGroupRelay.accept(message) else tableViewDeleted.accept(cellItem) } }, onViewAll = { g -> viewAll = g; viewAllOpen = true }) }
                }
            }
            }
            LaunchedEffect(listState) {
                snapshotFlow { (listState.layoutInfo.visibleItemsInfo.lastOrNull()?.index ?: -1) to listState.layoutInfo.totalItemsCount }
                    .filter { (last, total) -> total > 0 && last >= total - 2 }
                    .distinctUntilChanged()
                    .collect { tableViewLoadMore.accept(Unit) }
            }
        }
    }
    if (viewAllOpen) Box(Modifier.fillMaxSize().background(MaterialTheme.colorScheme.background)) {
        MessageListViewControllerScreen(onBack = { viewAllOpen = false }, navigate = navigate, group = viewAll, filtered = true)
    }
}

@Composable private fun tableViewRow(item: Any?, onDelete: (Any?) -> Unit = {}, onSelect: (Any?) -> Unit, onMessageTap: (Any?, MessageItemModel, Boolean) -> Unit = { _, _, _ -> }, onViewAll: (String?) -> Unit = {}) {
    when (item) {
        is MessageListCellItem.message -> {
            val message = item.model
            tableViewSwipe(confirm = false, onDelete = { onDelete(item) }) { MessageItemViewRow(model = message, onTap = { m -> onMessageTap(item, m, false) }) }
        }
        is MessageListCellItem.messageGroup -> {
            val title = item.name
            val totalCount = item.totalCount
            val messages = item.messages
            tableViewSwipe(confirm = true, onDelete = { onDelete(item) }) { MessageGroupTableViewCellRow(name = title, totalCount = totalCount, messages = messages, onDelete = { onDelete(item) }, onTap = { m -> onMessageTap(item, m, true) }, onViewAll = onViewAll) }
        }
        else -> {}
    }
}


@OptIn(ExperimentalMaterial3Api::class) @Composable private fun tableViewSwipe(confirm: Boolean, onDelete: () -> Unit, content: @Composable () -> Unit) {
    val state = rememberSwipeToDismissBoxState(confirmValueChange = { value ->
        if (value != SwipeToDismissBoxValue.EndToStart) false
        else if (confirm) {
            val question = UIAlertController(null, "removeNotice".localized, UIAlertControllerStyle.Alert)
            question.addAction(UIAlertAction("removeMessage".localized, UIAlertActionStyle.Destructive) { onDelete() })
            question.addAction(UIAlertAction("Cancel".localized, UIAlertActionStyle.Cancel))
            UiAlerts.present(question)
            false
        } else { onDelete(); true }
    })
    SwipeToDismissBox(
        state = state,
        enableDismissFromStartToEnd = false,
        backgroundContent = { Surface(color = MaterialTheme.colorScheme.error, modifier = Modifier.fillMaxSize()) { Box(Modifier.fillMaxSize().padding(end = 20.dp), contentAlignment = androidx.compose.ui.Alignment.CenterEnd) { Text("removeMessage".localized, color = MaterialTheme.colorScheme.onError) } } },
    ) { content() }
}

@Composable private fun MessageItemViewRow(model: MessageItemModel, onDelete: (() -> Unit)? = null, onTap: ((MessageItemModel) -> Unit)? = null) {
    Card(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 6.dp).then(if (onTap != null) Modifier.clickable { onTap(model) } else Modifier)) {
        Row(Modifier.padding(12.dp), verticalAlignment = androidx.compose.ui.Alignment.Top) {
            Column(Modifier.weight(1f)) {
                Text(model.attributedText?.toAnnotatedString() ?: androidx.compose.ui.text.AnnotatedString(""), style = MaterialTheme.typography.bodyMedium)
                model.image?.takeIf { it.isNotEmpty() }?.let { url -> coil3.compose.SubcomposeAsyncImage(model = url, contentDescription = null, contentScale = androidx.compose.ui.layout.ContentScale.Fit, modifier = Modifier.padding(top = 8.dp).sizeIn(maxWidth = 500.dp, maxHeight = 400.dp)) }
                var dateText by remember(model) { mutableStateOf(model.dateText) }
                if (!dateText.isNullOrEmpty()) Text(dateText!!, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.clickable { model.dateStyle = if (model.dateStyle != MessageListCellDateStyle.exact) MessageListCellDateStyle.exact else MessageListCellDateStyle.relative; dateText = model.dateText })
            }
            if (onDelete != null) IconButton(onClick = onDelete) { Icon(androidx.compose.material.icons.Icons.Default.Delete, contentDescription = null) }
        }
    }
}

@Composable private fun MessageGroupTableViewCellRow(name: String?, totalCount: Int, messages: List<MessageItemModel>, onDelete: (() -> Unit)? = null, onTap: ((MessageItemModel) -> Unit)? = null, onViewAll: (String?) -> Unit = {}) {
    var expanded by androidx.compose.runtime.saveable.rememberSaveable(name) { mutableStateOf(false) }
    var confirmClear by remember(name) { mutableStateOf(false) }
    Column(Modifier.fillMaxWidth().animateContentSize(animationSpec = androidx.compose.animation.core.spring(dampingRatio = 0.8f, stiffness = 109.66f))) {
        if (!expanded) {
            Column(Modifier.clickable { expanded = true }) {
                messages.firstOrNull()?.let { MessageItemViewRow(model = it) }
                Text("${name.orEmpty().ifEmpty { "default".localized }} · $totalCount", modifier = Modifier.padding(horizontal = 24.dp), style = MaterialTheme.typography.labelMedium)
            }
        } else {
            Text(name.orEmpty().ifEmpty { "default".localized }, modifier = Modifier.padding(horizontal = 24.dp), style = MaterialTheme.typography.titleSmall)
            messages.forEach { MessageItemViewRow(model = it, onTap = onTap) }
            if (totalCount > messages.size) Text("viewAllMessages".localized(totalCount), modifier = Modifier.padding(horizontal = 24.dp).clickable { onViewAll(messages.firstOrNull()?.group) }, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.primary)
            Row(Modifier.padding(horizontal = 24.dp, vertical = 4.dp).animateContentSize(animationSpec = androidx.compose.animation.core.tween(300)), horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = androidx.compose.ui.Alignment.CenterVertically) {
                // while the clear asks to be confirmed the show-less label shrinks to its arrow, which goes back
                if (confirmClear) IconButton(onClick = { confirmClear = false }) { Icon(androidx.compose.material.icons.Icons.Default.KeyboardArrowDown, contentDescription = "showLess".localized) }
                else Text("showLess".localized, modifier = Modifier.clickable { expanded = false; confirmClear = false }, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.primary)
                if (onDelete != null) {
                    if (confirmClear) Text("clear".localized, modifier = Modifier.clickable { confirmClear = false; onDelete() }, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.error)
                    else IconButton(onClick = { confirmClear = true }) { Icon(androidx.compose.material.icons.Icons.Default.Close, contentDescription = "clear".localized) }
                }
            }
        }
    }
}
