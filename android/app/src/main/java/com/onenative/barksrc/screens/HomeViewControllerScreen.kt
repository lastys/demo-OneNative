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
// (import removed: it names a declaration that was declined) import com.onenative.barksrc.screens.HomeViewController.*

@OptIn(ExperimentalMaterial3Api::class, kotlinx.coroutines.ExperimentalCoroutinesApi::class, kotlinx.coroutines.FlowPreview::class) @Composable fun HomeViewControllerScreen(onBack: () -> Unit = {}, navigate: (String) -> Unit = {}) {
    val viewModel: HomeViewModel = viewModel()
    val snackbar = remember { SnackbarHostState() }
    val scope = rememberCoroutineScope()
    val uriHandler = LocalUriHandler.current
    val focusManager = LocalFocusManager.current
    val screenTitle = remember { mutableStateOf("") }
    val exampleTypeRelay = remember { PublishRelay<HomeViewModel.ExampleType>() }
    val testExampleRelay = remember { PublishRelay<HomeViewModel.ExampleType>() }
    var permissionCardTypeState by remember { mutableStateOf<PermissionCardType?>(null) }
    var exampleCardCodeText by remember { mutableStateOf("") }
    var exampleCardSelectedIndex by remember { mutableStateOf(0) }
    var exampleCardCopyMenu by remember { mutableStateOf<List<Pair<String, () -> Unit>>>(emptyList()) }
    val screenScroll = rememberScrollState()
    val screenScrollToTop: () -> Unit = { scope.launch { screenScroll.animateScrollTo(0) } }
    val hasNotificationPermission: (UNAuthorizationStatus) -> Boolean = hasNotificationPermission@{ status ->
        status == UNAuthorizationStatus.authorized || status == UNAuthorizationStatus.provisional || status == UNAuthorizationStatus.ephemeral
    }
    val permissionCardType: (UNNotificationSettings) -> PermissionCardType = permissionCardType@{ settings ->
        if (!hasNotificationPermission(settings.authorizationStatus)) {
            return@permissionCardType PermissionCardType.notification
        }
        if (settings.criticalAlertSetting == UNNotificationSetting.disabled) {
            return@permissionCardType PermissionCardType.criticalAlert
        }
        return@permissionCardType PermissionCardType.granted
    }
    val refreshNotificationPermission: () -> Unit = refreshNotificationPermission@{
        scope.launch {
            val settings = UNUserNotificationCenter.current().notificationSettings()
            permissionCardTypeState = permissionCardType(settings)
            // a view with state is shown once its state is set
        }
    }
    val enableNotifications: () -> Unit = enableNotifications@{
        scope.launch {
            val settings = UNUserNotificationCenter.current().notificationSettings()
            if (settings.authorizationStatus == UNAuthorizationStatus.denied || settings.criticalAlertSetting == UNNotificationSetting.disabled) {
                run {
                    val url = urlOrNull(UIApplication.openSettingsURLString)
                    if (url != null) {
                        UIApplication.shared.open(url)
                    }
                }
                return@launch
            }
            val granted = (runCatching { UNUserNotificationCenter.current().requestAuthorization(options = listOf(UNAuthorizationOptions.alert, UNAuthorizationOptions.sound, UNAuthorizationOptions.badge, UNAuthorizationOptions.criticalAlert)) }.getOrNull()) ?: false
            if (granted) {
                UIApplication.shared.registerForRemoteNotifications()
            }
            refreshNotificationPermission()
        }
    }
    val updateExample: () -> Unit = updateExample@{
        val type = HomeViewModel.ExampleType.values().firstOrNull { rawCase -> rawCase.rawValue == exampleCardSelectedIndex }
        if (type == null) {
            return@updateExample
        }
        exampleTypeRelay.accept(type)
    }
    val copyToClipboard: (String) -> Unit = copyToClipboard@{ text ->
        Clipboard.text = text
        scope.launch { snackbar.showSnackbar("Copy".localized) }
    }
    val copyExample: () -> Unit = copyExample@{
        copyToClipboard(exampleCardCodeText)
    }
    val presentPermissionAlert: () -> Unit = presentPermissionAlert@{
        val alert = UIAlertController(title = "notificationPermissionOff".localized, message = "notificationPermissionAlertMessage".localized, preferredStyle = UIAlertControllerStyle.Alert)
        alert.addAction(UIAlertAction(title = "goToSettings".localized, style = UIAlertActionStyle.Default, handler = { enableNotifications() }))
        alert.addAction(UIAlertAction(title = "Cancel".localized, style = UIAlertActionStyle.Cancel))
        UiAlerts.present(alert)
    }
    val testExample: () -> Unit = testExample@{
        scope.launch {
            val settings = UNUserNotificationCenter.current().notificationSettings()
            if (!(hasNotificationPermission(settings.authorizationStatus))) {
                presentPermissionAlert()
                return@launch
            }
            val type = HomeViewModel.ExampleType.values().firstOrNull { rawCase -> rawCase.rawValue == exampleCardSelectedIndex }
            if (type == null) {
                return@launch
            }
            testExampleRelay.accept(type)
        }
    }
    val openServerList: () -> Unit = openServerList@{
        navigate("ServerListViewController")
    }
    val openEncryptionSettings: () -> Unit = openEncryptionSettings@{
        navigate("CryptoSettingController")
    }
    val openSounds: () -> Unit = openSounds@{
        navigate("SoundsViewController")
    }
    val openDocumentation: () -> Unit = openDocumentation@{
        uriHandler.openSafe("paramsUrl".localized)
    }
    val openFAQ: () -> Unit = openFAQ@{
        uriHandler.openSafe("faqUrl".localized)
    }
    val copyAddressAndKey: () -> Unit = copyAddressAndKey@{
        copyToClipboard(ServerManager.shared.currentServer.addressAndKey)
    }
    val copyKey: () -> Unit = copyKey@{
        copyToClipboard(ServerManager.shared.currentServer.key)
    }
    val showQRCode: () -> Unit = showQRCode@{
    }
    val refreshCopyMenu: () -> Unit = refreshCopyMenu@{
        val server = ServerManager.shared.currentServer
        val hasKey = !server.key.isEmpty()
        data class MenuItemsItem(val title: String, val icon: String, val action: () -> Unit)
        val menuItems: List<MenuItemsItem> = listOf(MenuItemsItem("copyAddressAndKey".localized, "link", { copyAddressAndKey() }), MenuItemsItem("copyKey".localized, "key", { copyKey() }), MenuItemsItem("showQRCode".localized, "qrcode", { showQRCode() }))
        exampleCardCopyMenu = if (hasKey) menuItems.map { item -> item.title to { item.action() } } else emptyList()
        // the dropdown's items are announced by the dropdown
    }
    NotificationAuthorizationHost()
    val resumeOwner = androidx.lifecycle.compose.LocalLifecycleOwner.current
    DisposableEffect(resumeOwner) {
        val observer = androidx.lifecycle.LifecycleEventObserver { _, event -> if (event == androidx.lifecycle.Lifecycle.Event.ON_RESUME) { refreshNotificationPermission() } }
        resumeOwner.lifecycle.addObserver(observer)
        onDispose { resumeOwner.lifecycle.removeObserver(observer) }
    }

    LaunchedEffect(Unit) {
        ServerManager.shared.currentServerUpdateRelay.asDriver().onEach { refreshCopyMenu() }.launchIn(this)
        (Client.shared.currentTabBarController?.tabBarItemDidClick?.asObservable() ?: emptyFlow()).filter { it == TabPage.service }.onEach { screenScrollToTop() }.launchIn(this)
        refreshCopyMenu()
        val output = viewModel.transform(input = HomeViewModel.Input(exampleType = exampleTypeRelay.asDriver(), testExample = testExampleRelay.asDriver()))
        output.title.onEach { screenTitle.accept(it) }.launchIn(this)
        output.exampleText.onEach { text -> exampleCardCodeText = text }.launchIn(this)
        output.showSnackbar.onEach { text -> scope.launch { snackbar.showSnackbar(text) } }.launchIn(this)
    }

    Scaffold(
        snackbarHost = { SnackbarHost(snackbar) },
        topBar = {
            TopAppBar(
                title = { Text(screenTitle.value) },
                actions = {
                },
            )
        },
    ) { padding ->
        Column(Modifier.padding(padding).padding(horizontal = 0.dp).verticalScroll(screenScroll)) {
            Column(modifier = Modifier.fillMaxWidth()) {
                Column(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.fillMaxWidth(), verticalArrangement = Arrangement.spacedBy(16.dp)) {
                        permissionCardTypeState?.let { HomePermissionCard(type = it, onButton = { enableNotifications() }) }
                        HomeExampleCard(codeText = exampleCardCodeText, selectedIndex = exampleCardSelectedIndex, onSelectedIndexChange = { exampleCardSelectedIndex = it; updateExample() }, copyMenu = exampleCardCopyMenu, onCopy = { copyExample() }, onTest = { testExample() })
                        HomeSettingsCard(onServerRow = { openServerList() }, onCryptoRow = { openEncryptionSettings() }, onSoundsRow = { openSounds() })
                        HomeDocumentsCard(onParameterButton = { openDocumentation() }, onFaqButton = { openFAQ() })
                    }
                }
            }
        }
    }
}
