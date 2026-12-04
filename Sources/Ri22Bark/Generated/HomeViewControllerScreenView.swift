import SwiftUI
import UserNotifications
import RxSwift

struct HomeViewControllerScreenView: View {
    @State private var disposeBag = DisposeBag()
    @StateObject private var viewModel = HomeViewModel.make()
    // ONENATIVE-REVIEW (confidence: low): Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
    var snackbar: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
    var scope: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
    var uriHandler: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
    var focusManager: Any?
    @State private var screenTitle = ""
    // ONENATIVE-REVIEW (confidence: low): Local value `val exampleTypeRelay = remember { PublishRelay<HomeViewModel.ExampleType>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `exampleTypeRelay` are at least declared; replace its type and add the real logic manually.
    var exampleTypeRelay: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val testExampleRelay = remember { PublishRelay<HomeViewModel.ExampleType>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `testExampleRelay` are at least declared; replace its type and add the real logic manually.
    var testExampleRelay: Any?
    @State private var permissionCardTypeState: PermissionCardType? = nil
    @State private var exampleCardCodeText = ""
    @State private var exampleCardSelectedIndex = 0
    // ONENATIVE-REVIEW (confidence: low): Local delegate `var exampleCardCopyMenu by remember { mutableStateOf<List<Pair<String, () -> Unit>>>(emptyList()) }` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `exampleCardCopyMenu` are at least declared; replace its type and add the real delegate logic manually.
    var exampleCardCopyMenu: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val screenScroll = rememberScrollState()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `screenScroll` are at least declared; replace its type and add the real logic manually.
    var screenScroll: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val screenScrollToTop: () -> Unit = { scope.launch { screenScroll.animateScrollTo(0) } }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `screenScrollToTop` are at least declared; replace its type and add the real logic manually.
    var screenScrollToTop: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val hasNotificationPermission: (UNAuthorizationStatus) -> Boolean = hasNotificationPermission@{ status ->
    //         status == UNAuthorizationStatus.authorized || status == UNAuthorizationStatus.provisional || status == UNAuthorizationStatus.ephemeral
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `hasNotificationPermission` are at least declared; replace its type and add the real logic manually.
    var hasNotificationPermission: ((UNAuthorizationStatus) -> Bool)!
    // ONENATIVE-REVIEW (confidence: low): Local value `val permissionCardType: (UNNotificationSettings) -> PermissionCardType = permissionCardType@{ settings ->
    //         if (!hasNotificationPermission(settings.authorizationStatus)) {
    //             return@permissionCardType PermissionCardType.notification
    //         }
    //         if (settings.criticalAlertSetting == UNNotificationSetting.disabled) {
    //             return@permissionCardType PermissionCardType.criticalAlert
    //         }
    //         return@permissionCardType PermissionCardType.granted
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `permissionCardType` are at least declared; replace its type and add the real logic manually.
    var permissionCardType: ((UNNotificationSettings) -> PermissionCardType)!
    // ONENATIVE-REVIEW (confidence: low): Local value `val refreshNotificationPermission: () -> Unit = refreshNotificationPermission@{
    //         scope.launch {
    //             val settings = UNUserNotificationCenter.current().notificationSettings()
    //             permissionCardTypeState = permissionCardType(settings)
    //             // a view with state is shown once its state is set
    //         }
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `refreshNotificationPermission` are at least declared; replace its type and add the real logic manually.
    var refreshNotificationPermission: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val enableNotifications: () -> Unit = enableNotifications@{
    //         scope.launch {
    //             val settings = UNUserNotificationCenter.current().notificationSettings()
    //             if (settings.authorizationStatus == UNAuthorizationStatus.denied || settings.criticalAlertSetting == UNNotificationSetting.disabled) {
    //                 run {
    //                     val url = urlOrNull(UIApplication.openSettingsURLString)
    //                     if (url != null) {
    //                         UIApplication.shared.open(url)
    //                     }
    //                 }
    //                 return@launch
    //             }
    //             val granted = (runCatching { UNUserNotificationCenter.current().requestAuthorization(options = listOf(UNAuthorizationOptions.alert, UNAuthorizationOptions.sound, UNAuthorizationOptions.badge, UNAuthorizationOptions.criticalAlert)) }.getOrNull()) ?: false
    //             if (granted) {
    //                 UIApplication.shared.registerForRemoteNotifications()
    //             }
    //             refreshNotificationPermission()
    //         }
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `enableNotifications` are at least declared; replace its type and add the real logic manually.
    var enableNotifications: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val updateExample: () -> Unit = updateExample@{
    //         val type = HomeViewModel.ExampleType.values().firstOrNull { rawCase -> rawCase.rawValue == exampleCardSelectedIndex }
    //         if (type == null) {
    //             return@updateExample
    //         }
    //         exampleTypeRelay.accept(type)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `updateExample` are at least declared; replace its type and add the real logic manually.
    var updateExample: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val copyToClipboard: (String) -> Unit = copyToClipboard@{ text ->
    //         Clipboard.text = text
    //         scope.launch { snackbar.showSnackbar("Copy".localized) }
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyToClipboard` are at least declared; replace its type and add the real logic manually.
    var copyToClipboard: ((String) -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val copyExample: () -> Unit = copyExample@{
    //         copyToClipboard(exampleCardCodeText)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyExample` are at least declared; replace its type and add the real logic manually.
    var copyExample: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val presentPermissionAlert: () -> Unit = presentPermissionAlert@{
    //         val alert = UIAlertController(title = "notificationPermissionOff".localized, message = "notificationPermissionAlertMessage".localized, preferredStyle = UIAlertControllerStyle.Alert)
    //         alert.addAction(UIAlertAction(title = "goToSettings".localized, style = UIAlertActionStyle.Default, handler = { enableNotifications() }))
    //         alert.addAction(UIAlertAction(title = "Cancel".localized, style = UIAlertActionStyle.Cancel))
    //         UiAlerts.present(alert)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `presentPermissionAlert` are at least declared; replace its type and add the real logic manually.
    var presentPermissionAlert: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val testExample: () -> Unit = testExample@{
    //         scope.launch {
    //             val settings = UNUserNotificationCenter.current().notificationSettings()
    //             if (!(hasNotificationPermission(settings.authorizationStatus))) {
    //                 presentPermissionAlert()
    //                 return@launch
    //             }
    //             val type = HomeViewModel.ExampleType.values().firstOrNull { rawCase -> rawCase.rawValue == exampleCardSelectedIndex }
    //             if (type == null) {
    //                 return@launch
    //             }
    //             testExampleRelay.accept(type)
    //         }
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `testExample` are at least declared; replace its type and add the real logic manually.
    var testExample: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val openServerList: () -> Unit = openServerList@{
    //         navigate("ServerListViewController")
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openServerList` are at least declared; replace its type and add the real logic manually.
    var openServerList: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val openEncryptionSettings: () -> Unit = openEncryptionSettings@{
    //         navigate("CryptoSettingController")
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openEncryptionSettings` are at least declared; replace its type and add the real logic manually.
    var openEncryptionSettings: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val openSounds: () -> Unit = openSounds@{
    //         navigate("SoundsViewController")
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openSounds` are at least declared; replace its type and add the real logic manually.
    var openSounds: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val openDocumentation: () -> Unit = openDocumentation@{
    //         uriHandler.openSafe("paramsUrl".localized)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openDocumentation` are at least declared; replace its type and add the real logic manually.
    var openDocumentation: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val openFAQ: () -> Unit = openFAQ@{
    //         uriHandler.openSafe("faqUrl".localized)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openFAQ` are at least declared; replace its type and add the real logic manually.
    var openFAQ: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val copyAddressAndKey: () -> Unit = copyAddressAndKey@{
    //         copyToClipboard(ServerManager.shared.currentServer.addressAndKey)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyAddressAndKey` are at least declared; replace its type and add the real logic manually.
    var copyAddressAndKey: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val copyKey: () -> Unit = copyKey@{
    //         copyToClipboard(ServerManager.shared.currentServer.key)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyKey` are at least declared; replace its type and add the real logic manually.
    var copyKey: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val showQRCode: () -> Unit = showQRCode@{
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `showQRCode` are at least declared; replace its type and add the real logic manually.
    var showQRCode: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val refreshCopyMenu: () -> Unit = refreshCopyMenu@{
    //         val server = ServerManager.shared.currentServer
    //         val hasKey = !server.key.isEmpty()
    //         data class MenuItemsItem(val title: String, val icon: String, val action: () -> Unit)
    //         val menuItems: List<MenuItemsItem> = listOf(MenuItemsItem("copyAddressAndKey".localized, "link", { copyAddressAndKey() }), MenuItemsItem("copyKey".localized, "key", { copyKey() }), MenuItemsItem("showQRCode".localized, "qrcode", { showQRCode() }))
    //         exampleCardCopyMenu = if (hasKey) menuItems.map { item -> item.title to { item.action() } } else emptyList()
    //         // the dropdown's items are announced by the dropdown
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `refreshCopyMenu` are at least declared; replace its type and add the real logic manually.
    var refreshCopyMenu: (() -> ())!
    // ONENATIVE-REVIEW (confidence: low): Local value `val resumeOwner = androidx.lifecycle.compose.LocalLifecycleOwner.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `resumeOwner` are at least declared; replace its type and add the real logic manually.
    var resumeOwner: Any?
    var onBack: () -> ()
    var navigate: (String) -> ()

    var body: some View {
        VStack {
            NotificationAuthorizationHost()
            // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // DisposableEffect(resumeOwner) {
            //         val observer = androidx.lifecycle.LifecycleEventObserver { _, event -> if (event == androidx.lifecycle.Lifecycle.Event.ON_RESUME) { refreshNotificationPermission() } }
            //         resumeOwner.lifecycle.addObserver(observer)
            //         onDispose { resumeOwner.lifecycle.removeObserver(observer) }
            //     }
            EmptyView()
            ZStack(alignment: .bottom) {
                ZStack {
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 0) {
                            VStack(alignment: .leading, spacing: 0) {
                                VStack(alignment: .leading, spacing: 0) {
                                    VStack(alignment: .leading, spacing: 16) {
                                        if let it = permissionCardTypeState {
                                            HomePermissionCardView(type: it, onButton: { enableNotifications() })
                                        }
                                        HomeExampleCardView(codeText: exampleCardCodeText, selectedIndex: exampleCardSelectedIndex, onSelectedIndexChange: { exampleCardSelectedIndex = $0; updateExample() }, copyMenu: exampleCardCopyMenu, onCopy: { copyExample() }, onTest: { testExample() })
                                        HomeSettingsCardView(onServerRow: { openServerList() }, onCryptoRow: { openEncryptionSettings() }, onSoundsRow: { openSounds() })
                                        HomeDocumentsCardView(onParameterButton: { openDocumentation() }, onFaqButton: { openFAQ() })
                                    }
                                        .frame(maxWidth: .infinity)
                                }
                                    .frame(maxWidth: .infinity)
                            }
                                .frame(maxWidth: .infinity)
                        }
                    }
                        .padding(.horizontal, 0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .safeAreaInset(edge: .top, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        HStack(alignment: .top, spacing: 0) {
                            Text(screenTitle)
                        }
                            .padding(.horizontal, 12)
                        Spacer()
                    }
                        .frame(height: 64)
                        .padding(.horizontal, 4)
                        .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
                }
                SnackbarHost(hostState: snackbar)
            }
        }
            .task {
                ServerManager.shared.currentServerUpdateRelay.asObservable().subscribe(onNext: { _ in refreshCopyMenu() }).disposed(by: disposeBag)
        (Client.shared.currentTabBarController?.tabBarItemDidClick.asObservable() ?? Observable.empty()).filter { $0 == TabPage.service }.asObservable().subscribe(onNext: { _ in screenScrollToTop() }).disposed(by: disposeBag)
        refreshCopyMenu()
        let output = viewModel.transform(input: HomeViewModel.Input(exampleType: exampleTypeRelay.asDriver(), testExample: testExampleRelay.asDriver()))
        output.title.asObservable().subscribe(onNext: { screenTitle.accept($0) }).disposed(by: disposeBag)
        output.exampleText.asObservable().subscribe(onNext: { text in exampleCardCodeText = text }).disposed(by: disposeBag)
        output.showSnackbar.drive(onNext: { text in Task { snackbar.showSnackbar(text) } }).disposed(by: disposeBag)
            }
    }
}
